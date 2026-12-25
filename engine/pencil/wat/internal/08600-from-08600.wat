  ;; Function 8600
  ;; Public source: icu::LocaleKey::canonicalID(icu::UnicodeString&) const | third_party/externals/icu/source/common/servlk.cpp | match: exact
  ;; Initial table slot: 4243
  (func $fn_8600 (type 3) (param i32 i32) (result i32)
    local.get 1
    local.get 0
    i32.const 72
    i32.add
    i32.const 0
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
    call $fn_957)
  ;; Function 8601
  ;; Public source: icu::LocaleKey::kind() const | third_party/externals/icu/source/common/servlk.cpp | match: exact
  ;; Initial table slot: 4249
  (func $fn_8601 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=68)
  ;; Function 8602
  ;; Initial table slot: 4248
  (func $fn_8602 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 224
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=68
    local.tee 0
    i32.const -1
    i32.ne
    if  ;; label = @1
      local.get 3
      i32.const 80
      i32.add
      local.set 5
      i32.const 1
      local.set 4
      loop  ;; label = @2
        block  ;; label = @3
          local.get 4
          local.set 7
          local.get 5
          local.get 2
          local.tee 6
          i32.const 1
          i32.shl
          i32.add
          i32.const 48
          i32.const 55
          local.get 0
          local.get 0
          i32.const 10
          i32.div_u
          local.tee 8
          i32.const 10
          i32.mul
          i32.sub
          local.tee 2
          i32.const 10
          i32.lt_s
          select
          local.get 2
          i32.add
          i32.store16
          local.get 6
          i32.const 1
          i32.add
          local.set 2
          local.get 0
          i32.const 10
          i32.lt_u
          br_if 0 (;@3;)
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          local.get 8
          local.set 0
          local.get 2
          i32.const 64
          i32.lt_s
          br_if 1 (;@2;)
        end
      end
      block (result i32)  ;; label = @2
        local.get 2
        local.get 2
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
        drop
        local.get 6
        i32.const -1
        i32.xor
        local.tee 4
        i32.const 8
        i32.ge_u
        if  ;; label = @3
          local.get 5
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.set 8
          local.get 2
          local.get 4
          i32.const -8
          i32.and
          local.tee 6
          i32.add
          local.set 2
          i32.const 0
          local.set 0
          loop  ;; label = @4
            local.get 8
            local.get 0
            i32.const 1
            i32.shl
            i32.add
            v128.const i32x4 0x00300030 0x00300030 0x00300030 0x00300030
            v128.store align=2
            local.get 0
            i32.const 8
            i32.add
            local.tee 0
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          i32.const 0
          local.get 4
          local.get 6
          i32.eq
          br_if 1 (;@2;)
          drop
        end
        loop  ;; label = @3
          local.get 5
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          i32.const 48
          i32.store16
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          br_if 0 (;@3;)
        end
        i32.const 0
      end
      local.tee 0
      i32.const 64
      i32.lt_s
      if  ;; label = @2
        local.get 5
        local.get 0
        i32.const 1
        i32.shl
        i32.add
        i32.const 0
        i32.store16
      end
      block  ;; label = @2
        local.get 0
        i32.const 2
        i32.lt_u
        br_if 0 (;@2;)
        i32.const 1
        local.get 7
        i32.const 0
        local.get 7
        i32.const 0
        i32.ge_s
        select
        local.tee 4
        i32.const 1
        i32.shr_u
        local.tee 2
        local.get 2
        i32.const 1
        i32.le_u
        select
        local.tee 7
        i32.const 1
        i32.and
        local.get 5
        local.get 0
        i32.const 1
        i32.shl
        i32.add
        local.set 0
        i32.const 0
        local.set 2
        local.get 4
        i32.const 4
        i32.ge_u
        if  ;; label = @3
          local.get 5
          i32.const 2
          i32.add
          local.set 8
          local.get 7
          i32.const 2147483646
          i32.and
          local.set 7
          i32.const 0
          local.set 4
          loop  ;; label = @4
            local.get 0
            local.get 2
            i32.const -1
            i32.xor
            i32.const 1
            i32.shl
            i32.add
            local.tee 9
            i32.load16_u
            local.set 10
            local.get 9
            local.get 5
            local.get 2
            i32.const 1
            i32.shl
            local.tee 9
            i32.add
            local.tee 11
            i32.load16_u
            i32.store16
            local.get 11
            local.get 10
            i32.store16
            local.get 0
            local.get 2
            i32.const 2147483646
            i32.xor
            i32.const 1
            i32.shl
            i32.add
            local.tee 10
            i32.load16_u
            local.set 11
            local.get 10
            local.get 8
            local.get 9
            i32.add
            local.tee 9
            i32.load16_u
            i32.store16
            local.get 9
            local.get 11
            i32.store16
            local.get 2
            i32.const 2
            i32.add
            local.set 2
            local.get 4
            i32.const 2
            i32.add
            local.tee 4
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
        end
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        i32.const -1
        i32.xor
        i32.const 1
        i32.shl
        i32.add
        local.tee 0
        i32.load16_u
        local.set 4
        local.get 0
        local.get 5
        local.get 2
        i32.const 1
        i32.shl
        i32.add
        local.tee 0
        i32.load16_u
        i32.store16
        local.get 0
        local.get 4
        i32.store16
      end
      local.get 3
      i32.const 2
      i32.store16 offset=20
      local.get 3
      i32.const 943520
      i32.store offset=16
      local.get 3
      i32.load16_u offset=80
      if  ;; label = @2
        local.get 5
        local.set 0
        loop  ;; label = @3
          local.get 12
          i32.const 1
          i32.add
          local.set 12
          local.get 0
          i32.load16_u offset=2
          local.get 0
          i32.const 2
          i32.add
          local.set 0
          br_if 0 (;@3;)
        end
      end
      local.get 3
      local.get 12
      i32.store offset=220
      local.get 3
      local.get 3
      i32.const 80
      i32.add
      i32.store offset=216
      local.get 3
      local.get 3
      i64.load offset=216 align=4
      i64.store offset=8
      local.get 3
      i32.const 16
      i32.add
      local.tee 0
      local.get 3
      i32.const 8
      i32.add
      call $fn_685
      local.get 1
      local.get 0
      i32.const 0
      local.get 3
      i32.load offset=24
      local.get 3
      i32.load16_s offset=20
      local.tee 2
      i32.const 5
      i32.shr_s
      local.get 2
      i32.const 0
      i32.lt_s
      select
      call $fn_957
      drop
      local.get 0
      call $fn_268
      drop
    end
    local.get 3
    i32.const 224
    i32.add
    global.set 0
    local.get 1)
  ;; Function 8603
  ;; Public source: icu::LocaleKey::~LocaleKey() | match: exact
  ;; Initial table slot: 4241
  (func $fn_8603 (type 0) (param i32)
    local.get 0
    i32.const 1822284
    i32.store
    local.get 0
    i32.const 200
    i32.add
    call $fn_268
    drop
    local.get 0
    i32.const 136
    i32.add
    call $fn_268
    drop
    local.get 0
    i32.const 72
    i32.add
    call $fn_268
    drop
    local.get 0
    call $fn_3185
    call $fn_222)
  ;; Function 8604
  ;; Public source: icu::LocaleKey::~LocaleKey() | third_party/externals/icu/source/common/servlk.cpp | match: exact
  ;; Initial table slot: 4240
  (func $fn_8604 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1822284
    i32.store
    local.get 0
    i32.const 200
    i32.add
    call $fn_268
    drop
    local.get 0
    i32.const 136
    i32.add
    call $fn_268
    drop
    local.get 0
    i32.const 72
    i32.add
    call $fn_268
    drop
    local.get 0
    call $fn_3185)
  ;; Function 8605
  ;; Public source: icu::SimpleLocaleKeyFactory::getDynamicClassID() const | third_party/externals/icu/source/common/servslkf.cpp | match: exact
  ;; Initial table slot: 4237
  (func $fn_8605 (type 1) (param i32) (result i32)
    i32.const 1858309)
  ;; Function 8606
  ;; Public source: icu::SimpleLocaleKeyFactory::updateVisibleIDs(icu::Hashtable&, UErrorCode&) const | third_party/externals/icu/source/common/servslkf.cpp | match: likely
  ;; Initial table slot: 4239
  (func $fn_8606 (type 4) (param i32 i32 i32)
    (local i32)
    local.get 2
    i32.load
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 0
      i32.load8_u offset=68
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 1
        i32.load
        local.get 0
        i32.const 76
        i32.add
        call $fn_3245
        return
      end
      local.get 1
      i32.load
      i32.const 64
      call $fn_228
      local.tee 1
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.const 76
        i32.add
        call $fn_622
        drop
      end
      local.get 1
      local.get 0
      local.get 2
      call $fn_621
    end)
  ;; Function 8607
  ;; Public source: icu::SimpleLocaleKeyFactory::create(icu::ICUServiceKey const&, icu::ICUService const*, UErrorCode&) const | third_party/externals/icu/source/common/servslkf.cpp | match: exact
  ;; Initial table slot: 4238
  (func $fn_8607 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 3
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=140
      local.tee 3
      i32.const -1
      i32.ne
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=40
        call_indirect (type 1)
        local.get 3
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 4
      i32.const 2
      i32.store16 offset=4
      local.get 4
      i32.const 943520
      i32.store
      local.get 1
      local.get 4
      local.get 1
      i32.load
      i32.load offset=20
      call_indirect (type 3)
      drop
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load16_u offset=80
          local.tee 1
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 4
            i32.load8_u offset=4
            i32.const 1
            i32.and
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 4
          i32.load16_u offset=4
          local.tee 3
          i32.const 1
          i32.and
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=84
          local.get 1
          i32.extend16_s
          local.tee 1
          i32.const 5
          i32.shr_s
          local.get 1
          i32.const 0
          i32.lt_s
          select
          local.tee 1
          local.get 4
          i32.load offset=8
          local.get 3
          i32.extend16_s
          local.tee 3
          i32.const 5
          i32.shr_s
          local.get 3
          i32.const 0
          i32.lt_s
          select
          i32.ne
          br_if 1 (;@2;)
          local.get 0
          i32.const 76
          i32.add
          local.get 4
          i32.const 6
          i32.add
          local.get 4
          i32.load offset=16
          local.get 3
          i32.const 2
          i32.and
          select
          local.get 1
          call $fn_1486
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 2
        local.get 0
        i32.load offset=72
        local.get 2
        i32.load
        i32.load offset=56
        call_indirect (type 3)
        local.set 5
      end
      local.get 4
      call $fn_268
      drop
    end
    local.get 4
    i32.const -64
    i32.sub
    global.set 0
    local.get 5)
  ;; Function 8608
  ;; Public source: icu::SimpleLocaleKeyFactory::~SimpleLocaleKeyFactory() | match: exact
  ;; Initial table slot: 4236
  (func $fn_8608 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1822228
    i32.store
    local.get 0
    i32.load offset=72
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 0
    i32.store offset=72
    local.get 0
    i32.const 76
    i32.add
    call $fn_268
    drop
    local.get 0
    call $fn_1975
    call $fn_222)
  ;; Function 8609
  ;; Public source: icu::SimpleLocaleKeyFactory::~SimpleLocaleKeyFactory() | third_party/externals/icu/source/common/servslkf.cpp | match: exact
  ;; Initial table slot: 4235
  (func $fn_8609 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1822228
    i32.store
    local.get 0
    i32.load offset=72
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 0
    i32.store offset=72
    local.get 0
    i32.const 76
    i32.add
    call $fn_268
    drop
    local.get 0
    call $fn_1975)
  ;; Function 8610
  ;; Public source: icu::LocaleKeyFactory::getDynamicClassID() const | third_party/externals/icu/source/common/servlkf.cpp | match: exact
  ;; Initial table slot: 4228
  (func $fn_8610 (type 1) (param i32) (result i32)
    i32.const 1858308)
  ;; Function 8611
  ;; Initial table slot: 4231
  (func $fn_8611 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=68
      i32.const 1
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 1
        local.get 5
        i32.const 12
        i32.add
        call $fn_1194
        local.tee 0
        call $fn_1976
        drop
        global.get 0
        i32.const 16
        i32.sub
        local.tee 1
        global.set 0
        local.get 1
        i32.const 0
        i32.store offset=12
        block  ;; label = @3
          local.get 3
          i32.const 157
          call $fn_958
          local.tee 4
          i32.eqz
          if  ;; label = @4
            local.get 3
            i32.load16_u offset=4
            local.tee 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 3
              i32.load8_u offset=4
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 3
                i32.const 2
                i32.store16 offset=4
              end
              br 2 (;@3;)
            end
            local.get 3
            i32.load offset=8
            local.get 2
            i32.extend16_s
            local.tee 2
            i32.const 5
            i32.shr_s
            local.get 2
            i32.const 0
            i32.lt_s
            select
            i32.eqz
            br_if 1 (;@3;)
            local.get 3
            local.get 2
            i32.const 30
            i32.and
            i32.store16 offset=4
            br 1 (;@3;)
          end
          local.get 3
          local.get 0
          call $fn_778
          local.get 2
          call $fn_778
          local.get 4
          i32.const 29
          local.get 3
          i32.load offset=12
          local.get 3
          i32.load16_u offset=4
          i32.const 2
          i32.and
          select
          local.get 1
          i32.const 12
          i32.add
          call $fn_4896
          local.tee 4
          i32.const 0
          local.get 1
          i32.load offset=12
          i32.const 0
          i32.le_s
          select
          call $fn_820
          local.get 1
          i32.load offset=12
          i32.const 15
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          local.get 4
          call $fn_958
          local.tee 4
          i32.eqz
          if  ;; label = @4
            local.get 3
            i32.load16_u offset=4
            local.tee 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 3
              i32.load8_u offset=4
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 3
                i32.const 2
                i32.store16 offset=4
              end
              br 2 (;@3;)
            end
            local.get 3
            i32.load offset=8
            local.get 2
            i32.extend16_s
            local.tee 2
            i32.const 5
            i32.shr_s
            local.get 2
            i32.const 0
            i32.lt_s
            select
            i32.eqz
            br_if 1 (;@3;)
            local.get 3
            local.get 2
            i32.const 30
            i32.and
            i32.store16 offset=4
            br 1 (;@3;)
          end
          local.get 1
          i32.const 0
          i32.store offset=12
          local.get 3
          local.get 0
          call $fn_778
          local.get 2
          call $fn_778
          local.get 4
          i32.const 29
          local.get 3
          i32.load offset=12
          local.get 3
          i32.load16_u offset=4
          i32.const 2
          i32.and
          select
          local.get 1
          i32.const 12
          i32.add
          call $fn_4896
          i32.const 0
          local.get 1
          i32.load offset=12
          i32.const 0
          i32.le_s
          select
          call $fn_820
        end
        local.get 1
        i32.const 16
        i32.add
        global.set 0
        local.get 0
        call $fn_539
        drop
        br 1 (;@1;)
      end
      local.get 3
      call $fn_856
    end
    local.get 5
    i32.const 48
    i32.add
    global.set 0
    local.get 3)
  ;; Function 8612
  ;; Public source: icu::LocaleKeyFactory::updateVisibleIDs(icu::Hashtable&, UErrorCode&) const | third_party/externals/icu/source/common/servlkf.cpp | match: close
  ;; Initial table slot: 4230
  (func $fn_8612 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 2
      local.get 0
      i32.load
      i32.load offset=32
      call_indirect (type 3)
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=68
      local.get 4
      i32.const -1
      i32.store offset=12
      local.get 5
      i32.load
      local.get 4
      i32.const 12
      i32.add
      call $fn_1482
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1
      i32.and
      i32.eqz
      if  ;; label = @2
        loop  ;; label = @3
          local.get 1
          i32.load
          local.get 3
          i32.load offset=8
          local.set 7
          i32.const 64
          call $fn_228
          local.tee 3
          if  ;; label = @4
            local.get 3
            local.get 7
            call $fn_622
            drop
          end
          local.get 3
          local.get 0
          local.get 2
          call $fn_621
          local.get 2
          i32.load
          i32.const 0
          i32.gt_s
          br_if 2 (;@1;)
          local.get 5
          i32.load
          local.get 4
          i32.const 12
          i32.add
          call $fn_1482
          local.tee 3
          br_if 0 (;@3;)
          br 2 (;@1;)
        end
        unreachable
      end
      loop  ;; label = @2
        local.get 1
        i32.load
        local.get 3
        i32.load offset=8
        call $fn_3245
        local.get 5
        i32.load
        local.get 4
        i32.const 12
        i32.add
        call $fn_1482
        local.tee 3
        br_if 0 (;@2;)
      end
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 8613
  ;; Public source: icu::LocaleKeyFactory::handlesKey(icu::ICUServiceKey const&, UErrorCode&) const | third_party/externals/icu/source/common/servlkf.cpp | match: exact
  ;; Initial table slot: 4232
  (func $fn_8613 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 2
      local.get 0
      i32.load
      i32.load offset=32
      call_indirect (type 3)
      local.tee 0
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 0
        br 1 (;@1;)
      end
      local.get 3
      i32.const 2
      i32.store16 offset=4
      local.get 3
      i32.const 943520
      i32.store
      local.get 1
      local.get 3
      local.get 1
      i32.load
      i32.load offset=20
      call_indirect (type 3)
      drop
      local.get 0
      i32.load
      local.get 3
      call $fn_483
      i32.const 0
      i32.ne
      local.set 0
      local.get 3
      call $fn_268
      drop
    end
    local.get 3
    i32.const -64
    i32.sub
    global.set 0
    local.get 0)
  ;; Function 8614
  ;; Public source: icu::LocaleKeyFactory::create(icu::ICUServiceKey const&, icu::ICUService const*, UErrorCode&) const | third_party/externals/icu/source/common/servlkf.cpp | match: exact
  ;; Initial table slot: 4229
  (func $fn_8614 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 1
      local.get 3
      local.get 0
      i32.load
      i32.load offset=24
      call_indirect (type 5)
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 1
        br 1 (;@1;)
      end
      local.get 1
      local.get 1
      i32.load
      i32.load offset=40
      call_indirect (type 1)
      local.set 6
      local.get 1
      local.get 4
      i32.const 12
      i32.add
      call $fn_1194
      local.tee 5
      local.get 1
      i32.load
      i32.load offset=48
      call_indirect (type 3)
      drop
      local.get 0
      local.get 5
      local.get 6
      local.get 2
      local.get 3
      local.get 0
      i32.load
      i32.load offset=28
      call_indirect (type 10)
      local.set 1
      local.get 5
      call $fn_539
      drop
    end
    local.get 4
    i32.const 48
    i32.add
    global.set 0
    local.get 1)
  ;; Function 8615
  ;; Public source: icu::LocaleKeyFactory::~LocaleKeyFactory() | match: exact
  ;; Initial table slot: 4227
  (func $fn_8615 (type 0) (param i32)
    local.get 0
    i32.const 1822172
    i32.store
    local.get 0
    i32.const 4
    i32.add
    call $fn_268
    drop
    local.get 0
    call $fn_222)
  ;; Function 8616
  ;; Public source: service_cleanup() | third_party/externals/icu/source/common/locutil.cpp | match: exact
  ;; Initial table slot: 4224
  (func $fn_8616 (type 19) (result i32)
    (local i32 i32)
    i32.const 1858296
    i32.load
    local.tee 0
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 1
      if  ;; label = @2
        local.get 1
        call $fn_367
      end
      local.get 0
      call $fn_222
      i32.const 1858296
      i32.const 0
      i32.store
    end
    i32.const 1)
  ;; Function 8617
  ;; Public source: uhash_deleteHashtable | third_party/externals/icu/source/common/uhash_us.cpp | match: exact
  ;; Initial table slot: 4225
  (func $fn_8617 (type 0) (param i32)
    (local i32)
    local.get 0
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 1
      if  ;; label = @2
        local.get 1
        call $fn_367
      end
      local.get 0
      call $fn_222
    end)
  ;; Function 8618
  ;; Public source: icu::ICUService::notifyListener(icu::EventListener&) const | third_party/externals/icu/source/common/serv.cpp | match: exact
  ;; Initial table slot: 4212
  (func $fn_8618 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    local.get 1
    i32.load
    i32.load offset=12
    call_indirect (type 2))
  ;; Function 8619
  ;; Public source: icu::ICUService::acceptsListener(icu::EventListener const&) const | third_party/externals/icu/source/common/serv.cpp | match: likely
  ;; Initial table slot: 4211
  (func $fn_8619 (type 3) (param i32 i32) (result i32)
    local.get 1
    i32.const 1821916
    i32.const 1822104
    call $fn_5902
    i32.const 0
    i32.ne)
  ;; Function 8620
  ;; Public source: icu::ICUService::clearCaches() | third_party/externals/icu/source/common/serv.cpp | match: exact
  ;; Initial table slot: 4223
  (func $fn_8620 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    local.get 0
    i32.load offset=72
    i32.const 1
    i32.add
    i32.store offset=72
    local.get 0
    i32.load offset=88
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 60
      i32.add
      call $fn_539
      drop
      local.get 1
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        local.get 2
        call $fn_367
      end
      local.get 1
      call $fn_222
    end
    local.get 0
    i32.const 0
    i32.store offset=88
    local.get 0
    i32.load offset=84
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.load
      local.tee 2
      if  ;; label = @2
        local.get 2
        call $fn_367
      end
      local.get 1
      call $fn_222
    end
    local.get 0
    i32.const 0
    i32.store offset=84
    local.get 0
    i32.load offset=80
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.load
      local.tee 2
      if  ;; label = @2
        local.get 2
        call $fn_367
      end
      local.get 1
      call $fn_222
    end
    local.get 0
    i32.const 0
    i32.store offset=80)
  ;; Function 8621
  ;; Public source: icu::ICUService::createKey(icu::UnicodeString const*, UErrorCode&) const | third_party/externals/icu/source/common/serv.cpp | match: exact
  ;; Initial table slot: 4219
  (func $fn_8621 (type 5) (param i32 i32 i32) (result i32)
    i32.const 0
    local.set 0
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      i32.const 68
      call $fn_228
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 1821948
      i32.store
      local.get 2
      i32.const 4
      i32.add
      local.get 1
      call $fn_622
      drop
      local.get 2
      local.set 0
    end
    local.get 0)
  ;; Function 8622
  ;; Public source: icu::ICUService::isDefault() const | third_party/externals/icu/source/common/serv.cpp | match: exact
  ;; Initial table slot: 4218
  (func $fn_8622 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=76
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i32.const 1
      return
    end
    local.get 0
    i32.load offset=4
    i32.eqz)
  ;; Function 8623
  ;; Public source: icu::ICUService::reInitializeFactories() | third_party/externals/icu/source/common/serv.cpp | match: exact
  ;; Initial table slot: 4221
  (func $fn_8623 (type 0) (param i32)
    local.get 0
    i32.load offset=76
    local.tee 0
    if  ;; label = @1
      local.get 0
      call $fn_780
    end)
  ;; Function 8624
  ;; Public source: icu::ICUService::reset() | third_party/externals/icu/source/common/serv.cpp | match: likely
  ;; Initial table slot: 4217
  (func $fn_8624 (type 0) (param i32)
    i32.const 1858264
    call $fn_409
    local.get 0
    local.get 0
    i32.load
    i32.load offset=64
    call_indirect (type 0)
    local.get 0
    local.get 0
    i32.load
    i32.load offset=72
    call_indirect (type 0)
    i32.const 1858288
    i32.atomic.load
    drop
    local.get 0
    local.get 0
    i32.load
    i32.load offset=16
    call_indirect (type 0))
  ;; Function 8625
  ;; Public source: icu::ICUService::unregister(void const*, UErrorCode&) | third_party/externals/icu/source/common/serv.cpp | match: likely
  ;; Initial table slot: 4216
  (func $fn_8625 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=76
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1858264
      call $fn_409
      local.get 0
      i32.load offset=76
      local.get 1
      call $fn_5031
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.store
        local.get 1
        local.get 1
        i32.load
        i32.load offset=4
        call_indirect (type 0)
        i32.const 1858288
        i32.atomic.load
        drop
        i32.const 0
        return
      end
      local.get 0
      local.get 0
      i32.load
      i32.load offset=72
      call_indirect (type 0)
      i32.const 1858288
      i32.atomic.load
      drop
      local.get 0
      local.get 0
      i32.load
      i32.load offset=16
      call_indirect (type 0)
      i32.const 1
      local.set 3
    end
    local.get 3)
  ;; Function 8626
  ;; Public source: icu::ICUService::registerFactory(icu::ICUServiceFactory*, UErrorCode&) | third_party/externals/icu/source/common/serv.cpp | match: close
  ;; Initial table slot: 4215
  (func $fn_8626 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.load
            i32.const 0
            i32.gt_s
            br_if 0 (;@4;)
            i32.const 1858264
            call $fn_409
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load offset=76
                local.tee 3
                i32.eqz
                if  ;; label = @7
                  i32.const 24
                  call $fn_228
                  local.tee 4
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    i32.load
                    i32.const 0
                    i32.gt_s
                    br_if 3 (;@5;)
                    local.get 2
                    i32.const 7
                    i32.store
                    br 3 (;@5;)
                  end
                  local.get 4
                  i32.const 3850
                  i32.const 0
                  local.get 2
                  call $fn_1481
                  local.set 3
                  local.get 2
                  i32.load
                  i32.const 0
                  i32.gt_s
                  br_if 1 (;@6;)
                  local.get 0
                  local.get 3
                  i32.store offset=76
                end
                i32.const 0
                local.set 4
                local.get 3
                local.get 1
                i32.const 0
                local.get 2
                call $fn_3242
                local.get 2
                i32.load
                i32.const 0
                i32.le_s
                if  ;; label = @7
                  local.get 0
                  local.get 0
                  i32.load
                  i32.load offset=72
                  call_indirect (type 0)
                end
                i32.const 1858288
                i32.atomic.load
                drop
                local.get 2
                i32.load
                i32.const 0
                i32.gt_s
                br_if 5 (;@1;)
                local.get 1
                local.set 4
                i32.const 16
                br 4 (;@2;)
              end
              local.get 3
              local.get 3
              i32.load
              i32.load offset=4
              call_indirect (type 0)
            end
            i32.const 1858288
            i32.atomic.load
            drop
            i32.const 0
            local.set 4
            br 1 (;@3;)
          end
          local.get 1
          i32.eqz
          br_if 2 (;@1;)
        end
        local.get 1
        local.set 0
        i32.const 4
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
    local.get 4)
  ;; Function 8627
  ;; Public source: icu::ICUService::createSimpleFactory(icu::UObject*, icu::UnicodeString const&, signed char, UErrorCode&) | third_party/externals/icu/source/common/serv.cpp | match: exact
  ;; Initial table slot: 4220
  (func $fn_8627 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    block  ;; label = @1
      local.get 4
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load8_u offset=4
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 76
        call $fn_228
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        i32.store offset=4
        local.get 0
        i32.const 1821996
        i32.store
        local.get 0
        i32.const 8
        i32.add
        local.get 2
        call $fn_622
        drop
        local.get 0
        local.get 3
        i32.store8 offset=72
        local.get 0
        return
      end
      local.get 4
      i32.const 1
      i32.store
    end
    i32.const 0)
  ;; Function 8628
  ;; Public source: icu::ICUService::registerInstance(icu::UObject*, icu::UnicodeString const&, signed char, UErrorCode&) | third_party/externals/icu/source/common/serv.cpp | match: exact
  ;; Initial table slot: 4214
  (func $fn_8628 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 2
        local.get 4
        local.get 0
        i32.load
        i32.load offset=52
        call_indirect (type 5)
        local.tee 2
        if  ;; label = @3
          local.get 5
          i32.const 2
          i32.store16 offset=4
          local.get 5
          i32.const 943520
          i32.store
          local.get 2
          local.get 5
          local.get 2
          i32.load
          i32.load offset=16
          call_indirect (type 3)
          drop
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
          call_indirect (type 0)
          local.get 0
          local.get 1
          local.get 5
          local.get 3
          local.get 4
          local.get 0
          i32.load
          i32.load offset=60
          call_indirect (type 10)
          local.tee 2
          br_if 1 (;@2;)
          local.get 5
          call $fn_268
          drop
        end
        i32.const 0
        local.set 0
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=4
        call_indirect (type 0)
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      local.get 4
      local.get 0
      i32.load
      i32.load offset=36
      call_indirect (type 5)
      local.set 0
      local.get 5
      call $fn_268
      drop
    end
    local.get 5
    i32.const -64
    i32.sub
    global.set 0
    local.get 0)
  ;; Function 8629
  ;; Public source: icu::cacheDeleter(void*) | third_party/externals/icu/source/common/serv.cpp | match: exact
  ;; Initial table slot: 4192
  (func $fn_8629 (type 0) (param i32)
    (local i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 1
    i32.sub
    local.tee 1
    i32.store
    local.get 1
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load offset=68
      local.tee 1
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 0
      i32.const 4
      i32.add
      call $fn_268
      drop
      local.get 0
      call $fn_222
    end)
  ;; Function 8630
  ;; Initial table slot: 4213
  (func $fn_8630 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 8
    global.set 0
    block  ;; label = @1
      local.get 3
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=48
      call_indirect (type 1)
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        local.get 0
        i32.load
        i32.load offset=68
        call_indirect (type 8)
        local.set 7
        br 1 (;@1;)
      end
      i32.const 1858264
      call $fn_409
      block  ;; label = @2
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.load offset=80
                    i32.eqz
                    if  ;; label = @9
                      i32.const 56
                      call $fn_228
                      local.tee 4
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 4
                      i32.const 0
                      i32.store
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 3
                            i32.load
                            i32.const 0
                            i32.le_s
                            if  ;; label = @13
                              local.get 4
                              i32.const 4
                              i32.add
                              local.tee 6
                              i32.const 4091
                              i32.const 3849
                              i32.const 0
                              local.get 3
                              call $fn_1483
                              local.get 3
                              i32.load
                              i32.const 0
                              i32.le_s
                              br_if 1 (;@12;)
                            end
                            local.get 0
                            local.get 4
                            i32.store offset=80
                            br 1 (;@11;)
                          end
                          local.get 4
                          local.get 6
                          i32.store
                          local.get 6
                          i32.load offset=16
                          drop
                          local.get 6
                          i32.const 3850
                          i32.store offset=16
                          local.get 3
                          i32.load
                          local.get 0
                          local.get 4
                          i32.store offset=80
                          i32.const 0
                          i32.le_s
                          br_if 1 (;@10;)
                        end
                        local.get 4
                        i32.load
                        local.tee 6
                        if  ;; label = @11
                          local.get 6
                          call $fn_367
                        end
                        local.get 4
                        call $fn_222
                        br 8 (;@2;)
                      end
                      local.get 4
                      i32.load
                      local.tee 4
                      i32.load offset=20
                      drop
                      local.get 4
                      i32.const 4192
                      i32.store offset=20
                    end
                    local.get 8
                    i32.const 2
                    i32.store16 offset=4
                    local.get 8
                    i32.const 943520
                    i32.store
                    local.get 0
                    i32.load offset=76
                    i32.load offset=4
                    local.set 6
                    block  ;; label = @9
                      loop  ;; label = @10
                        local.get 8
                        i32.const 2
                        local.get 8
                        i32.load16_u offset=4
                        local.tee 4
                        i32.const 30
                        i32.and
                        local.get 4
                        i32.const 1
                        i32.and
                        select
                        i32.store16 offset=4
                        local.get 1
                        local.get 8
                        local.get 1
                        i32.load
                        i32.load offset=24
                        call_indirect (type 3)
                        drop
                        local.get 0
                        i32.load offset=80
                        i32.load
                        local.get 8
                        call $fn_483
                        local.tee 5
                        br_if 1 (;@9;)
                        block  ;; label = @11
                          local.get 6
                          i32.const 0
                          local.tee 5
                          i32.gt_s
                          if  ;; label = @12
                            loop  ;; label = @13
                              local.get 0
                              i32.load offset=76
                              local.set 10
                              i32.const 0
                              local.set 4
                              block  ;; label = @14
                                local.get 5
                                i32.const 0
                                i32.lt_s
                                br_if 0 (;@14;)
                                local.get 5
                                local.get 10
                                i32.load offset=4
                                i32.ge_s
                                br_if 0 (;@14;)
                                local.get 10
                                i32.load offset=12
                                local.get 5
                                i32.const 2
                                i32.shl
                                i32.add
                                i32.load
                                local.set 4
                              end
                              local.get 4
                              local.get 1
                              local.get 0
                              local.get 3
                              local.get 4
                              i32.load
                              i32.load offset=12
                              call_indirect (type 8)
                              local.set 4
                              block  ;; label = @14
                                local.get 3
                                i32.load
                                i32.const 0
                                i32.le_s
                                if  ;; label = @15
                                  local.get 4
                                  i32.eqz
                                  br_if 1 (;@14;)
                                  i32.const 72
                                  call $fn_228
                                  local.tee 5
                                  br_if 4 (;@11;)
                                  local.get 3
                                  i32.const 7
                                  i32.store
                                  br 8 (;@7;)
                                end
                                local.get 4
                                br_if 7 (;@7;)
                                br 8 (;@6;)
                              end
                              local.get 5
                              i32.const 1
                              i32.add
                              local.tee 5
                              local.get 6
                              i32.ne
                              br_if 0 (;@13;)
                            end
                          end
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 7
                                br_if 0 (;@14;)
                                i32.const 24
                                call $fn_228
                                local.tee 4
                                i32.eqz
                                br_if 1 (;@13;)
                                local.get 4
                                i32.const 3850
                                i32.const 0
                                i32.const 5
                                local.get 3
                                call $fn_1713
                                local.set 7
                                local.get 3
                                i32.load
                                i32.const 0
                                i32.le_s
                                br_if 0 (;@14;)
                                local.get 7
                                local.get 7
                                i32.load
                                i32.load offset=4
                                call_indirect (type 0)
                                i32.const 0
                                local.set 5
                                i32.const 0
                                local.tee 7
                                local.get 3
                                i32.load
                                i32.const 0
                                i32.gt_s
                                br_if 11 (;@3;)
                                drop
                              end
                              i32.const 64
                              call $fn_228
                              local.tee 4
                              br_if 1 (;@12;)
                              local.get 3
                              i32.load
                              i32.const 0
                              i32.gt_s
                              br_if 7 (;@6;)
                              local.get 3
                              i32.const 7
                              i32.store
                              br 7 (;@6;)
                            end
                            i32.const 0
                            local.set 5
                            i32.const 0
                            local.get 3
                            i32.load
                            i32.const 0
                            i32.gt_s
                            br_if 9 (;@3;)
                            drop
                            local.get 3
                            i32.const 7
                            i32.store
                            br 8 (;@4;)
                          end
                          local.get 4
                          local.get 8
                          call $fn_622
                          local.set 4
                          block  ;; label = @12
                            local.get 3
                            i32.load
                            i32.const 0
                            i32.le_s
                            if  ;; label = @13
                              local.get 4
                              i32.load8_u offset=4
                              i32.const 1
                              i32.and
                              i32.eqz
                              br_if 1 (;@12;)
                              local.get 3
                              i32.const 7
                              i32.store
                            end
                            local.get 4
                            local.get 4
                            i32.load
                            i32.load offset=4
                            call_indirect (type 0)
                            br 6 (;@6;)
                          end
                          local.get 7
                          local.get 4
                          local.get 3
                          call $fn_902
                          local.get 3
                          i32.load
                          i32.const 0
                          i32.le_s
                          local.tee 5
                          i32.eqz
                          br_if 6 (;@5;)
                          i32.const 1
                          local.set 10
                          local.get 1
                          local.get 1
                          i32.load
                          i32.load offset=28
                          call_indirect (type 1)
                          br_if 1 (;@10;)
                          br 6 (;@5;)
                        end
                      end
                      i32.const 1
                      local.set 10
                      local.get 5
                      i32.const 1
                      i32.store
                      local.get 5
                      i32.const 4
                      i32.add
                      local.get 8
                      call $fn_622
                      drop
                      local.get 5
                      local.get 4
                      i32.store offset=68
                    end
                    block  ;; label = @9
                      local.get 10
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=80
                      local.get 5
                      i32.const 4
                      i32.add
                      local.get 5
                      local.get 3
                      call $fn_4904
                      local.get 3
                      i32.load
                      i32.const 0
                      i32.gt_s
                      br_if 3 (;@6;)
                      local.get 7
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 7
                      i32.load offset=4
                      local.tee 4
                      i32.const 0
                      i32.le_s
                      br_if 0 (;@9;)
                      loop  ;; label = @10
                        i32.const 0
                        local.set 9
                        block  ;; label = @11
                          local.get 4
                          i32.const 1
                          i32.sub
                          local.tee 6
                          i32.const 0
                          i32.lt_s
                          br_if 0 (;@11;)
                          local.get 6
                          local.get 7
                          i32.load offset=4
                          i32.ge_s
                          br_if 0 (;@11;)
                          local.get 7
                          i32.load offset=12
                          local.get 6
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          local.set 9
                        end
                        local.get 0
                        i32.load offset=80
                        i32.load
                        i32.const 64
                        call $fn_228
                        local.tee 10
                        if  ;; label = @11
                          local.get 10
                          local.get 9
                          call $fn_622
                          drop
                        end
                        local.get 10
                        local.get 5
                        local.get 3
                        call $fn_621
                        i32.const 0
                        local.set 9
                        local.get 3
                        i32.load
                        i32.const 0
                        i32.gt_s
                        if  ;; label = @11
                          i32.const 0
                          local.set 5
                          br 6 (;@5;)
                        end
                        local.get 5
                        local.get 5
                        i32.load
                        i32.const 1
                        i32.add
                        i32.store
                        local.get 7
                        local.get 6
                        call $fn_2445
                        local.get 4
                        i32.const 1
                        i32.gt_u
                        local.get 6
                        local.set 4
                        br_if 0 (;@10;)
                      end
                    end
                    block  ;; label = @9
                      local.get 2
                      i32.eqz
                      br_if 0 (;@9;)
                      block  ;; label = @10
                        local.get 5
                        i32.const 4
                        i32.add
                        local.tee 4
                        i32.const 47
                        i32.const 0
                        local.get 5
                        i32.load offset=12
                        local.get 5
                        i32.load16_s offset=8
                        local.tee 6
                        i32.const 5
                        i32.shr_s
                        local.get 6
                        i32.const 0
                        i32.lt_s
                        select
                        call $fn_1107
                        i32.eqz
                        if  ;; label = @11
                          local.get 2
                          i32.const 2
                          local.get 2
                          i32.load16_u offset=4
                          local.tee 6
                          i32.const 30
                          i32.and
                          local.get 6
                          i32.const 1
                          i32.and
                          select
                          i32.store16 offset=4
                          local.get 2
                          local.get 4
                          i32.const 1
                          local.get 5
                          i32.load offset=12
                          local.get 5
                          i32.load16_s offset=8
                          local.tee 6
                          i32.const 5
                          i32.shr_s
                          local.get 6
                          i32.const 0
                          i32.lt_s
                          select
                          i32.const 1
                          i32.sub
                          call $fn_957
                          drop
                          br 1 (;@10;)
                        end
                        local.get 2
                        local.get 4
                        call $fn_904
                      end
                      local.get 2
                      i32.load8_u offset=4
                      i32.const 1
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 3
                      i32.const 7
                      i32.store
                      local.get 5
                      i32.load offset=68
                      local.tee 6
                      if  ;; label = @10
                        local.get 6
                        local.get 6
                        i32.load
                        i32.load offset=4
                        call_indirect (type 0)
                      end
                      local.get 4
                      call $fn_268
                      drop
                      local.get 5
                      call $fn_222
                      i32.const 0
                      local.set 9
                      br 3 (;@6;)
                    end
                    local.get 0
                    local.get 5
                    i32.load offset=68
                    local.get 0
                    i32.load
                    i32.load offset=56
                    call_indirect (type 3)
                    local.set 9
                    br 2 (;@6;)
                  end
                  local.get 0
                  i32.const 0
                  i32.store offset=80
                  local.get 3
                  i32.const 7
                  i32.store
                  br 5 (;@2;)
                end
                local.get 4
                local.get 4
                i32.load
                i32.load offset=4
                call_indirect (type 0)
              end
              i32.const 0
              local.set 5
              local.get 9
              local.get 7
              i32.eqz
              br_if 2 (;@3;)
              drop
            end
            local.get 7
            local.get 7
            i32.load
            i32.load offset=4
            call_indirect (type 0)
            local.get 9
            br 1 (;@3;)
          end
          i32.const 0
        end
        local.set 7
        local.get 8
        call $fn_268
        drop
      end
      i32.const 1858288
      i32.atomic.load
      drop
      local.get 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 0
      i32.load
      i32.load offset=68
      call_indirect (type 8)
      local.set 7
    end
    local.get 8
    i32.const -64
    i32.sub
    global.set 0
    local.get 7)
  ;; Function 8631
  ;; Public source: icu::SimpleFactory::getDynamicClassID() const | third_party/externals/icu/source/common/serv.cpp | match: exact
  ;; Initial table slot: 4205
  (func $fn_8631 (type 1) (param i32) (result i32)
    i32.const 1858261)
  ;; Function 8632
  ;; Public source: icu::SimpleFactory::getDisplayName(icu::UnicodeString const&, icu::Locale const&, icu::UnicodeString&) const | third_party/externals/icu/source/common/serv.cpp | match: close
  ;; Initial table slot: 4208
  (func $fn_8632 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=72
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 8
      i32.add
      local.set 2
      block  ;; label = @2
        local.get 0
        i32.load16_u offset=12
        local.tee 4
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 1
          i32.load8_u offset=4
          i32.const 1
          i32.and
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 1
        i32.load16_u offset=4
        local.tee 5
        i32.const 1
        i32.and
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=16
        local.get 4
        i32.extend16_s
        local.tee 0
        i32.const 5
        i32.shr_s
        local.get 0
        i32.const 0
        i32.lt_s
        select
        local.tee 4
        local.get 1
        i32.load offset=8
        local.get 5
        i32.extend16_s
        local.tee 0
        i32.const 5
        i32.shr_s
        local.get 0
        i32.const 0
        i32.lt_s
        select
        i32.ne
        br_if 1 (;@1;)
        local.get 2
        local.get 1
        i32.const 6
        i32.add
        local.get 1
        i32.load offset=16
        local.get 0
        i32.const 2
        i32.and
        select
        local.get 4
        call $fn_1486
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 3
      local.get 2
      call $fn_904
      local.get 3
      return
    end
    local.get 3
    call $fn_856
    local.get 3)
  ;; Function 8633
  ;; Public source: icu::SimpleFactory::updateVisibleIDs(icu::Hashtable&, UErrorCode&) const | third_party/externals/icu/source/common/serv.cpp | match: likely
  ;; Initial table slot: 4207
  (func $fn_8633 (type 4) (param i32 i32 i32)
    (local i32)
    local.get 0
    i32.load8_u offset=72
    if  ;; label = @1
      local.get 1
      i32.load
      i32.const 64
      call $fn_228
      local.tee 1
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.const 8
        i32.add
        call $fn_622
        drop
      end
      local.get 1
      local.get 0
      local.get 2
      call $fn_621
      return
    end
    local.get 1
    i32.load
    local.get 0
    i32.const 8
    i32.add
    call $fn_3245)
  ;; Function 8634
  ;; Public source: icu::SimpleFactory::create(icu::ICUServiceKey const&, icu::ICUService const*, UErrorCode&) const | third_party/externals/icu/source/common/serv.cpp | match: exact
  ;; Initial table slot: 4206
  (func $fn_8634 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    local.get 3
    i32.load
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 4
      i32.const 2
      i32.store16 offset=4
      local.get 4
      i32.const 943520
      i32.store
      local.get 1
      local.get 4
      local.get 1
      i32.load
      i32.load offset=20
      call_indirect (type 3)
      local.set 5
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load16_u offset=12
          local.tee 1
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 5
            i32.load8_u offset=4
            i32.const 1
            i32.and
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 5
          i32.load16_u offset=4
          local.tee 3
          i32.const 1
          i32.and
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=16
          local.get 1
          i32.extend16_s
          local.tee 1
          i32.const 5
          i32.shr_s
          local.get 1
          i32.const 0
          i32.lt_s
          select
          local.tee 1
          local.get 5
          i32.load offset=8
          local.get 3
          i32.extend16_s
          local.tee 3
          i32.const 5
          i32.shr_s
          local.get 3
          i32.const 0
          i32.lt_s
          select
          i32.ne
          br_if 1 (;@2;)
          local.get 0
          i32.const 8
          i32.add
          local.get 5
          i32.const 6
          i32.add
          local.get 5
          i32.load offset=16
          local.get 3
          i32.const 2
          i32.and
          select
          local.get 1
          call $fn_1486
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 2
        local.get 0
        i32.load offset=4
        local.get 2
        i32.load
        i32.load offset=56
        call_indirect (type 3)
        local.set 6
      end
      local.get 4
      call $fn_268
      drop
    end
    local.get 4
    i32.const -64
    i32.sub
    global.set 0
    local.get 6)
  ;; Function 8635
  ;; Public source: icu::SimpleFactory::~SimpleFactory() | match: exact
  ;; Initial table slot: 4204
  (func $fn_8635 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1821996
    i32.store
    local.get 0
    i32.load offset=4
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 8
    i32.add
    call $fn_268
    drop
    local.get 0
    call $fn_222)
  ;; Function 8636
  ;; Public source: icu::SimpleFactory::~SimpleFactory() | third_party/externals/icu/source/common/serv.cpp | match: exact
  ;; Initial table slot: 4203
  (func $fn_8636 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1821996
    i32.store
    local.get 0
    i32.load offset=4
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 8
    i32.add
    call $fn_268
    drop
    local.get 0)
  ;; Function 8637
  ;; Public source: icu::ICUServiceKey::getDynamicClassID() const | third_party/externals/icu/source/common/serv.cpp | match: exact
  ;; Initial table slot: 4195
  (func $fn_8637 (type 1) (param i32) (result i32)
    i32.const 1858260)
  ;; Function 8638
  ;; Public source: icu::ICUServiceKey::isFallbackOf(icu::UnicodeString const&) const | third_party/externals/icu/source/common/serv.cpp | match: exact
  ;; Initial table slot: 4201
  (func $fn_8638 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 1
    i32.load16_u offset=4
    local.tee 2
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load8_u offset=8
      i32.const 1
      i32.and
      return
    end
    block  ;; label = @1
      local.get 0
      i32.load16_u offset=8
      local.tee 3
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      local.get 2
      i32.extend16_s
      local.tee 2
      i32.const 5
      i32.shr_s
      local.get 2
      i32.const 0
      i32.lt_s
      select
      local.tee 2
      local.get 0
      i32.load offset=12
      local.get 3
      i32.extend16_s
      local.tee 3
      i32.const 5
      i32.shr_s
      local.get 3
      i32.const 0
      i32.lt_s
      select
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.const 10
      i32.add
      local.get 0
      i32.load offset=20
      local.get 3
      i32.const 2
      i32.and
      select
      local.get 2
      call $fn_1486
      i32.const 0
      i32.ne
      local.set 4
    end
    local.get 4)
  ;; Function 8639
  ;; Public source: icu::ICUServiceKey::currentDescriptor(icu::UnicodeString&) const | third_party/externals/icu/source/common/serv.cpp | match: exact
  ;; Initial table slot: 4199
  (func $fn_8639 (type 3) (param i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=36
    call_indirect (type 3)
    drop
    local.get 2
    i32.const 47
    i32.store16 offset=14
    local.get 1
    local.get 2
    i32.const 14
    i32.add
    i32.const 0
    i32.const 1
    call $fn_372
    drop
    local.get 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=20
    call_indirect (type 3)
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 8640
  ;; Public source: icu::ICUServiceKey::currentID(icu::UnicodeString&) const | third_party/externals/icu/source/common/serv.cpp | match: exact
  ;; Initial table slot: 4198
  (func $fn_8640 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=16
    call_indirect (type 3))
  ;; Function 8641
  ;; Public source: icu::ICUServiceKey::canonicalID(icu::UnicodeString&) const | third_party/externals/icu/source/common/serv.cpp | match: exact
  ;; Initial table slot: 4197
  (func $fn_8641 (type 3) (param i32 i32) (result i32)
    local.get 1
    local.get 0
    i32.const 4
    i32.add
    i32.const 0
    local.get 0
    i32.load offset=12
    local.get 0
    i32.load16_s offset=8
    local.tee 0
    i32.const 5
    i32.shr_s
    local.get 0
    i32.const 0
    i32.lt_s
    select
    call $fn_957)
  ;; Function 8642
  ;; Public source: icu::ICUServiceKey::~ICUServiceKey() | match: exact
  ;; Initial table slot: 4194
  (func $fn_8642 (type 0) (param i32)
    local.get 0
    i32.const 1821948
    i32.store
    local.get 0
    i32.const 4
    i32.add
    call $fn_268
    drop
    local.get 0
    call $fn_222)
  ;; Function 8643
  ;; Public source: icu::ICUNotifier::notifyChanged() | third_party/externals/icu/source/common/servnotf.cpp | match: close
  ;; Initial table slot: 4191
  (func $fn_8643 (type 0) (param i32)
    (local i32 i32 i32 i32)
    i32.const 1858228
    call $fn_409
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      local.tee 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 0
      local.set 1
      loop  ;; label = @2
        local.get 0
        i32.load offset=4
        local.set 2
        i32.const 0
        local.set 3
        block  ;; label = @3
          local.get 1
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          local.get 1
          local.get 2
          i32.load offset=4
          i32.ge_s
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=12
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 3
        end
        local.get 0
        local.get 3
        local.get 0
        i32.load
        i32.load offset=24
        call_indirect (type 2)
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end
    i32.const 1858252
    i32.atomic.load
    drop)
  ;; Function 8644
  ;; Public source: icu::ICUNotifier::removeListener(icu::EventListener const*, UErrorCode&) | third_party/externals/icu/source/common/servnotf.cpp | match: close
  ;; Initial table slot: 4190
  (func $fn_8644 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    local.get 2
    i32.load
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.store
        return
      end
      i32.const 1858228
      call $fn_409
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=4
        local.tee 5
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          i32.load offset=4
          local.set 3
          i32.const 0
          local.set 4
          block  ;; label = @4
            local.get 2
            i32.const 0
            i32.lt_s
            br_if 0 (;@4;)
            local.get 2
            local.get 3
            i32.load offset=4
            i32.ge_s
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=12
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 4
          end
          local.get 1
          local.get 4
          i32.eq
          if  ;; label = @4
            local.get 0
            i32.load offset=4
            local.get 2
            call $fn_2445
            local.get 0
            i32.load offset=4
            local.tee 1
            i32.load offset=4
            br_if 2 (;@2;)
            local.get 1
            local.get 1
            i32.load
            i32.load offset=4
            call_indirect (type 0)
            local.get 0
            i32.const 0
            i32.store offset=4
            br 2 (;@2;)
          end
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.const 1858252
      i32.atomic.load
      drop
    end)
  ;; Function 8645
  ;; Public source: icu::ICUNotifier::addListener(icu::EventListener const*, UErrorCode&) | third_party/externals/icu/source/common/servnotf.cpp | match: likely
  ;; Initial table slot: 4189
  (func $fn_8645 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.store
        return
      end
      local.get 0
      local.get 1
      local.get 0
      i32.load
      i32.load offset=20
      call_indirect (type 3)
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1858228
      call $fn_409
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=4
          local.tee 4
          i32.eqz
          if  ;; label = @4
            i32.const 24
            call $fn_228
            local.tee 3
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.load
              i32.const 0
              i32.gt_s
              br_if 3 (;@2;)
              local.get 2
              i32.const 7
              i32.store
              br 3 (;@2;)
            end
            local.get 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=4 align=4
            local.get 3
            i32.const 0
            i32.store offset=20
            local.get 3
            i32.const 944520
            i32.store
            local.get 2
            i32.load
            i32.const 0
            i32.le_s
            if  ;; label = @5
              block  ;; label = @6
                local.get 3
                i32.const 20
                call $fn_228
                local.tee 4
                i32.store offset=12
                local.get 4
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  i32.const 7
                  i32.store
                  br 1 (;@6;)
                end
                local.get 3
                i32.const 5
                i32.store offset=8
              end
            end
            local.get 2
            i32.load
            i32.const 0
            i32.gt_s
            br_if 1 (;@3;)
            local.get 0
            local.get 3
            i32.store offset=4
            local.get 3
            local.get 1
            local.get 2
            call $fn_1332
            br 2 (;@2;)
          end
          local.get 4
          i32.load offset=4
          local.tee 6
          i32.const 0
          i32.gt_s
          if (result i32)  ;; label = @4
            loop  ;; label = @5
              local.get 0
              i32.load offset=4
              local.set 4
              i32.const 0
              local.set 5
              block  ;; label = @6
                local.get 3
                i32.const 0
                i32.lt_s
                br_if 0 (;@6;)
                local.get 3
                local.get 4
                i32.load offset=4
                i32.ge_s
                br_if 0 (;@6;)
                local.get 4
                i32.load offset=12
                local.get 3
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.set 5
              end
              local.get 1
              local.get 5
              i32.eq
              br_if 3 (;@2;)
              local.get 3
              i32.const 1
              i32.add
              local.tee 3
              local.get 6
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 0
            i32.load offset=4
          else
            local.get 4
          end
          local.get 1
          local.get 2
          call $fn_1332
          br 1 (;@2;)
        end
        local.get 3
        local.get 3
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      i32.const 1858252
      i32.atomic.load
      drop
    end)
  ;; Function 8646
  ;; Public source: icu::RuleBasedBreakIterator::getRules() const | third_party/externals/icu/source/common/rbbi.cpp | match: likely
  ;; Initial table slot: 4185
  (func $fn_8646 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=224
    local.tee 0
    if  ;; label = @1
      local.get 0
      i32.const 36
      i32.add
      return
    end
    block  ;; label = @1
      i32.const 1858220
      i32.atomic.load
      i32.const 2
      i32.eq
      br_if 0 (;@1;)
      i32.const 1858220
      call $fn_467
      i32.eqz
      br_if 0 (;@1;)
      i32.const 64
      call $fn_228
      local.tee 0
      if  ;; label = @2
        local.get 0
        i32.const 2
        i32.store16 offset=4
        local.get 0
        i32.const 943520
        i32.store
      end
      i32.const 1858204
      local.get 0
      i32.store
      i32.const 3
      i32.const 4160
      call $fn_490
      i32.const 1856424
      i32.load
      drop
      i32.const 1858220
      i32.const 2
      i32.atomic.store
      i32.const 1856432
      i32.load
      drop
    end
    i32.const 1858204
    i32.load)
  ;; Function 8647
  ;; Initial table slot: 4160
  (func $fn_8647 (type 19) (result i32)
    (local i32)
    i32.const 1858200
    i32.load
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    i32.const 1858200
    i32.const 0
    i32.store
    i32.const 1858204
    i32.load
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    i32.const 1858204
    i32.const 0
    i32.store
    i32.const 1858212
    i32.const 0
    i32.atomic.store
    i32.const 1858220
    i32.const 0
    i32.atomic.store
    i32.const 1)
  ;; Function 8648
  ;; Public source: icu::RuleBasedBreakIterator::createBufferClone(void*, int&, UErrorCode&) | third_party/externals/icu/source/common/rbbi.cpp | match: exact
  ;; Initial table slot: 4182
  (func $fn_8648 (type 8) (param i32 i32 i32 i32) (result i32)
    i32.const 0
    local.set 1
    local.get 3
    i32.load
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 2
      i32.load
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.store
        i32.const 0
        return
      end
      local.get 3
      i32.const -126
      i32.const 7
      local.get 0
      local.get 0
      i32.load
      i32.load offset=16
      call_indirect (type 1)
      local.tee 1
      select
      i32.store
    end
    local.get 1)
  ;; Function 8649
  ;; Public source: icu::RuleBasedBreakIterator::getBinaryRules(unsigned int&) | third_party/externals/icu/source/common/rbbi.cpp | match: exact
  ;; Initial table slot: 4186
  (func $fn_8649 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 1
    i32.const 0
    i32.store
    local.get 0
    i32.load offset=224
    local.tee 0
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load
      local.tee 2
      i32.load offset=8
      i32.store
    end
    local.get 2)
  ;; Function 8650
  ;; Public source: icu::RuleBasedBreakIterator::getRuleStatusVec(int*, int, UErrorCode&) | third_party/externals/icu/source/common/rbbi.cpp | match: exact
  ;; Initial table slot: 4181
  (func $fn_8650 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=224
      i32.load offset=16
      local.tee 5
      local.get 0
      i32.load offset=236
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 6
      local.set 4
      local.get 2
      local.get 6
      i32.lt_s
      if  ;; label = @2
        local.get 3
        i32.const 15
        i32.store
        local.get 2
        local.set 4
      end
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 4
      i32.const 3
      i32.and
      local.set 8
      i32.const 0
      local.set 3
      local.get 4
      i32.const 4
      i32.ge_u
      if  ;; label = @2
        local.get 4
        i32.const 2147483644
        i32.and
        local.set 10
        i32.const 0
        local.set 4
        loop  ;; label = @3
          local.get 1
          local.get 3
          i32.const 2
          i32.shl
          local.tee 2
          i32.add
          local.get 5
          local.get 0
          i32.load offset=236
          i32.const 2
          i32.shl
          i32.add
          local.get 2
          i32.add
          i32.load offset=4
          i32.store
          local.get 1
          local.get 2
          i32.const 4
          i32.or
          local.tee 7
          i32.add
          local.get 5
          local.get 0
          i32.load offset=236
          i32.const 2
          i32.shl
          i32.add
          local.get 7
          i32.add
          i32.load offset=4
          i32.store
          local.get 1
          local.get 2
          i32.const 8
          i32.or
          local.tee 7
          i32.add
          local.get 5
          local.get 0
          i32.load offset=236
          i32.const 2
          i32.shl
          i32.add
          local.get 7
          i32.add
          i32.load offset=4
          i32.store
          local.get 1
          local.get 2
          i32.const 12
          i32.or
          local.tee 2
          i32.add
          local.get 5
          local.get 0
          i32.load offset=236
          i32.const 2
          i32.shl
          i32.add
          local.get 2
          i32.add
          i32.load offset=4
          i32.store
          local.get 3
          i32.const 4
          i32.add
          local.set 3
          local.get 4
          i32.const 4
          i32.add
          local.tee 4
          local.get 10
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 8
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 1
        local.get 3
        i32.const 2
        i32.shl
        local.tee 2
        i32.add
        local.get 5
        local.get 0
        i32.load offset=236
        i32.const 2
        i32.shl
        i32.add
        local.get 2
        i32.add
        i32.load offset=4
        i32.store
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        local.get 9
        i32.const 1
        i32.add
        local.tee 9
        local.get 8
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 6)
  ;; Function 8651
  ;; Public source: icu::RuleBasedBreakIterator::getRuleStatus() const | third_party/externals/icu/source/common/rbbi.cpp | match: exact
  ;; Initial table slot: 4180
  (func $fn_8651 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=224
    i32.load offset=16
    local.get 0
    i32.load offset=236
    i32.const 2
    i32.shl
    i32.add
    local.tee 0
    local.get 0
    i32.load
    i32.const 2
    i32.shl
    i32.add
    i32.load)
  ;; Function 8652
  ;; Public source: (anonymous namespace)::HQDownSampler::buildLevel(SkPixmap const&, SkPixmap const&) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 178
  (func $fn_8652 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 2
    i32.load offset=20
    local.set 3
    block (result i32)  ;; label = @1
      local.get 2
      i32.load offset=24
      local.tee 5
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.and
        local.set 4
        i32.const 24
        i32.const 12
        local.get 4
        select
        local.get 5
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        i32.const 20
        local.get 4
        i32.eqz
        br_if 1 (;@1;)
        drop
        i32.const 8
        i32.const 32
        local.get 3
        i32.const 1
        i32.eq
        select
        br 1 (;@1;)
      end
      i32.const 16
      local.get 3
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      drop
      i32.const 4
      i32.const 28
      local.get 3
      i32.const 1
      i32.eq
      select
    end
    local.set 3
    local.get 1
    i32.load offset=24
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      local.get 3
      i32.add
      i32.load
      local.set 4
      local.get 2
      i32.load offset=4
      local.tee 5
      i32.const 1
      i32.shl
      local.set 6
      local.get 2
      i32.load
      local.set 2
      local.get 1
      i32.load
      local.set 3
      i32.const 0
      local.set 0
      loop  ;; label = @2
        local.get 3
        local.get 2
        local.get 5
        local.get 1
        i32.load offset=20
        local.get 4
        call_indirect (type 6)
        local.get 2
        local.get 6
        i32.add
        local.set 2
        local.get 3
        local.get 1
        i32.load offset=4
        i32.add
        local.set 3
        local.get 0
        i32.const 1
        i32.add
        local.tee 0
        local.get 1
        i32.load offset=24
        i32.lt_s
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8653
  ;; Public source: icu::RuleBasedBreakIterator::current() const | third_party/externals/icu/source/common/rbbi.cpp | match: exact
  ;; Initial table slot: 4175
  (func $fn_8653 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=232)
  ;; Function 8654
  ;; Public source: icu::RuleBasedBreakIterator::isBoundary(int) | third_party/externals/icu/source/common/rbbi.cpp | match: exact
  ;; Initial table slot: 4178
  (func $fn_8654 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=40
          call_indirect (type 1)
          drop
          br 1 (;@2;)
        end
        local.get 0
        i32.const 112
        i32.add
        local.tee 2
        local.get 1
        i64.extend_i32_u
        local.tee 6
        call $fn_297
        block (result i64)  ;; label = @3
          local.get 2
          i32.load offset=40
          local.tee 3
          local.get 2
          i32.load offset=28
          i32.le_s
          if  ;; label = @4
            local.get 2
            i64.load offset=32
            local.get 3
            i64.extend_i32_s
            i64.add
            br 1 (;@3;)
          end
          local.get 2
          local.get 2
          i32.load offset=52
          i32.load offset=40
          call_indirect (type 16)
        end
        local.set 7
        local.get 4
        i32.const 0
        i32.store offset=12
        block  ;; label = @3
          local.get 0
          i32.load offset=240
          local.get 7
          i32.wrap_i64
          local.tee 5
          call $fn_4977
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=240
            local.get 5
            local.get 4
            i32.const 12
            i32.add
            call $fn_2433
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 0
          i32.load offset=240
          call $fn_4978
          local.set 3
          block  ;; label = @4
            local.get 1
            local.get 5
            i32.le_s
            br_if 0 (;@4;)
            local.get 1
            local.get 3
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            local.get 6
            call $fn_3259
            i32.const -1
            i32.eq
            br_if 2 (;@2;)
          end
          i32.const 1
          local.get 1
          local.get 3
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 0
        local.get 0
        i32.load
        i32.load offset=52
        call_indirect (type 1)
        drop
      end
      i32.const 0
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 8655
  ;; Initial table slot: 4177
  (func $fn_8655 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    block (result i32)  ;; label = @1
      local.get 0
      i32.const 112
      i32.add
      local.tee 3
      local.get 3
      i32.load offset=52
      i32.load offset=20
      call_indirect (type 16)
      local.get 1
      i64.extend_i32_s
      local.tee 12
      i64.lt_s
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=44
        call_indirect (type 1)
        br 1 (;@1;)
      end
      local.get 3
      local.get 12
      call $fn_297
      block (result i64)  ;; label = @2
        local.get 3
        i32.load offset=40
        local.tee 1
        local.get 3
        i32.load offset=28
        i32.le_s
        if  ;; label = @3
          local.get 3
          i64.load offset=32
          local.get 1
          i64.extend_i32_s
          i64.add
          br 1 (;@2;)
        end
        local.get 3
        local.get 3
        i32.load offset=52
        i32.load offset=40
        call_indirect (type 16)
      end
      local.get 8
      i32.const 0
      i32.store offset=12
      local.get 0
      i32.load offset=240
      local.set 2
      i32.wrap_i64
      local.set 6
      block  ;; label = @2
        local.get 8
        i32.const 12
        i32.add
        local.tee 9
        i32.load
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 2
          i32.load offset=16
          local.get 6
          i32.ne
          if  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 6
                    local.get 2
                    i32.const 24
                    i32.add
                    local.tee 10
                    local.get 2
                    i32.load offset=8
                    local.tee 4
                    i32.const 2
                    i32.shl
                    i32.add
                    local.tee 3
                    i32.load
                    local.tee 11
                    i32.lt_s
                    br_if 0 (;@8;)
                    local.get 6
                    local.get 10
                    local.get 2
                    i32.load offset=12
                    local.tee 5
                    i32.const 2
                    i32.shl
                    i32.add
                    local.tee 1
                    i32.load
                    local.tee 7
                    i32.gt_s
                    br_if 0 (;@8;)
                    local.get 6
                    local.get 11
                    i32.eq
                    if  ;; label = @9
                      local.get 2
                      local.get 4
                      i32.store offset=20
                      br 3 (;@6;)
                    end
                    local.get 6
                    local.get 7
                    i32.eq
                    br_if 1 (;@7;)
                    local.get 4
                    local.get 5
                    i32.ne
                    if  ;; label = @9
                      loop  ;; label = @10
                        local.get 4
                        local.get 4
                        local.get 5
                        i32.add
                        i32.const 128
                        i32.const 0
                        local.get 4
                        local.get 5
                        i32.gt_s
                        select
                        i32.add
                        i32.const 2
                        i32.div_s
                        local.tee 1
                        i32.const 1
                        i32.add
                        i32.const 127
                        i32.and
                        local.get 10
                        local.get 1
                        i32.const 127
                        i32.and
                        local.tee 3
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        local.get 6
                        i32.gt_s
                        local.tee 1
                        select
                        local.tee 4
                        local.get 3
                        local.get 5
                        local.get 1
                        select
                        local.tee 5
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 2
                    local.get 4
                    i32.const 1
                    i32.sub
                    i32.const 127
                    i32.and
                    local.tee 1
                    i32.store offset=20
                    local.get 10
                    local.get 1
                    i32.const 2
                    i32.shl
                    i32.add
                    local.set 3
                    br 2 (;@6;)
                  end
                  local.get 2
                  local.get 6
                  local.get 9
                  call $fn_2433
                  i32.eqz
                  br_if 5 (;@2;)
                  local.get 2
                  i32.load offset=16
                  local.set 4
                  br 2 (;@5;)
                end
                local.get 2
                local.get 5
                i32.store offset=20
                local.get 1
                local.set 3
              end
              local.get 2
              local.get 3
              i32.load
              local.tee 4
              i32.store offset=16
            end
            local.get 4
            local.get 6
            i32.ne
            br_if 1 (;@3;)
          end
          local.get 9
          i32.load
          i32.const 0
          i32.gt_s
          br_if 1 (;@2;)
          block  ;; label = @4
            local.get 2
            i32.load offset=20
            local.tee 3
            local.get 2
            i32.load offset=8
            i32.eq
            if  ;; label = @5
              local.get 2
              local.get 9
              call $fn_1990
              local.get 2
              i32.load offset=16
              local.set 5
              local.get 2
              i32.load offset=20
              local.set 7
              br 1 (;@4;)
            end
            local.get 2
            local.get 3
            i32.const 1
            i32.sub
            i32.const 127
            i32.and
            local.tee 7
            i32.store offset=20
            local.get 2
            local.get 2
            local.get 7
            i32.const 2
            i32.shl
            i32.add
            i32.load offset=24
            local.tee 5
            i32.store offset=16
          end
          local.get 2
          i32.load offset=4
          local.tee 1
          local.get 5
          i32.store offset=232
          local.get 1
          local.get 3
          local.get 7
          i32.eq
          i32.store8 offset=288
          local.get 1
          local.get 2
          local.get 7
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u offset=536
          i32.store offset=236
          br 1 (;@2;)
        end
        local.get 2
        i32.load offset=4
        local.tee 3
        local.get 4
        i32.store offset=232
        local.get 2
        local.get 2
        i32.load offset=20
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u offset=536
        local.set 1
        local.get 3
        i32.const 0
        i32.store8 offset=288
        local.get 3
        local.get 1
        i32.store offset=236
      end
      i32.const -1
      local.get 0
      i32.load offset=232
      local.get 0
      i32.load8_u offset=288
      select
    end
    local.get 8
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 8656
  ;; Initial table slot: 4176
  (func $fn_8656 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    block (result i32)  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=40
        call_indirect (type 1)
        br 1 (;@1;)
      end
      local.get 0
      i32.const 112
      i32.add
      local.tee 3
      local.get 1
      i64.extend_i32_u
      call $fn_297
      block (result i64)  ;; label = @2
        local.get 3
        i32.load offset=40
        local.tee 1
        local.get 3
        i32.load offset=28
        i32.le_s
        if  ;; label = @3
          local.get 3
          i64.load offset=32
          local.get 1
          i64.extend_i32_s
          i64.add
          br 1 (;@2;)
        end
        local.get 3
        local.get 3
        i32.load offset=52
        i32.load offset=40
        call_indirect (type 16)
      end
      local.get 8
      i32.const 0
      i32.store offset=12
      local.get 0
      i32.load offset=240
      local.set 2
      i32.wrap_i64
      local.set 4
      block  ;; label = @2
        local.get 8
        i32.const 12
        i32.add
        local.tee 10
        i32.load
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 4
          local.get 2
          i32.load offset=16
          i32.eq
          br_if 0 (;@3;)
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 4
                local.get 2
                i32.const 24
                i32.add
                local.tee 9
                local.get 2
                i32.load offset=8
                local.tee 5
                i32.const 2
                i32.shl
                i32.add
                local.tee 3
                i32.load
                local.tee 11
                i32.lt_s
                br_if 0 (;@6;)
                local.get 4
                local.get 9
                local.get 2
                i32.load offset=12
                local.tee 6
                i32.const 2
                i32.shl
                i32.add
                local.tee 1
                i32.load
                local.tee 7
                i32.gt_s
                br_if 0 (;@6;)
                local.get 4
                local.get 11
                i32.eq
                if  ;; label = @7
                  local.get 2
                  local.get 5
                  i32.store offset=20
                  br 3 (;@4;)
                end
                local.get 4
                local.get 7
                i32.eq
                br_if 1 (;@5;)
                local.get 5
                local.get 6
                i32.ne
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 5
                    local.get 5
                    local.get 6
                    i32.add
                    i32.const 128
                    i32.const 0
                    local.get 5
                    local.get 6
                    i32.gt_s
                    select
                    i32.add
                    i32.const 2
                    i32.div_s
                    local.tee 1
                    i32.const 1
                    i32.add
                    i32.const 127
                    i32.and
                    local.get 9
                    local.get 1
                    i32.const 127
                    i32.and
                    local.tee 3
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.get 4
                    i32.gt_s
                    local.tee 1
                    select
                    local.tee 5
                    local.get 3
                    local.get 6
                    local.get 1
                    select
                    local.tee 6
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 2
                local.get 5
                i32.const 1
                i32.sub
                i32.const 127
                i32.and
                local.tee 1
                i32.store offset=20
                local.get 9
                local.get 1
                i32.const 2
                i32.shl
                i32.add
                local.set 3
                br 2 (;@4;)
              end
              local.get 2
              local.get 4
              local.get 10
              call $fn_2433
              i32.eqz
              br_if 3 (;@2;)
              br 2 (;@3;)
            end
            local.get 2
            local.get 6
            i32.store offset=20
            local.get 1
            local.set 3
          end
          local.get 2
          local.get 3
          i32.load
          i32.store offset=16
        end
        local.get 2
        i32.load offset=4
        local.tee 7
        i32.const 0
        i32.store8 offset=288
        block (result i32)  ;; label = @3
          local.get 2
          i32.load offset=20
          local.tee 1
          local.get 2
          i32.load offset=12
          i32.eq
          if  ;; label = @4
            local.get 2
            call $fn_2432
            local.set 1
            local.get 2
            i32.load offset=4
            local.tee 7
            local.get 1
            i32.const 1
            i32.xor
            i32.store8 offset=288
            local.get 7
            local.get 2
            i32.load offset=16
            i32.store offset=232
            local.get 2
            local.get 2
            i32.load offset=20
            i32.const 1
            i32.shl
            i32.add
            i32.const 536
            i32.add
            br 1 (;@3;)
          end
          local.get 2
          local.get 1
          i32.const 1
          i32.add
          i32.const 127
          i32.and
          local.tee 3
          i32.store offset=20
          local.get 7
          local.get 2
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          i32.load offset=24
          local.tee 1
          i32.store offset=232
          local.get 2
          local.get 1
          i32.store offset=16
          local.get 2
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          i32.const 536
          i32.add
        end
        local.set 1
        local.get 7
        local.get 1
        i32.load16_u
        i32.store offset=236
      end
      i32.const -1
      local.get 0
      i32.load offset=232
      local.get 0
      i32.load8_u offset=288
      select
    end
    local.get 8
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 8657
  ;; Initial table slot: 4173
  (func $fn_8657 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 0
    i32.store offset=12
    local.get 0
    i32.load offset=240
    local.set 1
    local.get 3
    i32.const 12
    i32.add
    local.tee 2
    i32.load
    i32.const 0
    i32.le_s
    if  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=20
        local.tee 4
        local.get 1
        i32.load offset=8
        i32.eq
        if  ;; label = @3
          local.get 1
          local.get 2
          call $fn_1990
          local.get 1
          i32.load offset=16
          local.set 5
          local.get 1
          i32.load offset=20
          local.set 2
          br 1 (;@2;)
        end
        local.get 1
        local.get 4
        i32.const 1
        i32.sub
        i32.const 127
        i32.and
        local.tee 2
        i32.store offset=20
        local.get 1
        local.get 1
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.load offset=24
        local.tee 5
        i32.store offset=16
      end
      local.get 1
      i32.load offset=4
      local.tee 6
      local.get 5
      i32.store offset=232
      local.get 6
      local.get 2
      local.get 4
      i32.eq
      i32.store8 offset=288
      local.get 6
      local.get 1
      local.get 2
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u offset=536
      i32.store offset=236
    end
    local.get 0
    i32.load8_u offset=288
    local.set 1
    local.get 0
    i32.load offset=232
    local.set 0
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    i32.const -1
    local.get 0
    local.get 1
    select)
  ;; Function 8658
  ;; Public source: icu::RuleBasedBreakIterator::next() | third_party/externals/icu/source/common/rbbi.cpp | match: likely
  ;; Initial table slot: 4174
  (func $fn_8658 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=240
      local.tee 1
      i32.load offset=20
      local.tee 2
      local.get 1
      i32.load offset=12
      i32.eq
      if  ;; label = @2
        local.get 1
        call $fn_2432
        local.set 3
        local.get 1
        i32.load offset=4
        local.tee 2
        local.get 3
        i32.const 1
        i32.xor
        i32.store8 offset=288
        local.get 2
        local.get 1
        i32.load offset=16
        i32.store offset=232
        local.get 2
        local.get 1
        local.get 1
        i32.load offset=20
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u offset=536
        i32.store offset=236
        br 1 (;@1;)
      end
      local.get 1
      local.get 2
      i32.const 1
      i32.add
      i32.const 127
      i32.and
      local.tee 2
      i32.store offset=20
      local.get 1
      i32.load offset=4
      local.tee 3
      local.get 1
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.load offset=24
      local.tee 4
      i32.store offset=232
      local.get 1
      local.get 4
      i32.store offset=16
      local.get 3
      local.get 1
      local.get 2
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u offset=536
      i32.store offset=236
    end
    i32.const -1
    local.get 0
    i32.load offset=232
    local.get 0
    i32.load8_u offset=288
    select)
  ;; Function 8659
  ;; Public source: icu::RuleBasedBreakIterator::next(int) | third_party/externals/icu/source/common/rbbi.cpp | match: exact
  ;; Initial table slot: 4179
  (func $fn_8659 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        loop  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=52
          call_indirect (type 1)
          local.set 2
          local.get 1
          i32.const 2
          i32.lt_u
          br_if 2 (;@1;)
          local.get 1
          i32.const 1
          i32.sub
          local.set 1
          local.get 2
          i32.const -1
          i32.ne
          br_if 0 (;@3;)
          br 2 (;@1;)
        end
        unreachable
      end
      local.get 1
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        loop  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=48
          call_indirect (type 1)
          local.set 2
          local.get 1
          i32.const -1
          i32.eq
          br_if 2 (;@1;)
          local.get 1
          i32.const 1
          i32.add
          local.set 1
          local.get 2
          i32.const -1
          i32.ne
          br_if 0 (;@3;)
          br 2 (;@1;)
        end
        unreachable
      end
      local.get 0
      local.get 0
      i32.load
      i32.load offset=56
      call_indirect (type 1)
      local.set 2
    end
    local.get 2)
  ;; Function 8660
  ;; Public source: icu::RuleBasedBreakIterator::last() | third_party/externals/icu/source/common/rbbi.cpp | match: exact
  ;; Initial table slot: 4172
  (func $fn_8660 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    local.get 0
    i32.const 112
    i32.add
    local.tee 1
    local.get 1
    i32.load offset=52
    i32.load offset=20
    call_indirect (type 16)
    i32.wrap_i64
    local.tee 1
    local.get 0
    i32.load
    i32.load offset=68
    call_indirect (type 3)
    drop
    local.get 1)
  ;; Function 8661
  ;; Public source: void (anonymous namespace)::downsample_1_2<(anonymous namespace)::ColorTypeFilter_16161616>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 175
  (func $fn_8661 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 v128 v128 v128)
    local.get 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.add
      local.set 4
      block  ;; label = @2
        local.get 3
        i32.const 6
        i32.le_u
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 1
        local.get 3
        i32.const 4
        i32.shl
        i32.add
        i32.const 8
        i32.sub
        local.tee 2
        i32.add
        i32.lt_u
        local.get 4
        local.get 0
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        local.tee 6
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        i32.lt_u
        local.get 1
        local.get 6
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 4
        i32.const 16
        i32.add
        local.set 8
        local.get 1
        i32.const 16
        i32.add
        local.set 9
        local.get 4
        local.get 3
        i32.const -2
        i32.or
        local.get 3
        i32.add
        local.tee 5
        i32.const 4
        i32.shl
        local.tee 2
        i32.add
        local.get 1
        local.get 2
        i32.add
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          local.get 4
          local.get 2
          i32.const 4
          i32.shl
          local.tee 7
          i32.add
          i64.load
          local.tee 11
          i64x2.splat
          local.get 7
          local.get 8
          i32.add
          i64.load
          local.tee 12
          i64x2.replace_lane 1
          local.tee 15
          i32.const 48
          i64x2.shr_u
          local.get 1
          local.get 7
          i32.add
          i64.load
          local.tee 13
          i64x2.splat
          local.get 7
          local.get 9
          i32.add
          i64.load
          local.tee 14
          i64x2.replace_lane 1
          local.tee 16
          i32.const 48
          i64x2.shr_u
          i32x4.add
          local.get 17
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 15
          i32x4.shl
          v128.const i32x4 0xffff0000 0xffff0000 0xffff0000 0xffff0000
          v128.and
          local.get 15
          i32.const 32
          i64x2.shr_u
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          local.tee 17
          v128.and
          local.get 16
          i32.const 32
          i64x2.shr_u
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          v128.and
          i64x2.add
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 1
          i32x4.shr_u
          v128.or
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 0 1 2 3
          i32.const 32
          i64x2.shl
          local.get 11
          i32.wrap_i64
          i32x4.splat
          local.get 12
          i32.wrap_i64
          i32x4.replace_lane 1
          i32.const 16
          i32x4.shr_u
          local.get 13
          i32.wrap_i64
          i32x4.splat
          local.get 14
          i32.wrap_i64
          i32x4.replace_lane 1
          i32.const 16
          i32x4.shr_u
          i32x4.add
          i32.const 15
          i32x4.shl
          v128.const i32x4 0xffff0000 0xffff0000 0xffff0000 0xffff0000
          v128.and
          local.get 15
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          v128.and
          local.get 16
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          v128.and
          i64x2.add
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 1
          i32x4.shr_u
          v128.or
          i64x2.extend_low_i32x4_u
          v128.or
          v128.store align=8
          local.get 2
          i32.const 2
          i32.add
          local.tee 2
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
        local.set 1
        local.set 4
      end
      loop  ;; label = @2
        local.get 0
        local.get 5
        i32.const 3
        i32.shl
        i32.add
        local.get 4
        i64.load
        local.tee 11
        i64.const 48
        i64.shr_u
        i32.wrap_i64
        local.get 1
        i64.load
        local.tee 12
        i64.const 48
        i64.shr_u
        i32.wrap_i64
        i32.add
        i32.const 15
        i32.shl
        i32.const -65536
        i32.and
        local.get 11
        i64.const 32
        i64.shr_u
        i64.const 65535
        i64.and
        local.get 12
        i64.const 32
        i64.shr_u
        i64.const 65535
        i64.and
        i64.add
        i32.wrap_i64
        i32.const 1
        i32.shr_u
        i32.or
        i64.extend_i32_u
        i64.const 32
        i64.shl
        local.get 11
        i32.wrap_i64
        i32.const 16
        i32.shr_u
        local.get 12
        i32.wrap_i64
        i32.const 16
        i32.shr_u
        i32.add
        i32.const 15
        i32.shl
        i32.const -65536
        i32.and
        local.get 11
        i64.const 65535
        i64.and
        local.get 12
        i64.const 65535
        i64.and
        i64.add
        i32.wrap_i64
        i32.const 1
        i32.shr_u
        i32.or
        i64.extend_i32_u
        i64.or
        i64.store
        local.get 4
        i32.const 16
        i32.add
        local.set 4
        local.get 1
        i32.const 16
        i32.add
        local.set 1
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8662
  ;; Public source: icu::RuleBasedBreakIterator::first() | third_party/externals/icu/source/common/rbbi.cpp | match: exact
  ;; Initial table slot: 4171
  (func $fn_8662 (type 1) (param i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i32.const 0
    i32.store offset=12
    local.get 0
    i32.load offset=240
    i32.const 0
    call $fn_4977
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load offset=240
      i32.const 0
      local.get 1
      i32.const 12
      i32.add
      call $fn_2433
      drop
    end
    local.get 0
    i32.load offset=240
    call $fn_4978
    drop
    local.get 1
    i32.const 16
    i32.add
    global.set 0
    i32.const 0)
  ;; Function 8663
  ;; Public source: icu::RuleBasedBreakIterator::refreshInputText(UText*, UErrorCode&) | third_party/externals/icu/source/common/rbbi.cpp | match: close
  ;; Initial table slot: 4183
  (func $fn_8663 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i64)
    block  ;; label = @1
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 1
      if  ;; label = @2
        block (result i64)  ;; label = @3
          local.get 0
          i32.const 112
          i32.add
          local.tee 3
          i32.load offset=40
          local.tee 4
          local.get 3
          i32.load offset=28
          i32.le_s
          if  ;; label = @4
            local.get 3
            i64.load offset=32
            local.get 4
            i64.extend_i32_s
            i64.add
            br 1 (;@3;)
          end
          local.get 3
          local.get 3
          i32.load offset=52
          i32.load offset=40
          call_indirect (type 16)
        end
        local.set 5
        local.get 3
        local.get 1
        local.get 2
        call $fn_2450
        drop
        local.get 2
        i32.load
        i32.const 0
        i32.gt_s
        br_if 1 (;@1;)
        local.get 3
        local.get 5
        call $fn_297
        block (result i64)  ;; label = @3
          local.get 3
          i32.load offset=40
          local.tee 1
          local.get 3
          i32.load offset=28
          i32.le_s
          if  ;; label = @4
            local.get 3
            i64.load offset=32
            local.get 1
            i64.extend_i32_s
            i64.add
            br 1 (;@3;)
          end
          local.get 3
          local.get 3
          i32.load offset=52
          i32.load offset=40
          call_indirect (type 16)
        end
        local.get 5
        i64.eq
        br_if 1 (;@1;)
      end
      local.get 2
      i32.const 1
      i32.store
    end
    local.get 0)
  ;; Function 8664
  ;; Public source: icu::RuleBasedBreakIterator::setText(icu::UnicodeString const&) | third_party/externals/icu/source/common/rbbi.cpp | match: exact
  ;; Initial table slot: 4168
  (func $fn_8664 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 0
    i32.store offset=12
    local.get 0
    i32.load offset=240
    local.tee 2
    i32.const 0
    i32.store16 offset=536
    local.get 2
    i32.const 0
    i32.store offset=24
    local.get 2
    i32.const 0
    i32.store offset=20
    local.get 2
    i32.const 0
    i32.store offset=16
    local.get 2
    i64.const 0
    i64.store offset=8 align=4
    local.get 0
    i32.load offset=244
    local.tee 2
    i32.const -1
    i32.store offset=24
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=28 align=4
    local.get 2
    i32.const 0
    i32.store offset=8
    local.get 0
    i32.const 112
    i32.add
    local.get 1
    local.get 3
    i32.const 12
    i32.add
    call $fn_5057
    drop
    local.get 0
    i32.const 264
    i32.add
    local.set 2
    local.get 1
    i32.load16_u offset=4
    local.tee 5
    i32.extend16_s
    local.set 4
    local.get 3
    block (result i32)  ;; label = @1
      i32.const 0
      local.get 5
      i32.const 17
      i32.and
      br_if 0 (;@1;)
      drop
      local.get 1
      i32.const 6
      i32.add
      local.get 4
      i32.const 2
      i32.and
      br_if 0 (;@1;)
      drop
      local.get 1
      i32.load offset=16
    end
    i32.store offset=8
    local.get 2
    local.get 3
    i32.const 8
    i32.add
    local.get 1
    i32.load offset=8
    local.get 4
    i32.const 5
    i32.shr_s
    local.get 4
    i32.const 0
    i32.lt_s
    select
    call $fn_4981
    local.get 3
    local.get 3
    i32.load offset=8
    i32.store offset=4
    block  ;; label = @1
      local.get 0
      i32.load offset=260
      local.tee 1
      local.get 2
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    local.get 2
    i32.store offset=260
    local.get 0
    local.get 0
    i32.load
    i32.load offset=40
    call_indirect (type 1)
    drop
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 8665
  ;; Public source: icu::RuleBasedBreakIterator::adoptText(icu::CharacterIterator*) | third_party/externals/icu/source/common/rbbi.cpp | match: likely
  ;; Initial table slot: 4170
  (func $fn_8665 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=260
      local.tee 2
      local.get 0
      i32.const 264
      i32.add
      i32.eq
      br_if 0 (;@1;)
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    local.get 1
    i32.store offset=260
    local.get 3
    i32.const 0
    i32.store offset=12
    local.get 0
    i32.load offset=240
    local.tee 2
    i32.const 0
    i32.store16 offset=536
    local.get 2
    i32.const 0
    i32.store offset=24
    local.get 2
    i32.const 0
    i32.store offset=20
    local.get 2
    i32.const 0
    i32.store offset=16
    local.get 2
    i64.const 0
    i64.store offset=8 align=4
    local.get 0
    i32.load offset=244
    local.tee 2
    i32.const -1
    i32.store offset=24
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=28 align=4
    local.get 2
    i32.const 0
    i32.store offset=8
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        if  ;; label = @3
          local.get 1
          i32.load offset=12
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 112
        i32.add
        i32.const 0
        i64.const 0
        local.get 3
        i32.const 12
        i32.add
        call $fn_2005
        drop
        br 1 (;@1;)
      end
      local.get 0
      i32.const 112
      i32.add
      local.set 2
      block  ;; label = @2
        local.get 3
        i32.const 12
        i32.add
        local.tee 4
        i32.load
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=12
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 4
          i32.const 16
          i32.store
          br 1 (;@2;)
        end
        local.get 2
        i32.const 64
        local.get 4
        call $fn_1485
        local.set 2
        local.get 4
        i32.load
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 2
        local.get 1
        i32.store offset=60
        local.get 2
        i32.const 0
        i32.store offset=8
        local.get 2
        i32.const 943780
        i32.store offset=52
        local.get 2
        local.get 1
        i64.load32_s offset=16
        i64.store offset=80
        local.get 2
        local.get 2
        i32.load offset=56
        local.tee 1
        i32.store offset=64
        local.get 2
        i64.const -1
        i64.store offset=88
        local.get 2
        local.get 1
        i32.const 32
        i32.add
        i32.store offset=68
        local.get 2
        local.get 1
        i32.store offset=48
        local.get 2
        i64.const -1
        i64.store offset=32
        local.get 2
        i64.const 1
        i64.store offset=40
        local.get 2
        i64.const 0
        i64.store offset=16
        local.get 2
        i32.const 1
        i32.store offset=28
      end
    end
    local.get 0
    local.get 0
    i32.load
    i32.load offset=40
    call_indirect (type 1)
    drop
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 8666
  ;; Public source: icu::RuleBasedBreakIterator::getUText(UText*, UErrorCode&) const | third_party/externals/icu/source/common/rbbi.cpp | match: likely
  ;; Initial table slot: 4167
  (func $fn_8666 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    local.get 0
    i32.const 112
    i32.add
    local.get 2
    call $fn_2450)
  ;; Function 8667
  ;; Public source: icu::RuleBasedBreakIterator::setText(UText*, UErrorCode&) | third_party/externals/icu/source/common/rbbi.cpp | match: close
  ;; Initial table slot: 4169
  (func $fn_8667 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 2
    i32.load
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 0
      i32.load offset=240
      local.tee 3
      i32.const 0
      i32.store16 offset=536
      local.get 3
      i32.const 0
      i32.store offset=24
      local.get 3
      i32.const 0
      i32.store offset=20
      local.get 3
      i32.const 0
      i32.store offset=16
      local.get 3
      i64.const 0
      i64.store offset=8 align=4
      local.get 0
      i32.load offset=244
      local.tee 3
      i32.const -1
      i32.store offset=24
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=28 align=4
      local.get 3
      i32.const 0
      i32.store offset=8
      local.get 0
      i32.const 112
      i32.add
      local.get 1
      local.get 2
      call $fn_2450
      drop
      local.get 4
      i32.const 701598
      i32.store offset=12
      local.get 0
      i32.const 264
      i32.add
      local.tee 2
      local.get 4
      i32.const 12
      i32.add
      i32.const 0
      call $fn_4981
      local.get 4
      local.get 4
      i32.load offset=12
      i32.store offset=8
      block  ;; label = @2
        local.get 0
        i32.load offset=260
        local.tee 1
        local.get 2
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 0
      local.get 2
      i32.store offset=260
      local.get 0
      local.get 0
      i32.load
      i32.load offset=40
      call_indirect (type 1)
      drop
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 8668
  ;; Public source: icu::RuleBasedBreakIterator::hashCode() const | third_party/externals/icu/source/common/rbbi.cpp | match: exact
  ;; Initial table slot: 4184
  (func $fn_8668 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=224
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    i32.load
    i32.load offset=20)
  ;; Function 8669
  ;; Public source: icu::RuleBasedBreakIterator::operator==(icu::BreakIterator const&) const | third_party/externals/icu/source/common/rbbi.cpp | match: likely
  ;; Initial table slot: 4164
  (func $fn_8669 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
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
        br_if 0 (;@2;)
        i32.const 1
        local.set 5
        local.get 0
        local.get 1
        i32.eq
        br_if 1 (;@1;)
        local.get 1
        i32.const 112
        i32.add
        local.set 2
        block  ;; label = @3
          local.get 0
          i32.const 112
          i32.add
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.load
          i32.const 878368812
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.load
          i32.const 878368812
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=52
          local.tee 6
          local.get 2
          i32.load offset=52
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=60
          local.get 2
          i32.load offset=60
          i32.ne
          br_if 0 (;@3;)
          block (result i64)  ;; label = @4
            local.get 3
            i32.load offset=40
            local.tee 4
            local.get 3
            i32.load offset=28
            i32.le_s
            if  ;; label = @5
              local.get 3
              i64.load offset=32
              local.get 4
              i64.extend_i32_s
              i64.add
              br 1 (;@4;)
            end
            local.get 3
            local.get 6
            i32.load offset=40
            call_indirect (type 16)
          end
          block (result i64)  ;; label = @4
            local.get 2
            i32.load offset=40
            local.tee 3
            local.get 2
            i32.load offset=28
            i32.le_s
            if  ;; label = @5
              local.get 2
              i64.load offset=32
              local.get 3
              i64.extend_i32_s
              i64.add
              br 1 (;@4;)
            end
            local.get 2
            local.get 2
            i32.load offset=52
            i32.load offset=40
            call_indirect (type 16)
          end
          i64.eq
          local.set 4
        end
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=232
        local.get 1
        i32.load offset=232
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=236
        local.get 1
        i32.load offset=236
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=288
        local.get 1
        i32.load8_u offset=288
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=224
        local.tee 1
        local.get 0
        i32.load offset=224
        local.tee 0
        i32.eq
        br_if 1 (;@1;)
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.eqz
        br_if 0 (;@2;)
        block (result i32)  ;; label = @3
          i32.const 1
          local.get 1
          i32.load
          local.tee 1
          local.get 0
          i32.load
          local.tee 0
          i32.eq
          br_if 0 (;@3;)
          drop
          i32.const 0
          local.get 1
          i32.load offset=8
          local.tee 2
          local.get 0
          i32.load offset=8
          i32.ne
          br_if 0 (;@3;)
          drop
          local.get 1
          local.get 0
          local.get 2
          call $fn_219
          i32.eqz
        end
        br_if 1 (;@1;)
      end
      i32.const 0
      local.set 5
    end
    local.get 5)
  ;; Function 8670
  ;; Initial table slot: 4165
  (func $fn_8670 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    i32.const 304
    call $fn_228
    local.tee 5
    if  ;; label = @1
      local.get 5
      i32.const 0
      call $fn_4911
      local.set 1
      global.get 0
      i32.const 16
      i32.sub
      local.tee 4
      global.set 0
      local.get 0
      local.get 1
      i32.ne
      local.tee 2
      if  ;; label = @2
        local.get 2
        if  ;; label = @3
          local.get 1
          i32.const 4
          i32.add
          local.get 0
          i32.const 4
          i32.add
          call $fn_1328
          local.get 1
          i32.const 40
          i32.add
          local.get 0
          i32.const 40
          i32.add
          call $fn_1328
          local.get 1
          i32.const 76
          i32.add
          local.get 0
          i32.const 76
          i32.add
          call $fn_1328
        end
        local.get 1
        i32.load offset=248
        local.tee 2
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
          call_indirect (type 0)
          local.get 1
          i32.const 0
          i32.store offset=248
        end
        local.get 4
        i32.const 0
        i32.store offset=12
        local.get 1
        i32.const 112
        i32.add
        local.get 0
        i32.const 112
        i32.add
        local.get 4
        i32.const 12
        i32.add
        call $fn_2450
        drop
        block  ;; label = @3
          local.get 1
          i32.load offset=260
          local.tee 2
          local.get 1
          i32.const 264
          i32.add
          local.tee 6
          i32.eq
          br_if 0 (;@3;)
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 1
        local.get 6
        i32.store offset=260
        local.get 0
        i32.const 264
        i32.add
        local.set 2
        block  ;; label = @3
          local.get 0
          i32.load offset=260
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 3
          i32.eq
          br_if 0 (;@3;)
          local.get 1
          local.get 3
          local.get 3
          i32.load
          i32.load offset=32
          call_indirect (type 1)
          i32.store offset=260
        end
        local.get 1
        local.get 2
        v128.load offset=4 align=4
        v128.store offset=268 align=4
        local.get 1
        local.get 2
        i32.load offset=20
        i32.store offset=284
        local.get 1
        i32.load offset=260
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.get 6
          i32.store offset=260
        end
        local.get 1
        i32.load offset=224
        local.tee 2
        if  ;; label = @3
          local.get 2
          call $fn_4983
          local.get 1
          i32.const 0
          i32.store offset=224
        end
        local.get 0
        i32.load offset=224
        local.tee 2
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.atomic.rmw.add offset=28
          drop
          local.get 1
          local.get 2
          i32.store offset=224
        end
        local.get 1
        i32.load offset=292
        call $fn_214
        local.get 1
        i32.const 0
        i32.store offset=292
        block  ;; label = @3
          local.get 1
          i32.load offset=224
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=4
          i32.load offset=12
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 2
          i32.const 2
          i32.shl
          call $fn_228
          i32.store offset=292
        end
        local.get 1
        local.get 0
        i32.load offset=232
        local.tee 2
        i32.store offset=232
        local.get 1
        local.get 0
        i32.load offset=236
        local.tee 3
        i32.store offset=236
        local.get 1
        local.get 0
        i32.load8_u offset=288
        i32.store8 offset=288
        local.get 1
        i32.load offset=240
        local.tee 0
        local.get 3
        i32.store16 offset=536
        local.get 0
        local.get 2
        i32.store offset=24
        local.get 0
        i32.const 0
        i32.store offset=20
        local.get 0
        local.get 2
        i32.store offset=16
        local.get 0
        i64.const 0
        i64.store offset=8 align=4
        local.get 1
        i32.load offset=244
        local.tee 0
        i32.const -1
        i32.store offset=24
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=28 align=4
        local.get 0
        i32.const 0
        i32.store offset=8
      end
      local.get 4
      i32.const 16
      i32.add
      global.set 0
    end
    local.get 5)
  ;; Function 8671
  ;; Public source: void (anonymous namespace)::downsample_1_3<(anonymous namespace)::ColorTypeFilter_16161616>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 174
  (func $fn_8671 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 v128 v128 v128)
    local.get 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.add
      local.tee 4
      local.get 2
      i32.add
      local.set 5
      block  ;; label = @2
        local.get 3
        i32.const 6
        i32.le_u
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        local.get 3
        i32.const 4
        i32.shl
        i32.add
        i32.const 8
        i32.sub
        local.tee 9
        local.get 2
        i32.const 1
        i32.shl
        i32.add
        i32.lt_u
        local.get 5
        local.get 0
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        local.tee 6
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 4
        local.get 6
        i32.lt_u
        local.get 0
        local.get 2
        local.get 9
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 9
        i32.lt_u
        local.get 1
        local.get 6
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 4
        i32.const 16
        i32.add
        local.set 11
        local.get 5
        i32.const 16
        i32.add
        local.set 12
        local.get 1
        i32.const 16
        i32.add
        local.set 13
        local.get 4
        local.get 3
        i32.const -2
        i32.or
        local.get 3
        i32.add
        local.tee 7
        i32.const 4
        i32.shl
        local.tee 6
        i32.add
        local.get 5
        local.get 6
        i32.add
        local.get 1
        local.get 6
        i32.add
        loop  ;; label = @3
          local.get 0
          local.get 10
          i32.const 3
          i32.shl
          i32.add
          local.get 4
          local.get 10
          i32.const 4
          i32.shl
          local.tee 8
          i32.add
          i64.load
          local.tee 14
          i64x2.splat
          local.get 8
          local.get 11
          i32.add
          i64.load
          local.tee 15
          i64x2.replace_lane 1
          local.tee 20
          i32.const 47
          i64x2.shr_u
          v128.const i32x4 0x0001fffe 0x00000000 0x0001fffe 0x00000000
          v128.and
          local.get 1
          local.get 8
          i32.add
          i64.load
          local.tee 16
          i64x2.splat
          local.get 8
          local.get 13
          i32.add
          i64.load
          local.tee 17
          i64x2.replace_lane 1
          local.tee 21
          i32.const 48
          i64x2.shr_u
          i64x2.add
          local.get 5
          local.get 8
          i32.add
          i64.load
          local.tee 18
          i64x2.splat
          local.get 8
          local.get 12
          i32.add
          i64.load
          local.tee 19
          i64x2.replace_lane 1
          local.tee 22
          i32.const 48
          i64x2.shr_u
          i64x2.add
          i32.const 14
          i64x2.shl
          v128.const i32x4 0xffff0000 0x00000000 0xffff0000 0x00000000
          v128.and
          local.get 20
          i32.const 31
          i64x2.shr_u
          v128.const i32x4 0x0001fffe 0x00000000 0x0001fffe 0x00000000
          v128.and
          local.get 21
          i32.const 32
          i64x2.shr_u
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          v128.and
          i64x2.add
          local.get 22
          i32.const 32
          i64x2.shr_u
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          v128.and
          i64x2.add
          i32.const 2
          i64x2.shr_u
          v128.or
          i32.const 32
          i64x2.shl
          local.get 14
          i32.wrap_i64
          i32x4.splat
          local.get 15
          i32.wrap_i64
          i32x4.replace_lane 1
          i32.const 15
          i32x4.shr_u
          v128.const i32x4 0x0001fffe 0x0001fffe 0x0001fffe 0x0001fffe
          v128.and
          local.get 16
          i32.wrap_i64
          i32x4.splat
          local.get 17
          i32.wrap_i64
          i32x4.replace_lane 1
          i32.const 16
          i32x4.shr_u
          i32x4.add
          local.get 18
          i32.wrap_i64
          i32x4.splat
          local.get 19
          i32.wrap_i64
          i32x4.replace_lane 1
          i32.const 16
          i32x4.shr_u
          i32x4.add
          i32.const 14
          i32x4.shl
          v128.const i32x4 0xffff0000 0xffff0000 0xffff0000 0xffff0000
          v128.and
          local.get 20
          i32.const 1
          i64x2.shl
          v128.const i32x4 0x0001fffe 0x00000000 0x0001fffe 0x00000000
          v128.and
          local.get 21
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          v128.and
          i64x2.add
          local.get 22
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          v128.and
          i64x2.add
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 2
          i32x4.shr_u
          v128.or
          i64x2.extend_low_i32x4_u
          v128.or
          v128.store align=8
          local.get 10
          i32.const 2
          i32.add
          local.tee 10
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.set 1
        local.set 5
        local.set 4
      end
      loop  ;; label = @2
        local.get 0
        local.get 7
        i32.const 3
        i32.shl
        i32.add
        local.get 4
        i64.load
        local.tee 14
        i64.const 47
        i64.shr_u
        i64.const 131070
        i64.and
        local.get 1
        i64.load
        local.tee 15
        i64.const 48
        i64.shr_u
        i64.add
        local.get 5
        i64.load
        local.tee 16
        i64.const 48
        i64.shr_u
        i64.add
        i64.const 14
        i64.shl
        i64.const 4294901760
        i64.and
        local.get 14
        i64.const 31
        i64.shr_u
        i64.const 131070
        i64.and
        local.get 15
        i64.const 32
        i64.shr_u
        i64.const 65535
        i64.and
        i64.add
        local.get 16
        i64.const 32
        i64.shr_u
        i64.const 65535
        i64.and
        i64.add
        i64.const 2
        i64.shr_u
        i64.or
        i64.const 32
        i64.shl
        local.get 14
        i32.wrap_i64
        i32.const 15
        i32.shr_u
        i32.const 131070
        i32.and
        local.get 15
        i32.wrap_i64
        i32.const 16
        i32.shr_u
        i32.add
        local.get 16
        i32.wrap_i64
        i32.const 16
        i32.shr_u
        i32.add
        i32.const 14
        i32.shl
        i32.const -65536
        i32.and
        local.get 14
        i64.const 1
        i64.shl
        i64.const 131070
        i64.and
        local.get 15
        i64.const 65535
        i64.and
        i64.add
        local.get 16
        i64.const 65535
        i64.and
        i64.add
        i32.wrap_i64
        i32.const 2
        i32.shr_u
        i32.or
        i64.extend_i32_u
        i64.or
        i64.store
        local.get 5
        i32.const 16
        i32.add
        local.set 5
        local.get 4
        i32.const 16
        i32.add
        local.set 4
        local.get 1
        i32.const 16
        i32.add
        local.set 1
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8672
  ;; Public source: icu::RuleBasedBreakIterator::~RuleBasedBreakIterator() | match: exact
  ;; Initial table slot: 4162
  (func $fn_8672 (type 0) (param i32)
    local.get 0
    call $fn_4910
    call $fn_222)
  ;; Function 8673
  ;; Public source: icu::RuleBasedBreakIterator::getDynamicClassID() const | third_party/externals/icu/source/common/rbbi.cpp | match: exact
  ;; Initial table slot: 4163
  (func $fn_8673 (type 1) (param i32) (result i32)
    i32.const 1858196)
  ;; Function 8674
  ;; Public source: icu::BreakEngineWrapper::findBreaks(UText*, int, int, icu::UVector32&, signed char, UErrorCode&) const | third_party/externals/icu/source/common/brkeng.cpp | match: exact
  ;; Initial table slot: 4158
  (func $fn_8674 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i64)
    block (result i32)  ;; label = @1
      i32.const 0
      local.get 6
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      drop
      local.get 1
      local.get 2
      i64.extend_i32_s
      call $fn_297
      block (result i64)  ;; label = @2
        local.get 1
        i32.load offset=40
        local.tee 2
        local.get 1
        i32.load offset=28
        i32.le_s
        if  ;; label = @3
          local.get 1
          i64.load offset=32
          local.get 2
          i64.extend_i32_s
          i64.add
          br 1 (;@2;)
        end
        local.get 1
        local.get 1
        i32.load offset=52
        i32.load offset=40
        call_indirect (type 16)
      end
      local.get 1
      call $fn_750
      local.set 7
      i32.wrap_i64
      local.set 5
      block  ;; label = @2
        local.get 3
        block (result i64)  ;; label = @3
          local.get 1
          i32.load offset=40
          local.tee 2
          local.get 1
          i32.load offset=28
          i32.le_s
          if  ;; label = @4
            local.get 1
            i64.load offset=32
            local.get 2
            i64.extend_i32_s
            i64.add
            br 1 (;@3;)
          end
          local.get 1
          local.get 1
          i32.load offset=52
          i32.load offset=40
          call_indirect (type 16)
        end
        local.tee 9
        i32.wrap_i64
        local.tee 2
        i32.le_s
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=4
        local.tee 8
        local.get 7
        local.get 8
        i32.load
        i32.load offset=16
        call_indirect (type 3)
        i32.eqz
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 1
          call $fn_401
          drop
          local.get 1
          call $fn_750
          local.set 7
          local.get 3
          block (result i64)  ;; label = @4
            local.get 1
            i32.load offset=40
            local.tee 2
            local.get 1
            i32.load offset=28
            i32.le_s
            if  ;; label = @5
              local.get 1
              i64.load offset=32
              local.get 2
              i64.extend_i32_s
              i64.add
              br 1 (;@4;)
            end
            local.get 1
            local.get 1
            i32.load offset=52
            i32.load offset=40
            call_indirect (type 16)
          end
          local.tee 9
          i32.wrap_i64
          local.tee 2
          i32.le_s
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=4
          local.tee 8
          local.get 7
          local.get 8
          i32.load
          i32.load offset=16
          call_indirect (type 3)
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 4
        i32.load offset=4
        local.tee 3
        local.get 2
        local.get 5
        i32.sub
        i32.const 1
        i32.add
        local.tee 7
        i32.add
        local.tee 8
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 4
          i32.load offset=8
          local.get 8
          i32.ge_s
          br_if 1 (;@2;)
        end
        local.get 4
        local.get 8
        local.get 6
        call $fn_434
        drop
      end
      i32.const 0
      local.get 6
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      drop
      local.get 4
      local.get 3
      i32.const 1
      i32.shl
      local.get 7
      i32.add
      call $fn_1991
      local.get 0
      i32.load offset=4
      local.tee 0
      local.get 1
      local.get 5
      local.get 2
      local.get 4
      i32.load offset=16
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      local.get 7
      local.get 6
      local.get 0
      i32.load
      i32.load offset=20
      call_indirect (type 17)
      local.set 0
      i32.const 0
      local.get 6
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      drop
      local.get 4
      local.get 0
      local.get 3
      i32.add
      call $fn_1991
      local.get 1
      local.get 9
      i64.extend32_s
      call $fn_297
      local.get 0
    end)
  ;; Function 8675
  ;; Initial table slot: 4157
  (func $fn_8675 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    i32.load offset=4
    local.tee 0
    local.get 1
    local.get 2
    local.get 0
    i32.load
    i32.load offset=12
    call_indirect (type 5))
  ;; Function 8676
  ;; Initial table slot: 4156
  (func $fn_8676 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1821676
    i32.store
    local.get 0
    i32.load offset=4
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    call $fn_222)
  ;; Function 8677
  ;; Initial table slot: 4155
  (func $fn_8677 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1821676
    i32.store
    local.get 0
    i32.load offset=4
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 8678
  ;; Initial table slot: 4152
  (func $fn_8678 (type 4) (param i32 i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 1
      br_if 0 (;@1;)
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 7
      i32.store
    end
    i32.const 1858100
    call $fn_409
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      br_if 0 (;@1;)
      i32.const 24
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
      i32.const 3850
      local.get 2
      call $fn_3189
      local.set 3
      local.get 2
      i32.load
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 0
        local.get 3
        i32.store offset=4
        br 1 (;@1;)
      end
      local.get 3
      local.get 3
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    i32.const 1858124
    i32.atomic.load
    drop
    block  ;; label = @1
      block  ;; label = @2
        i32.const 8
        call $fn_228
        local.tee 4
        if  ;; label = @3
          local.get 4
          local.get 1
          i32.store offset=4
          local.get 4
          i32.const 1821676
          i32.store
          i32.const 0
          local.set 3
          local.get 1
          br_if 2 (;@1;)
          local.get 2
          i32.load
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 1
        local.set 3
        local.get 2
        i32.load
        i32.const 0
        i32.gt_s
        br_if 1 (;@1;)
      end
      local.get 2
      i32.const 7
      i32.store
    end
    i32.const 1858164
    call $fn_409
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 0
      i32.load offset=16
      if  ;; label = @2
        local.get 0
        local.get 4
        local.get 2
        call $fn_902
        br 1 (;@1;)
      end
      local.get 0
      local.get 4
      local.get 2
      call $fn_1332
    end
    i32.const 1858188
    i32.atomic.load
    drop
    local.get 3
    if  ;; label = @1
      local.get 3
      local.get 3
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end)
  ;; Function 8679
  ;; Public source: icu::ICULanguageBreakFactory::loadDictionaryMatcherFor(UScriptCode) | third_party/externals/icu/source/common/brkeng.cpp | match: close
  ;; Initial table slot: 4154
  (func $fn_8679 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 208
    i32.sub
    local.tee 2
    global.set 0
    i32.const 0
    local.set 0
    local.get 2
    i32.const 0
    i32.store offset=204
    i32.const 38404
    i32.const 126303
    i32.const 0
    local.get 2
    i32.const 204
    i32.add
    local.tee 3
    call $fn_779
    local.tee 4
    i32.const 36428
    local.get 4
    local.get 3
    call $fn_955
    local.set 4
    local.get 2
    i32.const 0
    i32.store offset=200
    local.get 4
    local.get 1
    call $fn_3224
    local.get 2
    i32.const 200
    i32.add
    local.get 3
    call $fn_1710
    local.set 3
    block  ;; label = @1
      local.get 2
      i32.load offset=204
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 4
        call $fn_305
        br 1 (;@1;)
      end
      local.get 2
      i32.const 0
      i32.store offset=196
      local.get 2
      i32.const 40
      i32.store offset=148
      local.get 2
      i32.const 0
      i32.store16 offset=152
      local.get 2
      local.get 2
      i32.const 153
      i32.add
      i32.store offset=144
      local.get 2
      i32.const 0
      i32.store offset=140
      local.get 2
      i32.const 40
      i32.store offset=92
      local.get 2
      local.get 2
      i32.const 97
      i32.add
      i32.store offset=88
      local.get 2
      i32.const 0
      i32.store16 offset=96
      local.get 3
      i32.const 46
      local.get 2
      i32.load offset=200
      call $fn_5066
      local.set 0
      local.get 2
      i32.load offset=200
      local.set 1
      block  ;; label = @2
        local.get 0
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.set 0
          br 1 (;@2;)
        end
        local.get 2
        local.get 0
        i32.const 2
        i32.add
        i32.store offset=20
        local.get 2
        i32.const 88
        i32.add
        local.get 2
        i32.const 24
        i32.add
        i32.const 0
        local.get 2
        i32.const 20
        i32.add
        local.get 1
        local.get 0
        local.get 3
        i32.sub
        i32.const 1
        i32.shr_s
        local.tee 0
        i32.const -1
        i32.xor
        i32.add
        call $fn_855
        local.tee 1
        local.get 2
        i32.const 204
        i32.add
        call $fn_1337
        drop
        local.get 1
        call $fn_268
        drop
        local.get 2
        local.get 2
        i32.load offset=20
        i32.store offset=12
        local.get 2
        local.get 0
        i32.store offset=200
      end
      local.get 2
      local.get 3
      i32.store offset=16
      local.get 2
      i32.const 144
      i32.add
      local.get 2
      i32.const 24
      i32.add
      i32.const 0
      local.get 2
      i32.const 16
      i32.add
      local.get 0
      call $fn_855
      local.tee 0
      local.get 2
      i32.const 204
      i32.add
      local.tee 1
      call $fn_1337
      drop
      local.get 0
      call $fn_268
      drop
      local.get 2
      local.get 2
      i32.load offset=16
      i32.store offset=8
      local.get 4
      call $fn_305
      local.get 2
      i32.load offset=88
      local.get 2
      i32.load offset=144
      local.get 1
      call $fn_5024
      local.set 1
      block  ;; label = @2
        local.get 2
        i32.load offset=204
        i32.const 0
        i32.le_s
        if  ;; label = @3
          local.get 1
          call $fn_1712
          local.tee 3
          i32.load offset=16
          local.set 0
          local.get 3
          i32.load
          local.set 4
          block  ;; label = @4
            local.get 0
            i32.const 701364
            i32.load
            i32.and
            local.tee 0
            i32.const 701356
            i32.load
            i32.eq
            if  ;; label = @5
              local.get 3
              i32.load offset=20
              local.set 5
              i32.const 16
              call $fn_228
              local.tee 0
              i32.eqz
              br_if 1 (;@4;)
              local.get 0
              local.get 1
              i32.store offset=12
              local.get 0
              local.get 5
              i32.store offset=8
              local.get 0
              local.get 3
              local.get 4
              i32.add
              i32.store offset=4
              local.get 0
              i32.const 1821524
              i32.store
              br 3 (;@2;)
            end
            local.get 0
            i32.const 701360
            i32.load
            i32.ne
            br_if 0 (;@4;)
            i32.const 12
            call $fn_228
            local.tee 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            local.get 1
            i32.store offset=8
            local.get 0
            local.get 3
            local.get 4
            i32.add
            i32.store offset=4
            local.get 0
            i32.const 1821500
            i32.store
            br 2 (;@2;)
          end
          local.get 1
          call $fn_507
          i32.const 0
          local.set 0
          br 1 (;@2;)
        end
        i32.const 0
        local.set 0
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const 0
        i32.store offset=204
      end
      local.get 2
      i32.load8_u offset=96
      if  ;; label = @2
        local.get 2
        i32.load offset=88
        call $fn_214
      end
      local.get 2
      i32.load8_u offset=152
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=144
      call $fn_214
    end
    local.get 2
    i32.const 208
    i32.add
    global.set 0
    local.get 0)
  ;; Function 8680
  ;; Public source: void (anonymous namespace)::downsample_2_1<(anonymous namespace)::ColorTypeFilter_16161616>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 173
  (func $fn_8680 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 i32 i32 i32 i64 i64)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        i32.const 4
        i32.lt_u
        if  ;; label = @3
          local.get 1
          local.set 2
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 0
          local.get 1
          local.get 3
          i32.const 4
          i32.shl
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 1
          local.get 0
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 1
          local.set 2
          br 1 (;@2;)
        end
        local.get 1
        local.get 3
        i32.const 2147483646
        i32.and
        local.tee 8
        i32.const 4
        i32.shl
        i32.add
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 9
          i32.const 3
          i32.shl
          i32.add
          local.get 1
          local.get 9
          i32.const 4
          i32.shl
          i32.add
          local.tee 10
          v128.load align=8
          local.tee 4
          local.get 10
          v128.load offset=16 align=8
          local.tee 5
          i8x16.shuffle 8 9 10 11 12 13 14 15 24 25 26 27 28 29 30 31
          local.tee 6
          i32.const 48
          i64x2.shr_u
          local.get 4
          local.get 5
          i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
          local.tee 7
          i32.const 48
          i64x2.shr_u
          i32x4.add
          local.get 4
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 15
          i32x4.shl
          v128.const i32x4 0xffff0000 0xffff0000 0xffff0000 0xffff0000
          v128.and
          local.get 6
          i32.const 32
          i64x2.shr_u
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          v128.and
          local.get 7
          i32.const 32
          i64x2.shr_u
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          v128.and
          i64x2.add
          local.get 4
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 1
          i32x4.shr_u
          v128.or
          local.get 4
          i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 0 1 2 3
          i32.const 32
          i64x2.shl
          local.get 4
          local.get 5
          i8x16.shuffle 8 9 10 11 24 25 26 27 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shr_u
          local.get 4
          local.get 5
          i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shr_u
          i32x4.add
          i32.const 15
          i32x4.shl
          v128.const i32x4 0xffff0000 0xffff0000 0xffff0000 0xffff0000
          v128.and
          local.get 6
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          v128.and
          local.get 7
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          v128.and
          i64x2.add
          local.get 4
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 1
          i32x4.shr_u
          v128.or
          i64x2.extend_low_i32x4_u
          v128.or
          v128.store align=8
          local.get 9
          i32.const 2
          i32.add
          local.tee 9
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 8
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 0
        local.get 8
        i32.const 3
        i32.shl
        i32.add
        local.get 2
        i64.load offset=8
        local.tee 11
        i64.const 48
        i64.shr_u
        i32.wrap_i64
        local.get 2
        i64.load
        local.tee 12
        i64.const 48
        i64.shr_u
        i32.wrap_i64
        i32.add
        i32.const 15
        i32.shl
        i32.const -65536
        i32.and
        local.get 11
        i64.const 32
        i64.shr_u
        i64.const 65535
        i64.and
        local.get 12
        i64.const 32
        i64.shr_u
        i64.const 65535
        i64.and
        i64.add
        i32.wrap_i64
        i32.const 1
        i32.shr_u
        i32.or
        i64.extend_i32_u
        i64.const 32
        i64.shl
        local.get 11
        i32.wrap_i64
        i32.const 16
        i32.shr_u
        local.get 12
        i32.wrap_i64
        i32.const 16
        i32.shr_u
        i32.add
        i32.const 15
        i32.shl
        i32.const -65536
        i32.and
        local.get 11
        i64.const 65535
        i64.and
        local.get 12
        i64.const 65535
        i64.and
        i64.add
        i32.wrap_i64
        i32.const 1
        i32.shr_u
        i32.or
        i64.extend_i32_u
        i64.or
        i64.store
        local.get 2
        i32.const 16
        i32.add
        local.set 2
        local.get 8
        i32.const 1
        i32.add
        local.tee 8
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8681
  ;; Initial table slot: 4153
  (func $fn_8681 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 11
    global.set 0
    i32.const 0
    local.set 2
    local.get 11
    i32.const 0
    i32.store offset=12
    local.get 1
    local.get 11
    i32.const 12
    i32.add
    local.tee 7
    call $fn_3255
    local.set 14
    block  ;; label = @1
      local.get 11
      i32.load offset=12
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 7
      local.set 1
      global.get 0
      i32.const 128
      i32.sub
      local.tee 8
      global.set 0
      block  ;; label = @2
        local.get 14
        i32.const 23
        i32.sub
        local.tee 2
        i32.const 15
        i32.gt_u
        br_if 0 (;@2;)
        i32.const 1
        local.get 2
        i32.shl
        i32.const 32803
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        global.get 0
        i32.const 16
        i32.sub
        local.tee 2
        global.set 0
        i32.const 38404
        i32.const 126303
        i32.const 0
        local.get 1
        call $fn_779
        local.tee 3
        i32.const 49855
        local.get 3
        local.get 1
        call $fn_955
        local.set 4
        local.get 14
        call $fn_3224
        local.set 9
        local.get 8
        i32.const -64
        i32.sub
        local.tee 3
        i32.const 2
        i32.store16 offset=4
        local.get 3
        i32.const 943520
        i32.store
        local.get 2
        i32.const 0
        i32.store offset=12
        local.get 2
        local.get 4
        local.get 9
        local.get 2
        i32.const 12
        i32.add
        local.get 1
        call $fn_1195
        local.tee 9
        i32.store offset=4
        block  ;; label = @3
          local.get 1
          i32.load
          i32.const 0
          i32.le_s
          if  ;; label = @4
            local.get 2
            local.get 9
            i32.store offset=8
            local.get 3
            i32.const 1
            local.get 2
            i32.const 8
            i32.add
            local.get 2
            i32.load offset=12
            call $fn_1023
            local.get 2
            local.get 2
            i32.load offset=8
            i32.store
            br 1 (;@3;)
          end
          local.get 3
          call $fn_856
        end
        local.get 4
        call $fn_305
        local.get 2
        i32.const 16
        i32.add
        global.set 0
        block  ;; label = @3
          local.get 1
          i32.load
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
          local.get 8
          i32.const 0
          i32.store offset=60
          local.get 8
          i32.const 40
          i32.store offset=12
          local.get 8
          i32.const 0
          i32.store16 offset=16
          local.get 8
          local.get 8
          i32.const 17
          i32.add
          i32.store offset=8
          local.get 8
          i32.const 8
          i32.add
          local.get 3
          local.get 1
          call $fn_1337
          block (result i32)  ;; label = @4
            local.get 8
            i32.load offset=8
            local.set 3
            local.get 8
            i32.load offset=60
            local.set 2
            loop  ;; label = @5
              i32.const -1
              local.get 2
              i32.const 0
              i32.le_s
              br_if 1 (;@4;)
              drop
              local.get 3
              local.get 2
              i32.const 1
              i32.sub
              local.tee 2
              i32.add
              i32.load8_u
              i32.const 46
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 2
          end
          call $fn_3265
          i32.const 38404
          local.get 8
          i32.load offset=8
          i32.const 2
          local.get 1
          call $fn_779
          local.set 6
          block  ;; label = @4
            local.get 1
            i32.load
            i32.const 0
            i32.le_s
            if  ;; label = @5
              i32.const 148
              call $fn_228
              local.tee 2
              i32.eqz
              br_if 1 (;@4;)
              i32.const 0
              local.set 3
              global.get 0
              i32.const 160
              i32.sub
              local.tee 9
              global.set 0
              local.get 2
              local.get 6
              i32.store offset=144
              local.get 2
              i64.const 0
              i64.store offset=136 align=4
              local.get 2
              i32.const 0
              i32.store offset=128
              local.get 2
              i64.const 0
              i64.store offset=120 align=4
              local.get 2
              i64.const 0
              i64.store offset=108 align=4
              local.get 2
              i32.const 0
              i32.store offset=100
              local.get 2
              i64.const 0
              i64.store offset=92 align=4
              local.get 2
              i32.const 0
              i32.store offset=84
              local.get 2
              i64.const 0
              i64.store offset=76 align=4
              local.get 2
              i64.const 0
              i64.store offset=64 align=4
              local.get 2
              i32.const 0
              i32.store offset=56
              local.get 2
              i64.const 0
              i64.store offset=48 align=4
              local.get 2
              i32.const 0
              i32.store offset=40
              local.get 2
              i64.const 0
              i64.store offset=32 align=4
              local.get 2
              i32.const 0
              i32.store offset=24
              local.get 2
              i64.const 0
              i64.store offset=16 align=4
              local.get 2
              i32.const 0
              i32.store offset=8
              local.get 2
              i64.const 0
              i64.store align=4
              local.get 2
              i32.const 1821324
              i32.store offset=132
              local.get 2
              i32.const 1821360
              i32.store offset=116
              local.get 2
              i32.const 1821324
              i32.store offset=104
              local.get 2
              i32.const 1821360
              i32.store offset=88
              local.get 2
              i32.const 1821360
              i32.store offset=72
              local.get 2
              i32.const 1821324
              i32.store offset=60
              local.get 2
              i32.const 1821360
              i32.store offset=44
              local.get 2
              i32.const 1821360
              i32.store offset=28
              local.get 2
              i32.const 1821360
              i32.store offset=12
              block  ;; label = @6
                local.get 1
                i32.load
                i32.const 0
                i32.gt_s
                br_if 0 (;@6;)
                local.get 6
                i32.const 35620
                i32.const 0
                local.get 1
                call $fn_641
                local.tee 20
                local.get 1
                call $fn_5015
                local.set 13
                local.get 6
                i32.const 32853
                i32.const 0
                local.get 1
                call $fn_641
                local.set 19
                block  ;; label = @7
                  local.get 1
                  i32.load
                  i32.const 0
                  i32.gt_s
                  br_if 0 (;@7;)
                  local.get 19
                  local.get 1
                  call $fn_5015
                  local.set 12
                  local.get 6
                  i32.const 59982
                  i32.const 0
                  local.get 1
                  call $fn_1195
                  local.set 4
                  local.get 1
                  i32.load
                  i32.const 0
                  i32.gt_s
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 2
                    local.get 4
                    i32.const -1
                    i32.const 700996
                    i32.const -1
                    call $fn_3267
                    if (result i32)  ;; label = @9
                      local.get 4
                      i32.const -1
                      i32.const 701018
                      i32.const -1
                      call $fn_3267
                      br_if 1 (;@8;)
                      i32.const 2
                    else
                      i32.const 1
                    end
                    i32.store offset=4
                  end
                  local.get 2
                  local.get 6
                  i32.const 52149
                  i32.const 0
                  local.get 1
                  call $fn_1195
                  i32.store offset=8
                  local.get 6
                  i32.const 69820
                  i32.const 0
                  local.get 1
                  call $fn_641
                  local.set 15
                  local.get 1
                  i32.load
                  i32.const 0
                  i32.le_s
                  if  ;; label = @8
                    local.get 9
                    i32.const 0
                    i32.store offset=156
                    local.get 9
                    i32.const 156
                    i32.add
                    local.set 16
                    i32.const 0
                    local.set 4
                    block  ;; label = @9
                      local.get 1
                      if  ;; label = @10
                        local.get 1
                        i32.load
                        i32.const 0
                        i32.gt_s
                        br_if 1 (;@9;)
                        local.get 1
                        local.get 15
                        if (result i32)  ;; label = @11
                          local.get 15
                          i32.load offset=4
                          local.set 17
                          local.get 15
                          i32.load offset=88
                          local.tee 18
                          i32.const -268435456
                          i32.and
                          i32.const -536870912
                          i32.eq
                          if  ;; label = @12
                            local.get 18
                            i32.const 268435455
                            i32.and
                            local.tee 3
                            if (result i32)  ;; label = @13
                              local.get 17
                              i32.load offset=24
                              local.get 3
                              i32.const 2
                              i32.shl
                              i32.add
                            else
                              i32.const 536408
                            end
                            local.tee 3
                            i32.load
                            local.set 4
                            local.get 3
                            i32.const 4
                            i32.add
                            local.set 3
                          end
                          local.get 16
                          if  ;; label = @12
                            local.get 16
                            local.get 4
                            i32.store
                          end
                          local.get 3
                          local.tee 4
                          br_if 2 (;@9;)
                          i32.const 17
                        else
                          i32.const 1
                        end
                        i32.store
                      end
                      i32.const 0
                      local.set 4
                    end
                    local.get 2
                    i32.const 3848
                    i32.const 3847
                    i32.const 0
                    i32.const 4
                    local.get 1
                    call $fn_450
                    i32.store
                    local.get 9
                    i32.const 44
                    i32.add
                    local.tee 16
                    i32.const 0
                    i32.const 112
                    memory.fill
                    local.get 9
                    i32.const -1
                    i32.store offset=36
                    local.get 9
                    i64.const 0
                    i64.store offset=28 align=4
                    local.get 9
                    i32.const 1809460
                    i32.store offset=24
                    local.get 6
                    i32.const 31290
                    local.get 16
                    local.get 9
                    i32.const 24
                    i32.add
                    local.tee 3
                    local.get 1
                    call $fn_3230
                    local.get 9
                    i32.const 8
                    i32.add
                    local.get 3
                    local.get 1
                    call $fn_3236
                    block  ;; label = @9
                      local.get 1
                      i32.load
                      i32.const 0
                      i32.gt_s
                      br_if 0 (;@9;)
                      i32.const 0
                      local.set 3
                      local.get 9
                      i32.load offset=16
                      local.tee 17
                      i32.const 0
                      i32.gt_s
                      if  ;; label = @10
                        loop  ;; label = @11
                          local.get 9
                          i32.const 8
                          i32.add
                          local.get 3
                          local.get 9
                          i32.const 24
                          i32.add
                          local.tee 6
                          call $fn_3233
                          drop
                          local.get 6
                          local.get 9
                          i32.const 4
                          i32.add
                          local.get 1
                          call $fn_5018
                          local.set 18
                          local.get 2
                          i32.load
                          local.set 21
                          global.get 0
                          i32.const 32
                          i32.sub
                          local.tee 6
                          global.set 0
                          local.get 6
                          local.get 18
                          i32.store offset=24
                          local.get 6
                          local.get 3
                          i32.store offset=20
                          local.get 6
                          local.get 18
                          i32.store offset=16
                          local.get 6
                          local.get 3
                          i32.store offset=12
                          local.get 6
                          i32.const 28
                          i32.add
                          local.get 21
                          local.get 6
                          i32.const 16
                          i32.add
                          local.get 6
                          i32.const 12
                          i32.add
                          i32.const 5
                          local.get 1
                          call $fn_3246
                          local.get 6
                          i32.load offset=28
                          drop
                          local.get 6
                          i32.const 32
                          i32.add
                          global.set 0
                          local.get 1
                          i32.load
                          i32.const 0
                          i32.gt_s
                          br_if 2 (;@9;)
                          local.get 3
                          i32.const 1
                          i32.add
                          local.tee 3
                          local.get 17
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 2
                      i32.const 4
                      i32.store offset=140
                      local.get 2
                      i32.const 4
                      i32.store offset=128
                      local.get 2
                      local.get 12
                      i32.store offset=96
                      local.get 2
                      local.get 13
                      i32.store offset=80
                      local.get 2
                      local.get 12
                      i32.store offset=52
                      local.get 2
                      local.get 13
                      i32.store offset=36
                      local.get 2
                      local.get 13
                      i32.store offset=24
                      local.get 2
                      local.get 4
                      i32.store offset=16
                      local.get 2
                      local.get 12
                      i32.const 1
                      i32.shl
                      i32.store offset=124
                      local.get 2
                      local.get 12
                      i32.const 2
                      i32.shl
                      local.tee 3
                      i32.store offset=112
                      local.get 2
                      local.get 3
                      i32.store offset=100
                      local.get 2
                      local.get 3
                      i32.store offset=84
                      local.get 2
                      local.get 3
                      i32.store offset=68
                      local.get 2
                      local.get 3
                      i32.store offset=56
                      local.get 2
                      local.get 3
                      i32.store offset=40
                      local.get 2
                      local.get 17
                      i32.const 1
                      i32.add
                      local.tee 6
                      i32.store offset=20
                      local.get 2
                      local.get 4
                      local.get 6
                      local.get 13
                      i32.mul
                      i32.const 2
                      i32.shl
                      i32.add
                      local.tee 4
                      i32.store offset=32
                      local.get 2
                      local.get 4
                      local.get 12
                      local.get 13
                      i32.mul
                      i32.const 4
                      i32.shl
                      local.tee 6
                      i32.add
                      local.tee 4
                      i32.store offset=48
                      local.get 2
                      local.get 4
                      local.get 3
                      local.get 12
                      i32.mul
                      i32.const 2
                      i32.shl
                      local.tee 3
                      i32.add
                      local.tee 4
                      i32.store offset=64
                      local.get 2
                      local.get 4
                      local.get 12
                      i32.const 4
                      i32.shl
                      local.tee 13
                      i32.add
                      local.tee 4
                      i32.store offset=76
                      local.get 2
                      local.get 4
                      local.get 6
                      i32.add
                      local.tee 4
                      i32.store offset=92
                      local.get 2
                      local.get 3
                      local.get 4
                      i32.add
                      local.tee 3
                      i32.store offset=108
                      local.get 2
                      local.get 3
                      local.get 13
                      i32.add
                      local.tee 3
                      i32.store offset=120
                      local.get 2
                      local.get 3
                      local.get 12
                      i32.const 5
                      i32.shl
                      i32.add
                      i32.store offset=136
                    end
                    local.get 16
                    call $fn_305
                  end
                  local.get 15
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 15
                  call $fn_305
                end
                local.get 19
                if  ;; label = @7
                  local.get 19
                  call $fn_305
                end
                local.get 20
                i32.eqz
                br_if 0 (;@6;)
                local.get 20
                call $fn_305
              end
              local.get 9
              i32.const 160
              i32.add
              global.set 0
              local.get 1
              i32.load
              i32.const 0
              i32.le_s
              if  ;; label = @6
                local.get 2
                local.set 10
                br 2 (;@4;)
              end
              local.get 2
              i32.load
              call $fn_367
              local.get 2
              i32.load offset=144
              call $fn_305
              local.get 2
              call $fn_222
              br 1 (;@4;)
            end
            local.get 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            call $fn_305
          end
          local.get 8
          i32.load8_u offset=16
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          i32.load offset=8
          call $fn_214
        end
        local.get 8
        i32.const -64
        i32.sub
        call $fn_268
        drop
      end
      local.get 8
      i32.const 128
      i32.add
      global.set 0
      local.get 10
      local.set 3
      block  ;; label = @2
        local.get 11
        i32.load offset=12
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        global.get 0
        i32.const 240
        i32.sub
        local.tee 1
        global.set 0
        local.get 1
        i32.const 2
        i32.store16 offset=172
        local.get 1
        i32.const 943520
        i32.store offset=168
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 14
                  i32.const 28
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 2 (;@5;) 1 (;@6;)
                end
                local.get 1
                i32.const 27
                i32.store offset=236
                local.get 1
                i32.const 701096
                i32.store offset=232
                local.get 1
                i32.const 2
                i32.store16 offset=20
                local.get 1
                i32.const 943520
                i32.store offset=16
                local.get 1
                local.get 1
                i64.load offset=232 align=4
                i64.store offset=8
                local.get 1
                i32.const 16
                i32.add
                local.tee 5
                local.get 1
                i32.const 8
                i32.add
                call $fn_685
                br 2 (;@4;)
              end
              local.get 3
              i32.eqz
              br_if 2 (;@3;)
              local.get 3
              i32.load
              call $fn_367
              local.get 3
              i32.load offset=144
              call $fn_305
              local.get 3
              call $fn_222
              br 2 (;@3;)
            end
            local.get 1
            i32.const 27
            i32.store offset=236
            local.get 1
            i32.const 701040
            i32.store offset=232
            local.get 1
            i32.const 2
            i32.store16 offset=20
            local.get 1
            i32.const 943520
            i32.store offset=16
            local.get 1
            local.get 1
            i64.load offset=232 align=4
            i64.store
            local.get 1
            i32.const 16
            i32.add
            local.tee 5
            local.get 1
            call $fn_685
          end
          local.get 1
          i32.const 168
          i32.add
          local.tee 2
          local.get 5
          call $fn_2452
          local.get 5
          call $fn_268
          drop
          local.get 1
          i32.const 16
          i32.add
          call $fn_527
          local.tee 4
          local.get 2
          local.get 7
          call $fn_1193
          block  ;; label = @4
            block  ;; label = @5
              i32.const 164
              call $fn_228
              local.tee 2
              if  ;; label = @6
                block (result i32)  ;; label = @7
                  local.get 2
                  i32.const 1821584
                  i32.store
                  local.get 2
                  i32.const 1820956
                  i32.store
                  local.get 2
                  i32.const 4
                  i32.add
                  call $fn_527
                  drop
                  local.get 2
                  local.get 3
                  i32.store offset=156
                  local.get 2
                  i32.const 1821268
                  i32.store
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 7
                      i32.load
                      i32.const 0
                      i32.gt_s
                      if  ;; label = @10
                        local.get 2
                        i32.const 0
                        i32.store offset=160
                        br 1 (;@9;)
                      end
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 3
                                i32.load offset=4
                                i32.const 1
                                i32.sub
                                br_table 0 (;@14;) 1 (;@13;) 2 (;@12;)
                              end
                              i32.const 8
                              call $fn_228
                              local.tee 5
                              br_if 2 (;@11;)
                              i32.const 0
                              local.set 5
                              br 3 (;@10;)
                            end
                            i32.const 8
                            call $fn_228
                            local.tee 5
                            i32.eqz
                            if  ;; label = @13
                              i32.const 0
                              local.set 5
                              br 3 (;@10;)
                            end
                            local.get 5
                            local.get 3
                            i32.load
                            i32.store offset=4
                            local.get 5
                            i32.const 1821456
                            i32.store
                            br 2 (;@10;)
                          end
                          call $fn_225
                          unreachable
                        end
                        local.get 5
                        local.get 3
                        i32.load
                        i32.store offset=4
                        local.get 5
                        i32.const 1821424
                        i32.store
                      end
                      local.get 7
                      i32.load
                      local.get 2
                      local.get 5
                      i32.store offset=160
                      i32.const 0
                      i32.le_s
                      br_if 1 (;@8;)
                    end
                    local.get 2
                    i32.const 0
                    i32.store offset=156
                    local.get 2
                    br 1 (;@7;)
                  end
                  local.get 2
                  local.get 4
                  local.get 2
                  i32.load
                  i32.load offset=20
                  call_indirect (type 2)
                  local.get 2
                end
                local.set 5
                local.get 7
                i32.load
                i32.const 0
                i32.le_s
                br_if 2 (;@4;)
                local.get 5
                local.get 5
                i32.load
                i32.load offset=4
                call_indirect (type 0)
                br 1 (;@5;)
              end
              local.get 7
              i32.const 7
              i32.store
            end
            i32.const 0
            local.set 5
          end
          local.get 4
          call $fn_336
          drop
        end
        local.get 1
        i32.const 168
        i32.add
        call $fn_268
        drop
        local.get 1
        i32.const 240
        i32.add
        global.set 0
        local.get 11
        i32.load offset=12
        i32.const 0
        i32.le_s
        i32.const 0
        local.get 5
        local.tee 2
        select
        br_if 1 (;@1;)
        local.get 2
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
          call_indirect (type 0)
          br 1 (;@2;)
        end
        local.get 3
        if  ;; label = @3
          local.get 3
          i32.load
          call $fn_367
          local.get 3
          i32.load offset=144
          call $fn_305
          local.get 3
          call $fn_222
        end
      end
      local.get 11
      i32.const 0
      i32.store offset=12
      local.get 0
      local.get 14
      local.get 0
      i32.load
      i32.load offset=20
      call_indirect (type 3)
      local.tee 2
      if  ;; label = @2
        block  ;; label = @3
          block (result i32)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 14
                        i32.const 17
                        i32.sub
                        br_table 5 (;@5;) 4 (;@6;) 7 (;@3;) 5 (;@5;) 7 (;@3;) 5 (;@5;) 3 (;@7;) 1 (;@9;) 7 (;@3;) 7 (;@3;) 7 (;@3;) 2 (;@8;) 7 (;@3;) 7 (;@3;) 7 (;@3;) 7 (;@3;) 7 (;@3;) 7 (;@3;) 7 (;@3;) 7 (;@3;) 7 (;@3;) 0 (;@10;) 7 (;@3;)
                      end
                      i32.const 768
                      call $fn_228
                      local.tee 1
                      i32.eqz
                      br_if 6 (;@3;)
                      global.get 0
                      i32.const 240
                      i32.sub
                      local.tee 0
                      global.set 0
                      local.get 1
                      i32.const 1821584
                      i32.store
                      local.get 1
                      i32.const 1820956
                      i32.store
                      local.get 1
                      i32.const 4
                      i32.add
                      call $fn_527
                      drop
                      local.get 1
                      i32.const 1820992
                      i32.store
                      local.get 1
                      i32.const 156
                      i32.add
                      call $fn_527
                      local.set 5
                      local.get 1
                      i32.const 308
                      i32.add
                      call $fn_527
                      local.set 3
                      local.get 1
                      i32.const 460
                      i32.add
                      call $fn_527
                      local.set 7
                      local.get 1
                      i32.const 612
                      i32.add
                      call $fn_527
                      local.set 4
                      local.get 1
                      local.get 2
                      i32.store offset=764
                      local.get 0
                      i32.const 27
                      i32.store offset=84
                      local.get 0
                      i32.const 700002
                      i32.store offset=80
                      local.get 0
                      i32.const 2
                      i32.store16 offset=20
                      local.get 0
                      i32.const 943520
                      i32.store offset=16
                      local.get 0
                      local.get 0
                      i64.load offset=80 align=4
                      i64.store offset=8
                      local.get 0
                      i32.const 16
                      i32.add
                      local.tee 10
                      local.get 0
                      i32.const 8
                      i32.add
                      call $fn_685
                      local.get 0
                      i32.const 80
                      i32.add
                      local.get 10
                      local.get 11
                      i32.const 12
                      i32.add
                      local.tee 8
                      call $fn_1978
                      local.set 2
                      local.get 10
                      call $fn_268
                      drop
                      local.get 8
                      i32.load
                      i32.const 0
                      i32.le_s
                      if  ;; label = @10
                        local.get 1
                        local.get 2
                        local.get 1
                        i32.load
                        i32.load offset=20
                        call_indirect (type 2)
                      end
                      local.get 0
                      i32.const 33
                      i32.store offset=236
                      local.get 0
                      i32.const 700058
                      i32.store offset=232
                      local.get 0
                      i32.const 2
                      i32.store16 offset=20
                      local.get 0
                      i32.const 943520
                      i32.store offset=16
                      local.get 0
                      local.get 0
                      i64.load offset=232 align=4
                      i64.store
                      local.get 0
                      i32.const 16
                      i32.add
                      local.tee 10
                      local.get 0
                      call $fn_685
                      local.get 4
                      local.get 10
                      local.get 8
                      call $fn_1193
                      local.get 10
                      call $fn_268
                      drop
                      local.get 4
                      i32.const 32
                      call $fn_683
                      local.get 5
                      local.get 2
                      call $fn_1988
                      local.get 5
                      i32.const 3633
                      call $fn_4960
                      local.get 5
                      i32.const 3648
                      i32.const 3652
                      call $fn_4961
                      local.get 3
                      i32.const 3585
                      i32.const 3630
                      call $fn_538
                      drop
                      local.get 3
                      i32.const 3648
                      i32.const 3652
                      call $fn_538
                      drop
                      local.get 7
                      i32.const 3631
                      call $fn_683
                      local.get 7
                      i32.const 3654
                      call $fn_683
                      local.get 4
                      call $fn_640
                      drop
                      local.get 5
                      call $fn_640
                      drop
                      local.get 3
                      call $fn_640
                      drop
                      local.get 7
                      call $fn_640
                      drop
                      local.get 2
                      call $fn_336
                      drop
                      local.get 0
                      i32.const 240
                      i32.add
                      global.set 0
                      local.get 1
                      br 5 (;@4;)
                    end
                    i32.const 616
                    call $fn_228
                    local.tee 1
                    i32.eqz
                    br_if 5 (;@3;)
                    global.get 0
                    i32.const 240
                    i32.sub
                    local.tee 0
                    global.set 0
                    local.get 1
                    i32.const 1821584
                    i32.store
                    local.get 1
                    i32.const 1820956
                    i32.store
                    local.get 1
                    i32.const 4
                    i32.add
                    call $fn_527
                    drop
                    local.get 1
                    i32.const 1821028
                    i32.store
                    local.get 1
                    i32.const 156
                    i32.add
                    call $fn_527
                    local.set 3
                    local.get 1
                    i32.const 308
                    i32.add
                    call $fn_527
                    local.set 5
                    local.get 1
                    i32.const 460
                    i32.add
                    call $fn_527
                    local.set 7
                    local.get 1
                    local.get 2
                    i32.store offset=612
                    local.get 0
                    i32.const 27
                    i32.store offset=84
                    local.get 0
                    i32.const 700126
                    i32.store offset=80
                    local.get 0
                    i32.const 2
                    i32.store16 offset=20
                    local.get 0
                    i32.const 943520
                    i32.store offset=16
                    local.get 0
                    local.get 0
                    i64.load offset=80 align=4
                    i64.store offset=8
                    local.get 0
                    i32.const 16
                    i32.add
                    local.tee 4
                    local.get 0
                    i32.const 8
                    i32.add
                    call $fn_685
                    local.get 0
                    i32.const 80
                    i32.add
                    local.get 4
                    local.get 11
                    i32.const 12
                    i32.add
                    local.tee 10
                    call $fn_1978
                    local.set 2
                    local.get 4
                    call $fn_268
                    drop
                    local.get 10
                    i32.load
                    i32.const 0
                    i32.le_s
                    if  ;; label = @9
                      local.get 1
                      local.get 2
                      local.get 1
                      i32.load
                      i32.load offset=20
                      call_indirect (type 2)
                    end
                    local.get 0
                    i32.const 33
                    i32.store offset=236
                    local.get 0
                    i32.const 700182
                    i32.store offset=232
                    local.get 0
                    i32.const 2
                    i32.store16 offset=20
                    local.get 0
                    i32.const 943520
                    i32.store offset=16
                    local.get 0
                    local.get 0
                    i64.load offset=232 align=4
                    i64.store
                    local.get 0
                    i32.const 16
                    i32.add
                    local.tee 4
                    local.get 0
                    call $fn_685
                    local.get 7
                    local.get 4
                    local.get 10
                    call $fn_1193
                    local.get 4
                    call $fn_268
                    drop
                    local.get 7
                    i32.const 32
                    call $fn_683
                    local.get 3
                    local.get 2
                    call $fn_1988
                    local.get 3
                    i32.const 3776
                    i32.const 3780
                    call $fn_4961
                    local.get 5
                    i32.const 3713
                    i32.const 3758
                    call $fn_538
                    drop
                    local.get 5
                    i32.const 3804
                    i32.const 3805
                    call $fn_538
                    drop
                    local.get 5
                    i32.const 3776
                    i32.const 3780
                    call $fn_538
                    drop
                    local.get 7
                    call $fn_640
                    drop
                    local.get 3
                    call $fn_640
                    drop
                    local.get 5
                    call $fn_640
                    drop
                    local.get 2
                    call $fn_336
                    drop
                    local.get 0
                    i32.const 240
                    i32.add
                    global.set 0
                    local.get 1
                    br 4 (;@4;)
                  end
                  i32.const 616
                  call $fn_228
                  local.tee 1
                  i32.eqz
                  br_if 4 (;@3;)
                  global.get 0
                  i32.const 96
                  i32.sub
                  local.tee 0
                  global.set 0
                  local.get 1
                  i32.const 1821584
                  i32.store
                  local.get 1
                  i32.const 1820956
                  i32.store
                  local.get 1
                  i32.const 4
                  i32.add
                  call $fn_527
                  drop
                  local.get 1
                  i32.const 1821064
                  i32.store
                  local.get 1
                  i32.const 156
                  i32.add
                  call $fn_527
                  local.set 5
                  local.get 1
                  i32.const 308
                  i32.add
                  call $fn_527
                  local.set 7
                  local.get 1
                  i32.const 460
                  i32.add
                  call $fn_527
                  local.set 3
                  local.get 1
                  local.get 2
                  i32.store offset=612
                  local.get 7
                  i32.const 4096
                  i32.const 4138
                  call $fn_538
                  drop
                  local.get 0
                  i32.const 27
                  i32.store offset=92
                  local.get 0
                  i32.const 700250
                  i32.store offset=88
                  local.get 0
                  i32.const 2
                  i32.store16 offset=28
                  local.get 0
                  i32.const 943520
                  i32.store offset=24
                  local.get 0
                  local.get 0
                  i64.load offset=88 align=4
                  i64.store offset=16
                  local.get 0
                  i32.const 24
                  i32.add
                  local.tee 2
                  local.get 0
                  i32.const 16
                  i32.add
                  call $fn_685
                  local.get 5
                  local.get 2
                  local.get 11
                  i32.const 12
                  i32.add
                  local.tee 4
                  call $fn_1193
                  local.get 2
                  call $fn_268
                  drop
                  local.get 0
                  i32.const 33
                  i32.store offset=92
                  local.get 0
                  i32.const 700306
                  i32.store offset=88
                  local.get 0
                  i32.const 2
                  i32.store16 offset=28
                  local.get 0
                  i32.const 943520
                  i32.store offset=24
                  local.get 0
                  local.get 0
                  i64.load offset=88 align=4
                  i64.store offset=8
                  local.get 2
                  local.get 0
                  i32.const 8
                  i32.add
                  call $fn_685
                  local.get 3
                  local.get 2
                  local.get 4
                  call $fn_1193
                  local.get 2
                  call $fn_268
                  drop
                  local.get 3
                  i32.const 32
                  call $fn_683
                  local.get 4
                  i32.load
                  i32.const 0
                  i32.le_s
                  if  ;; label = @8
                    local.get 1
                    local.get 5
                    local.get 1
                    i32.load
                    i32.load offset=20
                    call_indirect (type 2)
                  end
                  local.get 3
                  call $fn_640
                  drop
                  local.get 5
                  call $fn_640
                  drop
                  local.get 7
                  call $fn_640
                  drop
                  local.get 0
                  i32.const 96
                  i32.add
                  global.set 0
                  local.get 1
                  br 3 (;@4;)
                end
                i32.const 616
                call $fn_228
                local.tee 1
                i32.eqz
                br_if 3 (;@3;)
                global.get 0
                i32.const 240
                i32.sub
                local.tee 0
                global.set 0
                local.get 1
                i32.const 1821584
                i32.store
                local.get 1
                i32.const 1820956
                i32.store
                local.get 1
                i32.const 4
                i32.add
                call $fn_527
                drop
                local.get 1
                i32.const 1821100
                i32.store
                local.get 1
                i32.const 156
                i32.add
                call $fn_527
                local.set 5
                local.get 1
                i32.const 308
                i32.add
                call $fn_527
                local.set 7
                local.get 1
                i32.const 460
                i32.add
                call $fn_527
                local.set 3
                local.get 1
                local.get 2
                i32.store offset=612
                local.get 0
                i32.const 27
                i32.store offset=84
                local.get 0
                i32.const 700374
                i32.store offset=80
                local.get 0
                i32.const 2
                i32.store16 offset=20
                local.get 0
                i32.const 943520
                i32.store offset=16
                local.get 0
                local.get 0
                i64.load offset=80 align=4
                i64.store offset=8
                local.get 0
                i32.const 16
                i32.add
                local.tee 4
                local.get 0
                i32.const 8
                i32.add
                call $fn_685
                local.get 0
                i32.const 80
                i32.add
                local.get 4
                local.get 11
                i32.const 12
                i32.add
                local.tee 10
                call $fn_1978
                local.set 2
                local.get 4
                call $fn_268
                drop
                local.get 10
                i32.load
                i32.const 0
                i32.le_s
                if  ;; label = @7
                  local.get 1
                  local.get 2
                  local.get 1
                  i32.load
                  i32.load offset=20
                  call_indirect (type 2)
                end
                local.get 0
                i32.const 33
                i32.store offset=236
                local.get 0
                i32.const 700430
                i32.store offset=232
                local.get 0
                i32.const 2
                i32.store16 offset=20
                local.get 0
                i32.const 943520
                i32.store offset=16
                local.get 0
                local.get 0
                i64.load offset=232 align=4
                i64.store
                local.get 0
                i32.const 16
                i32.add
                local.tee 4
                local.get 0
                call $fn_685
                local.get 3
                local.get 4
                local.get 10
                call $fn_1193
                local.get 4
                call $fn_268
                drop
                local.get 3
                i32.const 32
                call $fn_683
                local.get 5
                local.get 2
                call $fn_1988
                local.get 7
                i32.const 6016
                i32.const 6067
                call $fn_538
                drop
                local.get 5
                i32.const 6098
                call $fn_4960
                local.get 3
                call $fn_640
                drop
                local.get 5
                call $fn_640
                drop
                local.get 7
                call $fn_640
                drop
                local.get 2
                call $fn_336
                drop
                local.get 0
                i32.const 240
                i32.add
                global.set 0
                local.get 1
                br 2 (;@4;)
              end
              i32.const 684
              call $fn_228
              local.tee 0
              i32.eqz
              br_if 2 (;@3;)
              local.get 0
              local.get 2
              i32.const 0
              local.get 11
              i32.const 12
              i32.add
              call $fn_4914
              br 1 (;@4;)
            end
            i32.const 684
            call $fn_228
            local.tee 0
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            local.get 2
            i32.const 1
            local.get 11
            i32.const 12
            i32.add
            call $fn_4914
          end
          local.set 2
          local.get 11
          i32.load offset=12
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
        end
        local.get 2
        local.get 2
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      i32.const 0
      local.set 2
    end
    local.get 11
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 8682
  ;; Initial table slot: 4151
  (func $fn_8682 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 0
    i32.store offset=12
    i32.const 1858100
    call $fn_409
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      br_if 0 (;@1;)
      i32.const 24
      call $fn_228
      local.tee 4
      i32.eqz
      if  ;; label = @2
        local.get 3
        i32.const 7
        i32.store offset=12
        br 1 (;@1;)
      end
      local.get 4
      i32.const 3850
      local.get 3
      i32.const 12
      i32.add
      call $fn_3189
      local.set 4
      local.get 3
      i32.load offset=12
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 0
        local.get 4
        i32.store offset=4
        br 1 (;@1;)
      end
      local.get 4
      local.get 4
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    i32.const 1858124
    i32.atomic.load
    drop
    local.get 3
    i32.load offset=12
    i32.const 0
    i32.le_s
    if  ;; label = @1
      i32.const 1858132
      call $fn_409
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        i32.load offset=4
        local.tee 4
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          loop  ;; label = @4
            local.get 0
            i32.load offset=4
            local.set 7
            i32.const 0
            local.set 5
            block  ;; label = @5
              local.get 4
              i32.const 1
              i32.sub
              local.tee 6
              i32.const 0
              i32.lt_s
              br_if 0 (;@5;)
              local.get 6
              local.get 7
              i32.load offset=4
              i32.ge_s
              br_if 0 (;@5;)
              local.get 7
              i32.load offset=12
              local.get 6
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.set 5
            end
            local.get 5
            if  ;; label = @5
              local.get 5
              local.get 1
              local.get 2
              local.get 5
              i32.load
              i32.load offset=12
              call_indirect (type 5)
              br_if 3 (;@2;)
            end
            local.get 4
            i32.const 1
            i32.gt_u
            local.get 6
            local.set 4
            br_if 0 (;@4;)
          end
        end
        block  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          local.get 0
          i32.load
          i32.load offset=16
          call_indirect (type 5)
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=4
          local.tee 0
          i32.load offset=16
          if  ;; label = @4
            local.get 0
            local.get 1
            local.get 3
            i32.const 12
            i32.add
            call $fn_902
            br 1 (;@3;)
          end
          local.get 0
          local.get 1
          local.get 3
          i32.const 12
          i32.add
          call $fn_1332
        end
        local.get 1
        i32.const 0
        local.get 3
        i32.load offset=12
        i32.const 0
        i32.le_s
        select
        local.set 5
      end
      i32.const 1858156
      i32.atomic.load
      drop
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 5)
  ;; Function 8683
  ;; Initial table slot: 4150
  (func $fn_8683 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1821644
    i32.store
    local.get 0
    i32.load offset=4
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    call $fn_222)
  ;; Function 8684
  ;; Initial table slot: 4149
  (func $fn_8684 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1821644
    i32.store
    local.get 0
    i32.load offset=4
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 8685
  ;; Public source: icu::UnhandledEngine::handleCharacter(int) | third_party/externals/icu/source/common/brkeng.cpp | match: likely
  ;; Initial table slot: 4148
  (func $fn_8685 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 2
      i32.eqz
      if  ;; label = @2
        i32.const 152
        call $fn_228
        local.tee 2
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store offset=4
          br 2 (;@1;)
        end
        local.get 0
        local.get 2
        call $fn_527
        local.tee 2
        i32.store offset=4
      end
      local.get 2
      local.get 1
      call $fn_405
      br_if 0 (;@1;)
      local.get 3
      i32.const 0
      i32.store offset=12
      local.get 1
      i32.const 4106
      call $fn_2412
      local.set 1
      local.get 0
      i32.load offset=4
      i32.const 4106
      local.get 1
      local.get 3
      i32.const 12
      i32.add
      call $fn_1977
      drop
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 8686
  ;; Public source: icu::UnhandledEngine::findBreaks(UText*, int, int, icu::UVector32&, signed char, UErrorCode&) const | third_party/externals/icu/source/common/brkeng.cpp | match: exact
  ;; Initial table slot: 4147
  (func $fn_8686 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    block  ;; label = @1
      local.get 6
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i64.extend_i32_s
      call $fn_297
      local.get 1
      call $fn_750
      local.set 6
      local.get 3
      block (result i64)  ;; label = @2
        local.get 1
        i32.load offset=40
        local.tee 2
        local.get 1
        i32.load offset=28
        i32.le_s
        if  ;; label = @3
          local.get 1
          i64.load offset=32
          local.get 2
          i64.extend_i32_s
          i64.add
          br 1 (;@2;)
        end
        local.get 1
        local.get 1
        i32.load offset=52
        i32.load offset=40
        call_indirect (type 16)
      end
      i32.wrap_i64
      i32.le_s
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        i32.load offset=4
        local.get 6
        call $fn_405
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        call $fn_401
        drop
        local.get 1
        call $fn_750
        local.set 6
        local.get 3
        block (result i64)  ;; label = @3
          local.get 1
          i32.load offset=40
          local.tee 2
          local.get 1
          i32.load offset=28
          i32.le_s
          if  ;; label = @4
            local.get 1
            i64.load offset=32
            local.get 2
            i64.extend_i32_s
            i64.add
            br 1 (;@3;)
          end
          local.get 1
          local.get 1
          i32.load offset=52
          i32.load offset=40
          call_indirect (type 16)
        end
        i32.wrap_i64
        i32.gt_s
        br_if 0 (;@2;)
      end
    end
    i32.const 0)
  ;; Function 8687
  ;; Public source: icu::UnhandledEngine::handles(int, char const*) const | third_party/externals/icu/source/common/brkeng.cpp | match: exact
  ;; Initial table slot: 4146
  (func $fn_8687 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    i32.load offset=4
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    local.get 1
    call $fn_405
    i32.const 0
    i32.ne)
  ;; Function 8688
  ;; Public source: icu::UnhandledEngine::~UnhandledEngine() | match: exact
  ;; Initial table slot: 4145
  (func $fn_8688 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1821612
    i32.store
    local.get 0
    i32.load offset=4
    local.tee 1
    if  ;; label = @1
      local.get 1
      call $fn_336
      call $fn_222
    end
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    call $fn_222)
  ;; Function 8689
  ;; Public source: icu::UnhandledEngine::~UnhandledEngine() | third_party/externals/icu/source/common/brkeng.cpp | match: exact
  ;; Initial table slot: 4144
  (func $fn_8689 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1821612
    i32.store
    local.get 0
    i32.load offset=4
    local.tee 1
    if  ;; label = @1
      local.get 1
      call $fn_336
      call $fn_222
    end
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0)
  ;; Function 8690
  ;; Public source: icu::BytesDictionaryMatcher::matches(UText*, int, int, int*, int*, int*, int*) const | third_party/externals/icu/source/common/dictionarydata.cpp | match: likely
  ;; Initial table slot: 4140
  (func $fn_8690 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 11
    global.set 0
    local.get 0
    i32.load offset=4
    local.set 9
    local.get 11
    i32.const -1
    i32.store offset=12
    local.get 11
    local.get 9
    i32.store offset=8
    local.get 11
    local.get 9
    i32.store offset=4
    local.get 11
    i32.const 0
    i32.store
    block (result i64)  ;; label = @1
      local.get 1
      i32.load offset=40
      local.tee 8
      local.get 1
      i32.load offset=28
      i32.le_s
      if  ;; label = @2
        local.get 1
        i64.load offset=32
        local.get 8
        i64.extend_i32_s
        i64.add
        br 1 (;@1;)
      end
      local.get 1
      local.get 1
      i32.load offset=52
      i32.load offset=40
      call_indirect (type 16)
    end
    local.set 15
    block  ;; label = @1
      local.get 1
      call $fn_401
      local.tee 8
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 15
      i32.wrap_i64
      local.set 14
      block  ;; label = @2
        local.get 0
        i32.load offset=8
        local.tee 13
        i32.const 2130706432
        i32.and
        i32.const 16777216
        i32.ne
        if  ;; label = @3
          local.get 8
          local.set 10
          br 1 (;@2;)
        end
        i32.const 255
        local.set 10
        block  ;; label = @3
          block  ;; label = @4
            local.get 8
            i32.const 8204
            i32.sub
            br_table 0 (;@4;) 2 (;@2;) 1 (;@3;)
          end
          i32.const 254
          local.set 10
          br 1 (;@2;)
        end
        i32.const -1
        local.get 8
        local.get 13
        i32.const 2097151
        i32.and
        i32.sub
        local.tee 10
        local.get 10
        i32.const 253
        i32.gt_u
        select
        local.set 10
      end
      local.get 11
      i32.const -1
      i32.store offset=12
      block (result i32)  ;; label = @2
        local.get 10
        i32.const 23
        i32.shr_u
        i32.const 256
        i32.and
        local.get 10
        i32.add
        local.set 13
        local.get 9
        local.tee 10
        i32.const 1
        i32.add
        local.set 9
        block  ;; label = @3
          block  ;; label = @4
            local.get 10
            i32.load8_u
            local.tee 8
            i32.const 15
            i32.gt_u
            if  ;; label = @5
              loop  ;; label = @6
                local.get 8
                i32.const 31
                i32.le_u
                if  ;; label = @7
                  local.get 13
                  local.get 9
                  i32.load8_u
                  i32.ne
                  br_if 3 (;@4;)
                  local.get 11
                  local.get 10
                  local.tee 9
                  i32.const 2
                  i32.add
                  i32.store offset=8
                  local.get 11
                  local.get 8
                  i32.const 17
                  i32.sub
                  i32.store offset=12
                  i32.const 1
                  local.set 10
                  local.get 8
                  i32.const 16
                  i32.ne
                  br_if 4 (;@3;)
                  local.get 9
                  i32.load8_u offset=2
                  local.tee 9
                  i32.const 32
                  i32.lt_u
                  br_if 4 (;@3;)
                  local.get 9
                  i32.const 1
                  i32.and
                  i32.const 3
                  i32.xor
                  br 5 (;@2;)
                end
                local.get 8
                i32.const 1
                i32.and
                br_if 2 (;@4;)
                block (result i32)  ;; label = @7
                  local.get 9
                  local.get 8
                  i32.const 162
                  i32.lt_u
                  br_if 0 (;@7;)
                  drop
                  local.get 10
                  i32.const 2
                  i32.add
                  local.get 8
                  i32.const 215
                  i32.le_u
                  br_if 0 (;@7;)
                  drop
                  local.get 10
                  i32.const 3
                  i32.add
                  local.get 8
                  i32.const 251
                  i32.le_u
                  br_if 0 (;@7;)
                  drop
                  local.get 9
                  local.get 8
                  i32.const 1
                  i32.shr_u
                  i32.const 1
                  i32.and
                  i32.add
                  i32.const 3
                  i32.add
                end
                local.tee 10
                i32.const 1
                i32.add
                local.set 9
                local.get 10
                i32.load8_u
                local.tee 8
                i32.const 16
                i32.ge_u
                br_if 0 (;@6;)
              end
            end
            local.get 11
            local.get 9
            local.get 8
            local.get 13
            call $fn_5011
            br 2 (;@2;)
          end
          i32.const 0
          local.set 10
          local.get 11
          i32.const 0
          i32.store offset=8
        end
        local.get 10
      end
      local.set 9
      block (result i64)  ;; label = @2
        local.get 1
        i32.load offset=40
        local.tee 10
        local.get 1
        i32.load offset=28
        i32.le_s
        if  ;; label = @3
          local.get 1
          i64.load offset=32
          local.get 10
          i64.extend_i32_s
          i64.add
          br 1 (;@2;)
        end
        local.get 1
        local.get 1
        i32.load offset=52
        i32.load offset=40
        call_indirect (type 16)
      end
      i32.wrap_i64
      local.get 14
      i32.sub
      local.set 8
      block  ;; label = @2
        local.get 9
        i32.const 1
        i32.le_s
        if  ;; label = @3
          local.get 9
          br_if 1 (;@2;)
          i32.const 1
          local.set 10
          br 2 (;@1;)
        end
        i32.const 1
        local.set 10
        block  ;; label = @3
          local.get 3
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 6
          if  ;; label = @4
            local.get 6
            local.get 11
            i32.load offset=8
            local.tee 12
            i32.const 1
            i32.add
            local.get 12
            i32.load8_u
            i32.const 1
            i32.shr_u
            call $fn_1019
            i32.store
          end
          local.get 4
          if  ;; label = @4
            local.get 4
            local.get 8
            i32.store
          end
          i32.const 1
          local.set 12
          local.get 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.const 1
          i32.store
        end
        local.get 9
        i32.const 2
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 2
      local.get 8
      i32.le_s
      if  ;; label = @2
        i32.const 1
        local.set 10
        br 1 (;@1;)
      end
      i32.const 1
      local.set 10
      local.get 1
      call $fn_401
      local.tee 9
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      loop  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=8
          local.tee 13
          i32.const 2130706432
          i32.and
          i32.const 16777216
          i32.ne
          if  ;; label = @4
            local.get 9
            local.set 8
            br 1 (;@3;)
          end
          i32.const 255
          local.set 8
          block  ;; label = @4
            block  ;; label = @5
              local.get 9
              i32.const 8204
              i32.sub
              br_table 0 (;@5;) 2 (;@3;) 1 (;@4;)
            end
            i32.const 254
            local.set 8
            br 1 (;@3;)
          end
          i32.const -1
          local.get 9
          local.get 13
          i32.const 2097151
          i32.and
          i32.sub
          local.tee 9
          local.get 9
          i32.const 253
          i32.gt_u
          select
          local.set 8
        end
        local.get 10
        i32.const 1
        i32.add
        local.set 10
        local.get 11
        local.get 8
        call $fn_664
        local.set 9
        block (result i64)  ;; label = @3
          local.get 1
          i32.load offset=40
          local.tee 8
          local.get 1
          i32.load offset=28
          i32.le_s
          if  ;; label = @4
            local.get 1
            i64.load offset=32
            local.get 8
            i64.extend_i32_s
            i64.add
            br 1 (;@3;)
          end
          local.get 1
          local.get 1
          i32.load offset=52
          i32.load offset=40
          call_indirect (type 16)
        end
        i32.wrap_i64
        local.get 14
        i32.sub
        local.set 8
        block  ;; label = @3
          local.get 9
          i32.const 2
          i32.ge_s
          if  ;; label = @4
            local.get 3
            local.get 12
            i32.gt_s
            if  ;; label = @5
              local.get 6
              if  ;; label = @6
                local.get 6
                local.get 12
                i32.const 2
                i32.shl
                i32.add
                local.get 11
                i32.load offset=8
                local.tee 13
                i32.const 1
                i32.add
                local.get 13
                i32.load8_u
                i32.const 1
                i32.shr_u
                call $fn_1019
                i32.store
              end
              local.get 4
              if  ;; label = @6
                local.get 4
                local.get 12
                i32.const 2
                i32.shl
                i32.add
                local.get 8
                i32.store
              end
              local.get 5
              if  ;; label = @6
                local.get 5
                local.get 12
                i32.const 2
                i32.shl
                i32.add
                local.get 10
                i32.store
              end
              local.get 12
              i32.const 1
              i32.add
              local.set 12
            end
            local.get 9
            i32.const 2
            i32.ne
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
          local.get 9
          i32.eqz
          br_if 2 (;@1;)
        end
        local.get 2
        local.get 8
        i32.le_s
        br_if 1 (;@1;)
        local.get 1
        call $fn_401
        local.tee 9
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
      end
    end
    local.get 7
    if  ;; label = @1
      local.get 7
      local.get 10
      i32.store
    end
    local.get 11
    call $fn_818
    drop
    local.get 11
    i32.const 16
    i32.add
    global.set 0
    local.get 12)
  ;; Function 8691
  ;; Public source: void (anonymous namespace)::downsample_2_2<(anonymous namespace)::ColorTypeFilter_16161616>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 172
  (func $fn_8691 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128 i64 i64 i64 i64)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.set 6
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 4
          i32.lt_u
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          local.get 1
          local.get 3
          i32.const 4
          i32.shl
          i32.add
          local.tee 2
          i32.add
          i32.lt_u
          local.get 6
          local.get 0
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          local.tee 4
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          i32.lt_u
          local.get 1
          local.get 4
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 6
          local.get 3
          i32.const 2147483646
          i32.and
          local.tee 5
          i32.const 4
          i32.shl
          local.tee 2
          i32.add
          local.set 4
          local.get 1
          local.get 2
          i32.add
          local.set 2
          loop  ;; label = @4
            local.get 0
            local.get 7
            i32.const 3
            i32.shl
            i32.add
            local.get 1
            local.get 7
            i32.const 4
            i32.shl
            local.tee 8
            i32.add
            local.tee 9
            v128.load align=8
            local.tee 10
            local.get 9
            v128.load offset=16 align=8
            local.tee 11
            i8x16.shuffle 8 9 10 11 12 13 14 15 24 25 26 27 28 29 30 31
            local.tee 14
            i32.const 32
            i64x2.shr_u
            v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
            v128.and
            local.get 10
            local.get 11
            i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
            local.tee 15
            i32.const 32
            i64x2.shr_u
            v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
            v128.and
            i64x2.add
            local.get 6
            local.get 8
            i32.add
            local.tee 8
            v128.load align=8
            local.tee 12
            local.get 8
            v128.load offset=16 align=8
            local.tee 13
            i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
            local.tee 16
            i32.const 32
            i64x2.shr_u
            v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
            v128.and
            i64x2.add
            local.get 12
            local.get 13
            i8x16.shuffle 8 9 10 11 12 13 14 15 24 25 26 27 28 29 30 31
            local.tee 17
            i32.const 32
            i64x2.shr_u
            v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
            v128.and
            i64x2.add
            i32.const 2
            i64x2.shr_u
            local.get 14
            i32.const 48
            i64x2.shr_u
            local.get 15
            i32.const 48
            i64x2.shr_u
            i64x2.add
            local.get 16
            i32.const 48
            i64x2.shr_u
            i64x2.add
            local.get 17
            i32.const 48
            i64x2.shr_u
            i64x2.add
            i32.const 14
            i64x2.shl
            v128.const i32x4 0xffff0000 0x00000000 0xffff0000 0x00000000
            v128.and
            v128.or
            i32.const 32
            i64x2.shl
            local.get 10
            local.get 11
            i8x16.shuffle 8 9 10 11 24 25 26 27 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shr_u
            local.get 10
            local.get 11
            i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shr_u
            i32x4.add
            local.get 12
            local.get 13
            i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shr_u
            i32x4.add
            local.get 12
            local.get 13
            i8x16.shuffle 8 9 10 11 24 25 26 27 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shr_u
            i32x4.add
            i32.const 14
            i32x4.shl
            v128.const i32x4 0xffff0000 0xffff0000 0xffff0000 0xffff0000
            v128.and
            local.get 14
            v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
            v128.and
            local.get 15
            v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
            v128.and
            i64x2.add
            local.get 16
            v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
            v128.and
            i64x2.add
            local.get 17
            v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
            v128.and
            i64x2.add
            v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i32.const 2
            i32x4.shr_u
            v128.or
            i64x2.extend_low_i32x4_u
            v128.or
            v128.store align=8
            local.get 7
            i32.const 2
            i32.add
            local.tee 7
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 5
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 1
        local.set 2
        local.get 6
        local.set 4
      end
      loop  ;; label = @2
        local.get 0
        local.get 5
        i32.const 3
        i32.shl
        i32.add
        local.get 2
        i64.load offset=8
        local.tee 18
        i64.const 32
        i64.shr_u
        i64.const 65535
        i64.and
        local.get 2
        i64.load
        local.tee 19
        i64.const 32
        i64.shr_u
        i64.const 65535
        i64.and
        i64.add
        local.get 4
        i64.load
        local.tee 20
        i64.const 32
        i64.shr_u
        i64.const 65535
        i64.and
        i64.add
        local.get 4
        i64.load offset=8
        local.tee 21
        i64.const 32
        i64.shr_u
        i64.const 65535
        i64.and
        i64.add
        i64.const 2
        i64.shr_u
        local.get 18
        i64.const 48
        i64.shr_u
        local.get 19
        i64.const 48
        i64.shr_u
        i64.add
        local.get 20
        i64.const 48
        i64.shr_u
        i64.add
        local.get 21
        i64.const 48
        i64.shr_u
        i64.add
        i64.const 14
        i64.shl
        i64.const 4294901760
        i64.and
        i64.or
        i64.const 32
        i64.shl
        local.get 18
        i32.wrap_i64
        i32.const 16
        i32.shr_u
        local.get 19
        i32.wrap_i64
        i32.const 16
        i32.shr_u
        i32.add
        local.get 20
        i32.wrap_i64
        i32.const 16
        i32.shr_u
        i32.add
        local.get 21
        i32.wrap_i64
        i32.const 16
        i32.shr_u
        i32.add
        i32.const 14
        i32.shl
        i32.const -65536
        i32.and
        local.get 18
        i64.const 65535
        i64.and
        local.get 19
        i64.const 65535
        i64.and
        i64.add
        local.get 20
        i64.const 65535
        i64.and
        i64.add
        local.get 21
        i64.const 65535
        i64.and
        i64.add
        i32.wrap_i64
        i32.const 2
        i32.shr_u
        i32.or
        i64.extend_i32_u
        i64.or
        i64.store
        local.get 4
        i32.const 16
        i32.add
        local.set 4
        local.get 2
        i32.const 16
        i32.add
        local.set 2
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8692
  ;; Public source: icu::BytesDictionaryMatcher::~BytesDictionaryMatcher() | match: exact
  ;; Initial table slot: 4139
  (func $fn_8692 (type 0) (param i32)
    local.get 0
    i32.const 1821524
    i32.store
    local.get 0
    i32.load offset=12
    call $fn_507
    local.get 0
    call $fn_222)
  ;; Function 8693
  ;; Public source: icu::BytesDictionaryMatcher::~BytesDictionaryMatcher() | third_party/externals/icu/source/common/dictionarydata.cpp | match: exact
  ;; Initial table slot: 4138
  (func $fn_8693 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1821524
    i32.store
    local.get 0
    i32.load offset=12
    call $fn_507
    local.get 0)
  ;; Function 8694
  ;; Public source: icu::UCharsDictionaryMatcher::matches(UText*, int, int, int*, int*, int*, int*) const | third_party/externals/icu/source/common/dictionarydata.cpp | match: likely
  ;; Initial table slot: 4136
  (func $fn_8694 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 11
    global.set 0
    local.get 0
    i32.load offset=4
    local.set 10
    local.get 11
    i32.const -1
    i32.store offset=28
    local.get 11
    local.get 10
    i32.store offset=24
    local.get 11
    local.get 10
    i32.store offset=20
    i32.const 0
    local.set 0
    local.get 11
    i32.const 0
    i32.store offset=16
    local.get 11
    local.get 10
    i32.store offset=12
    block (result i64)  ;; label = @1
      local.get 1
      i32.load offset=40
      local.tee 8
      local.get 1
      i32.load offset=28
      i32.le_s
      if  ;; label = @2
        local.get 1
        i64.load offset=32
        local.get 8
        i64.extend_i32_s
        i64.add
        br 1 (;@1;)
      end
      local.get 1
      local.get 1
      i32.load offset=52
      i32.load offset=40
      call_indirect (type 16)
    end
    local.set 16
    block  ;; label = @1
      local.get 1
      call $fn_401
      local.tee 12
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 11
      i32.const -1
      i32.store offset=28
      block (result i32)  ;; label = @2
        local.get 11
        i32.const 16
        i32.add
        local.set 13
        local.get 10
        i32.const 2
        i32.add
        local.set 14
        local.get 10
        i32.load16_u
        local.tee 0
        i32.const 48
        i32.lt_u
        if  ;; label = @3
          local.get 13
          local.get 14
          local.get 0
          local.get 12
          call $fn_1707
          br 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.const 63
                    i32.and
                    local.tee 8
                    i32.const 47
                    i32.le_u
                    if  ;; label = @9
                      local.get 0
                      i32.const 64
                      i32.lt_u
                      if  ;; label = @10
                        local.get 0
                        local.set 8
                        br 5 (;@5;)
                      end
                      local.get 0
                      i32.extend16_s
                      i32.const 0
                      i32.lt_s
                      br_if 5 (;@4;)
                      local.get 0
                      i32.const 16448
                      i32.lt_u
                      br_if 2 (;@7;)
                      local.get 0
                      i32.const 32704
                      i32.lt_u
                      br_if 1 (;@8;)
                      local.get 13
                      local.get 10
                      i32.const 6
                      i32.add
                      local.get 8
                      local.get 12
                      call $fn_1707
                      br 7 (;@2;)
                    end
                    local.get 0
                    i32.const 64
                    i32.lt_u
                    if  ;; label = @9
                      local.get 0
                      local.set 8
                      br 4 (;@5;)
                    end
                    local.get 0
                    i32.extend16_s
                    i32.const 0
                    i32.lt_s
                    br_if 4 (;@4;)
                    local.get 0
                    i32.const 16448
                    i32.lt_u
                    br_if 3 (;@5;)
                    local.get 0
                    i32.const 32704
                    i32.lt_u
                    br_if 2 (;@6;)
                    local.get 10
                    i32.const 6
                    i32.add
                    local.set 14
                    br 3 (;@5;)
                  end
                  local.get 10
                  i32.const 4
                  i32.add
                  local.set 14
                end
                local.get 13
                local.get 14
                local.get 8
                local.get 12
                call $fn_1707
                br 4 (;@2;)
              end
              local.get 10
              i32.const 4
              i32.add
              local.set 14
            end
            local.get 12
            local.get 14
            i32.load16_u
            i32.ne
            br_if 0 (;@4;)
            local.get 13
            local.get 14
            i32.const 2
            i32.add
            i32.store offset=8
            local.get 13
            local.get 8
            i32.const 49
            i32.sub
            i32.store offset=12
            i32.const 1
            local.set 0
            local.get 8
            i32.const 48
            i32.ne
            br_if 1 (;@3;)
            local.get 14
            i32.load16_u offset=2
            local.tee 8
            i32.const 64
            i32.lt_u
            br_if 1 (;@3;)
            local.get 8
            i32.const 15
            i32.shr_u
            i32.const 3
            i32.xor
            br 2 (;@2;)
          end
          i32.const 0
          local.set 0
          local.get 13
          i32.const 0
          i32.store offset=8
        end
        local.get 0
      end
      local.set 8
      block (result i64)  ;; label = @2
        local.get 1
        i32.load offset=40
        local.tee 0
        local.get 1
        i32.load offset=28
        i32.le_s
        if  ;; label = @3
          local.get 1
          i64.load offset=32
          local.get 0
          i64.extend_i32_s
          i64.add
          br 1 (;@2;)
        end
        local.get 1
        local.get 1
        i32.load offset=52
        i32.load offset=40
        call_indirect (type 16)
      end
      i32.wrap_i64
      local.get 16
      i32.wrap_i64
      local.tee 14
      i32.sub
      local.set 10
      local.get 6
      if  ;; label = @2
        block  ;; label = @3
          local.get 8
          i32.const 1
          i32.le_s
          if  ;; label = @4
            local.get 8
            br_if 1 (;@3;)
            i32.const 1
            local.set 0
            br 3 (;@1;)
          end
          i32.const 1
          local.set 0
          block  ;; label = @4
            local.get 3
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 11
            i32.load offset=24
            local.tee 12
            i32.load16_s
            local.tee 9
            i32.const 65535
            i32.and
            local.set 13
            block  ;; label = @5
              local.get 9
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 13
                i32.const 32767
                i32.and
                local.tee 9
                i32.const 16384
                i32.lt_u
                br_if 1 (;@5;)
                local.get 9
                i32.const 32767
                i32.ne
                if  ;; label = @7
                  local.get 12
                  i32.load16_u offset=2
                  local.get 9
                  i32.const 16
                  i32.shl
                  i32.or
                  i32.const 1073741824
                  i32.sub
                  local.set 9
                  br 2 (;@5;)
                end
                local.get 12
                i32.load16_u offset=4
                local.get 12
                i32.load16_u offset=2
                i32.const 16
                i32.shl
                i32.or
                local.set 9
                br 1 (;@5;)
              end
              local.get 9
              i32.const 16448
              i32.ge_u
              if  ;; label = @6
                local.get 9
                i32.const 32704
                i32.ge_u
                if  ;; label = @7
                  local.get 12
                  i32.load16_u offset=4
                  local.get 12
                  i32.load16_u offset=2
                  i32.const 16
                  i32.shl
                  i32.or
                  local.set 9
                  br 2 (;@5;)
                end
                local.get 12
                i32.load16_u offset=2
                local.get 13
                i32.const 10
                i32.shl
                i32.const 33488896
                i32.and
                i32.or
                i32.const 16842752
                i32.sub
                local.set 9
                br 1 (;@5;)
              end
              local.get 13
              i32.const 6
              i32.shr_u
              i32.const 1
              i32.sub
              local.set 9
            end
            local.get 6
            local.get 9
            i32.store
            local.get 4
            if  ;; label = @5
              local.get 4
              local.get 10
              i32.store
            end
            i32.const 1
            local.set 9
            local.get 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.const 1
            i32.store
          end
          local.get 8
          i32.const 2
          i32.eq
          br_if 2 (;@1;)
        end
        local.get 2
        local.get 10
        i32.le_s
        if  ;; label = @3
          i32.const 1
          local.set 0
          br 2 (;@1;)
        end
        i32.const 1
        local.set 0
        local.get 1
        call $fn_401
        local.tee 8
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        loop  ;; label = @3
          local.get 0
          i32.const 1
          i32.add
          local.set 0
          local.get 11
          i32.const 16
          i32.add
          local.get 8
          call $fn_1706
          local.set 12
          block (result i64)  ;; label = @4
            local.get 1
            i32.load offset=40
            local.tee 8
            local.get 1
            i32.load offset=28
            i32.le_s
            if  ;; label = @5
              local.get 1
              i64.load offset=32
              local.get 8
              i64.extend_i32_s
              i64.add
              br 1 (;@4;)
            end
            local.get 1
            local.get 1
            i32.load offset=52
            i32.load offset=40
            call_indirect (type 16)
          end
          i32.wrap_i64
          local.get 14
          i32.sub
          local.set 15
          block  ;; label = @4
            local.get 12
            i32.const 2
            i32.ge_s
            if  ;; label = @5
              local.get 3
              local.get 9
              i32.gt_s
              if  ;; label = @6
                local.get 11
                i32.load offset=24
                local.tee 10
                i32.load16_s
                local.tee 8
                i32.const 65535
                i32.and
                local.set 13
                block  ;; label = @7
                  local.get 8
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 13
                    i32.const 32767
                    i32.and
                    local.tee 8
                    i32.const 16384
                    i32.lt_u
                    br_if 1 (;@7;)
                    local.get 8
                    i32.const 32767
                    i32.ne
                    if  ;; label = @9
                      local.get 10
                      i32.load16_u offset=2
                      local.get 8
                      i32.const 16
                      i32.shl
                      i32.or
                      i32.const 1073741824
                      i32.sub
                      local.set 8
                      br 2 (;@7;)
                    end
                    local.get 10
                    i32.load16_u offset=4
                    local.get 10
                    i32.load16_u offset=2
                    i32.const 16
                    i32.shl
                    i32.or
                    local.set 8
                    br 1 (;@7;)
                  end
                  local.get 8
                  i32.const 16447
                  i32.le_u
                  if  ;; label = @8
                    local.get 13
                    i32.const 6
                    i32.shr_u
                    i32.const 1
                    i32.sub
                    local.set 8
                    br 1 (;@7;)
                  end
                  local.get 8
                  i32.const 32703
                  i32.le_u
                  if  ;; label = @8
                    local.get 10
                    i32.load16_u offset=2
                    local.get 13
                    i32.const 10
                    i32.shl
                    i32.const 33488896
                    i32.and
                    i32.or
                    i32.const 16842752
                    i32.sub
                    local.set 8
                    br 1 (;@7;)
                  end
                  local.get 10
                  i32.load16_u offset=4
                  local.get 10
                  i32.load16_u offset=2
                  i32.const 16
                  i32.shl
                  i32.or
                  local.set 8
                end
                local.get 6
                local.get 9
                i32.const 2
                i32.shl
                local.tee 10
                i32.add
                local.get 8
                i32.store
                local.get 4
                if  ;; label = @7
                  local.get 4
                  local.get 10
                  i32.add
                  local.get 15
                  i32.store
                end
                local.get 5
                if  ;; label = @7
                  local.get 5
                  local.get 10
                  i32.add
                  local.get 0
                  i32.store
                end
                local.get 9
                i32.const 1
                i32.add
                local.set 9
              end
              local.get 12
              i32.const 2
              i32.ne
              br_if 1 (;@4;)
              br 4 (;@1;)
            end
            local.get 12
            i32.eqz
            br_if 3 (;@1;)
          end
          local.get 2
          local.get 15
          i32.le_s
          br_if 2 (;@1;)
          local.get 1
          call $fn_401
          local.tee 8
          i32.const 0
          i32.ge_s
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 4
      i32.eqz
      if  ;; label = @2
        block  ;; label = @3
          local.get 8
          i32.const 1
          i32.le_s
          if  ;; label = @4
            local.get 8
            br_if 1 (;@3;)
            i32.const 1
            local.set 0
            br 3 (;@1;)
          end
          local.get 3
          i32.const 0
          i32.gt_s
          local.set 9
          i32.const 1
          local.set 0
          block  ;; label = @4
            local.get 3
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 5
            i32.eqz
            br_if 0 (;@4;)
            i32.const 1
            local.set 9
            local.get 5
            i32.const 1
            i32.store
          end
          local.get 8
          i32.const 2
          i32.eq
          br_if 2 (;@1;)
        end
        local.get 2
        local.get 10
        i32.le_s
        if  ;; label = @3
          i32.const 1
          local.set 0
          br 2 (;@1;)
        end
        i32.const 1
        local.set 0
        local.get 1
        call $fn_401
        local.tee 8
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        loop  ;; label = @3
          local.get 0
          i32.const 1
          i32.add
          local.set 0
          local.get 11
          i32.const 16
          i32.add
          local.get 8
          call $fn_1706
          local.set 4
          block (result i64)  ;; label = @4
            local.get 1
            i32.load offset=40
            local.tee 6
            local.get 1
            i32.load offset=28
            i32.le_s
            if  ;; label = @5
              local.get 1
              i64.load offset=32
              local.get 6
              i64.extend_i32_s
              i64.add
              br 1 (;@4;)
            end
            local.get 1
            local.get 1
            i32.load offset=52
            i32.load offset=40
            call_indirect (type 16)
          end
          block  ;; label = @4
            local.get 4
            i32.const 1
            i32.le_s
            if  ;; label = @5
              local.get 4
              br_if 1 (;@4;)
              br 4 (;@1;)
            end
            local.get 3
            local.get 9
            i32.gt_s
            if  ;; label = @5
              local.get 5
              if  ;; label = @6
                local.get 5
                local.get 9
                i32.const 2
                i32.shl
                i32.add
                local.get 0
                i32.store
              end
              local.get 9
              i32.const 1
              i32.add
              local.set 9
            end
            local.get 4
            i32.const 2
            i32.eq
            br_if 3 (;@1;)
          end
          i32.wrap_i64
          local.get 14
          i32.sub
          local.get 2
          i32.ge_s
          br_if 2 (;@1;)
          local.get 1
          call $fn_401
          local.tee 8
          i32.const 0
          i32.ge_s
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 5
      if  ;; label = @2
        block  ;; label = @3
          local.get 8
          i32.const 1
          i32.le_s
          if  ;; label = @4
            local.get 8
            br_if 1 (;@3;)
            i32.const 1
            local.set 0
            br 3 (;@1;)
          end
          i32.const 1
          local.set 0
          local.get 3
          i32.const 0
          i32.le_s
          if (result i32)  ;; label = @4
            i32.const 0
          else
            local.get 4
            local.get 10
            i32.store
            local.get 5
            i32.const 1
            i32.store
            i32.const 1
          end
          local.set 9
          local.get 8
          i32.const 2
          i32.eq
          br_if 2 (;@1;)
        end
        local.get 2
        local.get 10
        i32.le_s
        if  ;; label = @3
          i32.const 1
          local.set 0
          br 2 (;@1;)
        end
        i32.const 1
        local.set 0
        local.get 1
        call $fn_401
        local.tee 8
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        loop  ;; label = @3
          local.get 0
          i32.const 1
          i32.add
          local.set 0
          local.get 11
          i32.const 16
          i32.add
          local.get 8
          call $fn_1706
          local.set 6
          block (result i64)  ;; label = @4
            local.get 1
            i32.load offset=40
            local.tee 8
            local.get 1
            i32.load offset=28
            i32.le_s
            if  ;; label = @5
              local.get 1
              i64.load offset=32
              local.get 8
              i64.extend_i32_s
              i64.add
              br 1 (;@4;)
            end
            local.get 1
            local.get 1
            i32.load offset=52
            i32.load offset=40
            call_indirect (type 16)
          end
          i32.wrap_i64
          local.get 14
          i32.sub
          local.set 8
          block  ;; label = @4
            local.get 6
            i32.const 1
            i32.le_s
            if  ;; label = @5
              local.get 6
              br_if 1 (;@4;)
              br 4 (;@1;)
            end
            local.get 3
            local.get 9
            i32.gt_s
            if  ;; label = @5
              local.get 4
              local.get 9
              i32.const 2
              i32.shl
              local.tee 10
              i32.add
              local.get 8
              i32.store
              local.get 5
              local.get 10
              i32.add
              local.get 0
              i32.store
              local.get 9
              i32.const 1
              i32.add
              local.set 9
            end
            local.get 6
            i32.const 2
            i32.eq
            br_if 3 (;@1;)
          end
          local.get 2
          local.get 8
          i32.le_s
          br_if 2 (;@1;)
          local.get 1
          call $fn_401
          local.tee 8
          i32.const 0
          i32.ge_s
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 8
        i32.const 1
        i32.le_s
        if  ;; label = @3
          local.get 8
          br_if 1 (;@2;)
          i32.const 1
          local.set 0
          br 2 (;@1;)
        end
        i32.const 1
        local.set 0
        local.get 3
        i32.const 0
        i32.le_s
        if (result i32)  ;; label = @3
          i32.const 0
        else
          local.get 4
          local.get 10
          i32.store
          i32.const 1
        end
        local.set 9
        local.get 8
        i32.const 2
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 2
      local.get 10
      i32.le_s
      if  ;; label = @2
        i32.const 1
        local.set 0
        br 1 (;@1;)
      end
      i32.const 1
      local.set 0
      local.get 1
      call $fn_401
      local.tee 8
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        i32.const 1
        i32.add
        local.set 0
        local.get 11
        i32.const 16
        i32.add
        local.get 8
        call $fn_1706
        local.set 5
        block (result i64)  ;; label = @3
          local.get 1
          i32.load offset=40
          local.tee 6
          local.get 1
          i32.load offset=28
          i32.le_s
          if  ;; label = @4
            local.get 1
            i64.load offset=32
            local.get 6
            i64.extend_i32_s
            i64.add
            br 1 (;@3;)
          end
          local.get 1
          local.get 1
          i32.load offset=52
          i32.load offset=40
          call_indirect (type 16)
        end
        i32.wrap_i64
        local.get 14
        i32.sub
        local.set 6
        block  ;; label = @3
          local.get 5
          i32.const 1
          i32.le_s
          if  ;; label = @4
            local.get 5
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
          local.get 3
          local.get 9
          i32.gt_s
          if  ;; label = @4
            local.get 4
            local.get 9
            i32.const 2
            i32.shl
            i32.add
            local.get 6
            i32.store
            local.get 9
            i32.const 1
            i32.add
            local.set 9
          end
          local.get 5
          i32.const 2
          i32.eq
          br_if 2 (;@1;)
        end
        local.get 2
        local.get 6
        i32.le_s
        br_if 1 (;@1;)
        local.get 1
        call $fn_401
        local.tee 8
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
      end
    end
    local.get 7
    if  ;; label = @1
      local.get 7
      local.get 0
      i32.store
    end
    local.get 11
    i32.const 16
    i32.add
    call $fn_818
    drop
    local.get 11
    i32.const 32
    i32.add
    global.set 0
    local.get 9)
  ;; Function 8695
  ;; Public source: icu::UCharsDictionaryMatcher::~UCharsDictionaryMatcher() | match: exact
  ;; Initial table slot: 4135
  (func $fn_8695 (type 0) (param i32)
    local.get 0
    i32.const 1821500
    i32.store
    local.get 0
    i32.load offset=8
    call $fn_507
    local.get 0
    call $fn_222)
  ;; Function 8696
  ;; Public source: icu::UCharsDictionaryMatcher::~UCharsDictionaryMatcher() | third_party/externals/icu/source/common/dictionarydata.cpp | match: exact
  ;; Initial table slot: 4134
  (func $fn_8696 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1821500
    i32.store
    local.get 0
    i32.load offset=8
    call $fn_507
    local.get 0)
  ;; Function 8697
  ;; Public source: icu::Array1D::get(int) const | third_party/externals/icu/source/common/lstmbe.cpp | match: exact
  ;; Initial table slot: 4115
  (func $fn_8697 (type 32) (param i32 i32) (result f32)
    local.get 0
    i32.load offset=8
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    f32.load)
  ;; Function 8698
  ;; Public source: icu::ConstArray2D::get(int, int) const | third_party/externals/icu/source/common/lstmbe.cpp | match: exact
  ;; Initial table slot: 4128
  (func $fn_8698 (type 49) (param i32 i32 i32) (result f32)
    local.get 0
    i32.load offset=4
    local.get 0
    i32.load offset=12
    local.get 1
    i32.mul
    i32.const 2
    i32.shl
    i32.add
    local.get 2
    i32.const 2
    i32.shl
    i32.add
    f32.load)
  ;; Function 8699
  ;; Public source: icu::ConstArray1D::get(int) const | third_party/externals/icu/source/common/lstmbe.cpp | match: exact
  ;; Initial table slot: 4123
  (func $fn_8699 (type 32) (param i32 i32) (result f32)
    local.get 0
    i32.load offset=4
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    f32.load)
