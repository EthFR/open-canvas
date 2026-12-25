  ;; Function 5000
  ;; Public source: icu::Locale::createFromName(char const*) | third_party/externals/icu/source/common/locid.cpp | match: likely
  (func $fn_5000 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 1
      if  ;; label = @2
        local.get 0
        i32.const 126303
        i32.const 0
        call $fn_482
        local.get 2
        local.get 2
        i32.const 8
        i32.add
        local.get 1
        call $fn_283
        i64.load align=4
        i64.store
        local.get 2
        i32.const 0
        call $fn_3220
        br 1 (;@1;)
      end
      i32.const 1856864
      call $fn_409
      i32.const 1856888
      i32.atomic.load
      drop
      i32.const 1856848
      i32.load
      local.tee 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 0
        i32.store offset=8
        local.get 2
        i32.const 8
        i32.add
        call $fn_1995
        local.set 1
      end
      local.get 0
      i32.const 0
      i32.store8 offset=4
      local.get 0
      i32.const 1809768
      i32.store
      local.get 0
      i32.const 4
      i32.add
      local.get 1
      i32.const 4
      i32.add
      call $fn_1478
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5001
  ;; Public source: (anonymous namespace)::isSpecialTypeCodepoints(std::__2::basic_string_view<char, std::__2::char_traits<char>>) | third_party/externals/icu/source/common/uloc_keytype.cpp | match: exact
  (func $fn_5001 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 1
    if (result i32)  ;; label = @1
      local.get 0
      local.get 1
      i32.add
      local.set 4
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load8_u
            local.tee 1
            i32.const 45
            i32.ne
            if  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.const 48
                i32.sub
                i32.const 255
                i32.and
                i32.const 10
                i32.lt_u
                br_if 0 (;@6;)
                i32.const 0
                local.set 3
                local.get 1
                i32.const 65
                i32.sub
                br_table 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 3 (;@3;)
              end
              local.get 2
              i32.const 1
              i32.add
              local.set 1
              br 1 (;@4;)
            end
            i32.const 0
            local.set 1
            i32.const 0
            local.set 3
            local.get 2
            i32.const 4
            i32.sub
            i32.const 2
            i32.gt_u
            br_if 1 (;@3;)
          end
          i32.const 1
          local.set 3
          local.get 1
          local.set 2
          local.get 0
          i32.const 1
          i32.add
          local.tee 0
          local.get 4
          i32.ne
          br_if 1 (;@2;)
        end
      end
      local.get 3
      local.get 2
      i32.const 4
      i32.sub
      i32.const 3
      i32.lt_u
      i32.and
    else
      i32.const 0
    end)
  ;; Function 5002
  ;; Public source: ulocimp_toBcpType(std::__2::basic_string_view<char, std::__2::char_traits<char>>, std::__2::basic_string_view<char, std::__2::char_traits<char>>) | third_party/externals/icu/source/common/uloc_keytype.cpp | match: exact
  (func $fn_5002 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      call $fn_2438
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1856820
      i32.load
      local.get 1
      call $fn_483
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=16
      local.get 2
      call $fn_483
      local.tee 1
      if  ;; label = @2
        local.get 0
        local.get 1
        i64.load offset=8 align=4
        i64.store align=4
        local.get 0
        i32.const 1
        i32.store8 offset=8
        return
      end
      local.get 3
      i32.load offset=20
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 2
          i32.load
          local.get 2
          i32.load offset=4
          call $fn_5001
          br_if 1 (;@2;)
        end
        block  ;; label = @3
          local.get 1
          i32.const 2
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=4
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.load
          local.tee 4
          local.get 1
          i32.add
          local.set 6
          i32.const 0
          local.set 1
          loop  ;; label = @4
            block  ;; label = @5
              local.get 4
              i32.load8_s
              local.tee 5
              i32.const 45
              i32.ne
              if  ;; label = @6
                local.get 5
                i32.const 223
                i32.and
                i32.const 65
                i32.sub
                i32.const 255
                i32.and
                i32.const 26
                i32.lt_u
                local.tee 5
                i32.eqz
                br_if 3 (;@3;)
                local.get 1
                local.get 5
                i32.add
                local.set 1
                br 1 (;@5;)
              end
              local.get 1
              i32.const 3
              i32.sub
              i32.const 0
              local.set 1
              i32.const 5
              i32.gt_u
              br_if 2 (;@3;)
            end
            local.get 4
            i32.const 1
            i32.add
            local.tee 4
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 1
          i32.const 3
          i32.sub
          i32.const 6
          i32.lt_u
          br_if 1 (;@2;)
        end
        local.get 3
        i32.load8_u offset=20
        i32.const 4
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=4
        local.tee 3
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        i32.load
        local.tee 1
        i32.load8_s
        i32.const 223
        i32.and
        i32.const 65
        i32.sub
        i32.const 255
        i32.and
        i32.const 26
        i32.ge_u
        br_if 1 (;@1;)
        local.get 3
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        local.get 1
        i32.load8_s offset=1
        i32.const 223
        i32.and
        i32.const 65
        i32.sub
        i32.const 255
        i32.and
        i32.const 26
        i32.ge_u
        br_if 1 (;@1;)
        local.get 3
        i32.const 2
        i32.eq
        br_if 1 (;@1;)
        local.get 1
        local.get 3
        i32.add
        local.set 4
        local.get 1
        i32.const 2
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 1
          i32.load8_u
          i32.const 223
          i32.and
          i32.const 90
          i32.ne
          br_if 2 (;@1;)
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        i32.const 6
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 2
      i64.load align=4
      i64.store align=4
      local.get 0
      i32.const 1
      i32.store8 offset=8
      return
    end
    local.get 0
    i32.const 0
    i32.store8
    local.get 0
    i32.const 0
    i32.store8 offset=8)
  ;; Function 5003
  ;; Public source: icu::FixedString* icu::MemoryPool<icu::FixedString, 8>::create<std::__2::basic_string_view<char, std::__2::char_traits<char>>&>(std::__2::basic_string_view<char, std::__2::char_traits<char>>&) | third_party/externals/icu/source/common/uloc_keytype.cpp | match: exact
  (func $fn_5003 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i64)
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 2
      local.get 0
      i32.load
      i32.eq
      if  ;; label = @2
        i32.const 32
        local.get 2
        i32.const 1
        i32.shl
        local.get 2
        i32.const 8
        i32.eq
        select
        local.tee 4
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 4
        i32.const 2
        i32.shl
        call $fn_228
        local.tee 5
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 2
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 2
          local.get 0
          i32.load offset=8
          local.tee 3
          local.get 2
          local.get 3
          i32.lt_s
          select
          local.tee 2
          local.get 4
          local.get 2
          local.get 4
          i32.lt_s
          select
          i32.const 2
          i32.shl
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          local.get 0
          i32.load offset=4
          local.get 2
          memory.copy
        end
        local.get 0
        i32.load8_u offset=12
        if  ;; label = @3
          local.get 0
          i32.load offset=4
          call $fn_214
        end
        local.get 0
        i32.const 1
        i32.store8 offset=12
        local.get 0
        local.get 4
        i32.store offset=8
        local.get 0
        local.get 5
        i32.store offset=4
      end
      block  ;; label = @2
        i32.const 4
        call $fn_228
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i64.load align=4
        local.set 6
        local.get 3
        i32.const 0
        i32.store
        local.get 6
        i64.const 4294967296
        i64.lt_u
        br_if 0 (;@2;)
        i32.const 0
        call $fn_222
        local.get 3
        local.get 6
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 1
        i32.const 1
        i32.add
        call $fn_228
        local.tee 2
        i32.store
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        if  ;; label = @3
          local.get 2
          local.get 6
          i32.wrap_i64
          local.get 1
          memory.copy
        end
        local.get 3
        i32.load
        local.get 1
        i32.add
        i32.const 0
        i32.store8
      end
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 1
      i32.add
      i32.store
      local.get 0
      i32.load offset=4
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.get 3
      i32.store
    end
    local.get 3)
  ;; Function 5004
  ;; Public source: icu::FixedString* icu::MemoryPool<icu::FixedString, 8>::create<>() | third_party/externals/icu/source/common/uloc_keytype.cpp | match: exact
  (func $fn_5004 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      local.get 0
      i32.load
      i32.eq
      if  ;; label = @2
        i32.const 32
        local.get 1
        i32.const 1
        i32.shl
        local.get 1
        i32.const 8
        i32.eq
        select
        local.tee 3
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 3
        i32.const 2
        i32.shl
        call $fn_228
        local.tee 4
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 1
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 1
          local.get 0
          i32.load offset=8
          local.tee 2
          local.get 1
          local.get 2
          i32.lt_s
          select
          local.tee 1
          local.get 3
          local.get 1
          local.get 3
          i32.lt_s
          select
          i32.const 2
          i32.shl
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          local.get 0
          i32.load offset=4
          local.get 1
          memory.copy
        end
        local.get 0
        i32.load8_u offset=12
        if  ;; label = @3
          local.get 0
          i32.load offset=4
          call $fn_214
        end
        local.get 0
        i32.const 1
        i32.store8 offset=12
        local.get 0
        local.get 3
        i32.store offset=8
        local.get 0
        local.get 4
        i32.store offset=4
      end
      i32.const 4
      call $fn_228
      local.tee 2
      if  ;; label = @2
        local.get 2
        i32.const 0
        i32.store
      end
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 1
      i32.add
      i32.store
      local.get 0
      i32.load offset=4
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.get 2
      i32.store
    end
    local.get 2)
  ;; Function 5005
  ;; Public source: icu::copyInvariantChars(icu::UnicodeString const&, icu::FixedString&, UErrorCode&) | third_party/externals/icu/source/common/fixedstring.cpp | match: close
  (func $fn_5005 (type 4) (param i32 i32 i32)
    (local i32 i32)
    local.get 2
    i32.load
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 0
      i32.load16_u offset=4
      local.tee 3
      i32.const 31
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.load
        call $fn_222
        local.get 1
        i32.const 0
        i32.store
        return
      end
      local.get 0
      i32.load offset=8
      local.set 4
      local.get 1
      i32.load
      call $fn_222
      local.get 1
      local.get 4
      local.get 3
      i32.extend16_s
      local.tee 1
      i32.const 5
      i32.shr_s
      local.get 1
      i32.const 0
      i32.lt_s
      select
      local.tee 3
      i32.const 1
      i32.add
      local.tee 4
      call $fn_228
      local.tee 1
      i32.store
      local.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 7
        i32.store
        return
      end
      local.get 0
      local.get 3
      local.get 1
      local.get 4
      call $fn_3261
      drop
    end)
  ;; Function 5006
  (func $fn_5006 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 0
        call $fn_1194
        call $fn_1477
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=4
      local.tee 4
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 2
        local.get 4
        i32.store
        local.get 0
        call $fn_1194
        call $fn_1477
        br 1 (;@1;)
      end
      local.get 6
      i32.const -64
      i32.sub
      local.get 1
      i32.const 8
      i32.add
      call $fn_283
      i64.load
      local.set 15
      local.get 6
      i32.const 0
      i32.store offset=124
      local.get 6
      i32.const 40
      i32.store offset=76
      local.get 6
      local.get 6
      i32.const 81
      i32.add
      i32.store offset=72
      local.get 6
      i32.const 0
      i32.store16 offset=80
      local.get 6
      i32.const 72
      i32.add
      local.tee 4
      local.get 15
      i32.wrap_i64
      local.get 15
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      local.get 2
      call $fn_278
      drop
      local.get 1
      i32.load8_u offset=17
      if  ;; label = @2
        local.get 4
        i32.const 45
        local.get 2
        call $fn_376
        local.get 6
        i32.const 56
        i32.add
        local.get 1
        i32.const 17
        i32.add
        call $fn_283
        local.tee 4
        i32.load
        local.get 4
        i32.load offset=4
        local.get 2
        call $fn_278
        drop
      end
      local.get 1
      i32.load8_u offset=22
      if  ;; label = @2
        local.get 6
        i32.const 72
        i32.add
        i32.const 45
        local.get 2
        call $fn_376
        local.get 6
        i32.const 48
        i32.add
        local.get 1
        i32.const 22
        i32.add
        call $fn_283
        local.tee 4
        i32.load
        local.get 4
        i32.load offset=4
        local.get 2
        call $fn_278
        drop
      end
      local.get 1
      i32.load offset=28
      if  ;; label = @2
        local.get 6
        i32.const 72
        i32.add
        i32.const 45
        local.get 2
        call $fn_376
        local.get 6
        i32.const 40
        i32.add
        local.get 1
        i32.load offset=28
        i32.load
        local.tee 4
        i32.const 126303
        local.get 4
        select
        call $fn_283
        local.tee 4
        i32.load
        local.get 4
        i32.load offset=4
        local.get 2
        call $fn_278
        drop
      end
      block  ;; label = @2
        local.get 2
        i32.load
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 0
          call $fn_1194
          call $fn_1477
          br 1 (;@2;)
        end
        local.get 6
        i32.const 4
        i32.add
        local.get 6
        i32.load offset=72
        i32.const 0
        call $fn_482
        local.set 9
        local.get 1
        i32.load offset=32
        local.tee 13
        if  ;; label = @3
          global.get 0
          i32.const 160
          i32.sub
          local.tee 3
          global.set 0
          block  ;; label = @4
            local.get 2
            i32.load
            i32.const 0
            i32.gt_s
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 13
              local.get 2
              call $fn_4999
              local.tee 11
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.load
              i32.const 0
              i32.gt_s
              br_if 0 (;@5;)
              local.get 3
              i32.const 65
              i32.add
              local.set 14
              block  ;; label = @6
                loop  ;; label = @7
                  local.get 11
                  i32.const 0
                  local.get 2
                  local.get 11
                  i32.load
                  i32.load offset=20
                  call_indirect (type 5)
                  local.tee 10
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 3
                  i32.const 48
                  i32.add
                  local.get 10
                  call $fn_283
                  i64.load
                  local.set 15
                  local.get 2
                  i32.load
                  local.get 3
                  i32.const 0
                  i32.store offset=108
                  local.get 3
                  i32.const 40
                  i32.store offset=60
                  local.get 3
                  local.get 14
                  i32.store offset=56
                  local.get 3
                  i32.const 0
                  i32.store16 offset=64
                  i32.const 0
                  i32.gt_s
                  br_if 2 (;@5;)
                  local.get 3
                  i32.const 148
                  i32.add
                  local.tee 1
                  local.get 3
                  i32.const 56
                  i32.add
                  i32.store offset=4
                  local.get 1
                  i32.const 944060
                  i32.store
                  local.get 1
                  i32.const 1810588
                  i32.store
                  local.get 3
                  local.get 15
                  i64.store offset=40
                  local.get 3
                  local.get 15
                  i64.store offset=128
                  local.get 13
                  local.get 3
                  i32.const 40
                  i32.add
                  local.get 1
                  local.get 2
                  call $fn_3215
                  local.get 2
                  i32.load
                  i32.const 0
                  i32.gt_s
                  br_if 1 (;@6;)
                  block  ;; label = @8
                    local.get 10
                    i32.const 58674
                    call $fn_235
                    br_if 0 (;@8;)
                    local.get 3
                    i32.load offset=108
                    local.tee 7
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    i32.const 0
                    local.set 4
                    local.get 3
                    i32.load offset=56
                    local.set 5
                    loop  ;; label = @9
                      local.get 5
                      local.get 5
                      i32.load8_s
                      local.tee 1
                      i32.const 95
                      i32.ne
                      if (result i32)  ;; label = @10
                        local.get 1
                        i32.const 32
                        i32.or
                        local.get 1
                        local.get 1
                        i32.const 65
                        i32.sub
                        i32.const 255
                        i32.and
                        i32.const 26
                        i32.lt_u
                        select
                      else
                        i32.const 45
                      end
                      i32.store8
                      local.get 5
                      i32.const 1
                      i32.add
                      local.set 5
                      local.get 4
                      i32.const 1
                      i32.add
                      local.tee 4
                      local.get 7
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 3
                  i32.load offset=108
                  local.set 5
                  local.get 3
                  i32.load offset=56
                  local.set 1
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 10
                          i32.load8_u offset=1
                          i32.eqz
                          if  ;; label = @12
                            local.get 10
                            i32.load8_s
                            local.tee 4
                            i32.const 32
                            i32.or
                            local.get 4
                            local.get 4
                            i32.const 65
                            i32.sub
                            i32.const 255
                            i32.and
                            i32.const 26
                            i32.lt_u
                            local.tee 7
                            select
                            local.tee 8
                            i32.const 223
                            i32.and
                            i32.const 65
                            i32.sub
                            i32.const 255
                            i32.and
                            i32.const 26
                            i32.ge_u
                            local.get 8
                            i32.const 48
                            i32.sub
                            i32.const 255
                            i32.and
                            i32.const 10
                            i32.ge_u
                            i32.and
                            br_if 4 (;@8;)
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 4
                                i32.const 32
                                i32.or
                                local.get 4
                                local.get 7
                                select
                                i32.const 255
                                i32.and
                                i32.const 116
                                i32.sub
                                br_table 4 (;@10;) 3 (;@11;) 1 (;@13;) 1 (;@13;) 0 (;@14;) 1 (;@13;)
                              end
                              local.get 1
                              local.get 5
                              call $fn_3249
                              i32.eqz
                              br_if 5 (;@8;)
                              br 4 (;@9;)
                            end
                            local.get 1
                            local.get 5
                            call $fn_5043
                            i32.eqz
                            br_if 4 (;@8;)
                            br 3 (;@9;)
                          end
                          local.get 10
                          i32.const 58674
                          call $fn_235
                          i32.eqz
                          if  ;; label = @12
                            local.get 1
                            local.get 5
                            call $fn_3248
                            i32.eqz
                            br_if 4 (;@8;)
                            br 3 (;@9;)
                          end
                          local.get 3
                          local.get 10
                          i32.store offset=140
                          local.get 3
                          local.get 10
                          call $fn_218
                          i32.store offset=144
                          local.get 3
                          local.get 3
                          i64.load offset=140 align=4
                          i64.store offset=32
                          local.get 3
                          i32.const 148
                          i32.add
                          local.get 3
                          i32.const 32
                          i32.add
                          call $fn_4985
                          local.get 3
                          local.get 10
                          i32.store offset=120
                          local.get 10
                          call $fn_218
                          local.set 4
                          local.get 3
                          local.get 1
                          i32.store offset=112
                          local.get 3
                          local.get 4
                          i32.store offset=124
                          local.get 3
                          local.get 1
                          call $fn_218
                          i32.store offset=116
                          local.get 3
                          local.get 3
                          i64.load offset=120 align=4
                          i64.store offset=24
                          local.get 3
                          local.get 3
                          i64.load offset=112 align=4
                          i64.store offset=16
                          local.get 3
                          i32.const 128
                          i32.add
                          local.get 3
                          i32.const 24
                          i32.add
                          local.get 3
                          i32.const 16
                          i32.add
                          call $fn_4984
                          local.get 3
                          i32.load8_u offset=156
                          i32.const 1
                          i32.ne
                          br_if 3 (;@8;)
                          local.get 3
                          i32.load8_u offset=136
                          i32.const 1
                          i32.and
                          i32.eqz
                          br_if 3 (;@8;)
                          local.get 3
                          i32.load offset=148
                          local.get 3
                          i32.load offset=152
                          call $fn_5042
                          i32.eqz
                          br_if 3 (;@8;)
                          local.get 3
                          i32.load offset=128
                          local.get 3
                          i32.load offset=132
                          call $fn_3248
                          i32.eqz
                          br_if 3 (;@8;)
                          br 2 (;@9;)
                        end
                        i32.const 0
                        local.set 7
                        global.get 0
                        i32.const 16
                        i32.sub
                        local.tee 8
                        global.set 0
                        local.get 8
                        i32.const 0
                        i32.store offset=12
                        block (result i32)  ;; label = @11
                          local.get 5
                          i32.const 0
                          i32.lt_s
                          if  ;; label = @12
                            local.get 1
                            call $fn_218
                            local.set 5
                          end
                          local.get 5
                          i32.const 0
                          i32.gt_s
                          if  ;; label = @12
                            local.get 1
                            local.set 4
                            loop  ;; label = @13
                              block (result i32)  ;; label = @14
                                local.get 4
                                i32.load8_u
                                i32.const 45
                                i32.eq
                                if  ;; label = @15
                                  i32.const 0
                                  local.get 8
                                  i32.const 12
                                  i32.add
                                  local.get 1
                                  local.get 7
                                  call $fn_5039
                                  i32.eqz
                                  br_if 4 (;@11;)
                                  drop
                                  local.get 4
                                  i32.const 1
                                  i32.add
                                  local.set 1
                                  i32.const 0
                                  br 1 (;@14;)
                                end
                                local.get 7
                                i32.const 1
                                i32.add
                              end
                              local.set 7
                              local.get 4
                              i32.const 1
                              i32.add
                              local.set 4
                              local.get 5
                              i32.const 1
                              i32.gt_s
                              local.get 5
                              i32.const 1
                              i32.sub
                              local.set 5
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 8
                          i32.const 12
                          i32.add
                          local.get 1
                          local.get 7
                          call $fn_5039
                          local.get 8
                          i32.load offset=12
                          i32.const 0
                          i32.ge_s
                          i32.and
                        end
                        local.get 8
                        i32.const 16
                        i32.add
                        global.set 0
                        br_if 1 (;@9;)
                        br 2 (;@8;)
                      end
                      i32.const 0
                      local.set 7
                      global.get 0
                      i32.const 16
                      i32.sub
                      local.tee 8
                      global.set 0
                      local.get 8
                      i32.const 0
                      i32.store offset=12
                      block (result i32)  ;; label = @10
                        local.get 5
                        i32.const 0
                        i32.lt_s
                        if  ;; label = @11
                          local.get 1
                          call $fn_218
                          local.set 5
                        end
                        local.get 5
                        i32.const 0
                        i32.gt_s
                        if  ;; label = @11
                          local.get 1
                          local.set 4
                          loop  ;; label = @12
                            block (result i32)  ;; label = @13
                              local.get 4
                              i32.load8_u
                              i32.const 45
                              i32.eq
                              if  ;; label = @14
                                i32.const 0
                                local.get 8
                                i32.const 12
                                i32.add
                                local.get 1
                                local.get 7
                                call $fn_5040
                                i32.eqz
                                br_if 4 (;@10;)
                                drop
                                local.get 4
                                i32.const 1
                                i32.add
                                local.set 1
                                i32.const 0
                                br 1 (;@13;)
                              end
                              local.get 7
                              i32.const 1
                              i32.add
                            end
                            local.set 7
                            local.get 4
                            i32.const 1
                            i32.add
                            local.set 4
                            local.get 5
                            i32.const 1
                            i32.gt_s
                            local.get 5
                            i32.const 1
                            i32.sub
                            local.set 5
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 8
                        i32.const 12
                        i32.add
                        local.get 1
                        local.get 7
                        call $fn_5040
                        local.get 8
                        i32.load offset=12
                        i32.const 0
                        i32.ge_s
                        i32.and
                      end
                      local.get 8
                      i32.const 16
                      i32.add
                      global.set 0
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    local.get 3
                    i32.load offset=56
                    local.set 1
                    local.get 3
                    i32.const 148
                    i32.add
                    local.get 10
                    call $fn_283
                    local.set 4
                    local.get 3
                    i32.const 128
                    i32.add
                    local.get 1
                    call $fn_283
                    local.set 1
                    local.get 3
                    local.get 4
                    i64.load align=4
                    i64.store offset=8
                    local.get 3
                    local.get 1
                    i64.load align=4
                    i64.store
                    local.get 9
                    local.get 3
                    i32.const 8
                    i32.add
                    local.get 3
                    local.get 2
                    call $fn_4998
                    local.get 2
                    i32.load
                    local.get 3
                    i32.load8_u offset=64
                    if  ;; label = @9
                      local.get 3
                      i32.load offset=56
                      call $fn_214
                    end
                    i32.const 0
                    i32.le_s
                    br_if 1 (;@7;)
                    br 3 (;@5;)
                  end
                end
                local.get 2
                i32.const 1
                i32.store
              end
              local.get 3
              i32.load8_u offset=64
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=56
              call $fn_214
            end
            local.get 11
            i32.eqz
            br_if 0 (;@4;)
            local.get 11
            local.get 11
            i32.load
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 3
          i32.const 160
          i32.add
          global.set 0
        end
        block  ;; label = @3
          local.get 2
          i32.load
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 0
            call $fn_1194
            call $fn_1477
            br 1 (;@3;)
          end
          local.get 0
          i32.const 0
          i32.store8 offset=4
          local.get 0
          i32.const 1809768
          i32.store
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 9
                  i32.load8_u offset=4
                  br_table 3 (;@4;) 2 (;@5;) 0 (;@7;) 1 (;@6;)
                end
                local.get 9
                i32.load offset=28
                local.set 1
                local.get 0
                i32.const 2
                i32.store8 offset=4
                local.get 0
                local.get 1
                i32.store offset=28
                local.get 9
                i32.const 0
                i32.store8 offset=4
                local.get 0
                local.get 9
                i32.load offset=13 align=1
                i32.store offset=13 align=1
                local.get 0
                local.get 9
                i64.load offset=5 align=1
                i64.store offset=5 align=1
                local.get 0
                local.get 9
                i32.load offset=17 align=1
                i32.store offset=17 align=1
                local.get 0
                local.get 9
                i32.load16_u offset=21 align=1
                i32.store16 offset=21 align=1
                local.get 0
                local.get 9
                i32.load offset=23 align=1
                i32.store offset=23 align=1
                br 2 (;@4;)
              end
              call $fn_225
              unreachable
            end
            local.get 0
            local.get 9
            v128.load offset=4 align=4
            v128.store offset=4 align=4
            local.get 0
            local.get 9
            v128.load offset=20 align=4
            v128.store offset=20 align=4
          end
        end
        local.get 9
        call $fn_539
        drop
      end
      local.get 6
      i32.load8_u offset=80
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.load offset=72
      call $fn_214
    end
    local.get 6
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 5007
  (func $fn_5007 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      i32.const 126303
      i32.load8_u
      local.tee 1
      if (result i32)  ;; label = @2
        loop  ;; label = @3
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          i32.const 126303
          i32.add
          i32.load8_u
          local.tee 2
          if  ;; label = @4
            local.get 1
            i32.const 255
            i32.and
            local.set 4
            local.get 2
            local.set 1
            local.get 0
            local.get 4
            call $fn_664
            i32.const 1
            i32.and
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
        end
        local.get 1
        i32.const 128
        i32.or
        i32.const 255
        i32.and
      else
        i32.const 42
      end
      local.set 2
      i32.const 0
      local.set 1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            local.get 2
            call $fn_664
            i32.const 1
            i32.sub
            br_table 2 (;@2;) 1 (;@3;) 0 (;@4;) 3 (;@1;)
          end
          i32.const 1
          return
        end
        local.get 0
        i32.load offset=8
        local.tee 0
        i32.const 1
        i32.add
        local.get 0
        i32.load8_u
        i32.const 1
        i32.shr_u
        call $fn_1019
        local.set 1
      end
      local.get 1
      return
    end
    i32.const -1)
  ;; Function 5008
  (func $fn_5008 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 208
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      local.get 7
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      i32.const 1
      local.set 9
      local.get 1
      local.get 2
      local.get 3
      call $fn_1479
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 6
      local.get 7
      local.get 3
      i32.load
      i32.load offset=32
      call_indirect (type 5)
      local.set 14
      local.get 7
      i32.load
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        i32.const 0
        local.set 9
        br 1 (;@1;)
      end
      local.get 6
      i32.load
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 1
            i32.const 12
            i32.mul
            call $fn_228
            local.tee 12
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.load
            call $fn_214
            local.get 5
            local.get 12
            i32.store
            local.get 6
            i32.load
            local.tee 5
            i32.const 0
            i32.le_s
            br_if 2 (;@2;)
            local.get 0
            i32.const 4
            i32.add
            local.set 11
            i32.const 0
            local.set 2
            br 1 (;@3;)
          end
          local.get 7
          i32.const 7
          i32.store
          i32.const 0
          local.set 9
          br 2 (;@1;)
        end
        loop  ;; label = @3
          local.get 8
          i32.const 140
          i32.add
          local.set 1
          local.get 14
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          local.tee 13
          i32.load
          local.set 5
          global.get 0
          i32.const 32
          i32.sub
          local.tee 0
          global.set 0
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;)
                end
                local.get 0
                i32.const 599866
                i32.store offset=28
                local.get 1
                i32.const 1
                local.get 0
                i32.const 28
                i32.add
                i32.const -1
                call $fn_855
                drop
                local.get 0
                local.get 0
                i32.load offset=28
                i32.store offset=12
                br 2 (;@4;)
              end
              local.get 0
              i32.const 599868
              i32.store offset=24
              local.get 1
              i32.const 1
              local.get 0
              i32.const 24
              i32.add
              i32.const -1
              call $fn_855
              drop
              local.get 0
              local.get 0
              i32.load offset=24
              i32.store offset=16
              br 1 (;@4;)
            end
            local.get 0
            local.get 5
            i32.const 16777215
            i32.and
            i32.const 19683
            i32.rem_u
            local.tee 5
            i32.const 27
            i32.div_u
            local.tee 10
            i32.const 27
            i32.rem_u
            i32.const 96
            i32.or
            i32.store8 offset=22
            local.get 0
            local.get 5
            local.get 10
            i32.const 27
            i32.mul
            i32.sub
            i32.const 96
            i32.or
            i32.store8 offset=21
            local.get 1
            local.get 0
            i32.const 21
            i32.add
            local.get 5
            i32.const 729
            i32.ge_u
            if (result i32)  ;; label = @5
              local.get 0
              local.get 5
              i32.const 729
              i32.div_u
              i32.const 96
              i32.add
              i32.store8 offset=23
              i32.const 3
            else
              i32.const 2
            end
            call $fn_2008
            drop
          end
          local.get 0
          i32.const 32
          i32.add
          global.set 0
          local.get 12
          local.get 2
          i32.const 12
          i32.mul
          i32.add
          local.tee 10
          local.get 11
          local.get 1
          local.get 7
          call $fn_3222
          i32.store
          local.get 1
          call $fn_268
          drop
          local.get 8
          i32.const 76
          i32.add
          local.set 1
          local.get 13
          i32.load
          local.set 5
          global.get 0
          i32.const 32
          i32.sub
          local.tee 0
          global.set 0
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;)
                end
                local.get 0
                i32.const 599866
                i32.store offset=28
                local.get 1
                i32.const 1
                local.get 0
                i32.const 28
                i32.add
                i32.const -1
                call $fn_855
                drop
                local.get 0
                local.get 0
                i32.load offset=28
                i32.store offset=12
                br 2 (;@4;)
              end
              local.get 0
              i32.const 599878
              i32.store offset=24
              local.get 1
              i32.const 1
              local.get 0
              i32.const 24
              i32.add
              i32.const -1
              call $fn_855
              drop
              local.get 0
              local.get 0
              i32.load offset=24
              i32.store offset=16
              br 1 (;@4;)
            end
            local.get 5
            i32.const 24
            i32.shr_u
            call $fn_3224
            local.tee 5
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.const 599866
              i32.store offset=20
              local.get 1
              i32.const 1
              local.get 0
              i32.const 20
              i32.add
              i32.const -1
              call $fn_855
              drop
              local.get 0
              local.get 0
              i32.load offset=20
              i32.store offset=8
              br 1 (;@4;)
            end
            local.get 1
            local.get 5
            i32.const 4
            call $fn_2008
            drop
          end
          local.get 0
          i32.const 32
          i32.add
          global.set 0
          local.get 10
          local.get 11
          local.get 1
          local.get 7
          call $fn_3222
          i32.store offset=4
          local.get 1
          call $fn_268
          drop
          block  ;; label = @4
            block  ;; label = @5
              local.get 13
              i32.load
              local.tee 0
              i32.const 2
              i32.ge_u
              if  ;; label = @6
                local.get 7
                i32.load
                i32.const 0
                i32.le_s
                br_if 1 (;@5;)
              end
              local.get 8
              i32.const 599866
              i32.store offset=204
              local.get 8
              i32.const 12
              i32.add
              i32.const 1
              local.get 8
              i32.const 204
              i32.add
              i32.const -1
              call $fn_855
              drop
              local.get 8
              local.get 8
              i32.load offset=204
              i32.store offset=8
              br 1 (;@4;)
            end
            local.get 0
            i32.const 16777215
            i32.and
            local.tee 0
            i32.const 19683
            i32.div_u
            local.tee 1
            local.get 1
            i32.const 729
            i32.sub
            local.get 0
            i32.const 14348907
            i32.lt_u
            select
            local.tee 0
            i32.const 26
            i32.le_u
            if  ;; label = @5
              local.get 8
              i32.const 12
              i32.add
              local.set 5
              global.get 0
              i32.const 32
              i32.sub
              local.tee 1
              global.set 0
              block  ;; label = @6
                local.get 7
                i32.load
                i32.const 0
                i32.gt_s
                if  ;; label = @7
                  local.get 1
                  i32.const 599866
                  i32.store offset=20
                  local.get 5
                  i32.const 1
                  local.get 1
                  i32.const 20
                  i32.add
                  i32.const -1
                  call $fn_855
                  drop
                  local.get 1
                  local.get 1
                  i32.load offset=20
                  i32.store offset=12
                  br 1 (;@6;)
                end
                local.get 4
                local.get 0
                local.get 3
                call $fn_3233
                if  ;; label = @7
                  local.get 1
                  i32.const 0
                  i32.store offset=28
                  local.get 1
                  local.get 3
                  local.get 1
                  i32.const 28
                  i32.add
                  local.get 7
                  local.get 3
                  i32.load
                  i32.load offset=16
                  call_indirect (type 5)
                  i32.store offset=24
                  local.get 5
                  i32.const 1
                  local.get 1
                  i32.const 24
                  i32.add
                  local.get 1
                  i32.load offset=28
                  call $fn_855
                  drop
                  local.get 1
                  local.get 1
                  i32.load offset=24
                  i32.store offset=8
                  br 1 (;@6;)
                end
                local.get 7
                i32.const 2
                i32.store
                local.get 1
                i32.const 599866
                i32.store offset=16
                local.get 5
                i32.const 1
                local.get 1
                i32.const 16
                i32.add
                i32.const -1
                call $fn_855
                drop
                local.get 1
                local.get 1
                i32.load offset=16
                i32.store offset=4
              end
              local.get 1
              i32.const 32
              i32.add
              global.set 0
              br 1 (;@4;)
            end
            local.get 8
            local.get 0
            i32.const 65535
            i32.and
            i32.const 27
            i32.div_u
            local.tee 1
            i32.const 64
            i32.or
            i32.store8 offset=205
            local.get 8
            local.get 0
            local.get 1
            i32.const 27
            i32.mul
            i32.sub
            i32.const 64
            i32.or
            i32.store8 offset=204
            local.get 8
            i32.const 12
            i32.add
            local.get 8
            i32.const 204
            i32.add
            i32.const 2
            call $fn_2008
            drop
          end
          local.get 10
          local.get 11
          local.get 8
          i32.const 12
          i32.add
          local.tee 0
          local.get 7
          call $fn_3222
          i32.store offset=8
          local.get 0
          call $fn_268
          drop
          local.get 7
          i32.load
          i32.const 0
          i32.le_s
          if  ;; label = @4
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 6
            i32.load
            local.tee 5
            i32.ge_s
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
        end
        i32.const 0
        local.set 9
        br 1 (;@1;)
      end
      local.get 6
      local.get 5
      i32.const 3
      i32.mul
      i32.store
    end
    local.get 8
    i32.const 208
    i32.add
    global.set 0
    local.get 9)
  ;; Function 5009
  ;; Public source: icu::LikelySubtags::~LikelySubtags() | third_party/externals/icu/source/common/loclikelysubtags.cpp | match: exact
  (func $fn_5009 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load
    call $fn_305
    local.get 0
    i32.load offset=4
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.load8_u offset=8
      if  ;; label = @2
        local.get 1
        i32.load
        call $fn_214
      end
      local.get 1
      call $fn_222
    end
    local.get 0
    i32.load offset=264
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 4
      i32.sub
      local.tee 4
      i32.load
      local.tee 1
      if  ;; label = @2
        local.get 2
        local.get 1
        i32.const 28
        i32.mul
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 1
          i32.const 28
          i32.sub
          local.set 3
          local.get 1
          i32.const 16
          i32.sub
          i32.load
          if  ;; label = @4
            local.get 3
            call $fn_1330
          end
          local.get 3
          local.tee 1
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      call $fn_222
    end
    local.get 0
    i32.load offset=276
    call $fn_214
    local.get 0
    i32.load offset=280
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 4
      i32.sub
      local.tee 4
      i32.load
      local.tee 1
      if  ;; label = @2
        local.get 2
        local.get 1
        i32.const 28
        i32.mul
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 1
          i32.const 28
          i32.sub
          local.set 3
          local.get 1
          i32.const 16
          i32.sub
          i32.load
          if  ;; label = @4
            local.get 3
            call $fn_1330
          end
          local.get 3
          local.tee 1
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      call $fn_222
    end
    local.get 0
    i32.const 16
    i32.add
    call $fn_818
    drop
    local.get 0
    i32.load offset=12
    call $fn_367
    local.get 0
    i32.load offset=8
    call $fn_367
    local.get 0)
  ;; Function 5010
  (func $fn_5010 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 272
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    i32.const 0
    i32.store8 offset=136
    local.get 6
    i32.const 0
    i32.store8 offset=100
    local.get 6
    i32.const 8
    i32.store offset=96
    local.get 6
    i64.const 0
    i64.store offset=84 align=4
    local.get 6
    i32.const 0
    i32.store offset=28
    local.get 6
    local.get 6
    i32.const 104
    i32.add
    i32.store offset=92
    local.get 6
    i32.const 32
    i32.add
    i32.const 3848
    i32.const 3847
    i32.const 3846
    local.get 0
    call $fn_1483
    block  ;; label = @1
      local.get 0
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      i32.const 56
      call $fn_228
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.store offset=52
        local.get 1
        i32.const 40
        i32.store offset=4
        local.get 1
        i32.const 0
        i32.store16 offset=8
        local.get 1
        local.get 1
        i32.const 9
        i32.add
        i32.store
        local.get 6
        local.get 1
        i32.store offset=84
        br 1 (;@1;)
      end
      local.get 6
      i32.const 0
      i32.store offset=84
      local.get 0
      i32.const 7
      i32.store
    end
    local.get 6
    i32.const 0
    i32.store offset=180
    local.get 6
    i64.const 0
    i64.store offset=172 align=4
    local.get 6
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=156 align=4
    local.get 6
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=140 align=4
    local.get 6
    i32.const 28
    i32.add
    local.set 4
    global.get 0
    i32.const 256
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      local.tee 3
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 4
      i32.const 0
      i32.const 46790
      i32.const 2
      local.get 0
      call $fn_779
      i32.store
      local.get 0
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 144
      i32.add
      local.tee 11
      i32.const 0
      i32.const 112
      memory.fill
      local.get 2
      i32.const -1
      i32.store offset=136
      local.get 2
      i64.const 0
      i64.store offset=128 align=4
      local.get 2
      i32.const 1809460
      i32.store offset=124
      local.get 4
      i32.load
      i32.const 25168
      local.get 11
      local.get 2
      i32.const 124
      i32.add
      local.tee 0
      local.get 3
      call $fn_3230
      local.get 2
      i32.const 100
      i32.add
      local.tee 1
      local.get 0
      local.get 3
      call $fn_3235
      local.get 3
      i32.load
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 2
        i32.const 0
        i32.store offset=96
        local.get 2
        i32.const 0
        i32.store offset=92
        local.get 2
        i32.const 0
        i32.store offset=88
        local.get 2
        i32.const 0
        i32.store offset=84
        local.get 2
        i32.const 0
        i32.store offset=80
        local.get 2
        i32.const 0
        i32.store offset=76
        local.get 2
        i32.const 0
        i32.store offset=64
        local.get 2
        i64.const 0
        i64.store offset=56 align=4
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.const 104937
              local.get 0
              call $fn_1479
              if  ;; label = @6
                local.get 2
                i32.const 4
                i32.add
                local.get 0
                local.get 3
                call $fn_3236
                local.get 2
                local.get 2
                i64.load offset=9 align=1
                i64.store offset=61 align=1
                local.get 2
                local.get 2
                i64.load offset=4 align=4
                i64.store offset=56
                local.get 4
                local.get 1
                i32.const 35812
                local.get 0
                local.get 2
                i32.const 96
                i32.add
                local.get 2
                i32.const 84
                i32.add
                local.get 3
                call $fn_3223
                i32.eqz
                br_if 3 (;@3;)
                local.get 4
                local.get 1
                i32.const 35798
                local.get 0
                local.get 2
                i32.const 92
                i32.add
                local.get 2
                i32.const 80
                i32.add
                local.get 3
                call $fn_3223
                i32.eqz
                br_if 3 (;@3;)
                local.get 4
                local.get 1
                i32.const 49790
                local.get 0
                local.get 2
                i32.const 56
                i32.add
                local.get 2
                i32.const 88
                i32.add
                local.get 2
                i32.const 76
                i32.add
                local.get 3
                call $fn_5008
                i32.eqz
                br_if 3 (;@3;)
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.load8_u offset=84
                    i32.const 1
                    i32.and
                    br_if 0 (;@8;)
                    local.get 2
                    i32.load8_u offset=80
                    i32.const 1
                    i32.and
                    br_if 0 (;@8;)
                    local.get 2
                    i32.load offset=76
                    local.tee 0
                    i32.const 3
                    i32.rem_s
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  local.get 3
                  i32.const 3
                  i32.store
                  br 4 (;@3;)
                end
                local.get 0
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  i32.const 2
                  i32.store
                  br 4 (;@3;)
                end
                local.get 2
                i32.const 100
                i32.add
                i32.const 61408
                local.get 2
                i32.const 124
                i32.add
                call $fn_1479
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  i32.const 2
                  i32.store
                  br 4 (;@3;)
                end
                local.get 4
                local.get 2
                i32.const 124
                i32.add
                local.tee 0
                local.get 2
                i32.const 52
                i32.add
                local.tee 8
                local.get 3
                call $fn_2442
                i32.store offset=120
                local.get 3
                i32.load
                i32.const 0
                i32.gt_s
                br_if 3 (;@3;)
                local.get 2
                i32.const 0
                i32.store offset=48
                local.get 4
                i32.load
                i32.const 55737
                local.get 11
                local.get 0
                local.get 2
                i32.const 48
                i32.add
                call $fn_3230
                local.get 2
                i32.const 0
                i32.store offset=44
                local.get 2
                i32.const 0
                i32.store offset=40
                local.get 2
                i32.const 0
                i32.store offset=36
                local.get 2
                i32.const 0
                i32.store offset=32
                block  ;; label = @7
                  local.get 2
                  i32.load offset=48
                  local.tee 1
                  i32.const 0
                  i32.le_s
                  if  ;; label = @8
                    local.get 2
                    i32.const 4
                    i32.add
                    local.tee 1
                    local.get 0
                    local.get 3
                    call $fn_3235
                    local.get 3
                    i32.load
                    i32.const 0
                    i32.gt_s
                    br_if 4 (;@4;)
                    local.get 1
                    i32.const 61408
                    local.get 0
                    call $fn_1479
                    if  ;; label = @9
                      local.get 4
                      local.get 0
                      local.get 8
                      local.get 3
                      call $fn_2442
                      i32.store offset=132
                      local.get 3
                      i32.load
                      i32.const 0
                      i32.gt_s
                      br_if 5 (;@4;)
                    end
                    local.get 2
                    i32.const 4
                    i32.add
                    i32.const 34287
                    local.get 2
                    i32.const 124
                    i32.add
                    local.tee 0
                    call $fn_1479
                    if  ;; label = @9
                      local.get 4
                      local.get 0
                      local.get 2
                      i32.const 52
                      i32.add
                      local.get 3
                      call $fn_2442
                      i32.store offset=136
                      local.get 3
                      i32.load
                      i32.const 0
                      i32.gt_s
                      br_if 5 (;@4;)
                      local.get 2
                      i32.load offset=52
                      i32.const 1677
                      i32.lt_s
                      br_if 2 (;@7;)
                    end
                    local.get 4
                    local.get 2
                    i32.const 4
                    i32.add
                    local.tee 1
                    i32.const 34276
                    local.get 2
                    i32.const 124
                    i32.add
                    local.tee 0
                    local.get 2
                    i32.const 44
                    i32.add
                    local.get 2
                    i32.const 36
                    i32.add
                    local.get 3
                    call $fn_3223
                    i32.eqz
                    br_if 4 (;@4;)
                    local.get 4
                    local.get 1
                    i32.const 49797
                    local.get 0
                    local.get 2
                    i32.const 56
                    i32.add
                    local.get 2
                    i32.const 40
                    i32.add
                    local.get 2
                    i32.const 32
                    i32.add
                    local.get 3
                    call $fn_5008
                    i32.eqz
                    br_if 4 (;@4;)
                    local.get 2
                    i32.load offset=32
                    i32.const 3
                    i32.rem_s
                    br_if 1 (;@7;)
                    local.get 1
                    i32.const 36752
                    local.get 0
                    call $fn_1479
                    i32.eqz
                    br_if 3 (;@5;)
                    local.get 4
                    local.get 0
                    local.get 2
                    i32.const 52
                    i32.add
                    local.get 3
                    call $fn_5017
                    i32.store offset=152
                    local.get 3
                    i32.load
                    i32.const 0
                    i32.gt_s
                    br_if 4 (;@4;)
                    local.get 2
                    i32.load offset=52
                    i32.const 4
                    i32.lt_s
                    br_if 1 (;@7;)
                    br 3 (;@5;)
                  end
                  local.get 1
                  i32.const 2
                  i32.eq
                  br_if 2 (;@5;)
                  local.get 3
                  local.get 1
                  i32.store
                  br 3 (;@4;)
                end
                local.get 3
                i32.const 3
                i32.store
                br 2 (;@4;)
              end
              local.get 3
              i32.const 2
              i32.store
              br 2 (;@3;)
            end
            local.get 4
            i32.const 1
            i32.store8 offset=108
            local.get 4
            local.get 2
            i32.load offset=84
            i32.const 2
            i32.div_s
            local.get 3
            call $fn_1484
            i32.store offset=112
            i32.const 0
            call $fn_367
            local.get 2
            i32.load offset=84
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              loop  ;; label = @6
                local.get 4
                i32.load8_u offset=108
                local.set 0
                i32.const 0
                local.set 1
                block (result i32)  ;; label = @7
                  i32.const 0
                  local.get 2
                  i32.load offset=96
                  local.get 5
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee 8
                  i32.load
                  local.tee 9
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  drop
                  i32.const 0
                  local.get 0
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  drop
                  local.get 4
                  i32.load offset=56
                  i32.load
                  local.get 9
                  i32.add
                end
                local.set 9
                block  ;; label = @7
                  local.get 8
                  i32.load offset=4
                  local.tee 8
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  i32.load offset=56
                  i32.load
                  local.get 8
                  i32.add
                  local.set 1
                end
                local.get 4
                i32.load offset=112
                local.get 9
                local.get 1
                local.get 3
                call $fn_621
                local.get 5
                i32.const 2
                i32.add
                local.tee 5
                local.get 2
                i32.load offset=84
                i32.lt_s
                br_if 0 (;@6;)
              end
            end
            local.get 4
            local.get 2
            i32.load offset=80
            i32.const 2
            i32.div_s
            local.get 3
            call $fn_1484
            i32.store offset=116
            i32.const 0
            call $fn_367
            local.get 2
            i32.load offset=80
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              i32.const 0
              local.set 5
              loop  ;; label = @6
                local.get 4
                i32.load8_u offset=108
                local.set 0
                block (result i32)  ;; label = @7
                  i32.const 0
                  local.get 2
                  i32.load offset=92
                  local.get 5
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee 8
                  i32.load
                  local.tee 1
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  drop
                  i32.const 0
                  local.get 0
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  drop
                  local.get 4
                  i32.load offset=56
                  i32.load
                  local.get 1
                  i32.add
                end
                local.set 9
                i32.const 0
                local.set 1
                block  ;; label = @7
                  local.get 8
                  i32.load offset=4
                  local.tee 8
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  i32.load offset=56
                  i32.load
                  local.get 8
                  i32.add
                  local.set 1
                end
                local.get 4
                i32.load offset=116
                local.get 9
                local.get 1
                local.get 3
                call $fn_621
                local.get 5
                i32.const 2
                i32.add
                local.tee 5
                local.get 2
                i32.load offset=80
                i32.lt_s
                br_if 0 (;@6;)
              end
            end
            local.get 3
            i32.load
            i32.const 0
            i32.gt_s
            br_if 0 (;@4;)
            local.get 4
            local.get 2
            i32.load offset=76
            local.tee 8
            i32.const 3
            i32.div_s
            local.tee 5
            i32.store offset=128
            i32.const -1
            i32.const -1
            local.get 5
            i64.extend_i32_u
            i64.const 28
            i64.mul
            local.tee 17
            i32.wrap_i64
            local.tee 0
            i32.const 4
            i32.add
            local.tee 1
            local.get 0
            local.get 1
            i32.gt_u
            select
            local.get 17
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            select
            call $fn_228
            local.tee 0
            if  ;; label = @5
              local.get 0
              local.get 5
              i32.store
              local.get 0
              i32.const 4
              i32.add
              local.set 1
              block  ;; label = @6
                local.get 8
                i32.const 2
                i32.add
                i32.const 5
                i32.lt_u
                br_if 0 (;@6;)
                local.get 1
                local.set 0
                local.get 5
                i32.const 28
                i32.mul
                local.tee 8
                i32.const 28
                i32.sub
                local.tee 9
                i32.const 28
                i32.div_u
                local.tee 5
                i32.const 3
                i32.and
                i32.const 3
                i32.ne
                if  ;; label = @7
                  local.get 5
                  i32.const 1
                  i32.add
                  i32.const 3
                  i32.and
                  local.set 13
                  i32.const 0
                  local.set 5
                  loop  ;; label = @8
                    local.get 0
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store offset=12 align=4
                    local.get 0
                    i32.const 126303
                    i32.store offset=8
                    local.get 0
                    i32.const 126303
                    i32.store offset=4
                    local.get 0
                    i32.const 64149
                    i32.store
                    local.get 0
                    i32.const 28
                    i32.add
                    local.set 0
                    local.get 5
                    i32.const 1
                    i32.add
                    local.tee 5
                    local.get 13
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 9
                i32.const 84
                i32.lt_u
                br_if 0 (;@6;)
                local.get 1
                local.get 8
                i32.add
                local.set 5
                loop  ;; label = @7
                  local.get 0
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=12 align=4
                  local.get 0
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=40 align=4
                  local.get 0
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=68 align=4
                  local.get 0
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=96 align=4
                  local.get 0
                  i32.const 126303
                  i32.store offset=8
                  local.get 0
                  i32.const 126303
                  i32.store offset=4
                  local.get 0
                  i32.const 64149
                  i32.store
                  local.get 0
                  i32.const 126303
                  i32.store offset=36
                  local.get 0
                  i32.const 126303
                  i32.store offset=32
                  local.get 0
                  i32.const 64149
                  i32.store offset=28
                  local.get 0
                  i32.const 126303
                  i32.store offset=64
                  local.get 0
                  i32.const 126303
                  i32.store offset=60
                  local.get 0
                  i32.const 64149
                  i32.store offset=56
                  local.get 0
                  i32.const 126303
                  i32.store offset=92
                  local.get 0
                  i32.const 126303
                  i32.store offset=88
                  local.get 0
                  i32.const 64149
                  i32.store offset=84
                  local.get 0
                  i32.const 112
                  i32.add
                  local.tee 0
                  local.get 5
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 4
              local.get 1
              i32.store offset=124
              local.get 2
              i32.load offset=76
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 4
                  i32.load8_u offset=108
                  local.set 1
                  block (result i32)  ;; label = @8
                    i32.const 0
                    local.get 2
                    i32.load offset=88
                    local.get 7
                    i32.const 2
                    i32.shl
                    i32.add
                    local.tee 5
                    i32.load
                    local.tee 0
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    drop
                    i32.const 0
                    local.get 1
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    drop
                    local.get 4
                    i32.load offset=56
                    i32.load
                    local.get 0
                    i32.add
                  end
                  local.set 8
                  i32.const 0
                  local.set 0
                  block (result i32)  ;; label = @8
                    i32.const 0
                    local.get 5
                    i32.load offset=4
                    local.tee 9
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    drop
                    i32.const 0
                    local.get 1
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    drop
                    local.get 4
                    i32.load offset=56
                    i32.load
                    local.get 9
                    i32.add
                  end
                  local.set 9
                  block  ;; label = @8
                    local.get 5
                    i32.load offset=8
                    local.tee 5
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    local.get 1
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 4
                    i32.load offset=56
                    i32.load
                    local.get 5
                    i32.add
                    local.set 0
                  end
                  local.get 2
                  i32.const 0
                  i32.store offset=16
                  local.get 2
                  local.get 0
                  i32.store offset=12
                  local.get 2
                  local.get 9
                  i32.store offset=8
                  local.get 2
                  local.get 8
                  i32.store offset=4
                  local.get 0
                  call $fn_3240
                  local.set 0
                  local.get 2
                  i64.const 0
                  i64.store offset=24 align=4
                  local.get 2
                  local.get 0
                  i32.store offset=20
                  local.get 4
                  i32.load offset=124
                  local.get 12
                  i32.const 28
                  i32.mul
                  i32.add
                  local.get 2
                  i32.const 4
                  i32.add
                  local.tee 0
                  call $fn_5029
                  local.get 2
                  i32.load offset=16
                  if  ;; label = @8
                    local.get 0
                    call $fn_1330
                  end
                  local.get 12
                  i32.const 1
                  i32.add
                  local.set 12
                  local.get 7
                  i32.const 3
                  i32.add
                  local.tee 7
                  local.get 2
                  i32.load offset=76
                  i32.lt_s
                  br_if 0 (;@7;)
                end
              end
              block  ;; label = @6
                local.get 2
                i32.load offset=36
                local.tee 0
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                local.get 4
                local.get 0
                i32.const 2
                i32.shl
                call $fn_228
                local.tee 5
                i32.store offset=140
                block  ;; label = @7
                  local.get 5
                  if  ;; label = @8
                    local.get 2
                    i32.load offset=36
                    local.tee 7
                    i32.const 0
                    i32.le_s
                    br_if 2 (;@6;)
                    local.get 4
                    i32.load8_u offset=108
                    i32.const 1
                    i32.ne
                    br_if 1 (;@7;)
                    local.get 4
                    i32.load offset=56
                    local.set 8
                    local.get 2
                    i32.load offset=44
                    local.set 9
                    i32.const 0
                    local.set 0
                    local.get 7
                    i32.const 1
                    i32.ne
                    if  ;; label = @9
                      local.get 7
                      i32.const 2147483646
                      i32.and
                      local.set 13
                      i32.const 0
                      local.set 12
                      loop  ;; label = @10
                        i32.const 0
                        local.set 1
                        local.get 9
                        local.get 0
                        i32.const 2
                        i32.shl
                        local.tee 14
                        i32.add
                        i32.load
                        local.tee 16
                        i32.const 0
                        i32.gt_s
                        if  ;; label = @11
                          local.get 8
                          i32.load
                          local.get 16
                          i32.add
                          local.set 1
                        end
                        local.get 5
                        local.get 14
                        i32.add
                        local.get 1
                        i32.store
                        local.get 9
                        local.get 0
                        i32.const 1
                        i32.or
                        i32.const 2
                        i32.shl
                        local.tee 1
                        i32.add
                        i32.load
                        local.tee 14
                        i32.const 0
                        i32.le_s
                        if (result i32)  ;; label = @11
                          i32.const 0
                        else
                          local.get 8
                          i32.load
                          local.get 14
                          i32.add
                        end
                        local.set 14
                        local.get 1
                        local.get 5
                        i32.add
                        local.get 14
                        i32.store
                        local.get 0
                        i32.const 2
                        i32.add
                        local.set 0
                        local.get 12
                        i32.const 2
                        i32.add
                        local.tee 12
                        local.get 13
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 7
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 9
                    local.get 0
                    i32.const 2
                    i32.shl
                    local.tee 0
                    i32.add
                    i32.load
                    local.tee 1
                    i32.const 0
                    i32.le_s
                    if (result i32)  ;; label = @9
                      i32.const 0
                    else
                      local.get 8
                      i32.load
                      local.get 1
                      i32.add
                    end
                    local.set 1
                    local.get 0
                    local.get 5
                    i32.add
                    local.get 1
                    i32.store
                    br 2 (;@6;)
                  end
                  local.get 3
                  i32.const 7
                  i32.store
                  br 3 (;@4;)
                end
                local.get 7
                i32.const 2
                i32.shl
                local.tee 0
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                i32.const 0
                local.get 0
                memory.fill
              end
              local.get 2
              i32.load offset=32
              local.tee 1
              i32.const 0
              i32.le_s
              br_if 1 (;@4;)
              local.get 4
              local.get 1
              i32.const 3
              i32.div_u
              local.tee 0
              i32.store offset=148
              i32.const -1
              i32.const -1
              local.get 0
              i64.extend_i32_u
              i64.const 28
              i64.mul
              local.tee 17
              i32.wrap_i64
              local.tee 5
              i32.const 4
              i32.add
              local.tee 7
              local.get 5
              local.get 7
              i32.gt_u
              select
              local.get 17
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              select
              call $fn_228
              local.tee 5
              if  ;; label = @6
                local.get 5
                local.get 0
                i32.store
                local.get 5
                i32.const 4
                i32.add
                local.set 5
                block  ;; label = @7
                  local.get 1
                  i32.const 3
                  i32.lt_u
                  br_if 0 (;@7;)
                  local.get 5
                  local.set 1
                  local.get 0
                  i32.const 28
                  i32.mul
                  local.tee 7
                  i32.const 28
                  i32.sub
                  local.tee 12
                  i32.const 28
                  i32.div_u
                  local.tee 0
                  i32.const 3
                  i32.and
                  i32.const 3
                  i32.ne
                  if  ;; label = @8
                    local.get 0
                    i32.const 1
                    i32.add
                    i32.const 3
                    i32.and
                    local.set 8
                    i32.const 0
                    local.set 0
                    loop  ;; label = @9
                      local.get 1
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store offset=12 align=4
                      local.get 1
                      i32.const 126303
                      i32.store offset=8
                      local.get 1
                      i32.const 126303
                      i32.store offset=4
                      local.get 1
                      i32.const 64149
                      i32.store
                      local.get 1
                      i32.const 28
                      i32.add
                      local.set 1
                      local.get 0
                      i32.const 1
                      i32.add
                      local.tee 0
                      local.get 8
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 12
                  i32.const 84
                  i32.lt_u
                  br_if 0 (;@7;)
                  local.get 5
                  local.get 7
                  i32.add
                  local.set 0
                  loop  ;; label = @8
                    local.get 1
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store offset=12 align=4
                    local.get 1
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store offset=40 align=4
                    local.get 1
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store offset=68 align=4
                    local.get 1
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store offset=96 align=4
                    local.get 1
                    i32.const 126303
                    i32.store offset=8
                    local.get 1
                    i32.const 126303
                    i32.store offset=4
                    local.get 1
                    i32.const 64149
                    i32.store
                    local.get 1
                    i32.const 126303
                    i32.store offset=36
                    local.get 1
                    i32.const 126303
                    i32.store offset=32
                    local.get 1
                    i32.const 64149
                    i32.store offset=28
                    local.get 1
                    i32.const 126303
                    i32.store offset=64
                    local.get 1
                    i32.const 126303
                    i32.store offset=60
                    local.get 1
                    i32.const 64149
                    i32.store offset=56
                    local.get 1
                    i32.const 126303
                    i32.store offset=92
                    local.get 1
                    i32.const 126303
                    i32.store offset=88
                    local.get 1
                    i32.const 64149
                    i32.store offset=84
                    local.get 1
                    i32.const 112
                    i32.add
                    local.tee 1
                    local.get 0
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 2
                i32.load offset=32
                i32.const 0
                i32.gt_s
                if  ;; label = @7
                  i32.const 0
                  local.set 0
                  i32.const 0
                  local.set 12
                  loop  ;; label = @8
                    local.get 4
                    i32.load8_u offset=108
                    local.set 7
                    block (result i32)  ;; label = @9
                      i32.const 0
                      local.get 2
                      i32.load offset=40
                      local.get 12
                      i32.const 2
                      i32.shl
                      i32.add
                      local.tee 8
                      i32.load
                      local.tee 1
                      i32.const 0
                      i32.le_s
                      br_if 0 (;@9;)
                      drop
                      i32.const 0
                      local.get 7
                      i32.const 1
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                      drop
                      local.get 4
                      i32.load offset=56
                      i32.load
                      local.get 1
                      i32.add
                    end
                    local.set 9
                    i32.const 0
                    local.set 1
                    block (result i32)  ;; label = @9
                      i32.const 0
                      local.get 8
                      i32.load offset=4
                      local.tee 13
                      i32.const 0
                      i32.le_s
                      br_if 0 (;@9;)
                      drop
                      i32.const 0
                      local.get 7
                      i32.const 1
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                      drop
                      local.get 4
                      i32.load offset=56
                      i32.load
                      local.get 13
                      i32.add
                    end
                    local.set 13
                    block  ;; label = @9
                      local.get 8
                      i32.load offset=8
                      local.tee 8
                      i32.const 0
                      i32.le_s
                      br_if 0 (;@9;)
                      local.get 7
                      i32.const 1
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 4
                      i32.load offset=56
                      i32.load
                      local.get 8
                      i32.add
                      local.set 1
                    end
                    local.get 2
                    i32.const 0
                    i32.store offset=16
                    local.get 2
                    local.get 1
                    i32.store offset=12
                    local.get 2
                    local.get 13
                    i32.store offset=8
                    local.get 2
                    local.get 9
                    i32.store offset=4
                    local.get 1
                    call $fn_3240
                    local.set 1
                    local.get 2
                    i64.const 0
                    i64.store offset=24 align=4
                    local.get 2
                    local.get 1
                    i32.store offset=20
                    local.get 5
                    local.get 0
                    i32.const 28
                    i32.mul
                    i32.add
                    local.get 2
                    i32.const 4
                    i32.add
                    local.tee 1
                    call $fn_5029
                    local.get 2
                    i32.load offset=16
                    if  ;; label = @9
                      local.get 1
                      call $fn_1330
                    end
                    local.get 0
                    i32.const 1
                    i32.add
                    local.set 0
                    local.get 12
                    i32.const 3
                    i32.add
                    local.tee 12
                    local.get 2
                    i32.load offset=32
                    i32.lt_s
                    br_if 0 (;@8;)
                  end
                end
                local.get 4
                local.get 5
                i32.store offset=144
                br 2 (;@4;)
              end
              local.get 3
              i32.const 7
              i32.store
              br 1 (;@4;)
            end
            local.get 4
            i32.const 0
            i32.store offset=124
            local.get 3
            i32.const 7
            i32.store
          end
          local.get 2
          i32.load offset=40
          call $fn_214
          local.get 2
          i32.load offset=44
          call $fn_214
        end
        local.get 2
        i32.load offset=88
        call $fn_214
        local.get 2
        i32.load offset=92
        call $fn_214
        local.get 2
        i32.load offset=96
        call $fn_214
      end
      local.get 11
      call $fn_305
    end
    local.get 2
    i32.const 256
    i32.add
    global.set 0
    block  ;; label = @1
      local.get 3
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                i32.const 296
                call $fn_228
                local.tee 0
                if  ;; label = @7
                  local.get 0
                  local.get 4
                  i32.load
                  i32.store
                  local.get 4
                  i32.load offset=56
                  local.set 1
                  local.get 4
                  i32.const 0
                  i32.store offset=56
                  local.get 0
                  local.get 1
                  i32.store offset=4
                  local.get 0
                  local.get 4
                  i32.load offset=112
                  i32.store offset=8
                  local.get 4
                  i32.const 0
                  i32.store offset=112
                  local.get 0
                  local.get 4
                  i32.load offset=116
                  i32.store offset=12
                  local.get 4
                  i32.const 0
                  i32.store offset=116
                  local.get 4
                  i32.load offset=120
                  local.set 1
                  local.get 0
                  i32.const -1
                  i32.store offset=28
                  local.get 0
                  local.get 1
                  i32.store offset=24
                  local.get 0
                  local.get 1
                  i32.store offset=20
                  local.get 0
                  i32.const 0
                  i32.store offset=16
                  local.get 0
                  local.get 4
                  i32.load offset=124
                  i32.store offset=264
                  local.get 0
                  local.get 4
                  v128.load offset=132 align=4
                  v128.store offset=268 align=4
                  local.get 0
                  local.get 4
                  i32.load offset=148
                  i32.store offset=284
                  local.get 0
                  local.get 4
                  i32.load offset=152
                  i32.store offset=288
                  local.get 4
                  i32.const 0
                  i32.store offset=124
                  local.get 4
                  i32.const 0
                  i32.store
                  local.get 4
                  i64.const 0
                  i64.store offset=140 align=4
                  local.get 0
                  i32.const 16
                  i32.add
                  local.tee 5
                  i32.const 42
                  call $fn_664
                  drop
                  local.get 0
                  local.get 0
                  i32.load offset=24
                  local.get 0
                  i32.load offset=20
                  i32.sub
                  i64.extend_i32_s
                  local.get 0
                  i32.load offset=28
                  i32.const 2
                  i32.add
                  i64.extend_i32_u
                  i64.const 59
                  i64.shl
                  i64.or
                  i64.store offset=32
                  local.get 5
                  i32.const 42
                  call $fn_664
                  drop
                  local.get 0
                  local.get 0
                  i32.load offset=24
                  local.get 0
                  i32.load offset=20
                  i32.sub
                  i64.extend_i32_s
                  local.get 0
                  i32.load offset=28
                  i32.const 2
                  i32.add
                  i64.extend_i32_u
                  i64.const 59
                  i64.shl
                  i64.or
                  i64.store offset=40
                  local.get 5
                  i32.const 42
                  call $fn_664
                  drop
                  local.get 0
                  local.get 0
                  i32.load offset=24
                  local.tee 1
                  i32.const 1
                  i32.add
                  local.get 1
                  i32.load8_u
                  i32.const 1
                  i32.shr_u
                  call $fn_1019
                  i32.store offset=48
                  local.get 0
                  i32.const -1
                  i32.store offset=28
                  local.get 0
                  local.get 0
                  i32.load offset=20
                  i32.store offset=24
                  local.get 0
                  i32.const 56
                  i32.add
                  local.set 2
                  i32.const 97
                  local.set 1
                  loop  ;; label = @8
                    local.get 5
                    local.get 1
                    call $fn_664
                    local.get 0
                    i32.load offset=20
                    local.set 11
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
                      local.get 1
                      i32.const 3
                      i32.shl
                      local.get 2
                      i32.add
                      i32.const 776
                      i32.sub
                      local.get 0
                      i32.load offset=24
                      local.get 11
                      i32.sub
                      i64.extend_i32_s
                      local.get 0
                      i32.load offset=28
                      i32.const 2
                      i32.add
                      i64.extend_i32_u
                      i64.const 59
                      i64.shl
                      i64.or
                      i64.store
                    end
                    local.get 0
                    i32.const -1
                    i32.store offset=28
                    local.get 0
                    local.get 11
                    i32.store offset=24
                    local.get 1
                    i32.const 1
                    i32.add
                    local.tee 1
                    i32.const 123
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  i32.const 1856804
                  local.get 0
                  i32.store
                  local.get 3
                  i32.load
                  i32.const 0
                  i32.le_s
                  br_if 1 (;@6;)
                  i32.const 1856808
                  i32.const 0
                  i32.store
                  br 2 (;@5;)
                end
                i32.const 1856804
                local.get 0
                i32.store
                local.get 3
                i32.load
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                i32.const 1856808
                i32.const 0
                i32.store
                br 3 (;@3;)
              end
              block  ;; label = @6
                i32.const 24
                call $fn_228
                local.tee 0
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  i32.load
                  i32.const 0
                  i32.gt_s
                  br_if 1 (;@6;)
                  local.get 3
                  i32.const 7
                  i32.store
                  br 1 (;@6;)
                end
                local.get 0
                i32.const 3850
                i32.const 3849
                local.get 3
                call $fn_1481
                local.set 5
                block  ;; label = @7
                  local.get 3
                  i32.load
                  i32.const 0
                  i32.gt_s
                  br_if 0 (;@7;)
                  local.get 6
                  i32.const 190
                  i32.add
                  local.set 12
                  loop  ;; label = @8
                    local.get 6
                    i32.const 2
                    i32.store16 offset=188
                    local.get 6
                    i32.const 943520
                    i32.store offset=184
                    i32.const 0
                    local.set 0
                    i32.const 0
                    local.set 7
                    local.get 15
                    i32.const 1809568
                    i32.add
                    i32.load
                    local.tee 1
                    if  ;; label = @9
                      local.get 1
                      local.tee 0
                      i32.load16_u
                      if  ;; label = @10
                        loop  ;; label = @11
                          local.get 7
                          i32.const 1
                          i32.add
                          local.set 7
                          local.get 0
                          i32.load16_u offset=2
                          local.get 0
                          i32.const 2
                          i32.add
                          local.set 0
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 1
                      local.set 0
                    end
                    local.get 6
                    local.get 7
                    i32.store offset=256
                    local.get 6
                    local.get 0
                    i32.store offset=252
                    local.get 6
                    local.get 6
                    i64.load offset=252 align=4
                    i64.store offset=16
                    local.get 6
                    i32.const 184
                    i32.add
                    local.tee 0
                    local.get 6
                    i32.const 16
                    i32.add
                    call $fn_685
                    local.get 3
                    i32.load
                    i32.const 0
                    i32.gt_s
                    if  ;; label = @9
                      local.get 0
                      call $fn_268
                      drop
                      br 2 (;@7;)
                    end
                    local.get 6
                    i32.const 184
                    i32.add
                    local.tee 1
                    i32.const 126
                    i32.const 0
                    local.get 6
                    i32.load offset=192
                    local.get 6
                    i32.load16_s offset=188
                    local.tee 0
                    i32.const 5
                    i32.shr_s
                    local.get 0
                    i32.const 0
                    i32.lt_s
                    select
                    call $fn_1107
                    local.set 2
                    local.get 6
                    local.get 6
                    i32.const 252
                    i32.add
                    i32.store offset=248
                    local.get 1
                    i32.load offset=8
                    local.get 1
                    i32.load16_s offset=4
                    local.tee 4
                    i32.const 5
                    i32.shr_s
                    local.get 4
                    i32.const 0
                    i32.lt_s
                    select
                    local.set 0
                    block  ;; label = @9
                      local.get 3
                      i32.load
                      i32.const 0
                      i32.le_s
                      if (result i32)  ;; label = @10
                        block  ;; label = @11
                          local.get 4
                          i32.const 1
                          i32.and
                          i32.eqz
                          if  ;; label = @12
                            local.get 6
                            i32.load offset=248
                            local.tee 11
                            br_if 1 (;@11;)
                          end
                          local.get 3
                          i32.const 1
                          i32.store
                          br 2 (;@9;)
                        end
                        block  ;; label = @11
                          local.get 0
                          i32.const 0
                          i32.le_s
                          local.tee 7
                          br_if 0 (;@11;)
                          local.get 0
                          i32.const 6
                          i32.gt_s
                          br_if 0 (;@11;)
                          local.get 1
                          i32.const 6
                          i32.add
                          local.get 1
                          i32.load offset=16
                          local.get 4
                          i32.const 2
                          i32.and
                          select
                          local.tee 1
                          local.get 11
                          i32.eq
                          br_if 0 (;@11;)
                          block  ;; label = @12
                            local.get 7
                            br_if 0 (;@12;)
                            local.get 0
                            i32.const 1
                            i32.shl
                            local.tee 4
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 11
                            local.get 1
                            local.get 4
                            memory.copy
                          end
                          local.get 6
                          i32.load offset=248
                          local.set 11
                        end
                        local.get 11
                        i32.const 6
                        local.get 0
                        local.get 3
                        call $fn_781
                      else
                        local.get 0
                      end
                      drop
                    end
                    local.get 6
                    local.get 6
                    i32.load offset=248
                    i32.store offset=12
                    block  ;; label = @9
                      local.get 2
                      i32.const 0
                      i32.gt_s
                      if  ;; label = @10
                        i32.const 65535
                        local.set 7
                        local.get 2
                        i32.const 1
                        i32.add
                        local.tee 1
                        local.get 6
                        i32.load offset=192
                        local.get 6
                        i32.load16_s offset=188
                        local.tee 0
                        i32.const 5
                        i32.shr_s
                        local.get 0
                        i32.const 0
                        i32.lt_s
                        select
                        i32.lt_u
                        if  ;; label = @11
                          local.get 1
                          i32.const 1
                          i32.shl
                          local.get 12
                          local.get 6
                          i32.load offset=200
                          local.get 0
                          i32.const 2
                          i32.and
                          select
                          i32.add
                          i32.load16_u
                          local.set 7
                        end
                        local.get 6
                        i32.const 252
                        i32.add
                        local.get 2
                        i32.const 1
                        i32.shl
                        i32.add
                        local.tee 1
                        i32.const 0
                        i32.store16
                        local.get 3
                        i32.load
                        local.set 0
                        local.get 7
                        i32.const 65535
                        i32.and
                        local.tee 2
                        local.get 1
                        i32.const 2
                        i32.sub
                        local.tee 11
                        i32.load16_u
                        i32.lt_u
                        br_if 1 (;@9;)
                        local.get 0
                        i32.const 0
                        i32.gt_s
                        br_if 1 (;@9;)
                        loop  ;; label = @11
                          block  ;; label = @12
                            i32.const 64
                            call $fn_228
                            local.tee 1
                            if  ;; label = @13
                              local.get 1
                              i32.const 2
                              i32.store16 offset=4
                              local.get 1
                              i32.const 943520
                              i32.store
                              local.get 6
                              i32.const 252
                              i32.add
                              local.set 0
                              i32.const 0
                              local.set 7
                              local.get 6
                              i32.load16_u offset=252
                              if  ;; label = @14
                                loop  ;; label = @15
                                  local.get 7
                                  i32.const 1
                                  i32.add
                                  local.set 7
                                  local.get 0
                                  i32.load16_u offset=2
                                  local.get 0
                                  i32.const 2
                                  i32.add
                                  local.set 0
                                  br_if 0 (;@15;)
                                end
                              end
                              local.get 6
                              local.get 7
                              i32.store offset=268
                              local.get 6
                              local.get 6
                              i32.const 252
                              i32.add
                              i32.store offset=264
                              local.get 6
                              local.get 6
                              i64.load offset=264 align=4
                              i64.store
                              local.get 1
                              local.get 6
                              call $fn_685
                              br 1 (;@12;)
                            end
                            local.get 3
                            i32.load
                            i32.const 0
                            i32.gt_s
                            br_if 0 (;@12;)
                            local.get 3
                            i32.const 7
                            i32.store
                          end
                          local.get 5
                          local.get 1
                          local.get 3
                          call $fn_902
                          local.get 11
                          local.get 11
                          i32.load16_u
                          i32.const 1
                          i32.add
                          local.tee 1
                          i32.store16
                          local.get 3
                          i32.load
                          local.set 0
                          local.get 1
                          i32.const 65535
                          i32.and
                          local.get 2
                          i32.gt_u
                          br_if 2 (;@9;)
                          local.get 0
                          i32.const 0
                          i32.le_s
                          br_if 0 (;@11;)
                        end
                        br 1 (;@9;)
                      end
                      block  ;; label = @10
                        i32.const 64
                        call $fn_228
                        local.tee 0
                        if  ;; label = @11
                          local.get 0
                          local.get 6
                          i32.const 184
                          i32.add
                          call $fn_622
                          drop
                          br 1 (;@10;)
                        end
                        local.get 3
                        i32.load
                        i32.const 0
                        i32.gt_s
                        br_if 0 (;@10;)
                        local.get 3
                        i32.const 7
                        i32.store
                      end
                      local.get 5
                      local.get 0
                      local.get 3
                      call $fn_902
                      local.get 3
                      i32.load
                      local.set 0
                    end
                    local.get 6
                    i32.const 184
                    i32.add
                    call $fn_268
                    drop
                    local.get 0
                    i32.const 0
                    i32.gt_s
                    br_if 1 (;@7;)
                    local.get 15
                    i32.const 4
                    i32.add
                    local.tee 15
                    i32.const 96
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 5
                  local.set 10
                  br 1 (;@6;)
                end
                local.get 5
                local.get 5
                i32.load
                i32.load offset=4
                call_indirect (type 0)
              end
              local.get 3
              i32.load
              local.set 1
              i32.const 1856808
              local.get 10
              i32.store
              i32.const 1856804
              i32.load
              local.set 0
              block  ;; label = @6
                local.get 10
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.const 0
                i32.gt_s
                br_if 0 (;@6;)
                local.get 0
                br_if 4 (;@2;)
              end
              local.get 0
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 0
            call $fn_5009
            call $fn_222
            i32.const 1856808
            i32.load
            local.set 10
          end
          local.get 10
          i32.eqz
          br_if 0 (;@3;)
          local.get 10
          local.get 10
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 3
        i32.const 7
        i32.store
        br 1 (;@1;)
      end
      i32.const 10
      i32.const 3851
      call $fn_490
    end
    local.get 6
    i32.const 28
    i32.add
    local.tee 3
    i32.load
    call $fn_305
    local.get 3
    i32.load offset=124
    local.tee 10
    if  ;; label = @1
      local.get 10
      i32.const 4
      i32.sub
      local.tee 5
      i32.load
      local.tee 0
      if  ;; label = @2
        local.get 10
        local.get 0
        i32.const 28
        i32.mul
        i32.add
        local.set 0
        loop  ;; label = @3
          local.get 0
          i32.const 28
          i32.sub
          local.set 1
          local.get 0
          i32.const 16
          i32.sub
          i32.load
          if  ;; label = @4
            local.get 1
            call $fn_1330
          end
          local.get 1
          local.tee 0
          local.get 10
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      call $fn_222
    end
    local.get 3
    i32.load offset=140
    call $fn_214
    local.get 3
    i32.load offset=144
    local.tee 10
    if  ;; label = @1
      local.get 10
      i32.const 4
      i32.sub
      local.tee 5
      i32.load
      local.tee 0
      if  ;; label = @2
        local.get 10
        local.get 0
        i32.const 28
        i32.mul
        i32.add
        local.set 0
        loop  ;; label = @3
          local.get 0
          i32.const 28
          i32.sub
          local.set 1
          local.get 0
          i32.const 16
          i32.sub
          i32.load
          if  ;; label = @4
            local.get 1
            call $fn_1330
          end
          local.get 1
          local.tee 0
          local.get 10
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      call $fn_222
    end
    local.get 3
    i32.load offset=116
    call $fn_367
    local.get 3
    i32.load offset=112
    call $fn_367
    local.get 3
    i32.const 4
    i32.add
    call $fn_367
    local.get 3
    i32.load offset=56
    local.tee 0
    if  ;; label = @1
      local.get 0
      i32.load8_u offset=8
      if  ;; label = @2
        local.get 0
        i32.load
        call $fn_214
      end
      local.get 0
      call $fn_222
    end
    local.get 3
    i32.load offset=60
    local.tee 1
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      i32.const 0
      local.set 0
      loop  ;; label = @2
        local.get 3
        i32.load offset=64
        local.get 0
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 10
        if  ;; label = @3
          local.get 10
          local.get 10
          i32.load
          i32.load offset=4
          call_indirect (type 0)
          local.get 3
          i32.load offset=60
          local.set 1
        end
        local.get 0
        i32.const 1
        i32.add
        local.tee 0
        local.get 1
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.load8_u offset=72
    if  ;; label = @1
      local.get 3
      i32.load offset=64
      call $fn_214
    end
    local.get 6
    i32.const 272
    i32.add
    global.set 0)
  ;; Function 5011
  ;; Public source: icu::BytesTrie::branchNext(unsigned char const*, int, int) | third_party/externals/icu/source/common/bytestrie.cpp | match: close
  (func $fn_5011 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 2
    if (result i32)  ;; label = @1
      local.get 1
    else
      local.get 1
      i32.load8_u
      local.set 2
      local.get 1
      i32.const 1
      i32.add
    end
    local.set 4
    local.get 2
    i32.const 1
    i32.add
    local.set 1
    local.get 2
    i32.const 5
    i32.ge_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        local.tee 5
        i32.const 1
        i32.shr_u
        local.set 1
        block (result i32)  ;; label = @3
          local.get 4
          i32.load8_u
          local.get 3
          i32.gt_s
          if  ;; label = @4
            local.get 4
            i32.load8_u offset=1
            local.tee 2
            i32.const 192
            i32.lt_u
            if  ;; label = @5
              local.get 4
              i32.const 2
              i32.add
              local.get 2
              i32.add
              br 2 (;@3;)
            end
            local.get 2
            i32.const 239
            i32.le_u
            if  ;; label = @5
              local.get 4
              i32.load8_u offset=2
              local.get 2
              i32.const 8
              i32.shl
              i32.or
              local.get 4
              i32.add
              i32.const 49149
              i32.sub
              br 2 (;@3;)
            end
            local.get 2
            i32.const 253
            i32.le_u
            if  ;; label = @5
              local.get 4
              i32.load8_u offset=3
              local.get 2
              i32.const 16
              i32.shl
              local.get 4
              i32.load8_u offset=2
              i32.const 8
              i32.shl
              i32.or
              i32.or
              local.get 4
              i32.add
              i32.const 15728636
              i32.sub
              br 2 (;@3;)
            end
            local.get 4
            i32.load8_u offset=4
            local.set 5
            local.get 4
            i32.load8_u offset=3
            local.set 6
            local.get 4
            i32.load8_u offset=2
            local.set 7
            local.get 4
            i32.const 5
            i32.add
            local.get 6
            i32.const 8
            i32.shl
            local.get 7
            i32.const 16
            i32.shl
            i32.or
            local.get 5
            i32.or
            i32.add
            local.get 2
            i32.const 254
            i32.eq
            br_if 1 (;@3;)
            drop
            local.get 4
            i32.const 6
            i32.add
            local.get 4
            i32.load8_u offset=5
            local.get 6
            i32.const 16
            i32.shl
            local.get 7
            i32.const 24
            i32.shl
            i32.or
            local.get 5
            i32.const 8
            i32.shl
            i32.or
            i32.or
            i32.add
            br 1 (;@3;)
          end
          local.get 4
          i32.const 2
          i32.add
          local.set 2
          local.get 5
          local.get 1
          i32.sub
          local.set 1
          local.get 2
          local.get 4
          i32.load8_u offset=1
          local.tee 5
          i32.const 192
          i32.lt_u
          br_if 0 (;@3;)
          drop
          local.get 4
          i32.const 3
          i32.add
          local.get 5
          i32.const 239
          i32.le_u
          br_if 0 (;@3;)
          drop
          local.get 4
          i32.const 4
          i32.add
          local.get 5
          i32.const 253
          i32.le_u
          br_if 0 (;@3;)
          drop
          local.get 2
          local.get 5
          i32.const 1
          i32.and
          i32.add
          i32.const 3
          i32.add
        end
        local.set 4
        local.get 1
        i32.const 5
        i32.gt_s
        br_if 0 (;@2;)
      end
    end
    loop  ;; label = @1
      local.get 1
      local.set 2
      local.get 4
      i32.load8_u
      local.get 3
      i32.eq
      if  ;; label = @2
        local.get 4
        i32.const 1
        i32.add
        local.tee 2
        i32.load8_u
        local.tee 1
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          local.get 2
          i32.store offset=8
          i32.const 2
          return
        end
        block (result i32)  ;; label = @3
          local.get 1
          i32.const 161
          i32.le_u
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.shr_u
            i32.const 16
            i32.sub
            local.set 1
            local.get 4
            i32.const 2
            i32.add
            br 1 (;@3;)
          end
          local.get 1
          i32.const 215
          i32.le_u
          if  ;; label = @4
            local.get 4
            i32.load8_u offset=2
            local.get 1
            i32.const 7
            i32.shl
            i32.add
            i32.const 20736
            i32.sub
            local.set 1
            local.get 4
            i32.const 3
            i32.add
            br 1 (;@3;)
          end
          local.get 1
          i32.const 251
          i32.le_u
          if  ;; label = @4
            local.get 4
            i32.load8_u offset=3
            local.get 1
            i32.const 15
            i32.shl
            local.get 4
            i32.load8_u offset=2
            i32.const 8
            i32.shl
            i32.add
            i32.or
            i32.const 7077888
            i32.sub
            local.set 1
            local.get 4
            i32.const 4
            i32.add
            br 1 (;@3;)
          end
          local.get 4
          i32.load8_u offset=4
          local.set 2
          local.get 4
          i32.load8_u offset=3
          local.set 3
          local.get 4
          i32.load8_u offset=2
          local.set 5
          local.get 1
          i32.const 252
          i32.eq
          if  ;; label = @4
            local.get 3
            i32.const 8
            i32.shl
            local.get 5
            i32.const 16
            i32.shl
            i32.or
            local.get 2
            i32.or
            local.set 1
            local.get 4
            i32.const 5
            i32.add
            br 1 (;@3;)
          end
          local.get 4
          i32.load8_u offset=5
          local.get 3
          i32.const 16
          i32.shl
          local.get 5
          i32.const 24
          i32.shl
          i32.or
          local.get 2
          i32.const 8
          i32.shl
          i32.or
          i32.or
          local.set 1
          local.get 4
          i32.const 6
          i32.add
        end
        local.set 2
        local.get 1
        local.get 2
        i32.add
        local.tee 1
        i32.load8_u
        local.tee 2
        i32.const 32
        i32.lt_u
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.store offset=8
          i32.const 1
          return
        end
        local.get 0
        local.get 1
        i32.store offset=8
        local.get 2
        i32.const 1
        i32.and
        i32.const 3
        i32.xor
        return
      end
      local.get 4
      i32.const 2
      i32.add
      local.set 1
      block (result i32)  ;; label = @2
        local.get 1
        local.get 4
        i32.load8_u offset=1
        local.tee 5
        i32.const 162
        i32.lt_u
        br_if 0 (;@2;)
        drop
        local.get 4
        i32.const 3
        i32.add
        local.get 5
        i32.const 215
        i32.le_u
        br_if 0 (;@2;)
        drop
        local.get 4
        i32.const 4
        i32.add
        local.get 5
        i32.const 251
        i32.le_u
        br_if 0 (;@2;)
        drop
        local.get 1
        local.get 5
        i32.const 1
        i32.shr_u
        i32.const 1
        i32.and
        i32.add
        i32.const 3
        i32.add
      end
      local.set 4
      local.get 2
      i32.const 1
      i32.sub
      local.set 1
      local.get 2
      i32.const 2
      i32.gt_s
      br_if 0 (;@1;)
    end
    block (result i32)  ;; label = @1
      local.get 4
      i32.load8_u
      local.get 3
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 4
        i32.const 1
        i32.add
        i32.store offset=8
        i32.const 1
        local.get 4
        i32.load8_u offset=1
        local.tee 0
        i32.const 32
        i32.lt_u
        br_if 1 (;@1;)
        drop
        local.get 0
        i32.const 1
        i32.and
        i32.const 3
        i32.xor
        return
      end
      local.get 0
      i32.const 0
      i32.store offset=8
      i32.const 0
    end)
  ;; Function 5012
  ;; Public source: free_entry(UResourceDataEntry*) | third_party/externals/icu/source/common/uresbund.cpp | match: exact
  (func $fn_5012 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.const 20
    i32.add
    call $fn_5020
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.const 60
      i32.add
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      call $fn_214
    end
    local.get 0
    i32.load offset=4
    local.tee 1
    if  ;; label = @1
      local.get 1
      call $fn_214
    end
    local.get 0
    i32.load offset=16
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load offset=64
      i32.const 1
      i32.sub
      i32.store offset=64
    end
    local.get 0
    i32.load offset=12
    local.tee 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        local.tee 2
        i32.load offset=12
        local.tee 1
        br_if 0 (;@2;)
      end
      local.get 2
      local.get 2
      i32.load offset=64
      i32.const 1
      i32.sub
      i32.store offset=64
    end
    local.get 0
    call $fn_214)
  ;; Function 5013
  ;; Public source: insertRootBundle(UResourceDataEntry*&, UErrorCode*) | third_party/externals/icu/source/common/uresbund.cpp | match: exact
  (func $fn_5013 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 0
      i32.store offset=12
      i32.const 29396
      local.get 0
      i32.load
      i32.load offset=4
      local.get 2
      i32.const 12
      i32.add
      call $fn_1709
      local.set 4
      local.get 2
      i32.load offset=12
      local.tee 5
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 1
        local.get 5
        i32.store
        br 1 (;@1;)
      end
      local.get 0
      i32.load
      local.get 4
      i32.store offset=8
      local.get 0
      local.get 4
      i32.store
      i32.const 1
      local.set 3
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 5014
  ;; Public source: getFallbackData(UResourceBundle const*, char const**, unsigned int*, UErrorCode*) | third_party/externals/icu/source/common/uresbund.cpp | match: exact
  (func $fn_5014 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    i32.load offset=4
    local.set 4
    local.get 6
    i32.const -1
    i32.store offset=12
    local.get 2
    i32.const -1
    i32.store
    i32.const 2
    local.set 9
    block  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            block (result i32)  ;; label = @5
              block  ;; label = @6
                local.get 4
                i32.load offset=68
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  local.get 4
                  i32.const 20
                  i32.add
                  local.get 4
                  i32.load offset=36
                  local.get 6
                  i32.const 12
                  i32.add
                  local.get 1
                  call $fn_1480
                  local.tee 5
                  i32.store
                  local.get 0
                  i32.load8_u offset=92
                  br_if 1 (;@6;)
                  i32.const 1
                  local.set 7
                  br 3 (;@4;)
                end
                i32.const 0
                local.get 0
                i32.load8_u offset=92
                br_if 1 (;@5;)
                drop
                br 4 (;@2;)
              end
              local.get 5
              i32.const -1
              i32.ne
              if  ;; label = @6
                local.get 4
                local.set 8
                br 5 (;@1;)
              end
              i32.const 1
            end
            local.set 7
            loop  ;; label = @5
              local.get 4
              i32.load offset=8
              local.tee 0
              i32.eqz
              if  ;; label = @6
                i32.const -1
                local.set 5
                br 2 (;@4;)
              end
              local.get 0
              local.tee 4
              i32.load offset=68
              br_if 0 (;@5;)
              local.get 2
              local.get 4
              i32.const 20
              i32.add
              local.get 4
              i32.load offset=36
              local.get 6
              i32.const 12
              i32.add
              local.get 1
              call $fn_1480
              local.tee 5
              i32.store
              local.get 7
              i32.const 1
              i32.add
              local.set 7
              local.get 5
              i32.const -1
              i32.eq
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 4
          local.set 0
          local.get 5
          i32.const -1
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 7
        i32.const 2
        i32.lt_s
        if  ;; label = @3
          local.get 0
          local.set 8
          br 2 (;@1;)
        end
        local.get 0
        i32.load
        call $fn_777
        call $fn_235
        if (result i32)  ;; label = @3
          i32.const -128
          i32.const -127
          local.get 0
          i32.load
          i32.const 29396
          call $fn_235
          select
        else
          i32.const -127
        end
        local.set 9
        local.get 0
        local.set 8
      end
      local.get 3
      local.get 9
      i32.store
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 8)
  ;; Function 5015
  ;; Public source: ures_getInt | third_party/externals/icu/source/common/uresbund.cpp | match: exact
  (func $fn_5015 (type 3) (param i32 i32) (result i32)
    (local i32)
    i32.const -1
    local.set 2
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.store
        i32.const -1
        return
      end
      local.get 0
      i32.load offset=88
      local.tee 0
      i32.const -268435456
      i32.and
      i32.const 1879048192
      i32.ne
      if  ;; label = @2
        local.get 1
        i32.const 17
        i32.store
        i32.const -1
        return
      end
      local.get 0
      i32.const 4
      i32.shl
      i32.const 4
      i32.shr_s
      local.set 2
    end
    local.get 2)
  ;; Function 5016
  ;; Public source: (anonymous namespace)::getStringArray(ResourceData const*, icu::ResourceArray const&, icu::UnicodeString*, int, UErrorCode&) | third_party/externals/icu/source/common/uresdata.cpp | match: close
  (func $fn_5016 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      local.get 4
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.eqz
          br_if 1 (;@2;)
          local.get 4
          i32.const 1
          i32.store
          br 2 (;@1;)
        end
        local.get 3
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
        local.get 4
        i32.const 1
        i32.store
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=8
      local.tee 8
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 8
      i32.lt_s
      if  ;; label = @2
        local.get 8
        local.set 6
        local.get 4
        i32.const 15
        i32.store
        br 1 (;@1;)
      end
      local.get 8
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            block (result i32)  ;; label = @5
              local.get 1
              i32.load
              local.tee 3
              if  ;; label = @6
                local.get 3
                local.get 6
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u
                local.tee 3
                local.get 0
                i32.load offset=32
                local.tee 5
                i32.ge_s
                if (result i32)  ;; label = @7
                  local.get 0
                  i32.load offset=28
                  local.get 3
                  local.get 5
                  i32.sub
                  i32.add
                else
                  local.get 3
                end
                i32.const 1610612736
                i32.or
                br 1 (;@5;)
              end
              local.get 1
              i32.load offset=4
              local.get 6
              i32.const 2
              i32.shl
              i32.add
              i32.load
            end
            local.tee 3
            i32.const -268435456
            i32.and
            i32.const 1610612736
            i32.eq
            if  ;; label = @5
              block (result i32)  ;; label = @6
                local.get 3
                i32.const 268435455
                i32.and
                local.tee 5
                local.get 0
                i32.load offset=28
                local.tee 3
                i32.lt_s
                if  ;; label = @7
                  local.get 0
                  i32.load offset=24
                  local.get 5
                  i32.const 1
                  i32.shl
                  i32.add
                  br 1 (;@6;)
                end
                local.get 0
                i32.load offset=8
                local.get 5
                local.get 3
                i32.sub
                i32.const 1
                i32.shl
                i32.add
              end
              local.tee 3
              i32.load16_u
              local.tee 5
              i32.const 64512
              i32.and
              i32.const 56320
              i32.ne
              if  ;; label = @6
                local.get 3
                call $fn_577
                local.set 5
                br 2 (;@4;)
              end
              local.get 5
              i32.const 57326
              i32.le_u
              if  ;; label = @6
                local.get 3
                i32.const 2
                i32.add
                local.set 3
                local.get 5
                i32.const 1023
                i32.and
                local.set 5
                br 2 (;@4;)
              end
              local.get 5
              i32.const 57342
              i32.le_u
              if  ;; label = @6
                local.get 3
                i32.load16_u offset=2
                local.get 5
                i32.const 16
                i32.shl
                i32.or
                i32.const 537985024
                i32.add
                local.set 5
                local.get 3
                i32.const 4
                i32.add
                local.set 3
                br 2 (;@4;)
              end
              local.get 3
              i32.load16_u offset=4
              local.get 3
              i32.load16_u offset=2
              i32.const 16
              i32.shl
              i32.or
              local.set 5
              local.get 3
              i32.const 6
              i32.add
              local.set 3
              br 1 (;@4;)
            end
            local.get 3
            i32.const 268435455
            i32.gt_u
            if  ;; label = @5
              i32.const 0
              local.set 6
              local.get 4
              i32.const 17
              i32.store
              br 4 (;@1;)
            end
            local.get 3
            if (result i32)  ;; label = @5
              local.get 0
              i32.load offset=4
              local.get 3
              i32.const 2
              i32.shl
              i32.add
            else
              i32.const 536400
            end
            local.tee 5
            i32.const 4
            i32.add
            local.set 3
            local.get 5
            i32.load
            local.set 5
          end
          local.get 7
          local.get 3
          i32.store offset=12
          local.get 2
          local.get 6
          i32.const 6
          i32.shl
          i32.add
          i32.const 1
          local.get 7
          i32.const 12
          i32.add
          local.get 5
          call $fn_1023
          local.get 7
          local.get 7
          i32.load offset=12
          i32.store offset=8
          local.get 6
          i32.const 1
          i32.add
          local.tee 6
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 8
      local.set 6
    end
    local.get 7
    i32.const 16
    i32.add
    global.set 0
    local.get 6)
  ;; Function 5017
  ;; Public source: icu::ResourceDataValue::getIntVector(int&, UErrorCode&) const | third_party/externals/icu/source/common/uresdata.cpp | match: exact
  ;; Initial table slot: 3830
  (func $fn_5017 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 2
    i32.load
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 3
      i32.const -268435456
      i32.and
      i32.const -536870912
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.load offset=4
        local.set 0
        local.get 1
        local.get 3
        i32.const 268435455
        i32.and
        local.tee 2
        if (result i32)  ;; label = @3
          local.get 0
          i32.load offset=4
          local.get 2
          i32.const 2
          i32.shl
          i32.add
        else
          i32.const 536408
        end
        local.tee 2
        i32.load
        i32.store
        local.get 2
        i32.const 4
        i32.add
        return
      end
      local.get 1
      i32.const 0
      i32.store
      local.get 2
      i32.const 17
      i32.store
    end
    i32.const 0)
  ;; Function 5018
  ;; Initial table slot: 3826
  (func $fn_5018 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 2
    i32.load
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 0
      i32.load offset=4
      local.set 3
      local.get 0
      i32.load offset=12
      local.tee 0
      i32.const -268435456
      i32.and
      i32.const 1610612736
      i32.eq
      if  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 0
          i32.const 268435455
          i32.and
          local.tee 0
          local.get 3
          i32.load offset=28
          local.tee 2
          i32.lt_s
          if  ;; label = @4
            local.get 3
            i32.load offset=24
            local.get 0
            i32.const 1
            i32.shl
            i32.add
            br 1 (;@3;)
          end
          local.get 3
          i32.load offset=8
          local.get 0
          local.get 2
          i32.sub
          i32.const 1
          i32.shl
          i32.add
        end
        local.tee 2
        i32.load16_u
        local.tee 0
        i32.const 64512
        i32.and
        i32.const 56320
        i32.ne
        if  ;; label = @3
          local.get 1
          local.get 2
          call $fn_577
          i32.store
          local.get 2
          return
        end
        local.get 0
        i32.const 57326
        i32.le_u
        if  ;; label = @3
          local.get 1
          local.get 0
          i32.const 1023
          i32.and
          i32.store
          local.get 2
          i32.const 2
          i32.add
          return
        end
        local.get 0
        i32.const 57342
        i32.le_u
        if  ;; label = @3
          local.get 1
          local.get 2
          i32.load16_u offset=2
          local.get 0
          i32.const 16
          i32.shl
          i32.or
          i32.const 537985024
          i32.add
          i32.store
          local.get 2
          i32.const 4
          i32.add
          return
        end
        local.get 1
        local.get 2
        i32.load16_u offset=4
        local.get 2
        i32.load16_u offset=2
        i32.const 16
        i32.shl
        i32.or
        i32.store
        local.get 2
        i32.const 6
        i32.add
        return
      end
      local.get 0
      i32.const 268435455
      i32.le_u
      if  ;; label = @2
        local.get 1
        local.get 0
        if (result i32)  ;; label = @3
          local.get 3
          i32.load offset=4
          local.get 0
          i32.const 2
          i32.shl
          i32.add
        else
          i32.const 536400
        end
        local.tee 2
        i32.load
        i32.store
        local.get 2
        i32.const 4
        i32.add
        return
      end
      local.get 1
      i32.const 0
      i32.store
      local.get 2
      i32.const 17
      i32.store
    end
    i32.const 0)
  ;; Function 5019
  ;; Public source: res_countArrayItems | third_party/externals/icu/source/common/uresdata.cpp | match: exact
  (func $fn_5019 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 1
    i32.const 268435455
    i32.and
    local.set 2
    i32.const 1
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.const 28
              i32.shr_u
              br_table 4 (;@1;) 4 (;@1;) 1 (;@4;) 4 (;@1;) 0 (;@5;) 2 (;@3;) 4 (;@1;) 4 (;@1;) 0 (;@5;) 2 (;@3;) 3 (;@2;) 3 (;@2;) 3 (;@2;) 3 (;@2;) 4 (;@1;) 3 (;@2;)
            end
            local.get 2
            i32.eqz
            br_if 2 (;@2;)
            local.get 0
            i32.load offset=4
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            i32.load
            return
          end
          local.get 2
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=4
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.load16_u
          return
        end
        local.get 0
        i32.load offset=8
        local.get 2
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        return
      end
      i32.const 0
      local.set 3
    end
    local.get 3)
  ;; Function 5020
  ;; Public source: res_unload | third_party/externals/icu/source/common/uresdata.cpp | match: exact
  (func $fn_5020 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load
    local.tee 1
    if  ;; label = @1
      local.get 1
      call $fn_507
      local.get 0
      i32.const 0
      i32.store
    end)
  ;; Function 5021
  ;; Public source: openCommonData(char const*, int, UErrorCode*) | third_party/externals/icu/source/common/udata.cpp | match: likely
  (func $fn_5021 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 224
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 4
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=196 align=4
      local.get 4
      i32.const -1
      i32.store offset=220
      local.get 4
      i64.const 0
      i64.store offset=212 align=4
      local.get 1
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 1
        i32.const 9
        i32.gt_u
        br_if 1 (;@1;)
        i32.const 0
        call $fn_409
        block  ;; label = @3
          local.get 1
          i32.const 2
          i32.shl
          i32.const 1856704
          i32.add
          local.tee 5
          i32.load
          local.tee 3
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.eqz
            br_if 1 (;@3;)
            i32.const 0
            local.set 3
            loop  ;; label = @5
              local.get 3
              i32.const 2
              i32.shl
              i32.const 1856704
              i32.add
              i32.load
              i32.load offset=4
              i32.const 944560
              i32.ne
              if  ;; label = @6
                local.get 1
                local.get 3
                i32.const 1
                i32.add
                local.tee 3
                i32.ne
                br_if 1 (;@5;)
                br 3 (;@3;)
              end
            end
            i32.const 0
            local.set 3
          end
          i32.const 1856536
          i32.atomic.load
          drop
          br 2 (;@1;)
        end
        i32.const 1856536
        i32.atomic.load
        drop
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        local.get 4
        i32.const -1
        i32.store offset=24
        local.get 4
        i64.const 0
        i64.store offset=16 align=4
        i32.const 944560
        local.set 0
        block  ;; label = @3
          i32.const 944562
          i32.load8_u
          i32.const 218
          i32.eq
          if  ;; label = @4
            i32.const 944563
            i32.load8_u
            i32.const 39
            i32.eq
            br_if 1 (;@3;)
          end
          i32.const 944568
          local.set 0
        end
        local.get 4
        local.get 0
        i32.store offset=4
        local.get 4
        local.get 2
        call $fn_5028
        local.get 4
        local.get 2
        call $fn_5025
        i32.const 0
        call $fn_409
        local.get 5
        i32.load
        local.set 3
        i32.const 1856536
        i32.atomic.load
        drop
        br 1 (;@1;)
      end
      local.get 0
      i32.const 47
      call $fn_986
      local.tee 1
      i32.const 1
      i32.add
      local.get 0
      local.get 1
      select
      local.tee 1
      i32.load8_u
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.load
        i32.const 0
        i32.gt_s
        br_if 1 (;@1;)
        local.get 2
        i32.const 4
        i32.store
        br 1 (;@1;)
      end
      local.get 2
      call $fn_3238
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 1
      i32.const 47
      call $fn_986
      local.set 3
      i32.const 0
      call $fn_409
      local.get 3
      i32.const 1
      i32.add
      local.get 1
      local.get 3
      select
      call $fn_483
      local.set 3
      i32.const 1856536
      i32.atomic.load
      drop
      local.get 3
      if  ;; label = @2
        local.get 3
        i32.load offset=4
        local.tee 3
        br_if 1 (;@1;)
      end
      i32.const 0
      local.set 3
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 4
      call $fn_3264
      local.get 1
      local.get 0
      i32.const 32201
      i32.const 1
      local.get 2
      call $fn_5026
      local.set 5
      block  ;; label = @2
        local.get 4
        i32.load offset=200
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 5
          local.get 2
          call $fn_2443
          local.tee 0
          i32.eqz
          br_if 1 (;@2;)
          local.get 4
          i32.const 196
          i32.add
          local.get 0
          local.get 2
          call $fn_3239
          drop
          local.get 4
          i32.load offset=200
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 2
        i32.load
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=200
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.const 4
          i32.store
          br 1 (;@2;)
        end
        local.get 4
        i32.const 196
        i32.add
        local.tee 0
        local.get 2
        call $fn_5028
        global.get 0
        i32.const 16
        i32.sub
        local.tee 7
        global.set 0
        local.get 7
        i32.const 0
        i32.store offset=12
        local.get 2
        call $fn_3238
        local.set 9
        block  ;; label = @3
          local.get 2
          i32.load
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
          i32.const 8
          call $fn_228
          local.tee 3
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 7
            i32.store
            br 1 (;@3;)
          end
          local.get 3
          local.get 2
          call $fn_2001
          local.tee 6
          i32.store offset=4
          local.get 2
          i32.load
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 3
            call $fn_214
            br 1 (;@3;)
          end
          local.get 6
          i32.load8_u offset=12
          local.set 10
          local.get 6
          local.get 0
          v128.load align=4
          v128.store align=4
          local.get 6
          local.get 0
          i64.load offset=16 align=4
          i64.store offset=16 align=4
          local.get 6
          local.get 0
          i32.load offset=24
          i32.store offset=24
          local.get 6
          local.get 10
          i32.store8 offset=12
          local.get 3
          local.get 1
          i32.const 47
          call $fn_986
          local.tee 0
          i32.const 1
          i32.add
          local.get 1
          local.get 0
          select
          local.tee 6
          call $fn_218
          i32.const 1
          i32.add
          call $fn_228
          local.tee 0
          i32.store
          local.get 0
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 7
            i32.store
            local.get 3
            i32.load offset=4
            call $fn_214
            local.get 3
            call $fn_214
            br 1 (;@3;)
          end
          local.get 0
          local.get 6
          call $fn_443
          drop
          i32.const 0
          call $fn_409
          block  ;; label = @4
            local.get 9
            local.get 1
            call $fn_483
            local.tee 0
            if  ;; label = @5
              local.get 7
              i32.const -127
              i32.store offset=12
              br 1 (;@4;)
            end
            local.get 9
            local.get 3
            i32.load
            local.get 3
            local.get 7
            i32.const 12
            i32.add
            call $fn_621
          end
          i32.const 1856536
          i32.atomic.load
          drop
          local.get 7
          i32.load offset=12
          local.tee 1
          i32.const -127
          i32.ne
          local.get 1
          i32.const 0
          i32.le_s
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 2
            local.get 1
            i32.store
            local.get 3
            i32.load
            call $fn_214
            local.get 3
            i32.load offset=4
            call $fn_214
            local.get 3
            call $fn_214
            local.get 0
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=4
            local.set 8
            br 1 (;@3;)
          end
          local.get 3
          i32.load offset=4
          local.set 8
        end
        local.get 7
        i32.const 16
        i32.add
        global.set 0
        local.get 8
        local.set 3
      end
      local.get 5
      i32.load8_u offset=144
      if  ;; label = @2
        local.get 5
        i32.load offset=136
        call $fn_214
      end
      local.get 5
      i32.load8_u offset=88
      if  ;; label = @2
        local.get 5
        i32.load offset=80
        call $fn_214
      end
      local.get 5
      i32.load8_u offset=32
      if  ;; label = @2
        local.get 5
        i32.load offset=24
        call $fn_214
      end
    end
    local.get 4
    i32.const 224
    i32.add
    global.set 0
    local.get 3)
  ;; Function 5022
  ;; Public source: doLoadFromIndividualFiles(char const*, char const*, char const*, char const*, char const*, char const*, signed char (*)(void*, char const*, char const*, UDataInfo const*), void*, UErrorCode*, UErrorCode*) | third_party/externals/icu/source/common/udata.cpp | match: exact
  (func $fn_5022 (type 37) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 224
    i32.sub
    local.tee 10
    global.set 0
    block  ;; label = @1
      local.get 10
      local.get 1
      local.get 0
      local.get 3
      local.get 2
      i32.const 0
      local.get 9
      call $fn_5026
      local.tee 0
      local.get 9
      call $fn_2443
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 6
          i32.eqz
          if  ;; label = @4
            loop  ;; label = @5
              local.get 10
              i32.const 196
              i32.add
              local.get 2
              local.get 9
              call $fn_3239
              if  ;; label = @6
                block  ;; label = @7
                  local.get 9
                  i32.load
                  i32.const 0
                  i32.gt_s
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 10
                    i32.load offset=200
                    local.tee 2
                    i32.load8_u offset=2
                    i32.const 218
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 2
                    i32.load8_u offset=3
                    i32.const 39
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 9
                    call $fn_2001
                    local.set 11
                    local.get 9
                    i32.load
                    i32.const 0
                    i32.gt_s
                    br_if 1 (;@7;)
                    br 6 (;@2;)
                  end
                  local.get 8
                  i32.const 3
                  i32.store
                end
                local.get 10
                i32.const 196
                i32.add
                call $fn_507
                i32.const 0
                local.set 11
                local.get 9
                i32.load
                i32.const 0
                i32.gt_s
                br_if 5 (;@1;)
                local.get 8
                i32.const 3
                i32.store
              end
              local.get 0
              local.get 9
              call $fn_2443
              local.tee 2
              br_if 0 (;@5;)
              br 2 (;@3;)
            end
            unreachable
          end
          loop  ;; label = @4
            local.get 10
            i32.const 196
            i32.add
            local.get 2
            local.get 9
            call $fn_3239
            if  ;; label = @5
              block  ;; label = @6
                local.get 9
                i32.load
                i32.const 0
                i32.gt_s
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 10
                  i32.load offset=200
                  local.tee 2
                  i32.load8_u offset=2
                  i32.const 218
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load8_u offset=3
                  i32.const 39
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 7
                  local.get 4
                  local.get 5
                  local.get 2
                  i32.const 4
                  i32.add
                  local.get 6
                  call_indirect (type 8)
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 9
                  call $fn_2001
                  local.set 11
                  local.get 9
                  i32.load
                  i32.const 0
                  i32.gt_s
                  br_if 1 (;@6;)
                  br 5 (;@2;)
                end
                local.get 8
                i32.const 3
                i32.store
              end
              local.get 10
              i32.const 196
              i32.add
              call $fn_507
              i32.const 0
              local.set 11
              local.get 9
              i32.load
              i32.const 0
              i32.gt_s
              br_if 4 (;@1;)
              local.get 8
              i32.const 3
              i32.store
            end
            local.get 0
            local.get 9
            call $fn_2443
            local.tee 2
            br_if 0 (;@4;)
          end
        end
        br 1 (;@1;)
      end
      local.get 11
      local.get 2
      i32.store offset=4
      local.get 11
      local.get 10
      i32.load offset=212
      i32.store offset=16
      local.get 11
      local.get 10
      i32.load offset=216
      i32.store offset=20
      local.get 11
      local.get 10
      i32.load offset=220
      i32.store offset=24
    end
    local.get 0
    i32.load8_u offset=144
    if  ;; label = @1
      local.get 0
      i32.load offset=136
      call $fn_214
    end
    local.get 0
    i32.load8_u offset=88
    if  ;; label = @1
      local.get 0
      i32.load offset=80
      call $fn_214
    end
    local.get 0
    i32.load8_u offset=32
    if  ;; label = @1
      local.get 0
      i32.load offset=24
      call $fn_214
    end
    local.get 10
    i32.const 224
    i32.add
    global.set 0
    local.get 11)
  ;; Function 5023
  ;; Public source: doOpenChoice(char const*, char const*, char const*, signed char (*)(void*, char const*, char const*, UDataInfo const*), void*, UErrorCode*) | third_party/externals/icu/source/common/udata.cpp | match: likely
  (func $fn_5023 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 336
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    i32.const 0
    i32.store offset=332
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 79727
        call $fn_235
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 108412
        i32.const 9
        call $fn_273
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 108453
        i32.const 8
        call $fn_273
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1
        local.set 8
        i32.const 0
        br 1 (;@1;)
      end
      i32.const 1
    end
    local.set 10
    local.get 6
    i32.const 0
    i32.store offset=328
    local.get 6
    i32.const 40
    i32.store offset=280
    local.get 6
    i32.const 0
    i32.store16 offset=284
    local.get 6
    local.get 6
    i32.const 285
    i32.add
    i32.store offset=276
    local.get 6
    i32.const 0
    i32.store offset=272
    local.get 6
    i32.const 40
    i32.store offset=224
    local.get 6
    local.get 6
    i32.const 229
    i32.add
    i32.store offset=220
    local.get 6
    i32.const 0
    i32.store16 offset=228
    local.get 6
    i32.const 0
    i32.store offset=216
    local.get 6
    i32.const 40
    i32.store offset=168
    local.get 6
    local.get 6
    i32.const 173
    i32.add
    i32.store offset=164
    local.get 6
    i32.const 0
    i32.store16 offset=172
    local.get 6
    i32.const 0
    i32.store offset=160
    local.get 6
    i32.const 40
    i32.store offset=112
    local.get 6
    local.get 6
    i32.const 117
    i32.add
    i32.store offset=108
    local.get 6
    i32.const 0
    i32.store16 offset=116
    block  ;; label = @1
      local.get 0
      i32.eqz
      if  ;; label = @2
        local.get 6
        i32.const 164
        i32.add
        local.get 6
        i32.const 100
        i32.add
        i32.const 52598
        call $fn_283
        local.tee 0
        i32.load
        local.get 0
        i32.load offset=4
        local.get 5
        call $fn_278
        drop
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        i32.const 47
        call $fn_986
        local.tee 7
        local.get 0
        i32.const 47
        call $via_make_webgl_gr_context_353
        i32.eq
        local.get 0
        if (result i32)  ;; label = @3
          local.get 0
          i32.load8_u
          i32.const 47
          i32.eq
        else
          i32.const 0
        end
        i32.eqz
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 7
          if  ;; label = @4
            local.get 6
            i32.const 164
            i32.add
            local.get 6
            i32.const 92
            i32.add
            local.get 7
            i32.const 1
            i32.add
            call $fn_283
            local.tee 7
            i32.load
            local.get 7
            i32.load offset=4
            local.get 5
            call $fn_278
            drop
            br 2 (;@2;)
          end
          local.get 6
          i32.const 164
          i32.add
          local.get 6
          i32.const 84
          i32.add
          local.get 0
          call $fn_283
          local.tee 7
          i32.load
          local.get 7
          i32.load offset=4
          local.get 5
          call $fn_278
          drop
          br 1 (;@2;)
        end
        local.get 0
        i32.const 45
        call $via_make_webgl_gr_context_353
        local.tee 9
        if  ;; label = @3
          local.get 6
          i32.const 108
          i32.add
          local.get 6
          i32.const 76
          i32.add
          local.get 9
          i32.const 1
          i32.add
          call $fn_283
          local.tee 11
          i32.load
          local.get 11
          i32.load offset=4
          local.get 5
          call $fn_278
          drop
          local.get 8
          i32.eqz
          if  ;; label = @4
            local.get 6
            i32.const 164
            i32.add
            local.get 6
            i32.const 68
            i32.add
            i32.const 52598
            call $fn_283
            local.tee 7
            i32.load
            local.get 7
            i32.load offset=4
            local.get 5
            call $fn_278
            drop
            br 2 (;@2;)
          end
          local.get 6
          i32.const 164
          i32.add
          local.get 0
          local.get 9
          local.get 0
          i32.sub
          local.get 5
          call $fn_278
          drop
          local.get 0
          local.get 6
          i32.load offset=164
          local.get 7
          select
          local.set 7
          br 2 (;@1;)
        end
        local.get 8
        i32.eqz
        if  ;; label = @3
          local.get 6
          i32.const 164
          i32.add
          local.get 6
          i32.const 60
          i32.add
          i32.const 52598
          call $fn_283
          local.tee 7
          i32.load
          local.get 7
          i32.load offset=4
          local.get 5
          call $fn_278
          drop
          br 1 (;@2;)
        end
        local.get 6
        i32.const 164
        i32.add
        local.get 6
        i32.const 52
        i32.add
        local.get 0
        call $fn_283
        local.tee 7
        i32.load
        local.get 7
        i32.load offset=4
        local.get 5
        call $fn_278
        drop
      end
      local.get 0
      local.set 7
    end
    local.get 6
    i32.const 276
    i32.add
    local.tee 0
    local.get 6
    i32.load offset=164
    local.get 6
    i32.load offset=216
    local.get 5
    call $fn_278
    drop
    local.get 6
    i32.const 220
    i32.add
    local.tee 8
    local.get 6
    i32.load offset=164
    local.get 6
    i32.load offset=216
    local.get 5
    call $fn_278
    drop
    local.get 6
    i32.load offset=328
    local.set 9
    local.get 6
    i32.load offset=160
    if  ;; label = @1
      local.get 0
      i32.const 47
      local.get 5
      call $fn_376
      local.get 6
      i32.load offset=108
      local.get 6
      i32.load offset=160
      local.get 5
      call $fn_278
      drop
      local.get 8
      i32.const 47
      local.get 5
      call $fn_376
      local.get 6
      i32.load offset=108
      local.get 6
      i32.load offset=160
      local.get 5
      call $fn_278
      drop
    end
    local.get 6
    i32.const 276
    i32.add
    local.tee 0
    i32.const 47
    local.get 5
    call $fn_376
    local.get 6
    i32.const 44
    i32.add
    local.get 2
    call $fn_283
    local.tee 8
    i32.load
    local.get 8
    i32.load offset=4
    local.get 5
    call $fn_278
    drop
    local.get 6
    i32.const 220
    i32.add
    local.tee 8
    i32.const 47
    local.get 5
    call $fn_376
    local.get 6
    i32.const 36
    i32.add
    local.get 2
    call $fn_283
    local.tee 11
    i32.load
    local.get 11
    i32.load offset=4
    local.get 5
    call $fn_278
    drop
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 6
      i32.const 28
      i32.add
      i32.const 108403
      call $fn_283
      local.tee 0
      i32.load
      local.get 0
      i32.load offset=4
      local.get 5
      call $fn_278
      local.get 6
      i32.const 20
      i32.add
      local.get 1
      call $fn_283
      local.tee 0
      i32.load
      local.get 0
      i32.load offset=4
      local.get 5
      call $fn_278
      drop
      local.get 8
      local.get 6
      i32.const 12
      i32.add
      i32.const 108403
      call $fn_283
      local.tee 0
      i32.load
      local.get 0
      i32.load offset=4
      local.get 5
      call $fn_278
      local.get 6
      i32.const 4
      i32.add
      local.get 1
      call $fn_283
      local.tee 0
      i32.load
      local.get 0
      i32.load offset=4
      local.get 5
      call $fn_278
      drop
    end
    local.get 6
    i32.load offset=220
    local.get 9
    i32.add
    i32.const 1
    i32.add
    local.set 9
    call $fn_3264
    local.set 8
    block  ;; label = @1
      block  ;; label = @2
        local.get 10
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 35899
        call $fn_235
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 2
          i32.const 105643
          call $fn_235
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const 35918
          call $fn_235
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const 35932
          call $fn_235
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const 35945
          call $fn_235
          br_if 1 (;@2;)
        end
        block (result i32)  ;; label = @3
          i32.const 126303
          local.get 5
          i32.load
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
          drop
          block  ;; label = @4
            block  ;; label = @5
              i32.const 1856660
              i32.atomic.load
              i32.const 2
              i32.eq
              br_if 0 (;@5;)
              i32.const 1856660
              call $fn_467
              i32.eqz
              br_if 0 (;@5;)
              global.get 0
              i32.const 16
              i32.sub
              local.tee 11
              global.set 0
              i32.const 24
              i32.const 3760
              call $fn_490
              block  ;; label = @6
                i32.const 56
                call $fn_228
                local.tee 0
                i32.eqz
                if  ;; label = @7
                  i32.const 1856672
                  i32.const 0
                  i32.store
                  local.get 5
                  i32.const 7
                  i32.store
                  br 1 (;@6;)
                end
                local.get 0
                i32.const 0
                i32.store offset=52
                local.get 0
                i32.const 40
                i32.store offset=4
                local.get 0
                i32.const 0
                i32.store16 offset=8
                local.get 0
                local.get 0
                i32.const 9
                i32.add
                i32.store
                i32.const 1856672
                local.get 0
                i32.store
                i32.const 74122
                call $fn_988
                local.set 12
                local.get 5
                i32.load
                i32.const 0
                i32.gt_s
                br_if 0 (;@6;)
                local.get 0
                i32.const 0
                i32.store8 offset=9
                local.get 0
                i32.const 0
                i32.store offset=52
                local.get 0
                local.get 11
                i32.const 8
                i32.add
                local.get 12
                i32.const 126303
                local.get 12
                select
                call $fn_283
                local.tee 0
                i32.load
                local.get 0
                i32.load offset=4
                local.get 5
                call $fn_278
                drop
              end
              local.get 11
              i32.const 16
              i32.add
              global.set 0
              i32.const 1856664
              local.get 5
              i32.load
              i32.store
              i32.const 1856424
              i32.load
              drop
              i32.const 1856660
              i32.const 2
              i32.atomic.store
              i32.const 1856432
              i32.load
              drop
              br 1 (;@4;)
            end
            i32.const 1856664
            i32.load
            local.tee 0
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 5
            local.get 0
            i32.store
            i32.const 126303
            br 1 (;@3;)
          end
          i32.const 126303
          local.get 5
          i32.load
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
          drop
          i32.const 1856672
          i32.load
          i32.load
        end
        local.tee 0
        i32.load8_u
        i32.eqz
        br_if 0 (;@2;)
        i32.const 126303
        local.get 0
        local.get 9
        i32.const 126303
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        local.get 6
        i32.const 332
        i32.add
        local.get 5
        call $fn_5022
        local.tee 0
        br_if 1 (;@1;)
        i32.const 0
        local.set 0
        local.get 5
        i32.load
        i32.const 0
        i32.gt_s
        br_if 1 (;@1;)
      end
      local.get 7
      i32.const 52598
      local.get 7
      select
      local.set 7
      i32.const 1856700
      i32.load
      local.tee 0
      i32.const 2
      i32.eq
      if  ;; label = @2
        local.get 10
        local.get 6
        i32.load offset=276
        local.get 7
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        local.get 6
        i32.const 332
        i32.add
        local.get 5
        call $fn_3237
        local.tee 0
        br_if 1 (;@1;)
        i32.const 0
        local.set 0
        local.get 5
        i32.load
        i32.const 0
        i32.gt_s
        br_if 1 (;@1;)
        i32.const 1856700
        i32.load
        local.set 0
      end
      block  ;; label = @2
        local.get 0
        i32.const -3
        i32.and
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 8
          if  ;; label = @4
            local.get 10
            local.get 8
            i32.load8_u
            i32.eqz
            i32.and
            i32.eqz
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          i32.const 0
          local.set 8
          local.get 10
          br_if 1 (;@2;)
        end
        local.get 6
        i32.load offset=164
        local.get 8
        local.get 9
        local.get 7
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        local.get 6
        i32.const 332
        i32.add
        local.get 5
        call $fn_5022
        local.tee 0
        br_if 1 (;@1;)
        i32.const 0
        local.set 0
        local.get 5
        i32.load
        i32.const 0
        i32.gt_s
        br_if 1 (;@1;)
        i32.const 1856700
        i32.load
        local.set 0
      end
      block  ;; label = @2
        local.get 0
        i32.const 1
        i32.le_u
        if (result i32)  ;; label = @3
          local.get 10
          local.get 6
          i32.load offset=276
          local.get 7
          local.get 1
          local.get 2
          local.get 3
          local.get 4
          local.get 6
          i32.const 332
          i32.add
          local.get 5
          call $fn_3237
          local.tee 0
          br_if 2 (;@1;)
          i32.const 0
          local.set 0
          local.get 5
          i32.load
          i32.const 0
          i32.gt_s
          br_if 2 (;@1;)
          i32.const 1856700
          i32.load
        else
          local.get 0
        end
        i32.const 3
        i32.eq
        if  ;; label = @3
          local.get 10
          local.get 6
          i32.load offset=276
          local.get 7
          local.get 1
          local.get 2
          local.get 3
          local.get 4
          local.get 6
          i32.const 332
          i32.add
          local.get 5
          call $fn_3237
          local.tee 0
          br_if 2 (;@1;)
          i32.const 0
          local.set 0
          local.get 5
          i32.load
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        i32.const 0
        local.set 0
        local.get 5
        i32.load
        i32.const 0
        i32.gt_s
        br_if 1 (;@1;)
      end
      local.get 5
      i32.const 4
      local.get 6
      i32.load offset=332
      local.tee 1
      local.get 1
      i32.const 0
      i32.le_s
      select
      i32.store
    end
    local.get 6
    i32.load8_u offset=116
    if  ;; label = @1
      local.get 6
      i32.load offset=108
      call $fn_214
    end
    local.get 6
    i32.load8_u offset=172
    if  ;; label = @1
      local.get 6
      i32.load offset=164
      call $fn_214
    end
    local.get 6
    i32.load8_u offset=228
    if  ;; label = @1
      local.get 6
      i32.load offset=220
      call $fn_214
    end
    local.get 6
    i32.load8_u offset=284
    if  ;; label = @1
      local.get 6
      i32.load offset=276
      call $fn_214
    end
    local.get 6
    i32.const 336
    i32.add
    global.set 0
    local.get 0)
  ;; Function 5024
  (func $fn_5024 (type 5) (param i32 i32 i32) (result i32)
    local.get 2
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 2
    i32.load
    i32.const 0
    i32.le_s
    if (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        if  ;; label = @3
          local.get 1
          i32.load8_u
          br_if 1 (;@2;)
        end
        local.get 2
        i32.const 1
        i32.store
        i32.const 0
        return
      end
      i32.const 38404
      local.get 0
      local.get 1
      i32.const 0
      i32.const 0
      local.get 2
      call $fn_5023
    else
      i32.const 0
    end)
  ;; Function 5025
  (func $fn_5025 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 1
    call $fn_2001
    local.set 2
    block  ;; label = @1
      local.get 1
      i32.load
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 2
        i32.load8_u offset=12
        local.set 1
        local.get 2
        local.get 0
        v128.load align=4
        v128.store align=4
        local.get 2
        local.get 0
        i64.load offset=16 align=4
        i64.store offset=16 align=4
        local.get 2
        local.get 0
        i32.load offset=24
        i32.store offset=24
        local.get 2
        local.get 1
        i32.store8 offset=12
        i32.const 0
        call $fn_409
        i32.const 1856704
        local.tee 1
        i32.load
        local.tee 3
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 0
          i32.load offset=4
          local.tee 0
          local.get 3
          i32.load offset=4
          i32.eq
          br_if 0 (;@3;)
          i32.const 1856708
          i32.load
          local.tee 1
          i32.eqz
          if  ;; label = @4
            i32.const 1856708
            local.set 1
            br 3 (;@1;)
          end
          local.get 1
          i32.load offset=4
          local.get 0
          i32.eq
          br_if 0 (;@3;)
          i32.const 1856712
          i32.load
          local.tee 1
          i32.eqz
          if  ;; label = @4
            i32.const 1856712
            local.set 1
            br 3 (;@1;)
          end
          local.get 1
          i32.load offset=4
          local.get 0
          i32.eq
          br_if 0 (;@3;)
          i32.const 1856716
          i32.load
          local.tee 1
          i32.eqz
          if  ;; label = @4
            i32.const 1856716
            local.set 1
            br 3 (;@1;)
          end
          local.get 1
          i32.load offset=4
          local.get 0
          i32.eq
          br_if 0 (;@3;)
          i32.const 1856720
          i32.load
          local.tee 1
          i32.eqz
          if  ;; label = @4
            i32.const 1856720
            local.set 1
            br 3 (;@1;)
          end
          local.get 1
          i32.load offset=4
          local.get 0
          i32.eq
          br_if 0 (;@3;)
          i32.const 1856724
          i32.load
          local.tee 1
          i32.eqz
          if  ;; label = @4
            i32.const 1856724
            local.set 1
            br 3 (;@1;)
          end
          local.get 1
          i32.load offset=4
          local.get 0
          i32.eq
          br_if 0 (;@3;)
          i32.const 1856728
          i32.load
          local.tee 1
          i32.eqz
          if  ;; label = @4
            i32.const 1856728
            local.set 1
            br 3 (;@1;)
          end
          local.get 1
          i32.load offset=4
          local.get 0
          i32.eq
          br_if 0 (;@3;)
          i32.const 1856732
          i32.load
          local.tee 1
          i32.eqz
          if  ;; label = @4
            i32.const 1856732
            local.set 1
            br 3 (;@1;)
          end
          local.get 1
          i32.load offset=4
          local.get 0
          i32.eq
          br_if 0 (;@3;)
          i32.const 1856736
          i32.load
          local.tee 1
          i32.eqz
          if  ;; label = @4
            i32.const 1856736
            local.set 1
            br 3 (;@1;)
          end
          local.get 1
          i32.load offset=4
          local.get 0
          i32.eq
          br_if 0 (;@3;)
          i32.const 1856740
          i32.load
          local.tee 1
          i32.eqz
          if  ;; label = @4
            i32.const 1856740
            local.set 1
            br 3 (;@1;)
          end
          local.get 1
          i32.load offset=4
          local.get 0
          i32.eq
          br_if 0 (;@3;)
        end
        i32.const 1856536
        i32.atomic.load
        drop
        local.get 2
        call $fn_214
      end
      return
    end
    local.get 1
    local.get 2
    i32.store
    i32.const 1856536
    i32.atomic.load
    drop
    i32.const 23
    i32.const 3817
    call $fn_490)
  ;; Function 5026
  ;; Public source: icu::UDataPathIterator::UDataPathIterator(char const*, char const*, char const*, char const*, signed char, UErrorCode*) | third_party/externals/icu/source/common/udata.cpp | match: exact
  (func $fn_5026 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    local.get 0
    i32.const 0
    i32.store offset=76
    local.get 0
    i32.const 40
    i32.store offset=28
    local.get 0
    i64.const 0
    i64.store offset=12 align=4
    local.get 0
    i32.const 0
    i32.store offset=132
    local.get 0
    i32.const 40
    i32.store offset=84
    local.get 0
    i32.const 0
    i32.store16 offset=32
    local.get 0
    i32.const 0
    i32.store offset=188
    local.get 0
    i32.const 40
    i32.store offset=140
    local.get 0
    i32.const 0
    i32.store16 offset=88
    local.get 0
    i32.const 0
    i32.store16 offset=144
    local.get 0
    local.get 0
    i32.const 33
    i32.add
    i32.store offset=24
    local.get 0
    local.get 0
    i32.const 89
    i32.add
    i32.store offset=80
    local.get 0
    local.get 0
    i32.const 145
    i32.add
    i32.store offset=136
    local.get 0
    local.get 1
    if (result i32)  ;; label = @1
      local.get 1
    else
      call $fn_3264
    end
    i32.store
    local.get 2
    if  ;; label = @1
      local.get 0
      i32.const 136
      i32.add
      i32.const 47
      local.get 6
      call $fn_376
      local.get 7
      i32.const 8
      i32.add
      local.get 2
      call $fn_283
      local.tee 1
      i32.load
      local.get 1
      i32.load offset=4
      local.get 6
      call $fn_278
      drop
    end
    local.get 0
    local.get 3
    i32.const 47
    call $fn_986
    local.tee 1
    i32.const 1
    i32.add
    local.get 3
    local.get 1
    select
    local.tee 1
    i32.store offset=8
    local.get 0
    local.get 1
    call $fn_218
    i32.store offset=20
    local.get 0
    local.set 2
    local.get 1
    local.get 3
    i32.ne
    if  ;; label = @1
      local.get 0
      i32.const 24
      i32.add
      local.tee 2
      local.get 3
      local.get 1
      local.get 3
      i32.sub
      local.get 6
      call $fn_278
      drop
    end
    local.get 0
    local.get 2
    i32.load
    i32.store offset=4
    block (result i64)  ;; label = @1
      local.get 4
      if  ;; label = @2
        local.get 7
        local.get 4
        call $fn_283
        i64.load
        br 1 (;@1;)
      end
      local.get 7
      i32.const 126303
      call $fn_283
      i64.load
    end
    local.set 8
    local.get 0
    local.get 5
    i32.store8 offset=192
    local.get 0
    local.get 8
    i64.store offset=12 align=4
    local.get 7
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 5027
  ;; Public source: offsetTOCEntryCount(UDataMemory const*) | third_party/externals/icu/source/common/ucmndata.cpp | match: exact
  ;; Initial table slot: 3814, 3816
  (func $fn_5027 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=8
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    i32.load)
  ;; Function 5028
  ;; Public source: udata_checkCommonData | third_party/externals/icu/source/common/ucmndata.cpp | match: exact
  (func $fn_5028 (type 2) (param i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      i32.load
      i32.const 0
      i32.le_s
      if  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=4
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.load8_u offset=2
          i32.const 218
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.load8_u offset=3
          i32.const 39
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.load8_u offset=8
          br_if 0 (;@3;)
          local.get 2
          i32.load8_u offset=9
          br_if 0 (;@3;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.load8_u offset=12
              i32.const 67
              i32.sub
              br_table 0 (;@5;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 1 (;@4;) 2 (;@3;)
            end
            local.get 2
            i32.load8_u offset=13
            i32.const 109
            i32.ne
            br_if 1 (;@3;)
            local.get 2
            i32.load8_u offset=14
            i32.const 110
            i32.ne
            br_if 1 (;@3;)
            local.get 2
            i32.load8_u offset=15
            i32.const 68
            i32.ne
            br_if 1 (;@3;)
            local.get 2
            i32.load8_u offset=16
            i32.const 1
            i32.ne
            br_if 1 (;@3;)
            local.get 0
            i32.const 944544
            i32.store
            br 3 (;@1;)
          end
          local.get 2
          i32.load8_u offset=13
          i32.const 111
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.load8_u offset=14
          i32.const 67
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.load8_u offset=15
          i32.const 80
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.load8_u offset=16
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.const 944552
          i32.store
          br 2 (;@1;)
        end
        local.get 1
        i32.const 3
        i32.store
        local.get 0
        call $fn_507
      end
      return
    end
    local.get 0
    local.get 2
    local.get 2
    i32.load16_u
    i32.add
    i32.store offset=8)
  ;; Function 5029
  (func $fn_5029 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    i32.load offset=12
    local.tee 2
    if  ;; label = @1
      local.get 2
      call $fn_214
    end
    local.get 0
    local.get 1
    i32.load offset=16
    i32.store offset=16
    local.get 0
    local.get 1
    i32.load offset=20
    i32.store offset=20
    local.get 1
    i32.load offset=12
    local.get 0
    local.get 1
    v128.load align=4
    v128.store align=4
    local.get 0
    local.get 1
    i32.load offset=24
    i32.store offset=24
    if  ;; label = @1
      local.get 1
      i32.const 0
      i32.store offset=24
      local.get 1
      i32.const 0
      i32.store offset=12
      local.get 1
      i32.const 126303
      i32.store
      local.get 1
      i32.const 126303
      i32.store offset=4
    end)
  ;; Function 5030
  (func $fn_5030 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    local.get 1
    i32.store offset=8
    local.get 7
    local.get 1
    i32.store offset=12
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load
          i32.const 0
          i32.le_s
          if  ;; label = @4
            i32.const 1
            local.set 5
            block  ;; label = @5
              local.get 0
              i32.load offset=4
              local.tee 4
              i32.const -1
              i32.lt_s
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=8
              local.tee 1
              local.get 4
              i32.gt_s
              br_if 3 (;@2;)
              local.get 1
              i32.const 1073741823
              i32.gt_s
              br_if 0 (;@5;)
              local.get 1
              i32.const 1
              i32.shl
              local.tee 1
              local.get 4
              i32.const 1
              i32.add
              local.tee 4
              local.get 1
              local.get 4
              i32.gt_s
              select
              local.tee 1
              i32.const 536870911
              i32.gt_u
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=12
              local.get 1
              i32.const 2
              i32.shl
              call $fn_491
              local.tee 4
              br_if 2 (;@3;)
              i32.const 7
              local.set 5
            end
            local.get 3
            local.get 5
            i32.store
          end
          local.get 0
          i32.load offset=16
          local.tee 0
          i32.eqz
          br_if 2 (;@1;)
          local.get 7
          i32.load offset=8
          local.get 0
          call_indirect (type 0)
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        i32.store offset=8
        local.get 0
        local.get 4
        i32.store offset=12
        local.get 0
        i32.load offset=4
        local.set 4
      end
      block  ;; label = @2
        local.get 4
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 4
          br 1 (;@2;)
        end
        local.get 7
        i32.load offset=8
        local.set 3
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 0
          i32.load offset=12
          local.get 1
          local.get 4
          i32.add
          i32.const 2
          i32.div_s
          local.tee 5
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 8
          local.get 6
          local.get 3
          i32.store offset=8
          local.get 6
          local.get 8
          i32.store offset=12
          local.get 6
          local.get 8
          i32.store offset=4
          local.get 6
          local.get 3
          i32.store
          local.get 1
          local.get 5
          i32.const 1
          i32.add
          local.get 6
          i32.const 4
          i32.add
          local.get 6
          local.get 2
          call_indirect (type 3)
          i32.const 0
          i32.gt_s
          local.tee 8
          select
          local.tee 1
          local.get 5
          local.get 4
          local.get 8
          select
          local.tee 4
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=4
        local.tee 2
        local.get 4
        i32.le_s
        br_if 0 (;@2;)
        local.get 2
        local.tee 1
        local.get 4
        i32.sub
        i32.const 3
        i32.and
        local.tee 3
        if  ;; label = @3
          i32.const 0
          local.set 5
          loop  ;; label = @4
            local.get 0
            i32.load offset=12
            local.get 1
            i32.const 2
            i32.shl
            i32.add
            local.tee 8
            local.get 8
            i32.const 4
            i32.sub
            i32.load
            i32.store
            local.get 1
            i32.const 1
            i32.sub
            local.set 1
            local.get 5
            i32.const 1
            i32.add
            local.tee 5
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 4
        local.get 2
        i32.sub
        i32.const -3
        i32.ge_u
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 1
          i32.const 2
          i32.shl
          local.tee 2
          local.get 0
          i32.load offset=12
          i32.add
          local.tee 3
          local.get 3
          i32.const 4
          i32.sub
          i32.load
          i32.store
          local.get 0
          i32.load offset=12
          local.get 2
          i32.add
          local.tee 3
          i32.const 4
          i32.sub
          local.get 3
          i32.const 8
          i32.sub
          i32.load
          i32.store
          local.get 0
          i32.load offset=12
          local.get 2
          i32.add
          local.tee 3
          i32.const 8
          i32.sub
          local.get 3
          i32.const 12
          i32.sub
          i32.load
          i32.store
          local.get 0
          i32.load offset=12
          local.get 2
          i32.add
          local.tee 2
          i32.const 12
          i32.sub
          local.get 2
          i32.const 16
          i32.sub
          i32.load
          i32.store
          local.get 1
          i32.const 4
          i32.sub
          local.tee 1
          local.get 4
          i32.gt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=12
      local.get 4
      i32.const 2
      i32.shl
      i32.add
      local.get 7
      i32.load offset=8
      i32.store
      local.get 0
      local.get 0
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 7
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5031
  ;; Public source: icu::UVector::removeElement(void*) | third_party/externals/icu/source/common/uvector.cpp | match: exact
  (func $fn_5031 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load offset=4
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=20
          if  ;; label = @4
            local.get 3
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
            loop  ;; label = @5
              local.get 0
              i32.load offset=20
              local.set 3
              local.get 4
              local.get 1
              i32.store offset=12
              local.get 4
              local.get 0
              i32.load offset=12
              local.get 2
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.tee 5
              i32.store offset=8
              local.get 4
              local.get 1
              i32.store offset=4
              local.get 4
              local.get 5
              i32.store
              local.get 4
              i32.const 4
              i32.add
              local.get 4
              local.get 3
              call_indirect (type 3)
              br_if 3 (;@2;)
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              local.get 0
              i32.load offset=4
              i32.lt_s
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 3
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=12
          local.set 5
          loop  ;; label = @4
            local.get 1
            local.get 5
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.eq
            br_if 2 (;@2;)
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
        end
        i32.const 0
        local.set 3
        br 1 (;@1;)
      end
      i32.const 1
      local.set 3
      local.get 2
      local.get 0
      i32.load offset=4
      local.tee 1
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.set 5
      local.get 1
      i32.const 1
      i32.sub
      local.tee 1
      local.get 2
      i32.gt_u
      if  ;; label = @2
        loop  ;; label = @3
          local.get 0
          i32.load offset=12
          local.tee 1
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          local.get 1
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.store
          local.get 2
          local.get 0
          i32.load offset=4
          i32.const 1
          i32.sub
          local.tee 1
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 1
      i32.store offset=4
      local.get 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      local.get 0
      call_indirect (type 0)
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 5032
  ;; Public source: icu::UVector::setElementAt(void*, int) | third_party/externals/icu/source/common/uvector.cpp | match: exact
  (func $fn_5032 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=4
      i32.ge_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=12
        local.tee 3
        local.get 2
        i32.const 2
        i32.shl
        local.tee 2
        i32.add
        i32.load
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=16
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 5
        call_indirect (type 0)
        local.get 0
        i32.load offset=12
        local.set 3
      end
      local.get 2
      local.get 3
      i32.add
      local.get 1
      i32.store
      return
    end
    local.get 0
    i32.load offset=16
    local.tee 0
    if  ;; label = @1
      local.get 1
      local.get 0
      call_indirect (type 0)
    end)
  ;; Function 5033
  (func $fn_5033 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      i32.const 1
      local.set 6
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=4
            local.tee 4
            i32.const 0
            i32.lt_s
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=8
            local.tee 3
            local.get 4
            i32.ge_s
            br_if 2 (;@2;)
            local.get 3
            i32.const 1073741823
            i32.gt_s
            br_if 0 (;@4;)
            local.get 3
            i32.const 1
            i32.shl
            local.tee 3
            local.get 4
            local.get 3
            local.get 4
            i32.gt_s
            select
            local.tee 3
            i32.const 536870911
            i32.gt_u
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=12
            local.get 3
            i32.const 2
            i32.shl
            call $fn_491
            local.tee 4
            br_if 1 (;@3;)
            i32.const 7
            local.set 6
          end
          local.get 2
          local.get 6
          i32.store
          return
        end
        local.get 0
        local.get 3
        i32.store offset=8
        local.get 0
        local.get 4
        i32.store offset=12
        local.get 1
        i32.load offset=4
        local.set 4
      end
      local.get 0
      local.set 3
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          local.tee 6
          i32.load
          i32.const 0
          i32.le_s
          if  ;; label = @4
            local.get 4
            i32.const 0
            i32.lt_s
            br_if 1 (;@3;)
            local.get 4
            local.get 3
            i32.load offset=8
            local.tee 0
            i32.gt_s
            if  ;; label = @5
              local.get 0
              i32.const 1073741824
              i32.ge_s
              br_if 2 (;@3;)
              local.get 0
              i32.const 1
              i32.shl
              local.tee 0
              local.get 4
              local.get 0
              local.get 4
              i32.gt_s
              select
              local.tee 0
              i32.const 536870912
              i32.ge_u
              br_if 2 (;@3;)
              local.get 3
              i32.load offset=12
              local.get 0
              i32.const 2
              i32.shl
              call $fn_491
              local.tee 2
              i32.eqz
              if  ;; label = @6
                local.get 6
                i32.const 7
                i32.store
                br 4 (;@2;)
              end
              local.get 3
              local.get 0
              i32.store offset=8
              local.get 3
              local.get 2
              i32.store offset=12
            end
            block  ;; label = @5
              local.get 3
              i32.load offset=4
              local.tee 0
              local.get 4
              i32.ge_s
              if  ;; label = @6
                local.get 0
                local.get 4
                i32.le_u
                br_if 1 (;@5;)
                loop  ;; label = @7
                  local.get 0
                  local.tee 2
                  i32.const 1
                  i32.sub
                  local.set 0
                  block  ;; label = @8
                    local.get 2
                    local.get 3
                    i32.load offset=4
                    local.tee 5
                    i32.gt_s
                    br_if 0 (;@8;)
                    local.get 3
                    i32.load offset=12
                    local.get 0
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.set 7
                    local.get 0
                    local.tee 2
                    local.get 5
                    i32.const 1
                    i32.sub
                    local.tee 5
                    i32.lt_u
                    if  ;; label = @9
                      loop  ;; label = @10
                        local.get 3
                        i32.load offset=12
                        local.tee 5
                        local.get 2
                        i32.const 2
                        i32.shl
                        i32.add
                        local.get 5
                        local.get 2
                        i32.const 1
                        i32.add
                        local.tee 2
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        i32.store
                        local.get 2
                        local.get 3
                        i32.load offset=4
                        i32.const 1
                        i32.sub
                        local.tee 5
                        i32.lt_s
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 3
                    local.get 5
                    i32.store offset=4
                    local.get 7
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 3
                    i32.load offset=16
                    local.tee 2
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 7
                    local.get 2
                    call_indirect (type 0)
                  end
                  local.get 0
                  local.get 4
                  i32.gt_s
                  br_if 0 (;@7;)
                end
                br 1 (;@5;)
              end
              local.get 4
              local.get 0
              local.tee 2
              i32.sub
              i32.const 3
              i32.and
              local.tee 7
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 3
                  i32.load offset=12
                  local.get 2
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.const 0
                  i32.store
                  local.get 2
                  i32.const 1
                  i32.add
                  local.set 2
                  local.get 5
                  i32.const 1
                  i32.add
                  local.tee 5
                  local.get 7
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              local.get 4
              i32.sub
              i32.const -4
              i32.gt_u
              br_if 0 (;@5;)
              loop  ;; label = @6
                local.get 2
                i32.const 2
                i32.shl
                local.tee 0
                local.get 3
                i32.load offset=12
                i32.add
                i32.const 0
                i32.store
                local.get 3
                i32.load offset=12
                local.get 0
                i32.add
                i32.const 0
                i32.store offset=4
                local.get 3
                i32.load offset=12
                local.get 0
                i32.add
                i32.const 0
                i32.store offset=8
                local.get 3
                i32.load offset=12
                local.get 0
                i32.add
                i32.const 0
                i32.store offset=12
                local.get 2
                i32.const 4
                i32.add
                local.tee 2
                local.get 4
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 3
            local.get 4
            i32.store offset=4
          end
          br 1 (;@2;)
        end
        local.get 6
        i32.const 1
        i32.store
      end
      local.get 6
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 0
      local.set 2
      loop  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load offset=12
          local.tee 6
          local.get 2
          i32.const 2
          i32.shl
          local.tee 0
          i32.add
          i32.load
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=16
          local.tee 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          local.get 5
          call_indirect (type 0)
          local.get 3
          i32.load offset=12
          local.set 6
        end
        local.get 0
        local.get 6
        i32.add
        local.get 1
        i32.load offset=12
        local.get 0
        i32.add
        call $fn_4970
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 1
        i32.load offset=4
        i32.lt_s
        br_if 0 (;@2;)
      end
    end)
  ;; Function 5034
  ;; Public source: icu::UVector::UVector(UErrorCode&) | third_party/externals/icu/source/common/uvector.cpp | match: exact
  (func $fn_5034 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=4 align=4
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 0
    i32.const 944520
    i32.store
    local.get 1
    i32.load
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 0
      i32.const 32
      call $fn_228
      local.tee 2
      i32.store offset=12
      local.get 2
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 7
        i32.store
        local.get 0
        return
      end
      local.get 0
      i32.const 8
      i32.store offset=8
    end
    local.get 0)
  ;; Function 5035
  ;; Public source: _uhash_remove(UHashtable*, UElement) | third_party/externals/icu/source/common/uhash.cpp | match: exact
  (func $fn_5035 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 1
    i32.load offset=4
    local.set 3
    local.get 4
    local.get 2
    i32.store offset=16
    local.get 4
    local.get 2
    i32.store offset=20
    local.get 4
    i32.const 16
    i32.add
    local.get 3
    call_indirect (type 1)
    local.get 1
    i32.load
    local.set 10
    i32.const 2147483647
    i32.and
    local.tee 11
    i32.const 67108864
    i32.xor
    local.get 1
    i32.load offset=28
    local.tee 7
    i32.rem_s
    local.tee 12
    local.set 8
    i32.const -1
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 11
              local.get 10
              local.get 8
              i32.const 12
              i32.mul
              i32.add
              local.tee 6
              i32.load
              local.tee 9
              i32.eq
              if  ;; label = @6
                local.get 1
                i32.load offset=8
                local.set 7
                local.get 4
                local.get 2
                i32.store offset=28
                local.get 4
                local.get 6
                i32.load offset=8
                local.tee 13
                i32.store offset=24
                local.get 4
                local.get 2
                i32.store offset=12
                local.get 4
                local.get 13
                i32.store offset=8
                local.get 4
                i32.const 12
                i32.add
                local.get 4
                i32.const 8
                i32.add
                local.get 7
                call_indirect (type 3)
                br_if 4 (;@2;)
                local.get 1
                i32.load offset=28
                local.set 7
                br 1 (;@5;)
              end
              local.get 9
              i32.const 0
              i32.ge_s
              br_if 0 (;@5;)
              local.get 8
              local.get 3
              local.get 3
              i32.const 0
              i32.lt_s
              select
              local.set 3
              local.get 9
              i32.const -2147483647
              i32.eq
              br_if 2 (;@3;)
            end
            local.get 5
            i32.eqz
            if  ;; label = @5
              local.get 11
              local.get 7
              i32.const 1
              i32.sub
              i32.rem_s
              i32.const 1
              i32.add
              local.set 5
            end
            local.get 5
            local.get 8
            i32.add
            local.get 7
            i32.rem_s
            local.tee 8
            local.get 12
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          i32.const 0
          i32.ge_s
          br_if 0 (;@3;)
          local.get 12
          local.set 3
          local.get 9
          i32.const -2147483647
          i32.ne
          br_if 2 (;@1;)
        end
        local.get 10
        local.get 3
        i32.const 12
        i32.mul
        i32.add
        local.set 6
      end
      local.get 0
      i32.const 0
      i32.store
      block  ;; label = @2
        local.get 6
        i32.load
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load offset=24
        i32.const 1
        i32.sub
        i32.store offset=24
        local.get 6
        i32.load offset=4
        local.set 2
        block  ;; label = @3
          local.get 1
          i32.load offset=16
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.load offset=8
          local.tee 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          local.get 3
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 1
          i32.load offset=20
          local.tee 3
          i32.eqz
          if  ;; label = @4
            local.get 2
            local.set 5
            br 1 (;@3;)
          end
          i32.const 0
          local.set 5
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 3
          call_indirect (type 0)
        end
        local.get 6
        i32.const 0
        i32.store offset=8
        local.get 6
        i64.const 2147483648
        i64.store align=4
        local.get 0
        local.get 5
        i32.store
        local.get 1
        i32.load offset=24
        local.get 1
        i32.load offset=36
        i32.ge_s
        br_if 0 (;@2;)
        local.get 4
        i32.const 0
        i32.store offset=28
        local.get 1
        local.get 4
        i32.const 28
        i32.add
        call $fn_5036
      end
      local.get 4
      i32.const 32
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 5036
  ;; Public source: _uhash_rehash(UHashtable*, UErrorCode*) | third_party/externals/icu/source/common/uhash.cpp | match: exact
  (func $fn_5036 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load8_s offset=48
    local.set 2
    local.get 0
    i32.load offset=28
    local.set 6
    local.get 0
    i32.load
    local.set 9
    block  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 0
        i32.load offset=24
        local.tee 5
        local.get 0
        i32.load offset=32
        i32.gt_s
        if  ;; label = @3
          local.get 2
          i32.const 27
          i32.gt_s
          br_if 2 (;@1;)
          local.get 2
          i32.const 1
          i32.add
          br 1 (;@2;)
        end
        local.get 5
        local.get 0
        i32.load offset=36
        i32.ge_s
        br_if 1 (;@1;)
        local.get 2
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 2
        i32.const 1
        i32.sub
      end
      local.set 3
      block  ;; label = @2
        local.get 1
        i32.load
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 0
        local.get 3
        i32.store8 offset=48
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        i32.const 536224
        i32.add
        i32.load
        local.tee 2
        i32.store offset=28
        local.get 0
        local.get 2
        i32.const 12
        i32.mul
        call $fn_228
        local.tee 3
        i32.store
        local.get 3
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.const 7
          i32.store
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=28
        local.tee 2
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 3
          local.get 2
          i32.const 12
          i32.mul
          i32.add
          local.set 5
          loop  ;; label = @4
            local.get 3
            i32.const 0
            i32.store offset=8
            local.get 3
            i64.const 2147483649
            i64.store align=4
            local.get 3
            i32.const 12
            i32.add
            local.tee 3
            local.get 5
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.const 0
        i32.store offset=24
        local.get 0
        local.get 0
        f32.load offset=44
        local.get 2
        f32.convert_i32_s
        local.tee 17
        f32.mul
        i32.trunc_sat_f32_s
        i32.store offset=36
        local.get 0
        local.get 0
        f32.load offset=40
        local.get 17
        f32.mul
        i32.trunc_sat_f32_s
        i32.store offset=32
        local.get 1
        i32.load
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 6
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            loop  ;; label = @5
              local.get 9
              local.get 6
              i32.const 1
              i32.sub
              local.tee 15
              i32.const 12
              i32.mul
              i32.add
              local.tee 8
              i32.load
              local.tee 10
              i32.const 0
              i32.ge_s
              if  ;; label = @6
                local.get 8
                i32.load offset=8
                local.set 13
                local.get 0
                i32.load
                local.set 14
                i32.const 0
                local.set 11
                i32.const -1
                local.set 2
                local.get 10
                i32.const 67108864
                i32.xor
                local.get 0
                i32.load offset=28
                local.tee 1
                i32.rem_s
                local.tee 5
                local.set 3
                block  ;; label = @7
                  block  ;; label = @8
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 10
                        local.get 14
                        local.get 3
                        i32.const 12
                        i32.mul
                        i32.add
                        local.tee 7
                        i32.load
                        local.tee 12
                        i32.eq
                        if  ;; label = @11
                          local.get 0
                          i32.load offset=8
                          local.set 1
                          local.get 4
                          local.get 13
                          i32.store offset=12
                          local.get 4
                          local.get 7
                          i32.load offset=8
                          local.tee 16
                          i32.store offset=8
                          local.get 4
                          local.get 13
                          i32.store offset=4
                          local.get 4
                          local.get 16
                          i32.store
                          local.get 4
                          i32.const 4
                          i32.add
                          local.get 4
                          local.get 1
                          call_indirect (type 3)
                          br_if 4 (;@7;)
                          local.get 0
                          i32.load offset=28
                          local.set 1
                          br 1 (;@10;)
                        end
                        local.get 12
                        i32.const 0
                        i32.ge_s
                        br_if 0 (;@10;)
                        local.get 3
                        local.get 2
                        local.get 2
                        i32.const 0
                        i32.lt_s
                        select
                        local.set 2
                        local.get 12
                        i32.const -2147483647
                        i32.eq
                        br_if 2 (;@8;)
                      end
                      local.get 11
                      i32.eqz
                      if  ;; label = @10
                        local.get 10
                        local.get 1
                        i32.const 1
                        i32.sub
                        i32.rem_s
                        i32.const 1
                        i32.add
                        local.set 11
                      end
                      local.get 3
                      local.get 11
                      i32.add
                      local.get 1
                      i32.rem_s
                      local.tee 3
                      local.get 5
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 2
                    i32.const 0
                    i32.ge_s
                    br_if 0 (;@8;)
                    local.get 5
                    local.set 2
                    local.get 12
                    i32.const -2147483647
                    i32.ne
                    br_if 5 (;@3;)
                  end
                  local.get 14
                  local.get 2
                  i32.const 12
                  i32.mul
                  i32.add
                  local.set 7
                end
                local.get 7
                local.get 8
                i32.load offset=8
                i32.store offset=8
                local.get 7
                local.get 8
                i32.load offset=4
                i32.store offset=4
                local.get 7
                local.get 8
                i32.load
                i32.store
                local.get 0
                local.get 0
                i32.load offset=24
                i32.const 1
                i32.add
                i32.store offset=24
              end
              local.get 6
              i32.const 1
              i32.gt_s
              local.get 15
              local.set 6
              br_if 0 (;@5;)
            end
          end
          local.get 9
          call $fn_214
          br 2 (;@1;)
        end
        call $fn_225
        unreachable
      end
      local.get 0
      local.get 6
      i32.store offset=28
      local.get 0
      local.get 9
      i32.store
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5037
  ;; Public source: ulocimp_forLanguageTag(char const*, int, icu::ByteSink&, int*, UErrorCode&) | third_party/externals/icu/source/common/uloc_tag.cpp | match: close
  (func $fn_5037 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 256
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 4
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 5
      i32.const 0
      i32.store offset=204
      local.get 3
      if  ;; label = @2
        local.get 3
        i32.const 0
        i32.store
      end
      local.get 1
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 0
        call $fn_218
        local.set 1
      end
      block  ;; label = @2
        local.get 1
        i32.const 1
        i32.add
        call $fn_228
        local.tee 6
        if  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            local.get 0
            local.get 1
            memory.copy
          end
          local.get 1
          local.get 6
          i32.add
          i32.const 0
          i32.store8
          i32.const 44
          call $fn_228
          local.tee 14
          br_if 1 (;@2;)
          local.get 6
          call $fn_214
        end
        local.get 4
        i32.const 7
        i32.store
        br 1 (;@1;)
      end
      local.get 14
      i64.const 0
      i64.store offset=8 align=4
      local.get 14
      i64.const 0
      i64.store offset=28 align=4
      local.get 14
      local.get 6
      i32.store
      local.get 14
      i32.const 536214
      i32.store offset=4
      local.get 14
      i32.const 0
      i32.store offset=16
      local.get 14
      i32.const 536214
      i32.store offset=40
      local.get 14
      i32.const 536214
      i32.store offset=24
      local.get 14
      i32.const 536214
      i32.store offset=20
      local.get 14
      i32.const 536214
      i32.store offset=36
      block  ;; label = @2
        local.get 1
        i32.const 2
        i32.lt_s
        br_if 0 (;@2;)
        local.get 14
        i32.const 32
        i32.add
        local.set 19
        local.get 14
        i32.const 8
        i32.add
        local.set 22
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block (result i32)  ;; label = @5
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  local.get 9
                  local.tee 10
                  i32.const 2
                  i32.shl
                  i32.const 944096
                  i32.add
                  i32.load
                  local.tee 7
                  call $fn_218
                  local.tee 8
                  i32.lt_s
                  br_if 0 (;@7;)
                  local.get 1
                  local.get 8
                  i32.gt_s
                  if  ;; label = @8
                    local.get 6
                    local.get 8
                    i32.add
                    i32.load8_u
                    i32.const 45
                    i32.ne
                    br_if 1 (;@7;)
                  end
                  local.get 7
                  local.get 6
                  local.get 8
                  call $fn_1720
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 10
                      i32.const 2
                      i32.shl
                      i32.const 944100
                      i32.add
                      i32.load
                      local.tee 12
                      call $fn_218
                      local.tee 7
                      local.get 1
                      local.get 8
                      i32.sub
                      local.tee 9
                      i32.add
                      local.tee 10
                      local.get 1
                      i32.le_s
                      if  ;; label = @10
                        local.get 1
                        local.set 15
                        br 1 (;@9;)
                      end
                      local.get 6
                      call $fn_214
                      local.get 14
                      local.get 10
                      i32.const 1
                      i32.add
                      call $fn_228
                      local.tee 6
                      i32.store
                      local.get 10
                      local.set 15
                      local.get 6
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    local.get 6
                    local.get 12
                    call $fn_443
                    local.set 6
                    local.get 8
                    local.tee 1
                    local.get 15
                    i32.ne
                    if  ;; label = @9
                      local.get 9
                      if  ;; label = @10
                        local.get 6
                        local.get 7
                        i32.add
                        local.get 0
                        local.get 1
                        i32.add
                        local.get 9
                        memory.copy
                      end
                      local.get 6
                      local.get 10
                      i32.add
                      i32.const 0
                      i32.store8
                      local.get 15
                      local.set 1
                    end
                    local.get 8
                    local.get 7
                    i32.sub
                    local.tee 18
                    local.get 8
                    i32.eqz
                    br_if 3 (;@5;)
                    drop
                    br 4 (;@4;)
                  end
                  local.get 4
                  i32.const 7
                  i32.store
                  i32.const 0
                  br 4 (;@3;)
                end
                local.get 10
                i32.const 2
                i32.add
                local.set 9
                local.get 10
                i32.const 48
                i32.lt_u
                br_if 0 (;@6;)
              end
              i32.const 0
            end
            local.set 18
            i32.const 0
            local.set 7
            loop  ;; label = @5
              block  ;; label = @6
                local.get 7
                i32.const 2
                i32.shl
                local.tee 8
                i32.const 944304
                i32.add
                i32.load
                local.tee 0
                local.get 6
                local.get 0
                call $fn_218
                local.tee 0
                call $fn_1720
                br_if 0 (;@6;)
                local.get 0
                local.get 6
                i32.add
                local.tee 10
                i32.load8_u
                local.tee 9
                i32.const 45
                i32.ne
                i32.const 0
                local.get 9
                select
                br_if 0 (;@6;)
                local.get 8
                i32.const 944308
                i32.add
                i32.load
                local.tee 7
                call $fn_218
                local.tee 8
                if  ;; label = @7
                  local.get 14
                  i32.load
                  local.get 7
                  local.get 8
                  memory.copy
                end
                local.get 6
                local.get 8
                i32.add
                local.set 7
                block  ;; label = @7
                  local.get 10
                  i32.load8_u
                  i32.const 45
                  i32.eq
                  if  ;; label = @8
                    local.get 1
                    local.get 0
                    i32.sub
                    i32.const 1
                    i32.add
                    local.tee 1
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 7
                    local.get 10
                    local.get 1
                    memory.copy
                    local.get 0
                    local.get 8
                    i32.sub
                    local.set 18
                    br 4 (;@4;)
                  end
                  local.get 7
                  i32.const 0
                  i32.store8
                end
                local.get 0
                local.get 8
                i32.sub
                local.set 18
                br 2 (;@4;)
              end
              local.get 7
              i32.const 50
              i32.lt_u
              local.get 7
              i32.const 2
              i32.add
              local.set 7
              br_if 0 (;@5;)
            end
          end
          i32.const 129
          local.set 12
          local.get 6
          local.set 8
          i32.const 0
          local.set 10
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    loop  ;; label = @9
                      local.get 6
                      local.set 1
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          i32.load8_u
                          local.tee 16
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 16
                          i32.const 45
                          i32.eq
                          br_if 0 (;@11;)
                          local.get 1
                          i32.const 1
                          i32.add
                          local.set 1
                          br 1 (;@10;)
                        end
                      end
                      local.get 1
                      i32.const 1
                      i32.add
                      local.tee 11
                      i32.const 0
                      local.get 16
                      select
                      local.set 20
                      local.get 1
                      local.get 6
                      i32.sub
                      local.set 7
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 12
                            i32.const 1
                            i32.and
                            i32.eqz
                            br_if 0 (;@12;)
                            i32.const 0
                            local.set 9
                            local.get 7
                            local.tee 15
                            i32.const 0
                            i32.lt_s
                            if  ;; label = @13
                              local.get 6
                              call $fn_218
                              local.set 15
                            end
                            local.get 15
                            i32.const 2
                            i32.sub
                            i32.const 6
                            i32.gt_u
                            br_if 0 (;@12;)
                            loop  ;; label = @13
                              local.get 6
                              local.get 9
                              i32.add
                              i32.load8_s
                              i32.const 223
                              i32.and
                              i32.const 65
                              i32.sub
                              i32.const 255
                              i32.and
                              i32.const 26
                              i32.lt_u
                              local.tee 0
                              if  ;; label = @14
                                local.get 9
                                i32.const 1
                                i32.add
                                local.tee 9
                                local.get 15
                                i32.ne
                                br_if 1 (;@13;)
                              end
                            end
                            local.get 0
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 1
                            i32.const 0
                            i32.store8
                            local.get 14
                            local.get 6
                            call $fn_959
                            i32.store offset=4
                            i32.const 190
                            i32.const 188
                            local.get 7
                            i32.const 4
                            i32.lt_s
                            select
                            local.set 12
                            local.get 1
                            local.set 8
                            br 1 (;@11;)
                          end
                          block  ;; label = @12
                            local.get 12
                            i32.const 2
                            i32.and
                            i32.eqz
                            br_if 0 (;@12;)
                            i32.const 0
                            local.set 9
                            local.get 7
                            i32.const 0
                            i32.lt_s
                            if (result i32)  ;; label = @13
                              local.get 6
                              call $fn_218
                            else
                              local.get 7
                            end
                            i32.const 3
                            i32.ne
                            br_if 0 (;@12;)
                            loop  ;; label = @13
                              local.get 6
                              local.get 9
                              i32.add
                              i32.load8_s
                              i32.const 223
                              i32.and
                              i32.const 65
                              i32.sub
                              i32.const 255
                              i32.and
                              i32.const 26
                              i32.lt_u
                              local.tee 0
                              if  ;; label = @14
                                local.get 9
                                i32.const 1
                                i32.add
                                local.tee 9
                                i32.const 3
                                i32.ne
                                br_if 1 (;@13;)
                              end
                            end
                            local.get 0
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 1
                            i32.const 0
                            i32.store8
                            local.get 22
                            local.get 17
                            i32.const 2
                            i32.shl
                            i32.add
                            local.get 6
                            call $fn_959
                            i32.store
                            i32.const 190
                            i32.const 188
                            local.get 17
                            i32.const 2
                            i32.lt_s
                            select
                            local.set 12
                            local.get 17
                            i32.const 1
                            i32.add
                            local.set 17
                            local.get 1
                            local.set 8
                            br 1 (;@11;)
                          end
                          block  ;; label = @12
                            local.get 12
                            i32.const 4
                            i32.and
                            i32.eqz
                            br_if 0 (;@12;)
                            i32.const 0
                            local.set 9
                            local.get 7
                            i32.const 0
                            i32.lt_s
                            if (result i32)  ;; label = @13
                              local.get 6
                              call $fn_218
                            else
                              local.get 7
                            end
                            i32.const 4
                            i32.ne
                            br_if 0 (;@12;)
                            loop  ;; label = @13
                              local.get 6
                              local.get 9
                              i32.add
                              i32.load8_s
                              i32.const 223
                              i32.and
                              i32.const 65
                              i32.sub
                              i32.const 255
                              i32.and
                              i32.const 26
                              i32.lt_u
                              local.tee 0
                              if  ;; label = @14
                                local.get 9
                                i32.const 1
                                i32.add
                                local.tee 9
                                i32.const 4
                                i32.ne
                                br_if 1 (;@13;)
                              end
                            end
                            local.get 0
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 1
                            i32.const 0
                            i32.store8
                            local.get 6
                            local.get 6
                            i32.load8_s
                            local.tee 0
                            i32.const 32
                            i32.sub
                            local.get 0
                            local.get 0
                            i32.const 97
                            i32.sub
                            i32.const 255
                            i32.and
                            i32.const 26
                            i32.lt_u
                            select
                            i32.extend8_s
                            i32.store8
                            local.get 6
                            i32.load8_u offset=1
                            local.tee 9
                            if  ;; label = @13
                              local.get 6
                              i32.const 1
                              i32.add
                              local.set 7
                              loop  ;; label = @14
                                local.get 7
                                local.get 9
                                i32.extend8_s
                                local.tee 0
                                i32.const 32
                                i32.or
                                local.get 0
                                local.get 0
                                i32.const 65
                                i32.sub
                                i32.const 255
                                i32.and
                                i32.const 26
                                i32.lt_u
                                select
                                i32.store8
                                local.get 7
                                i32.load8_u offset=1
                                local.set 9
                                local.get 7
                                i32.const 1
                                i32.add
                                local.set 7
                                local.get 9
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 14
                            local.get 6
                            i32.store offset=20
                            i32.const 184
                            local.set 12
                            local.get 1
                            local.set 8
                            br 1 (;@11;)
                          end
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 12
                                  i32.const 8
                                  i32.and
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  i32.const 0
                                  local.set 9
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 7
                                        i32.const 0
                                        i32.lt_s
                                        if (result i32)  ;; label = @19
                                          local.get 6
                                          call $fn_218
                                        else
                                          local.get 7
                                        end
                                        i32.const 2
                                        i32.sub
                                        br_table 0 (;@18;) 1 (;@17;) 3 (;@15;)
                                      end
                                      loop  ;; label = @18
                                        local.get 6
                                        local.get 9
                                        i32.add
                                        i32.load8_s
                                        i32.const 223
                                        i32.and
                                        i32.const 65
                                        i32.sub
                                        i32.const 255
                                        i32.and
                                        i32.const 26
                                        i32.lt_u
                                        local.tee 0
                                        if  ;; label = @19
                                          local.get 9
                                          i32.const 1
                                          i32.add
                                          local.tee 9
                                          i32.const 2
                                          i32.ne
                                          br_if 1 (;@18;)
                                        end
                                      end
                                      local.get 0
                                      br_if 1 (;@16;)
                                      br 2 (;@15;)
                                    end
                                    local.get 6
                                    i32.load8_u
                                    i32.const 48
                                    i32.sub
                                    i32.const 255
                                    i32.and
                                    i32.const 9
                                    i32.gt_u
                                    br_if 1 (;@15;)
                                    local.get 6
                                    i32.load8_u offset=1
                                    i32.const 48
                                    i32.sub
                                    i32.const 255
                                    i32.and
                                    i32.const 9
                                    i32.gt_u
                                    br_if 1 (;@15;)
                                    local.get 6
                                    i32.load8_u offset=2
                                    i32.const 48
                                    i32.sub
                                    i32.const 255
                                    i32.and
                                    i32.const 9
                                    i32.gt_u
                                    br_if 1 (;@15;)
                                  end
                                  local.get 1
                                  i32.const 0
                                  i32.store8
                                  local.get 14
                                  local.get 6
                                  call $fn_3268
                                  i32.store offset=24
                                  br 1 (;@14;)
                                end
                                local.get 12
                                i32.const 16
                                i32.and
                                i32.eqz
                                br_if 2 (;@12;)
                                local.get 6
                                local.get 7
                                call $fn_1715
                                i32.eqz
                                if  ;; label = @15
                                  local.get 23
                                  i32.eqz
                                  br_if 3 (;@12;)
                                  block (result i32)  ;; label = @16
                                    i32.const 0
                                    local.set 9
                                    local.get 7
                                    local.tee 0
                                    i32.const 0
                                    i32.lt_s
                                    if  ;; label = @17
                                      local.get 6
                                      call $fn_218
                                      local.set 0
                                    end
                                    i32.const 0
                                    local.get 0
                                    i32.const 1
                                    i32.sub
                                    i32.const 7
                                    i32.gt_u
                                    br_if 0 (;@16;)
                                    drop
                                    loop  ;; label = @17
                                      block  ;; label = @18
                                        local.get 6
                                        local.get 9
                                        i32.add
                                        local.tee 15
                                        i32.load8_s
                                        i32.const 223
                                        i32.and
                                        i32.const 65
                                        i32.sub
                                        i32.const 255
                                        i32.and
                                        i32.const 26
                                        i32.lt_u
                                        br_if 0 (;@18;)
                                        local.get 15
                                        i32.load8_u
                                        i32.const 48
                                        i32.sub
                                        i32.const 255
                                        i32.and
                                        i32.const 9
                                        i32.le_u
                                        br_if 0 (;@18;)
                                        i32.const 0
                                        br 2 (;@16;)
                                      end
                                      local.get 9
                                      i32.const 1
                                      i32.add
                                      local.tee 9
                                      local.get 0
                                      i32.ne
                                      br_if 0 (;@17;)
                                    end
                                    i32.const 1
                                  end
                                  i32.eqz
                                  br_if 3 (;@12;)
                                end
                                i32.const 8
                                call $fn_228
                                local.set 0
                                local.get 4
                                i32.load
                                local.set 7
                                block  ;; label = @15
                                  local.get 0
                                  br_if 0 (;@15;)
                                  local.get 7
                                  i32.const 0
                                  i32.gt_s
                                  br_if 0 (;@15;)
                                  local.get 4
                                  i32.const 7
                                  i32.store
                                  br 11 (;@4;)
                                end
                                local.get 7
                                i32.const 0
                                i32.gt_s
                                br_if 1 (;@13;)
                                local.get 1
                                i32.const 0
                                i32.store8
                                local.get 0
                                local.get 6
                                call $fn_3268
                                i32.store
                                local.get 5
                                local.get 0
                                i32.store offset=156
                                block (result i32)  ;; label = @15
                                  local.get 5
                                  i32.load offset=156
                                  local.set 6
                                  local.get 14
                                  i32.load offset=28
                                  local.tee 0
                                  if  ;; label = @16
                                    local.get 6
                                    i32.load
                                    local.set 9
                                    loop  ;; label = @17
                                      i32.const 0
                                      local.get 9
                                      local.get 0
                                      local.tee 7
                                      i32.load
                                      call $fn_235
                                      i32.eqz
                                      br_if 2 (;@15;)
                                      drop
                                      local.get 0
                                      i32.load offset=4
                                      local.tee 0
                                      br_if 0 (;@17;)
                                    end
                                    local.get 6
                                    i32.const 0
                                    i32.store offset=4
                                    local.get 5
                                    i32.const 0
                                    i32.store offset=156
                                    local.get 7
                                    local.get 6
                                    i32.store offset=4
                                    i32.const 1
                                    br 1 (;@15;)
                                  end
                                  local.get 6
                                  i32.const 0
                                  i32.store offset=4
                                  local.get 5
                                  i32.const 0
                                  i32.store offset=156
                                  local.get 14
                                  local.get 6
                                  i32.store offset=28
                                  i32.const 1
                                end
                                local.get 5
                                i32.load offset=156
                                local.tee 7
                                if  ;; label = @15
                                  local.get 7
                                  call $fn_222
                                end
                                i32.eqz
                                br_if 4 (;@10;)
                              end
                              i32.const 176
                              local.set 12
                              local.get 1
                              local.set 8
                              br 2 (;@11;)
                            end
                            local.get 0
                            i32.eqz
                            br_if 8 (;@4;)
                            local.get 0
                            call $fn_222
                            local.get 14
                            i32.load
                            br 9 (;@3;)
                          end
                          block  ;; label = @12
                            local.get 12
                            i32.const 32
                            i32.and
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 7
                            i32.const 0
                            i32.lt_s
                            if (result i32)  ;; label = @13
                              local.get 6
                              call $fn_218
                            else
                              local.get 7
                            end
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 6
                            i32.load8_s
                            local.tee 0
                            i32.const 223
                            i32.and
                            i32.const 65
                            i32.sub
                            i32.const 255
                            i32.and
                            i32.const 26
                            i32.ge_u
                            if  ;; label = @13
                              local.get 0
                              i32.const 48
                              i32.sub
                              i32.const 255
                              i32.and
                              i32.const 9
                              i32.gt_u
                              br_if 1 (;@12;)
                            end
                            local.get 0
                            i32.const 32
                            i32.or
                            local.get 0
                            local.get 0
                            i32.const 65
                            i32.sub
                            i32.const 255
                            i32.and
                            i32.const 26
                            i32.lt_u
                            select
                            i32.const 120
                            i32.eq
                            br_if 0 (;@12;)
                            local.get 5
                            i32.load offset=204
                            local.tee 9
                            if  ;; label = @13
                              local.get 13
                              i32.eqz
                              br_if 5 (;@8;)
                              local.get 10
                              i32.eqz
                              br_if 5 (;@8;)
                              local.get 10
                              i32.const 0
                              i32.store8
                              local.get 13
                              call $fn_959
                              local.set 0
                              local.get 5
                              i32.load offset=204
                              local.tee 9
                              local.get 0
                              i32.store offset=4
                              local.get 19
                              local.get 9
                              i32.const 0
                              call $fn_1714
                              i32.eqz
                              br_if 5 (;@8;)
                              local.get 5
                              i32.const 0
                              i32.store offset=204
                              local.get 10
                              local.set 8
                            end
                            i32.const 12
                            call $fn_228
                            local.set 0
                            block  ;; label = @13
                              local.get 4
                              i32.load
                              i32.const 0
                              i32.le_s
                              if  ;; label = @14
                                local.get 5
                                i32.load offset=204
                                local.tee 10
                                if  ;; label = @15
                                  local.get 10
                                  call $fn_222
                                end
                                local.get 5
                                local.get 0
                                i32.store offset=204
                                local.get 0
                                br_if 1 (;@13;)
                                local.get 4
                                i32.const 7
                                i32.store
                                br 1 (;@13;)
                              end
                              local.get 0
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 0
                              call $fn_222
                            end
                            local.get 4
                            i32.load
                            i32.const 0
                            i32.gt_s
                            br_if 8 (;@4;)
                            i32.const 0
                            local.set 10
                            local.get 1
                            i32.const 0
                            i32.store8
                            local.get 6
                            call $fn_959
                            local.set 0
                            local.get 5
                            i32.load offset=204
                            local.tee 1
                            i32.const 0
                            i32.store offset=4
                            local.get 1
                            local.get 0
                            i32.store
                            i32.const 64
                            local.set 12
                            i32.const 0
                            local.set 13
                            br 1 (;@11;)
                          end
                          block  ;; label = @12
                            local.get 12
                            i32.const 64
                            i32.and
                            i32.eqz
                            br_if 0 (;@12;)
                            i32.const 0
                            local.set 9
                            local.get 7
                            local.tee 0
                            i32.const 0
                            i32.lt_s
                            if  ;; label = @13
                              local.get 6
                              call $fn_218
                              local.set 0
                            end
                            local.get 0
                            i32.const 2
                            i32.sub
                            i32.const 6
                            i32.gt_u
                            br_if 0 (;@12;)
                            loop  ;; label = @13
                              local.get 6
                              local.get 9
                              i32.add
                              local.tee 15
                              i32.load8_s
                              i32.const 223
                              i32.and
                              i32.const 65
                              i32.sub
                              i32.const 255
                              i32.and
                              i32.const 26
                              i32.ge_u
                              if  ;; label = @14
                                local.get 15
                                i32.load8_u
                                i32.const 48
                                i32.sub
                                i32.const 255
                                i32.and
                                i32.const 9
                                i32.gt_u
                                br_if 2 (;@12;)
                              end
                              local.get 9
                              i32.const 1
                              i32.add
                              local.tee 9
                              local.get 0
                              i32.ne
                              br_if 0 (;@13;)
                            end
                            local.get 13
                            local.get 6
                            local.get 13
                            select
                            local.set 13
                            i32.const 224
                            local.set 12
                            local.get 1
                            local.set 10
                            br 1 (;@11;)
                          end
                          local.get 12
                          i32.const 128
                          i32.and
                          i32.eqz
                          br_if 1 (;@10;)
                          local.get 6
                          i32.load8_s
                          local.tee 0
                          i32.const 32
                          i32.or
                          local.get 0
                          local.get 0
                          i32.const 65
                          i32.sub
                          i32.const 255
                          i32.and
                          i32.const 26
                          i32.lt_u
                          select
                          local.get 7
                          i32.const 1
                          i32.ne
                          br_if 1 (;@10;)
                          i32.const 120
                          i32.ne
                          br_if 1 (;@10;)
                          local.get 5
                          i32.load offset=204
                          local.tee 9
                          if  ;; label = @12
                            local.get 13
                            i32.eqz
                            br_if 4 (;@8;)
                            local.get 10
                            i32.eqz
                            br_if 4 (;@8;)
                            local.get 10
                            i32.const 0
                            i32.store8
                            local.get 13
                            call $fn_959
                            local.set 0
                            local.get 5
                            i32.load offset=204
                            local.tee 9
                            local.get 0
                            i32.store offset=4
                            local.get 19
                            local.get 9
                            i32.const 0
                            call $fn_1714
                            i32.eqz
                            br_if 4 (;@8;)
                            local.get 5
                            i32.const 0
                            i32.store offset=204
                            local.get 10
                            local.set 8
                          end
                          local.get 11
                          local.set 0
                          local.get 16
                          i32.eqz
                          br_if 1 (;@10;)
                          loop  ;; label = @12
                            local.get 0
                            local.set 7
                            loop  ;; label = @13
                              block  ;; label = @14
                                local.get 7
                                i32.load8_u
                                local.tee 9
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 9
                                i32.const 45
                                i32.eq
                                br_if 0 (;@14;)
                                local.get 7
                                i32.const 1
                                i32.add
                                local.set 7
                                br 1 (;@13;)
                              end
                            end
                            local.get 7
                            i32.const 1
                            i32.add
                            local.set 6
                            local.get 0
                            i32.const 536205
                            i32.const 8
                            call $fn_273
                            i32.eqz
                            if  ;; label = @13
                              local.get 7
                              i32.const 0
                              i32.store8
                              local.get 9
                              i32.eqz
                              br_if 3 (;@10;)
                              i32.const 16
                              local.set 12
                              i32.const 1
                              local.set 23
                              local.get 6
                              br_if 4 (;@9;)
                              br 3 (;@10;)
                            end
                            i32.const 0
                            local.set 1
                            local.get 7
                            local.get 0
                            i32.sub
                            local.tee 12
                            i32.const 0
                            i32.lt_s
                            if  ;; label = @13
                              local.get 0
                              call $fn_218
                              local.set 12
                            end
                            block  ;; label = @13
                              local.get 12
                              i32.const 1
                              i32.sub
                              i32.const 7
                              i32.gt_u
                              if  ;; label = @14
                                local.get 8
                                local.set 7
                                br 1 (;@13;)
                              end
                              loop  ;; label = @14
                                block  ;; label = @15
                                  local.get 0
                                  local.get 1
                                  i32.add
                                  local.tee 15
                                  i32.load8_s
                                  i32.const 223
                                  i32.and
                                  i32.const 65
                                  i32.sub
                                  i32.const 255
                                  i32.and
                                  i32.const 26
                                  i32.lt_u
                                  br_if 0 (;@15;)
                                  local.get 15
                                  i32.load8_u
                                  i32.const 48
                                  i32.sub
                                  i32.const 255
                                  i32.and
                                  i32.const 9
                                  i32.le_u
                                  br_if 0 (;@15;)
                                  local.get 8
                                  local.set 7
                                  br 2 (;@13;)
                                end
                                local.get 1
                                i32.const 1
                                i32.add
                                local.tee 1
                                local.get 12
                                i32.ne
                                br_if 0 (;@14;)
                              end
                              local.get 6
                              local.set 0
                              local.get 7
                              local.set 8
                              local.get 9
                              br_if 1 (;@12;)
                            end
                          end
                          local.get 7
                          local.get 20
                          i32.sub
                          i32.const 0
                          i32.gt_s
                          if  ;; label = @12
                            local.get 7
                            i32.const 0
                            i32.store8
                            local.get 14
                            local.get 11
                            call $fn_959
                            i32.store offset=36
                          end
                          local.get 7
                          local.set 8
                          br 1 (;@10;)
                        end
                        local.get 20
                        local.tee 6
                        br_if 1 (;@9;)
                      end
                    end
                    local.get 5
                    i32.load offset=204
                    local.tee 9
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 13
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 10
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 10
                    i32.const 0
                    i32.store8
                    local.get 13
                    call $fn_959
                    local.set 0
                    local.get 5
                    i32.load offset=204
                    local.tee 9
                    local.get 0
                    i32.store offset=4
                    local.get 19
                    local.get 9
                    i32.const 0
                    call $fn_1714
                    local.get 5
                    i32.const 0
                    i32.store offset=204
                    i32.eqz
                    br_if 1 (;@7;)
                    br 3 (;@5;)
                  end
                  local.get 5
                  i32.const 0
                  i32.store offset=204
                end
                local.get 9
                call $fn_222
              end
              local.get 8
              local.set 10
            end
            local.get 3
            i32.eqz
            br_if 2 (;@2;)
            local.get 3
            local.get 10
            local.get 18
            i32.add
            local.get 14
            i32.load
            i32.sub
            i32.store
            br 2 (;@2;)
          end
          local.get 14
          i32.load
        end
        call $fn_214
        local.get 14
        i32.load offset=28
        local.tee 1
        if  ;; label = @3
          loop  ;; label = @4
            local.get 1
            i32.load offset=4
            local.get 1
            call $fn_222
            local.tee 1
            br_if 0 (;@4;)
          end
        end
        local.get 19
        i32.load
        local.tee 1
        if  ;; label = @3
          loop  ;; label = @4
            local.get 1
            i32.load offset=8
            local.get 1
            call $fn_222
            local.tee 1
            br_if 0 (;@4;)
          end
        end
        local.get 14
        call $fn_214
        i32.const 0
        local.set 14
        local.get 5
        i32.load offset=204
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        call $fn_222
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.load
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
          block (result i32)  ;; label = @4
            local.get 14
            i32.load offset=12
            i32.const 0
            i32.ne
            local.get 14
            i32.load offset=8
            local.tee 1
            i32.const 0
            i32.ne
            i32.add
            local.get 14
            i32.load offset=16
            i32.const 0
            i32.ne
            i32.or
            i32.eqz
            if  ;; label = @5
              local.get 14
              i32.load offset=4
              local.set 1
            end
            i32.const 1
            local.get 1
            i32.const 535504
            call $fn_235
            i32.eqz
            br_if 0 (;@4;)
            drop
            i32.const 1
            local.get 1
            call $fn_218
            local.tee 0
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            drop
            local.get 2
            local.get 1
            local.get 0
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 4)
            i32.const 0
          end
          local.set 12
          local.get 14
          i32.load offset=20
          local.tee 0
          call $fn_218
          local.tee 3
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 2
            i32.const 70224
            i32.const 1
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 4)
            local.get 5
            local.get 0
            i32.load8_s
            local.tee 1
            i32.const 32
            i32.sub
            local.get 1
            local.get 1
            i32.const 97
            i32.sub
            i32.const 255
            i32.and
            i32.const 26
            i32.lt_u
            select
            i32.extend8_s
            i32.store8 offset=204
            local.get 2
            local.get 5
            i32.const 204
            i32.add
            i32.const 1
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 4)
            local.get 2
            local.get 0
            i32.const 1
            i32.add
            local.get 3
            i32.const 1
            i32.sub
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 4)
            i32.const 0
            local.set 12
          end
          block  ;; label = @4
            local.get 14
            i32.load offset=24
            local.tee 1
            call $fn_218
            local.tee 8
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 2
            i32.const 70224
            i32.const 1
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 4)
            i32.const 0
            local.set 12
            local.get 1
            i32.load8_u
            local.tee 6
            i32.eqz
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 5
              local.get 6
              i32.extend8_s
              local.tee 0
              i32.const 32
              i32.sub
              local.get 0
              local.get 0
              i32.const 97
              i32.sub
              i32.const 255
              i32.and
              i32.const 26
              i32.lt_u
              select
              i32.extend8_s
              i32.store8 offset=204
              local.get 2
              local.get 5
              i32.const 204
              i32.add
              i32.const 1
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 4)
              local.get 1
              i32.load8_u offset=1
              local.set 6
              local.get 1
              i32.const 1
              i32.add
              local.set 1
              local.get 6
              br_if 0 (;@5;)
            end
          end
          local.get 14
          i32.load offset=28
          local.tee 15
          if  ;; label = @4
            local.get 15
            i32.load offset=4
            local.tee 1
            if  ;; label = @5
              local.get 15
              local.set 0
              loop  ;; label = @6
                local.get 0
                local.set 3
                local.get 1
                local.set 0
                loop  ;; label = @7
                  local.get 3
                  i32.load
                  local.tee 10
                  local.get 1
                  i32.load
                  local.tee 7
                  call $fn_235
                  i32.const 0
                  i32.gt_s
                  if  ;; label = @8
                    local.get 3
                    local.get 7
                    i32.store
                    local.get 1
                    local.get 10
                    i32.store
                  end
                  local.get 1
                  i32.load offset=4
                  local.tee 1
                  br_if 0 (;@7;)
                end
                local.get 0
                i32.load offset=4
                local.tee 1
                br_if 0 (;@6;)
              end
            end
            i32.const 1
            local.set 1
            loop  ;; label = @5
              local.get 1
              local.tee 0
              i32.const 1
              i32.add
              local.set 1
              local.get 15
              i32.load offset=4
              local.tee 15
              br_if 0 (;@5;)
            end
            i32.const 0
            local.set 7
            local.get 8
            i32.const 0
            i32.le_s
            if  ;; label = @5
              local.get 2
              i32.const 70224
              i32.const 1
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 4)
              i32.const 0
              local.set 12
            end
            loop  ;; label = @5
              block (result i32)  ;; label = @6
                i32.const 0
                local.tee 1
                local.get 14
                i32.load offset=28
                local.tee 6
                i32.eqz
                br_if 0 (;@6;)
                drop
                loop  ;; label = @7
                  local.get 1
                  local.get 7
                  i32.eq
                  if  ;; label = @8
                    local.get 6
                    i32.load
                    br 2 (;@6;)
                  end
                  local.get 1
                  i32.const 1
                  i32.add
                  local.set 1
                  local.get 6
                  i32.load offset=4
                  local.tee 6
                  br_if 0 (;@7;)
                end
                i32.const 0
              end
              local.set 1
              local.get 2
              i32.const 70224
              i32.const 1
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 4)
              local.get 1
              i32.load8_u
              local.tee 6
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 5
                  local.get 6
                  i32.extend8_s
                  local.tee 3
                  i32.const 32
                  i32.sub
                  local.get 3
                  local.get 3
                  i32.const 97
                  i32.sub
                  i32.const 255
                  i32.and
                  i32.const 26
                  i32.lt_u
                  select
                  i32.extend8_s
                  i32.store8 offset=204
                  local.get 2
                  local.get 5
                  i32.const 204
                  i32.add
                  i32.const 1
                  local.get 2
                  i32.load
                  i32.load offset=8
                  call_indirect (type 4)
                  local.get 1
                  i32.load8_u offset=1
                  local.set 6
                  local.get 1
                  i32.const 1
                  i32.add
                  local.set 1
                  local.get 6
                  br_if 0 (;@7;)
                end
              end
              local.get 7
              i32.const 1
              i32.add
              local.tee 7
              local.get 0
              i32.ne
              br_if 0 (;@5;)
            end
          end
          block  ;; label = @4
            local.get 14
            i32.load offset=32
            if  ;; label = @5
              local.get 12
              if  ;; label = @6
                local.get 2
                i32.const 535504
                i32.const 3
                local.get 2
                i32.load
                i32.load offset=8
                call_indirect (type 4)
              end
              local.get 4
              i32.load
              i32.const 0
              i32.le_s
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
            local.get 14
            i32.load offset=36
            i32.load8_u
            i32.eqz
            br_if 2 (;@2;)
            local.get 4
            i32.load
            i32.const 0
            i32.gt_s
            br_if 2 (;@2;)
          end
          i32.const 0
          local.set 12
          local.get 5
          i32.const 0
          i32.store8 offset=88
          local.get 5
          i32.const 8
          i32.store offset=84
          local.get 5
          i32.const 0
          i32.store offset=76
          local.get 5
          local.get 5
          i32.const 92
          i32.add
          i32.store offset=80
          local.get 5
          i32.const 0
          i32.store8 offset=40
          local.get 5
          i32.const 8
          i32.store offset=36
          local.get 5
          local.get 5
          i32.const 44
          i32.add
          i32.store offset=32
          local.get 5
          i32.const 0
          i32.store offset=28
          block  ;; label = @4
            block  ;; label = @5
              local.get 14
              i32.load offset=32
              local.tee 1
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 3
                br 1 (;@5;)
              end
              loop  ;; label = @6
                local.get 12
                local.tee 19
                i32.const 1
                i32.add
                local.set 12
                local.get 1
                i32.load offset=8
                local.tee 1
                br_if 0 (;@6;)
              end
              local.get 5
              i32.const 172
              i32.add
              local.set 22
              local.get 5
              i32.const 220
              i32.add
              local.set 23
              i32.const 0
              local.set 15
              i32.const 0
              local.set 12
              i32.const 0
              local.set 3
              loop  ;; label = @6
                local.get 14
                i32.load offset=32
                local.tee 6
                local.set 7
                i32.const 0
                local.set 1
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    local.get 6
                    i32.eqz
                    if  ;; label = @9
                      i32.const 0
                      local.set 9
                      br 1 (;@8;)
                    end
                    block (result i32)  ;; label = @9
                      loop  ;; label = @10
                        local.get 1
                        local.get 15
                        i32.eq
                        if  ;; label = @11
                          local.get 7
                          i32.load
                          br 2 (;@9;)
                        end
                        local.get 1
                        i32.const 1
                        i32.add
                        local.set 1
                        local.get 7
                        i32.load offset=8
                        local.tee 7
                        br_if 0 (;@10;)
                      end
                      i32.const 0
                    end
                    local.set 9
                    i32.const 0
                    local.set 1
                    loop  ;; label = @9
                      local.get 1
                      local.get 15
                      i32.eq
                      if  ;; label = @10
                        local.get 6
                        i32.load offset=4
                        br 3 (;@7;)
                      end
                      local.get 1
                      i32.const 1
                      i32.add
                      local.set 1
                      local.get 6
                      i32.load offset=8
                      local.tee 6
                      br_if 0 (;@9;)
                    end
                  end
                  i32.const 0
                end
                local.set 7
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 9
                    i32.load8_u
                    i32.const 117
                    i32.eq
                    if  ;; label = @9
                      local.get 14
                      i32.load offset=28
                      i32.const 0
                      i32.ne
                      local.get 12
                      i32.or
                      local.set 20
                      local.get 4
                      i32.load
                      i32.const 0
                      i32.gt_s
                      if  ;; label = @10
                        local.get 20
                        local.set 12
                        br 6 (;@4;)
                      end
                      i32.const 0
                      local.set 9
                      local.get 5
                      i32.const 0
                      i32.store offset=252
                      local.get 5
                      i32.const 0
                      i32.store8 offset=216
                      local.get 5
                      i32.const 8
                      i32.store offset=212
                      local.get 5
                      local.get 23
                      i32.store offset=208
                      local.get 5
                      i32.const 0
                      i32.store offset=204
                      local.get 5
                      i32.const 0
                      i32.store8 offset=168
                      local.get 5
                      i32.const 8
                      i32.store offset=164
                      local.get 5
                      local.get 22
                      i32.store offset=160
                      local.get 5
                      i32.const 0
                      i32.store offset=156
                      i32.const 0
                      local.set 10
                      block  ;; label = @10
                        local.get 7
                        i32.load8_u
                        local.tee 12
                        i32.eqz
                        if  ;; label = @11
                          i32.const 1
                          local.set 8
                          i32.const 0
                          local.set 0
                          br 1 (;@10;)
                        end
                        block  ;; label = @11
                          loop  ;; label = @12
                            local.get 12
                            local.set 6
                            i32.const 0
                            local.set 1
                            loop  ;; label = @13
                              block  ;; label = @14
                                local.get 6
                                i32.const 255
                                i32.and
                                local.tee 0
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 0
                                i32.const 45
                                i32.eq
                                br_if 0 (;@14;)
                                local.get 7
                                local.get 1
                                i32.const 1
                                i32.add
                                local.tee 1
                                i32.add
                                i32.load8_u
                                local.set 6
                                br 1 (;@13;)
                              end
                            end
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 1
                                i32.const 2
                                i32.ne
                                br_if 0 (;@14;)
                                local.get 12
                                i32.extend8_s
                                i32.const 223
                                i32.and
                                i32.const 65
                                i32.sub
                                i32.const 255
                                i32.and
                                i32.const 26
                                i32.ge_u
                                if  ;; label = @15
                                  local.get 7
                                  i32.load8_u
                                  i32.const 48
                                  i32.sub
                                  i32.const 255
                                  i32.and
                                  i32.const 9
                                  i32.gt_u
                                  br_if 1 (;@14;)
                                end
                                local.get 7
                                i32.load8_s offset=1
                                i32.const 223
                                i32.and
                                i32.const 65
                                i32.sub
                                i32.const 255
                                i32.and
                                i32.const 26
                                i32.ge_u
                                br_if 0 (;@14;)
                                local.get 7
                                local.set 0
                                br 1 (;@13;)
                              end
                              local.get 5
                              i32.load offset=164
                              local.tee 6
                              local.get 5
                              i32.load offset=156
                              i32.eq
                              if  ;; label = @14
                                i32.const 0
                                local.set 0
                                i32.const 7
                                local.set 8
                                i32.const 32
                                local.get 6
                                i32.const 1
                                i32.shl
                                local.get 6
                                i32.const 8
                                i32.eq
                                select
                                local.tee 12
                                i32.const 0
                                i32.le_s
                                br_if 3 (;@11;)
                                local.get 12
                                i32.const 2
                                i32.shl
                                call $fn_228
                                local.tee 11
                                i32.eqz
                                br_if 3 (;@11;)
                                block  ;; label = @15
                                  local.get 6
                                  i32.const 0
                                  i32.le_s
                                  br_if 0 (;@15;)
                                  local.get 6
                                  local.get 5
                                  i32.load offset=164
                                  local.tee 0
                                  local.get 0
                                  local.get 6
                                  i32.gt_s
                                  select
                                  local.tee 0
                                  local.get 12
                                  local.get 0
                                  local.get 12
                                  i32.lt_s
                                  select
                                  i32.const 2
                                  i32.shl
                                  local.tee 0
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 11
                                  local.get 5
                                  i32.load offset=160
                                  local.get 0
                                  memory.copy
                                end
                                local.get 5
                                i32.load8_u offset=168
                                if  ;; label = @15
                                  local.get 5
                                  i32.load offset=160
                                  call $fn_214
                                end
                                local.get 5
                                i32.const 1
                                i32.store8 offset=168
                                local.get 5
                                local.get 12
                                i32.store offset=164
                                local.get 5
                                local.get 11
                                i32.store offset=160
                              end
                              i32.const 8
                              call $fn_228
                              local.tee 12
                              i32.eqz
                              if  ;; label = @14
                                local.get 5
                                local.get 5
                                i32.load offset=156
                                local.tee 1
                                i32.const 1
                                i32.add
                                i32.store offset=156
                                i32.const 0
                                local.set 0
                                local.get 5
                                i32.load offset=160
                                local.get 1
                                i32.const 2
                                i32.shl
                                i32.add
                                i32.const 0
                                i32.store
                                i32.const 7
                                local.set 8
                                br 3 (;@11;)
                              end
                              local.get 12
                              i64.const 0
                              i64.store align=4
                              local.get 5
                              local.get 5
                              i32.load offset=156
                              local.tee 0
                              i32.const 1
                              i32.add
                              i32.store offset=156
                              local.get 5
                              i32.load offset=160
                              local.get 0
                              i32.const 2
                              i32.shl
                              i32.add
                              local.get 12
                              i32.store
                              local.get 5
                              i32.load offset=212
                              local.tee 6
                              local.get 5
                              i32.load offset=204
                              i32.eq
                              if  ;; label = @14
                                i32.const 0
                                local.set 0
                                i32.const 7
                                local.set 8
                                i32.const 32
                                local.get 6
                                i32.const 1
                                i32.shl
                                local.get 6
                                i32.const 8
                                i32.eq
                                select
                                local.tee 11
                                i32.const 0
                                i32.le_s
                                br_if 3 (;@11;)
                                local.get 11
                                i32.const 2
                                i32.shl
                                call $fn_228
                                local.tee 13
                                i32.eqz
                                br_if 3 (;@11;)
                                block  ;; label = @15
                                  local.get 6
                                  i32.const 0
                                  i32.le_s
                                  br_if 0 (;@15;)
                                  local.get 6
                                  local.get 5
                                  i32.load offset=212
                                  local.tee 0
                                  local.get 0
                                  local.get 6
                                  i32.gt_s
                                  select
                                  local.tee 0
                                  local.get 11
                                  local.get 0
                                  local.get 11
                                  i32.lt_s
                                  select
                                  i32.const 2
                                  i32.shl
                                  local.tee 0
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 13
                                  local.get 5
                                  i32.load offset=208
                                  local.get 0
                                  memory.copy
                                end
                                local.get 5
                                i32.load8_u offset=216
                                if  ;; label = @15
                                  local.get 5
                                  i32.load offset=208
                                  call $fn_214
                                end
                                local.get 5
                                i32.const 1
                                i32.store8 offset=216
                                local.get 5
                                local.get 11
                                i32.store offset=212
                                local.get 5
                                local.get 13
                                i32.store offset=208
                              end
                              i32.const 56
                              call $fn_228
                              local.tee 0
                              i32.eqz
                              if  ;; label = @14
                                local.get 5
                                local.get 5
                                i32.load offset=204
                                local.tee 1
                                i32.const 1
                                i32.add
                                i32.store offset=204
                                i32.const 0
                                local.set 0
                                local.get 5
                                i32.load offset=208
                                local.get 1
                                i32.const 2
                                i32.shl
                                i32.add
                                i32.const 0
                                i32.store
                                i32.const 7
                                local.set 8
                                br 3 (;@11;)
                              end
                              i32.const 0
                              local.set 8
                              local.get 0
                              i32.const 0
                              i32.store offset=52
                              local.get 0
                              i32.const 40
                              i32.store offset=4
                              local.get 0
                              i32.const 0
                              i32.store16 offset=8
                              local.get 0
                              local.get 0
                              i32.const 9
                              i32.add
                              i32.store
                              local.get 0
                              local.get 7
                              local.get 1
                              local.get 4
                              call $fn_278
                              drop
                              local.get 5
                              local.get 5
                              i32.load offset=204
                              local.tee 6
                              i32.const 1
                              i32.add
                              i32.store offset=204
                              local.get 5
                              i32.load offset=208
                              local.get 6
                              i32.const 2
                              i32.shl
                              i32.add
                              local.get 0
                              i32.store
                              local.get 4
                              i32.load
                              i32.const 0
                              i32.gt_s
                              if  ;; label = @14
                                i32.const 0
                                local.set 0
                                br 4 (;@10;)
                              end
                              local.get 12
                              local.get 0
                              i32.load
                              local.tee 11
                              i32.store
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 10
                                  i32.eqz
                                  if  ;; label = @16
                                    i32.const 0
                                    local.set 6
                                    local.get 12
                                    local.set 10
                                    br 1 (;@15;)
                                  end
                                  local.get 11
                                  local.get 10
                                  local.tee 6
                                  i32.load
                                  call $fn_235
                                  local.tee 0
                                  i32.const 0
                                  i32.lt_s
                                  if  ;; label = @16
                                    local.get 12
                                    local.set 10
                                    br 1 (;@15;)
                                  end
                                  loop  ;; label = @16
                                    local.get 6
                                    local.set 8
                                    local.get 0
                                    i32.eqz
                                    br_if 2 (;@14;)
                                    local.get 6
                                    i32.load offset=4
                                    local.tee 6
                                    if  ;; label = @17
                                      local.get 11
                                      local.get 6
                                      i32.load
                                      call $fn_235
                                      local.tee 0
                                      i32.const 0
                                      i32.ge_s
                                      br_if 1 (;@16;)
                                    end
                                  end
                                  local.get 8
                                  local.get 12
                                  i32.store offset=4
                                end
                                local.get 12
                                local.get 6
                                i32.store offset=4
                              end
                              i32.const 0
                              local.set 0
                              local.get 1
                              local.get 7
                              i32.add
                              local.tee 1
                              local.get 1
                              i32.load8_u
                              i32.const 0
                              i32.ne
                              i32.add
                              local.tee 7
                              i32.load8_u
                              local.tee 12
                              br_if 1 (;@12;)
                            end
                          end
                          local.get 10
                          i32.eqz
                          if  ;; label = @12
                            i32.const 1
                            local.set 8
                            br 2 (;@10;)
                          end
                          local.get 5
                          i32.load offset=84
                          local.tee 1
                          local.get 5
                          i32.load offset=76
                          i32.eq
                          if  ;; label = @12
                            i32.const 7
                            local.set 8
                            i32.const 32
                            local.get 1
                            i32.const 1
                            i32.shl
                            local.get 1
                            i32.const 8
                            i32.eq
                            select
                            local.tee 7
                            i32.const 0
                            i32.le_s
                            br_if 1 (;@11;)
                            local.get 7
                            i32.const 2
                            i32.shl
                            call $fn_228
                            local.tee 6
                            i32.eqz
                            br_if 1 (;@11;)
                            block  ;; label = @13
                              local.get 1
                              i32.const 0
                              i32.le_s
                              br_if 0 (;@13;)
                              local.get 1
                              local.get 5
                              i32.load offset=84
                              local.tee 8
                              local.get 1
                              local.get 8
                              i32.lt_s
                              select
                              local.tee 1
                              local.get 7
                              local.get 1
                              local.get 7
                              i32.lt_s
                              select
                              i32.const 2
                              i32.shl
                              local.tee 1
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 6
                              local.get 5
                              i32.load offset=80
                              local.get 1
                              memory.copy
                            end
                            local.get 5
                            i32.load8_u offset=88
                            if  ;; label = @13
                              local.get 5
                              i32.load offset=80
                              call $fn_214
                            end
                            local.get 5
                            i32.const 1
                            i32.store8 offset=88
                            local.get 5
                            local.get 7
                            i32.store offset=84
                            local.get 5
                            local.get 6
                            i32.store offset=80
                          end
                          i32.const 12
                          call $fn_228
                          local.tee 6
                          i32.eqz
                          if  ;; label = @12
                            local.get 5
                            local.get 5
                            i32.load offset=76
                            local.tee 1
                            i32.const 1
                            i32.add
                            i32.store offset=76
                            local.get 5
                            i32.load offset=80
                            local.get 1
                            i32.const 2
                            i32.shl
                            i32.add
                            i32.const 0
                            i32.store
                            i32.const 7
                            local.set 8
                            br 1 (;@11;)
                          end
                          local.get 6
                          i64.const 0
                          i64.store align=4
                          local.get 6
                          i32.const 0
                          i32.store offset=8
                          local.get 5
                          local.get 5
                          i32.load offset=76
                          local.tee 1
                          i32.const 1
                          i32.add
                          i32.store offset=76
                          local.get 5
                          i32.load offset=80
                          local.get 1
                          i32.const 2
                          i32.shl
                          i32.add
                          local.get 6
                          i32.store
                          local.get 5
                          i32.load offset=36
                          local.tee 1
                          local.get 5
                          i32.load offset=28
                          i32.eq
                          if  ;; label = @12
                            i32.const 7
                            local.set 8
                            i32.const 32
                            local.get 1
                            i32.const 1
                            i32.shl
                            local.get 1
                            i32.const 8
                            i32.eq
                            select
                            local.tee 7
                            i32.const 0
                            i32.le_s
                            br_if 1 (;@11;)
                            local.get 7
                            i32.const 2
                            i32.shl
                            call $fn_228
                            local.tee 12
                            i32.eqz
                            br_if 1 (;@11;)
                            block  ;; label = @13
                              local.get 1
                              i32.const 0
                              i32.le_s
                              br_if 0 (;@13;)
                              local.get 1
                              local.get 5
                              i32.load offset=36
                              local.tee 8
                              local.get 1
                              local.get 8
                              i32.lt_s
                              select
                              local.tee 1
                              local.get 7
                              local.get 1
                              local.get 7
                              i32.lt_s
                              select
                              i32.const 2
                              i32.shl
                              local.tee 1
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 12
                              local.get 5
                              i32.load offset=32
                              local.get 1
                              memory.copy
                            end
                            local.get 5
                            i32.load8_u offset=40
                            if  ;; label = @13
                              local.get 5
                              i32.load offset=32
                              call $fn_214
                            end
                            local.get 5
                            i32.const 1
                            i32.store8 offset=40
                            local.get 5
                            local.get 7
                            i32.store offset=36
                            local.get 5
                            local.get 12
                            i32.store offset=32
                          end
                          i32.const 56
                          call $fn_228
                          local.tee 7
                          i32.eqz
                          if  ;; label = @12
                            local.get 5
                            local.get 5
                            i32.load offset=28
                            local.tee 1
                            i32.const 1
                            i32.add
                            i32.store offset=28
                            local.get 5
                            i32.load offset=32
                            local.get 1
                            i32.const 2
                            i32.shl
                            i32.add
                            i32.const 0
                            i32.store
                            i32.const 7
                            local.set 8
                            br 1 (;@11;)
                          end
                          local.get 7
                          i32.const 0
                          i32.store offset=52
                          local.get 7
                          i32.const 40
                          i32.store offset=4
                          local.get 7
                          i32.const 0
                          i32.store16 offset=8
                          local.get 7
                          local.get 7
                          i32.const 9
                          i32.add
                          i32.store
                          local.get 5
                          local.get 5
                          i32.load offset=28
                          local.tee 1
                          i32.const 1
                          i32.add
                          i32.store offset=28
                          local.get 5
                          i32.load offset=32
                          local.get 1
                          i32.const 2
                          i32.shl
                          i32.add
                          local.get 7
                          i32.store
                          local.get 10
                          local.set 1
                          loop  ;; label = @12
                            local.get 1
                            i32.load offset=4
                            local.get 1
                            local.get 10
                            i32.ne
                            if  ;; label = @13
                              local.get 7
                              i32.const 45
                              local.get 4
                              call $fn_376
                              drop
                            end
                            local.get 7
                            local.get 5
                            i32.const 148
                            i32.add
                            local.get 1
                            i32.load
                            call $fn_283
                            i32.load
                            local.get 5
                            i32.load offset=152
                            local.get 4
                            call $fn_278
                            drop
                            local.tee 1
                            br_if 0 (;@12;)
                          end
                          i32.const 0
                          local.set 8
                          local.get 4
                          i32.load
                          i32.const 0
                          i32.gt_s
                          br_if 1 (;@10;)
                          local.get 6
                          i32.const 536186
                          i32.store
                          local.get 6
                          local.get 7
                          i32.load
                          i32.store offset=4
                          i32.const 1
                          local.set 8
                          local.get 5
                          i32.const 252
                          i32.add
                          local.get 6
                          i32.const 0
                          call $fn_1714
                          br_if 1 (;@10;)
                        end
                        local.get 4
                        local.get 8
                        i32.store
                        i32.const 0
                        local.set 8
                      end
                      local.get 5
                      i32.load offset=156
                      local.tee 1
                      i32.const 0
                      i32.le_s
                      br_if 1 (;@8;)
                      loop  ;; label = @10
                        local.get 5
                        i32.load offset=160
                        local.get 9
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        local.tee 10
                        if  ;; label = @11
                          local.get 10
                          call $fn_222
                          local.get 5
                          i32.load offset=156
                          local.set 1
                        end
                        local.get 1
                        local.get 9
                        i32.const 1
                        i32.add
                        local.tee 9
                        i32.gt_s
                        br_if 0 (;@10;)
                      end
                      br 1 (;@8;)
                    end
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 5
                        i32.load offset=84
                        local.tee 0
                        local.get 5
                        i32.load offset=76
                        i32.eq
                        if  ;; label = @11
                          i32.const 32
                          local.get 0
                          i32.const 1
                          i32.shl
                          local.get 0
                          i32.const 8
                          i32.eq
                          select
                          local.tee 1
                          i32.const 0
                          i32.le_s
                          br_if 1 (;@10;)
                          local.get 1
                          i32.const 2
                          i32.shl
                          call $fn_228
                          local.tee 8
                          i32.eqz
                          br_if 1 (;@10;)
                          block  ;; label = @12
                            local.get 0
                            i32.const 0
                            i32.le_s
                            br_if 0 (;@12;)
                            local.get 0
                            local.get 5
                            i32.load offset=84
                            local.tee 10
                            local.get 0
                            local.get 10
                            i32.lt_s
                            select
                            local.tee 0
                            local.get 1
                            local.get 0
                            local.get 1
                            i32.lt_s
                            select
                            i32.const 2
                            i32.shl
                            local.tee 0
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 8
                            local.get 5
                            i32.load offset=80
                            local.get 0
                            memory.copy
                          end
                          local.get 5
                          i32.load8_u offset=88
                          if  ;; label = @12
                            local.get 5
                            i32.load offset=80
                            call $fn_214
                          end
                          local.get 5
                          i32.const 1
                          i32.store8 offset=88
                          local.get 5
                          local.get 1
                          i32.store offset=84
                          local.get 5
                          local.get 8
                          i32.store offset=80
                        end
                        i32.const 12
                        call $fn_228
                        local.tee 8
                        br_if 1 (;@9;)
                        local.get 5
                        local.get 5
                        i32.load offset=76
                        local.tee 0
                        i32.const 1
                        i32.add
                        i32.store offset=76
                        local.get 5
                        i32.load offset=80
                        local.get 0
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.const 0
                        i32.store
                      end
                      local.get 4
                      i32.const 7
                      i32.store
                      br 5 (;@4;)
                    end
                    local.get 8
                    i64.const 0
                    i64.store align=4
                    i32.const 0
                    local.set 1
                    local.get 8
                    i32.const 0
                    i32.store offset=8
                    local.get 5
                    local.get 5
                    i32.load offset=76
                    local.tee 0
                    i32.const 1
                    i32.add
                    i32.store offset=76
                    local.get 5
                    i32.load offset=80
                    local.get 0
                    i32.const 2
                    i32.shl
                    i32.add
                    local.get 8
                    i32.store
                    local.get 8
                    local.get 7
                    i32.store offset=4
                    local.get 8
                    local.get 9
                    i32.store
                    block  ;; label = @9
                      block (result i32)  ;; label = @10
                        local.get 8
                        local.get 3
                        i32.eqz
                        br_if 0 (;@10;)
                        drop
                        local.get 8
                        local.get 9
                        local.get 3
                        local.tee 1
                        i32.load
                        call $fn_235
                        local.tee 7
                        i32.const 0
                        i32.lt_s
                        br_if 0 (;@10;)
                        drop
                        loop  ;; label = @11
                          local.get 1
                          local.set 0
                          local.get 7
                          i32.eqz
                          br_if 2 (;@9;)
                          local.get 1
                          i32.load offset=8
                          local.tee 1
                          if  ;; label = @12
                            local.get 9
                            local.get 1
                            i32.load
                            call $fn_235
                            local.tee 7
                            i32.const 0
                            i32.ge_s
                            br_if 1 (;@11;)
                          end
                        end
                        local.get 0
                        local.get 8
                        i32.store offset=8
                        local.get 3
                      end
                      local.set 3
                      local.get 8
                      local.get 1
                      i32.store offset=8
                      br 2 (;@7;)
                    end
                    local.get 4
                    i32.const 1
                    i32.store
                    br 4 (;@4;)
                  end
                  local.get 5
                  i32.load8_u offset=168
                  if  ;; label = @8
                    local.get 5
                    i32.load offset=160
                    call $fn_214
                  end
                  i32.const 0
                  local.set 1
                  local.get 5
                  i32.load offset=204
                  local.tee 7
                  i32.const 0
                  i32.gt_s
                  if  ;; label = @8
                    loop  ;; label = @9
                      local.get 5
                      i32.load offset=208
                      local.get 1
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.tee 10
                      if  ;; label = @10
                        local.get 10
                        i32.load8_u offset=8
                        if  ;; label = @11
                          local.get 10
                          i32.load
                          call $fn_214
                        end
                        local.get 10
                        call $fn_222
                        local.get 5
                        i32.load offset=204
                        local.set 7
                      end
                      local.get 1
                      i32.const 1
                      i32.add
                      local.tee 1
                      local.get 7
                      i32.lt_s
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 5
                  i32.load8_u offset=216
                  if  ;; label = @8
                    local.get 5
                    i32.load offset=208
                    call $fn_214
                  end
                  i32.const 0
                  local.set 12
                  block  ;; label = @8
                    local.get 8
                    i32.eqz
                    br_if 0 (;@8;)
                    i32.const 0
                    local.set 7
                    local.get 5
                    i32.load offset=252
                    local.set 9
                    i32.const 0
                    local.set 8
                    i32.const 0
                    local.set 13
                    i32.const 0
                    local.set 10
                    block  ;; label = @9
                      local.get 0
                      i32.eqz
                      br_if 0 (;@9;)
                      loop  ;; label = @10
                        local.get 7
                        local.set 11
                        local.get 0
                        i32.load8_s
                        local.tee 18
                        local.set 6
                        i32.const 0
                        local.set 1
                        block (result i32)  ;; label = @11
                          local.get 18
                          i32.eqz
                          if  ;; label = @12
                            i32.const 0
                            local.set 7
                            i32.const 0
                            br 1 (;@11;)
                          end
                          loop  ;; label = @12
                            block  ;; label = @13
                              local.get 6
                              i32.const 255
                              i32.and
                              local.tee 7
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 7
                              i32.const 45
                              i32.eq
                              br_if 0 (;@13;)
                              local.get 0
                              local.get 1
                              i32.const 1
                              i32.add
                              local.tee 1
                              i32.add
                              i32.load8_u
                              local.set 6
                              br 1 (;@12;)
                            end
                          end
                          local.get 0
                          local.get 1
                          i32.add
                          local.set 6
                          block  ;; label = @12
                            block (result i32)  ;; label = @13
                              block  ;; label = @14
                                local.get 1
                                i32.const 2
                                i32.ne
                                br_if 0 (;@14;)
                                local.get 18
                                i32.const 223
                                i32.and
                                i32.const 65
                                i32.sub
                                i32.const 255
                                i32.and
                                i32.const 26
                                i32.ge_u
                                if  ;; label = @15
                                  local.get 0
                                  i32.load8_u
                                  i32.const 48
                                  i32.sub
                                  i32.const 255
                                  i32.and
                                  i32.const 9
                                  i32.gt_u
                                  br_if 1 (;@14;)
                                end
                                local.get 0
                                i32.load8_s offset=1
                                i32.const 223
                                i32.and
                                i32.const 65
                                i32.sub
                                i32.const 255
                                i32.and
                                i32.const 26
                                i32.ge_u
                                br_if 0 (;@14;)
                                local.get 11
                                br_if 2 (;@12;)
                                i32.const 2
                                local.set 13
                                local.get 0
                                br 1 (;@13;)
                              end
                              local.get 8
                              i32.eqz
                              if  ;; label = @14
                                local.get 0
                                local.set 8
                                local.get 1
                                local.set 10
                                local.get 11
                                br 1 (;@13;)
                              end
                              local.get 1
                              local.get 10
                              i32.add
                              i32.const 1
                              i32.add
                              local.set 10
                              local.get 11
                            end
                            local.set 7
                            local.get 6
                            local.get 6
                            i32.load8_u
                            i32.const 0
                            i32.ne
                            i32.add
                            local.set 0
                            local.get 18
                            br_if 2 (;@10;)
                            br 3 (;@9;)
                          end
                          local.get 0
                          local.set 7
                          local.get 6
                          local.get 6
                          i32.load8_u
                          i32.const 0
                          i32.ne
                          i32.add
                          local.set 0
                          i32.const 2
                        end
                        local.get 13
                        i32.const 2
                        i32.ne
                        if  ;; label = @11
                          local.get 4
                          i32.const 1
                          i32.store
                          br 7 (;@4;)
                        end
                        local.get 5
                        i32.const 2
                        i32.store offset=144
                        local.get 5
                        local.get 11
                        i32.store offset=140
                        local.get 5
                        local.get 5
                        i64.load offset=140 align=4
                        i64.store offset=16
                        global.get 0
                        i32.const 32
                        i32.sub
                        local.tee 1
                        global.set 0
                        local.get 1
                        local.get 5
                        i64.load offset=16 align=4
                        local.tee 25
                        i64.store
                        local.get 1
                        local.get 25
                        i64.store offset=8
                        block  ;; label = @11
                          block  ;; label = @12
                            call $fn_2438
                            i32.eqz
                            br_if 0 (;@12;)
                            i32.const 1856820
                            i32.load
                            local.get 1
                            call $fn_483
                            local.tee 6
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 1
                            local.get 6
                            i64.load align=4
                            i64.store offset=20 align=4
                            local.get 1
                            i32.const 1
                            i32.store8 offset=28
                            br 1 (;@11;)
                          end
                          local.get 1
                          i32.const 0
                          i32.store8 offset=20
                          local.get 1
                          i32.const 0
                          i32.store8 offset=28
                        end
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 1
                              i32.load8_u offset=28
                              br_if 0 (;@13;)
                              local.get 25
                              i64.const 4294967296
                              i64.lt_u
                              br_if 1 (;@12;)
                              local.get 25
                              i32.wrap_i64
                              local.tee 6
                              local.get 25
                              i64.const 32
                              i64.shr_u
                              i32.wrap_i64
                              i32.add
                              local.set 13
                              loop  ;; label = @14
                                local.get 6
                                i32.load8_s
                                local.tee 16
                                i32.const 223
                                i32.and
                                i32.const 65
                                i32.sub
                                i32.const 255
                                i32.and
                                i32.const 26
                                i32.ge_u
                                local.get 16
                                i32.const 48
                                i32.sub
                                i32.const 255
                                i32.and
                                i32.const 10
                                i32.ge_u
                                i32.and
                                br_if 1 (;@13;)
                                local.get 13
                                local.get 6
                                i32.const 1
                                i32.add
                                local.tee 6
                                i32.ne
                                br_if 0 (;@14;)
                              end
                              br 1 (;@12;)
                            end
                            local.get 5
                            local.get 1
                            i64.load offset=20 align=4
                            i64.store offset=204 align=4
                            local.get 5
                            local.get 1
                            i32.load offset=28
                            i32.store offset=212
                            br 1 (;@11;)
                          end
                          local.get 5
                          i32.const 1
                          i32.store8 offset=212
                          local.get 5
                          local.get 25
                          i64.store offset=204 align=4
                        end
                        local.get 1
                        i32.const 32
                        i32.add
                        global.set 0
                        local.get 5
                        i32.load8_u offset=212
                        i32.eqz
                        if  ;; label = @11
                          local.get 4
                          i32.const 1
                          i32.store
                          br 3 (;@8;)
                        end
                        local.get 11
                        local.get 5
                        i32.load offset=204
                        local.tee 6
                        i32.eq
                        if  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 5
                              i32.load offset=36
                              local.tee 1
                              local.get 5
                              i32.load offset=28
                              i32.eq
                              if  ;; label = @14
                                i32.const 32
                                local.get 1
                                i32.const 1
                                i32.shl
                                local.get 1
                                i32.const 8
                                i32.eq
                                select
                                local.tee 6
                                i32.const 0
                                i32.le_s
                                br_if 1 (;@13;)
                                local.get 6
                                i32.const 2
                                i32.shl
                                call $fn_228
                                local.tee 13
                                i32.eqz
                                br_if 1 (;@13;)
                                block  ;; label = @15
                                  local.get 1
                                  i32.const 0
                                  i32.le_s
                                  br_if 0 (;@15;)
                                  local.get 1
                                  local.get 5
                                  i32.load offset=36
                                  local.tee 16
                                  local.get 1
                                  local.get 16
                                  i32.lt_s
                                  select
                                  local.tee 1
                                  local.get 6
                                  local.get 1
                                  local.get 6
                                  i32.lt_s
                                  select
                                  i32.const 2
                                  i32.shl
                                  local.tee 1
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 13
                                  local.get 5
                                  i32.load offset=32
                                  local.get 1
                                  memory.copy
                                end
                                local.get 5
                                i32.load8_u offset=40
                                if  ;; label = @15
                                  local.get 5
                                  i32.load offset=32
                                  call $fn_214
                                end
                                local.get 5
                                i32.const 1
                                i32.store8 offset=40
                                local.get 5
                                local.get 6
                                i32.store offset=36
                                local.get 5
                                local.get 13
                                i32.store offset=32
                              end
                              i32.const 56
                              call $fn_228
                              local.tee 1
                              br_if 1 (;@12;)
                              local.get 5
                              local.get 5
                              i32.load offset=28
                              local.tee 0
                              i32.const 1
                              i32.add
                              i32.store offset=28
                              local.get 5
                              i32.load offset=32
                              local.get 0
                              i32.const 2
                              i32.shl
                              i32.add
                              i32.const 0
                              i32.store
                            end
                            local.get 4
                            i32.const 7
                            i32.store
                            br 4 (;@8;)
                          end
                          local.get 1
                          i32.const 0
                          i32.store offset=52
                          local.get 1
                          i32.const 40
                          i32.store offset=4
                          local.get 1
                          i32.const 0
                          i32.store16 offset=8
                          local.get 1
                          local.get 1
                          i32.const 9
                          i32.add
                          i32.store
                          local.get 1
                          local.get 11
                          i32.const 2
                          local.get 4
                          call $fn_278
                          drop
                          local.get 5
                          local.get 5
                          i32.load offset=28
                          local.tee 6
                          i32.const 1
                          i32.add
                          i32.store offset=28
                          local.get 5
                          i32.load offset=32
                          local.get 6
                          i32.const 2
                          i32.shl
                          i32.add
                          local.get 1
                          i32.store
                          local.get 4
                          i32.load
                          i32.const 0
                          i32.gt_s
                          br_if 3 (;@8;)
                          local.get 1
                          i32.load
                          call $fn_959
                          drop
                          local.get 1
                          i32.load
                          local.set 6
                        end
                        block  ;; label = @11
                          local.get 8
                          i32.eqz
                          if  ;; label = @12
                            i32.const 536199
                            local.set 13
                            br 1 (;@11;)
                          end
                          local.get 5
                          local.get 6
                          i32.store offset=132
                          local.get 5
                          local.get 6
                          call $fn_218
                          i32.store offset=136
                          local.get 5
                          local.get 10
                          i32.store offset=128
                          local.get 5
                          local.get 8
                          i32.store offset=124
                          local.get 5
                          local.get 5
                          i64.load offset=132 align=4
                          i64.store offset=8
                          local.get 5
                          local.get 5
                          i64.load offset=124 align=4
                          i64.store
                          global.get 0
                          i32.const 48
                          i32.sub
                          local.tee 1
                          global.set 0
                          local.get 1
                          local.get 5
                          i64.load offset=8 align=4
                          local.tee 26
                          i64.store offset=24
                          local.get 1
                          local.get 5
                          i64.load align=4
                          local.tee 25
                          i64.store offset=16
                          local.get 1
                          local.get 26
                          i64.store offset=8
                          local.get 1
                          local.get 25
                          i64.store
                          local.get 1
                          i32.const 8
                          i32.add
                          local.set 11
                          block  ;; label = @12
                            block  ;; label = @13
                              call $fn_2438
                              i32.eqz
                              br_if 0 (;@13;)
                              i32.const 1856820
                              i32.load
                              local.get 11
                              call $fn_483
                              local.tee 13
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 13
                              i32.load offset=16
                              local.get 1
                              call $fn_483
                              local.tee 11
                              if  ;; label = @14
                                local.get 1
                                local.get 11
                                i64.load align=4
                                i64.store offset=36 align=4
                                local.get 1
                                i32.const 1
                                i32.store8 offset=44
                                br 2 (;@12;)
                              end
                              local.get 13
                              i32.load offset=20
                              local.tee 11
                              i32.eqz
                              br_if 0 (;@13;)
                              block  ;; label = @14
                                local.get 11
                                i32.const 1
                                i32.and
                                if  ;; label = @15
                                  local.get 1
                                  i32.load
                                  local.get 1
                                  i32.load offset=4
                                  call $fn_5001
                                  br_if 1 (;@14;)
                                end
                                block  ;; label = @15
                                  local.get 11
                                  i32.const 2
                                  i32.and
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 1
                                  i32.load offset=4
                                  local.tee 11
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 1
                                  i32.load
                                  local.tee 16
                                  local.get 11
                                  i32.add
                                  local.set 17
                                  i32.const 0
                                  local.set 11
                                  loop  ;; label = @16
                                    block  ;; label = @17
                                      local.get 16
                                      i32.load8_s
                                      local.tee 21
                                      i32.const 45
                                      i32.ne
                                      if  ;; label = @18
                                        local.get 21
                                        i32.const 223
                                        i32.and
                                        i32.const 65
                                        i32.sub
                                        i32.const 255
                                        i32.and
                                        i32.const 26
                                        i32.lt_u
                                        local.tee 21
                                        i32.eqz
                                        br_if 3 (;@15;)
                                        local.get 11
                                        local.get 21
                                        i32.add
                                        local.set 11
                                        br 1 (;@17;)
                                      end
                                      local.get 11
                                      i32.const 3
                                      i32.sub
                                      i32.const 0
                                      local.set 11
                                      i32.const 5
                                      i32.gt_u
                                      br_if 2 (;@15;)
                                    end
                                    local.get 16
                                    i32.const 1
                                    i32.add
                                    local.tee 16
                                    local.get 17
                                    i32.ne
                                    br_if 0 (;@16;)
                                  end
                                  local.get 11
                                  i32.const 3
                                  i32.sub
                                  i32.const 6
                                  i32.lt_u
                                  br_if 1 (;@14;)
                                end
                                local.get 13
                                i32.load8_u offset=20
                                i32.const 4
                                i32.and
                                i32.eqz
                                br_if 1 (;@13;)
                                local.get 1
                                i32.load offset=4
                                local.tee 13
                                i32.eqz
                                br_if 1 (;@13;)
                                local.get 1
                                i32.load
                                local.tee 11
                                i32.load8_s
                                i32.const 223
                                i32.and
                                i32.const 65
                                i32.sub
                                i32.const 255
                                i32.and
                                i32.const 26
                                i32.ge_u
                                br_if 1 (;@13;)
                                local.get 13
                                i32.const 1
                                i32.eq
                                br_if 1 (;@13;)
                                local.get 11
                                i32.load8_s offset=1
                                i32.const 223
                                i32.and
                                i32.const 65
                                i32.sub
                                i32.const 255
                                i32.and
                                i32.const 26
                                i32.ge_u
                                br_if 1 (;@13;)
                                local.get 13
                                i32.const 2
                                i32.eq
                                br_if 1 (;@13;)
                                local.get 11
                                local.get 13
                                i32.add
                                local.set 16
                                local.get 11
                                i32.const 2
                                i32.add
                                local.set 11
                                loop  ;; label = @15
                                  local.get 11
                                  i32.load8_u
                                  i32.const 223
                                  i32.and
                                  i32.const 90
                                  i32.ne
                                  br_if 2 (;@13;)
                                  local.get 11
                                  i32.const 1
                                  i32.add
                                  local.tee 11
                                  local.get 16
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                                local.get 13
                                i32.const 6
                                i32.ne
                                br_if 1 (;@13;)
                              end
                              local.get 1
                              local.get 1
                              i64.load align=4
                              i64.store offset=36 align=4
                              local.get 1
                              i32.const 1
                              i32.store8 offset=44
                              br 1 (;@12;)
                            end
                            local.get 1
                            i32.const 0
                            i32.store8 offset=36
                            local.get 1
                            i32.const 0
                            i32.store8 offset=44
                          end
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 1
                              i32.load8_u offset=44
                              br_if 0 (;@13;)
                              local.get 25
                              i64.const 4294967296
                              i64.lt_u
                              br_if 0 (;@13;)
                              local.get 25
                              i32.wrap_i64
                              local.tee 11
                              local.get 25
                              i64.const 32
                              i64.shr_u
                              i32.wrap_i64
                              i32.add
                              local.set 16
                              i32.const 0
                              local.set 13
                              loop  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 11
                                      i32.load8_u
                                      local.tee 17
                                      i32.const 45
                                      i32.sub
                                      br_table 2 (;@15;) 1 (;@16;) 2 (;@15;) 0 (;@17;)
                                    end
                                    local.get 17
                                    i32.const 95
                                    i32.eq
                                    br_if 1 (;@15;)
                                  end
                                  local.get 17
                                  i32.extend8_s
                                  local.tee 17
                                  i32.const 223
                                  i32.and
                                  i32.const 65
                                  i32.sub
                                  i32.const 255
                                  i32.and
                                  i32.const 26
                                  i32.ge_u
                                  local.get 17
                                  i32.const 48
                                  i32.sub
                                  i32.const 255
                                  i32.and
                                  i32.const 10
                                  i32.ge_u
                                  i32.and
                                  br_if 2 (;@13;)
                                  local.get 13
                                  i32.const 1
                                  i32.add
                                  local.set 13
                                  local.get 11
                                  i32.const 1
                                  i32.add
                                  local.tee 11
                                  local.get 16
                                  i32.ne
                                  br_if 1 (;@14;)
                                  local.get 13
                                  i32.eqz
                                  br_if 2 (;@13;)
                                  local.get 5
                                  i32.const 1
                                  i32.store8 offset=164
                                  local.get 5
                                  local.get 25
                                  i64.store offset=156 align=4
                                  br 3 (;@12;)
                                end
                                local.get 13
                                i32.eqz
                                br_if 1 (;@13;)
                                i32.const 0
                                local.set 13
                                local.get 11
                                i32.const 1
                                i32.add
                                local.tee 11
                                local.get 16
                                i32.ne
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 5
                            local.get 1
                            i64.load offset=36 align=4
                            i64.store offset=156 align=4
                            local.get 5
                            local.get 1
                            i32.load offset=44
                            i32.store offset=164
                          end
                          local.get 1
                          i32.const 48
                          i32.add
                          global.set 0
                          i32.const 1
                          local.set 1
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 5
                              i32.load8_u offset=164
                              i32.const 1
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 5
                              i32.load offset=156
                              local.tee 13
                              local.get 8
                              i32.ne
                              br_if 2 (;@11;)
                              local.get 5
                              i32.load offset=36
                              local.tee 11
                              local.get 5
                              i32.load offset=28
                              i32.eq
                              if  ;; label = @14
                                i32.const 7
                                local.set 1
                                i32.const 32
                                local.get 11
                                i32.const 1
                                i32.shl
                                local.get 11
                                i32.const 8
                                i32.eq
                                select
                                local.tee 13
                                i32.const 0
                                i32.le_s
                                br_if 1 (;@13;)
                                local.get 13
                                i32.const 2
                                i32.shl
                                call $fn_228
                                local.tee 16
                                i32.eqz
                                br_if 1 (;@13;)
                                block  ;; label = @15
                                  local.get 11
                                  i32.const 0
                                  i32.le_s
                                  br_if 0 (;@15;)
                                  local.get 11
                                  local.get 5
                                  i32.load offset=36
                                  local.tee 1
                                  local.get 1
                                  local.get 11
                                  i32.gt_s
                                  select
                                  local.tee 1
                                  local.get 13
                                  local.get 1
                                  local.get 13
                                  i32.lt_s
                                  select
                                  i32.const 2
                                  i32.shl
                                  local.tee 1
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 16
                                  local.get 5
                                  i32.load offset=32
                                  local.get 1
                                  memory.copy
                                end
                                local.get 5
                                i32.load8_u offset=40
                                if  ;; label = @15
                                  local.get 5
                                  i32.load offset=32
                                  call $fn_214
                                end
                                local.get 5
                                i32.const 1
                                i32.store8 offset=40
                                local.get 5
                                local.get 13
                                i32.store offset=36
                                local.get 5
                                local.get 16
                                i32.store offset=32
                              end
                              i32.const 56
                              call $fn_228
                              local.tee 1
                              br_if 1 (;@12;)
                              local.get 5
                              local.get 5
                              i32.load offset=28
                              local.tee 0
                              i32.const 1
                              i32.add
                              i32.store offset=28
                              local.get 5
                              i32.load offset=32
                              local.get 0
                              i32.const 2
                              i32.shl
                              i32.add
                              i32.const 0
                              i32.store
                              i32.const 7
                              local.set 1
                            end
                            local.get 4
                            local.get 1
                            i32.store
                            br 4 (;@8;)
                          end
                          local.get 1
                          i32.const 0
                          i32.store offset=52
                          local.get 1
                          i32.const 40
                          i32.store offset=4
                          local.get 1
                          i32.const 0
                          i32.store16 offset=8
                          local.get 1
                          local.get 1
                          i32.const 9
                          i32.add
                          i32.store
                          local.get 1
                          local.get 8
                          local.get 10
                          local.get 4
                          call $fn_278
                          drop
                          local.get 5
                          local.get 5
                          i32.load offset=28
                          local.tee 8
                          i32.const 1
                          i32.add
                          i32.store offset=28
                          local.get 5
                          i32.load offset=32
                          local.get 8
                          i32.const 2
                          i32.shl
                          i32.add
                          local.get 1
                          i32.store
                          local.get 4
                          i32.load
                          i32.const 0
                          i32.gt_s
                          br_if 3 (;@8;)
                          local.get 1
                          i32.load
                          call $fn_959
                          drop
                          local.get 1
                          i32.load
                          local.set 13
                        end
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 20
                            i32.const 1
                            i32.and
                            br_if 0 (;@12;)
                            local.get 6
                            i32.load8_u
                            i32.const 118
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 6
                            i32.load8_u offset=1
                            i32.const 97
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 6
                            i32.load8_u offset=2
                            br_if 0 (;@12;)
                            local.get 13
                            i32.const 536180
                            call $fn_235
                            br_if 0 (;@12;)
                            i32.const 1
                            local.set 12
                            br 1 (;@11;)
                          end
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 5
                              i32.load offset=84
                              local.tee 1
                              local.get 5
                              i32.load offset=76
                              i32.eq
                              if  ;; label = @14
                                i32.const 32
                                local.get 1
                                i32.const 1
                                i32.shl
                                local.get 1
                                i32.const 8
                                i32.eq
                                select
                                local.tee 8
                                i32.const 0
                                i32.le_s
                                br_if 1 (;@13;)
                                local.get 8
                                i32.const 2
                                i32.shl
                                call $fn_228
                                local.tee 10
                                i32.eqz
                                br_if 1 (;@13;)
                                block  ;; label = @15
                                  local.get 1
                                  i32.const 0
                                  i32.le_s
                                  br_if 0 (;@15;)
                                  local.get 1
                                  local.get 5
                                  i32.load offset=84
                                  local.tee 11
                                  local.get 1
                                  local.get 11
                                  i32.lt_s
                                  select
                                  local.tee 1
                                  local.get 8
                                  local.get 1
                                  local.get 8
                                  i32.lt_s
                                  select
                                  i32.const 2
                                  i32.shl
                                  local.tee 1
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 10
                                  local.get 5
                                  i32.load offset=80
                                  local.get 1
                                  memory.copy
                                end
                                local.get 5
                                i32.load8_u offset=88
                                if  ;; label = @15
                                  local.get 5
                                  i32.load offset=80
                                  call $fn_214
                                end
                                local.get 5
                                i32.const 1
                                i32.store8 offset=88
                                local.get 5
                                local.get 8
                                i32.store offset=84
                                local.get 5
                                local.get 10
                                i32.store offset=80
                              end
                              i32.const 12
                              call $fn_228
                              local.tee 10
                              br_if 1 (;@12;)
                              local.get 5
                              local.get 5
                              i32.load offset=76
                              local.tee 0
                              i32.const 1
                              i32.add
                              i32.store offset=76
                              local.get 5
                              i32.load offset=80
                              local.get 0
                              i32.const 2
                              i32.shl
                              i32.add
                              i32.const 0
                              i32.store
                            end
                            local.get 4
                            i32.const 7
                            i32.store
                            br 4 (;@8;)
                          end
                          local.get 10
                          i64.const 0
                          i64.store align=4
                          local.get 10
                          i32.const 0
                          i32.store offset=8
                          local.get 5
                          local.get 5
                          i32.load offset=76
                          local.tee 1
                          i32.const 1
                          i32.add
                          i32.store offset=76
                          local.get 5
                          i32.load offset=80
                          local.get 1
                          i32.const 2
                          i32.shl
                          i32.add
                          local.get 10
                          i32.store
                          local.get 10
                          local.get 13
                          i32.store offset=4
                          local.get 10
                          local.get 6
                          i32.store
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 9
                              if  ;; label = @14
                                local.get 6
                                local.get 9
                                local.tee 1
                                i32.load
                                call $fn_235
                                local.tee 8
                                i32.const 0
                                i32.lt_s
                                if  ;; label = @15
                                  local.get 5
                                  local.get 10
                                  i32.store offset=252
                                  local.get 10
                                  local.get 1
                                  i32.store offset=8
                                  br 2 (;@13;)
                                end
                                loop  ;; label = @15
                                  local.get 1
                                  local.set 11
                                  local.get 8
                                  i32.eqz
                                  br_if 4 (;@11;)
                                  local.get 1
                                  i32.load offset=8
                                  local.tee 1
                                  if  ;; label = @16
                                    local.get 6
                                    local.get 1
                                    i32.load
                                    call $fn_235
                                    local.tee 8
                                    i32.const 0
                                    i32.lt_s
                                    br_if 4 (;@12;)
                                    br 1 (;@15;)
                                  end
                                end
                                local.get 11
                                local.get 10
                                i32.store offset=8
                                local.get 10
                                i32.const 0
                                i32.store offset=8
                                br 3 (;@11;)
                              end
                              local.get 10
                              i32.const 0
                              i32.store offset=8
                              local.get 5
                              local.get 10
                              i32.store offset=252
                            end
                            local.get 10
                            local.set 9
                            br 1 (;@11;)
                          end
                          local.get 11
                          local.get 10
                          i32.store offset=8
                          local.get 10
                          local.get 1
                          i32.store offset=8
                        end
                        i32.const 0
                        local.set 8
                        i32.const 0
                        local.get 7
                        select
                        local.set 13
                        i32.const 0
                        local.set 10
                        local.get 18
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 9
                    i32.eqz
                    br_if 0 (;@8;)
                    loop  ;; label = @9
                      local.get 9
                      i32.load offset=8
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 3
                          i32.eqz
                          if  ;; label = @12
                            i32.const 0
                            local.set 1
                            local.get 9
                            local.set 3
                            br 1 (;@11;)
                          end
                          local.get 9
                          i32.load
                          local.tee 10
                          local.get 3
                          local.tee 1
                          i32.load
                          call $fn_235
                          local.tee 6
                          i32.const 0
                          i32.lt_s
                          if  ;; label = @12
                            local.get 9
                            local.set 3
                            br 1 (;@11;)
                          end
                          loop  ;; label = @12
                            local.get 1
                            local.set 8
                            local.get 6
                            i32.eqz
                            br_if 2 (;@10;)
                            local.get 1
                            i32.load offset=8
                            local.tee 1
                            if  ;; label = @13
                              local.get 10
                              local.get 1
                              i32.load
                              call $fn_235
                              local.tee 6
                              i32.const 0
                              i32.ge_s
                              br_if 1 (;@12;)
                            end
                          end
                          local.get 8
                          local.get 9
                          i32.store offset=8
                        end
                        local.get 9
                        local.get 1
                        i32.store offset=8
                      end
                      local.tee 9
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 4
                  i32.load
                  i32.const 0
                  i32.gt_s
                  br_if 3 (;@4;)
                end
                local.get 15
                local.get 19
                i32.ne
                local.get 15
                i32.const 1
                i32.add
                local.set 15
                br_if 0 (;@6;)
              end
              local.get 4
              i32.load
              i32.const 0
              i32.gt_s
              br_if 1 (;@4;)
            end
            local.get 14
            i32.load offset=36
            local.tee 10
            call $fn_218
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            block  ;; label = @5
              block  ;; label = @6
                local.get 5
                i32.load offset=84
                local.tee 0
                local.get 5
                i32.load offset=76
                i32.eq
                if  ;; label = @7
                  i32.const 32
                  local.get 0
                  i32.const 1
                  i32.shl
                  local.get 0
                  i32.const 8
                  i32.eq
                  select
                  local.tee 1
                  i32.const 0
                  i32.le_s
                  br_if 1 (;@6;)
                  local.get 1
                  i32.const 2
                  i32.shl
                  call $fn_228
                  local.tee 8
                  i32.eqz
                  br_if 1 (;@6;)
                  block  ;; label = @8
                    local.get 0
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 5
                    i32.load offset=84
                    local.tee 7
                    local.get 0
                    local.get 7
                    i32.lt_s
                    select
                    local.tee 0
                    local.get 1
                    local.get 0
                    local.get 1
                    i32.lt_s
                    select
                    i32.const 2
                    i32.shl
                    local.tee 0
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 8
                    local.get 5
                    i32.load offset=80
                    local.get 0
                    memory.copy
                  end
                  local.get 5
                  i32.load8_u offset=88
                  if  ;; label = @8
                    local.get 5
                    i32.load offset=80
                    call $fn_214
                  end
                  local.get 5
                  i32.const 1
                  i32.store8 offset=88
                  local.get 5
                  local.get 1
                  i32.store offset=84
                  local.get 5
                  local.get 8
                  i32.store offset=80
                end
                i32.const 12
                call $fn_228
                local.tee 0
                br_if 1 (;@5;)
                local.get 5
                local.get 5
                i32.load offset=76
                local.tee 0
                i32.const 1
                i32.add
                i32.store offset=76
                local.get 5
                i32.load offset=80
                local.get 0
                i32.const 2
                i32.shl
                i32.add
                i32.const 0
                i32.store
              end
              local.get 4
              i32.const 7
              i32.store
              br 1 (;@4;)
            end
            local.get 0
            i64.const 0
            i64.store align=4
            local.get 0
            i32.const 0
            i32.store offset=8
            local.get 5
            local.get 5
            i32.load offset=76
            local.tee 1
            i32.const 1
            i32.add
            i32.store offset=76
            local.get 5
            i32.load offset=80
            local.get 1
            i32.const 2
            i32.shl
            i32.add
            local.get 0
            i32.store
            local.get 0
            local.get 10
            i32.store offset=4
            local.get 0
            i32.const 536203
            i32.store
            block  ;; label = @5
              local.get 3
              if  ;; label = @6
                i32.const 536203
                local.get 3
                i32.load
                call $fn_235
                local.tee 7
                i32.const 0
                i32.ge_s
                br_if 1 (;@5;)
                local.get 3
                local.set 1
                local.get 0
                local.tee 3
                local.get 1
                i32.store offset=8
                br 2 (;@4;)
              end
              local.get 0
              i32.const 0
              i32.store offset=8
              local.get 0
              local.set 3
              br 1 (;@4;)
            end
            local.get 3
            local.set 1
            block  ;; label = @5
              block  ;; label = @6
                loop  ;; label = @7
                  local.get 1
                  local.set 8
                  local.get 7
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 1
                  i32.load offset=8
                  local.tee 1
                  i32.eqz
                  br_if 1 (;@6;)
                  i32.const 536203
                  local.get 1
                  i32.load
                  call $fn_235
                  local.tee 7
                  i32.const 0
                  i32.ge_s
                  br_if 0 (;@7;)
                end
                local.get 8
                local.get 0
                i32.store offset=8
                local.get 0
                local.get 1
                i32.store offset=8
                br 2 (;@4;)
              end
              local.get 8
              local.get 0
              i32.store offset=8
              local.get 0
              i32.const 0
              i32.store offset=8
              br 1 (;@4;)
            end
            local.get 4
            i32.const 1
            i32.store
          end
          block  ;; label = @4
            local.get 4
            i32.load
            local.tee 1
            i32.const 0
            i32.gt_s
            br_if 0 (;@4;)
            local.get 12
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const 536215
            i32.const 6
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 4)
            local.get 4
            i32.load
            local.set 1
          end
          block  ;; label = @4
            local.get 1
            i32.const 0
            i32.gt_s
            br_if 0 (;@4;)
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const 80017
            i32.const 1
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 4)
            local.get 2
            local.get 3
            i32.load
            local.tee 0
            local.get 0
            call $fn_218
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 4)
            local.get 2
            i32.const 80430
            i32.const 1
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 4)
            local.get 2
            local.get 3
            i32.load offset=4
            local.tee 0
            local.get 0
            call $fn_218
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 4)
            local.get 3
            i32.load offset=8
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 2
              i32.const 104767
              i32.const 1
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 4)
              local.get 2
              local.get 1
              i32.load
              local.tee 0
              local.get 0
              call $fn_218
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 4)
              local.get 2
              i32.const 80430
              i32.const 1
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 4)
              local.get 2
              local.get 1
              i32.load offset=4
              local.tee 0
              local.get 0
              call $fn_218
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 4)
              local.get 1
              i32.load offset=8
              local.tee 1
              br_if 0 (;@5;)
            end
          end
          i32.const 0
          local.set 1
          local.get 5
          i32.load offset=28
          local.tee 2
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            loop  ;; label = @5
              local.get 5
              i32.load offset=32
              local.get 1
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.tee 0
              if  ;; label = @6
                local.get 0
                i32.load8_u offset=8
                if  ;; label = @7
                  local.get 0
                  i32.load
                  call $fn_214
                end
                local.get 0
                call $fn_222
                local.get 5
                i32.load offset=28
                local.set 2
              end
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              local.get 2
              i32.lt_s
              br_if 0 (;@5;)
            end
          end
          local.get 5
          i32.load8_u offset=40
          if  ;; label = @4
            local.get 5
            i32.load offset=32
            call $fn_214
          end
          i32.const 0
          local.set 1
          local.get 5
          i32.load offset=76
          local.tee 6
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            loop  ;; label = @5
              local.get 5
              i32.load offset=80
              local.get 1
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.tee 0
              if  ;; label = @6
                local.get 0
                call $fn_222
                local.get 5
                i32.load offset=76
                local.set 6
              end
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              local.get 6
              i32.lt_s
              br_if 0 (;@5;)
            end
          end
          local.get 5
          i32.load8_u offset=88
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.load offset=80
          call $fn_214
        end
        local.get 14
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 14
      i32.load
      call $fn_214
      local.get 14
      i32.load offset=28
      local.tee 1
      if  ;; label = @2
        loop  ;; label = @3
          local.get 1
          i32.load offset=4
          local.get 1
          call $fn_222
          local.tee 1
          br_if 0 (;@3;)
        end
      end
      local.get 14
      i32.load offset=32
      local.tee 1
      if  ;; label = @2
        loop  ;; label = @3
          local.get 1
          i32.load offset=8
          local.get 1
          call $fn_222
          local.tee 1
          br_if 0 (;@3;)
        end
      end
      local.get 14
      call $fn_214
    end
    local.get 5
    i32.const 256
    i32.add
    global.set 0)
  ;; Function 5038
  ;; Public source: icu::CharString* icu::MemoryPool<icu::CharString, 8>::create<icu::CharString, UErrorCode&>(icu::CharString&&, UErrorCode&) | third_party/externals/icu/source/common/uloc_tag.cpp | match: exact
  (func $fn_5038 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 4
      local.get 0
      i32.load
      i32.eq
      if  ;; label = @2
        i32.const 32
        local.get 4
        i32.const 1
        i32.shl
        local.get 4
        i32.const 8
        i32.eq
        select
        local.tee 5
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 5
        i32.const 2
        i32.shl
        call $fn_228
        local.tee 6
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 4
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 4
          local.get 0
          i32.load offset=8
          local.tee 3
          local.get 3
          local.get 4
          i32.gt_s
          select
          local.tee 3
          local.get 5
          local.get 3
          local.get 5
          i32.lt_s
          select
          i32.const 2
          i32.shl
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          local.get 0
          i32.load offset=4
          local.get 3
          memory.copy
        end
        local.get 0
        i32.load8_u offset=12
        if  ;; label = @3
          local.get 0
          i32.load offset=4
          call $fn_214
        end
        local.get 0
        i32.const 1
        i32.store8 offset=12
        local.get 0
        local.get 5
        i32.store offset=8
        local.get 0
        local.get 6
        i32.store offset=4
      end
      i32.const 56
      call $fn_228
      local.tee 3
      if  ;; label = @2
        local.get 3
        i32.const 0
        i32.store offset=52
        local.get 3
        i32.const 40
        i32.store offset=4
        local.get 3
        i32.const 0
        i32.store16 offset=8
        local.get 3
        local.get 3
        i32.const 9
        i32.add
        i32.store
        local.get 3
        local.get 1
        i32.load
        local.get 1
        i32.load offset=52
        local.get 2
        call $fn_278
        drop
      end
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 1
      i32.add
      i32.store
      local.get 0
      i32.load offset=4
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.get 3
      i32.store
    end
    local.get 3)
  ;; Function 5039
  ;; Public source: (anonymous namespace)::_isUnicodeExtensionSubtag(int&, char const*, int) | third_party/externals/icu/source/common/uloc_tag.cpp | match: exact
  (func $fn_5039 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;) 3 (;@3;)
              end
              block  ;; label = @6
                local.get 2
                i32.const 0
                i32.lt_s
                if (result i32)  ;; label = @7
                  local.get 1
                  call $fn_218
                else
                  local.get 2
                end
                i32.const 2
                i32.ne
                br_if 0 (;@6;)
                local.get 1
                i32.load8_s
                i32.const 223
                i32.and
                i32.const 65
                i32.sub
                i32.const 255
                i32.and
                i32.const 26
                i32.ge_u
                if  ;; label = @7
                  local.get 1
                  i32.load8_u
                  i32.const 48
                  i32.sub
                  i32.const 255
                  i32.and
                  i32.const 9
                  i32.gt_u
                  br_if 1 (;@6;)
                end
                local.get 1
                i32.load8_s offset=1
                i32.const 223
                i32.and
                i32.const 65
                i32.sub
                i32.const 255
                i32.and
                i32.const 26
                i32.ge_u
                br_if 0 (;@6;)
                i32.const 1
                local.set 2
                br 4 (;@2;)
              end
              local.get 2
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 1
                call $fn_218
                local.set 2
              end
              local.get 2
              i32.const 3
              i32.sub
              i32.const 5
              i32.gt_u
              if  ;; label = @6
                i32.const 0
                return
              end
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  local.get 3
                  i32.add
                  local.tee 0
                  i32.load8_s
                  i32.const 223
                  i32.and
                  i32.const 65
                  i32.sub
                  i32.const 255
                  i32.and
                  i32.const 26
                  i32.lt_u
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load8_u
                  i32.const 48
                  i32.sub
                  i32.const 255
                  i32.and
                  i32.const 9
                  i32.le_u
                  br_if 0 (;@7;)
                  i32.const 0
                  return
                end
                i32.const 1
                local.set 4
                local.get 3
                i32.const 1
                i32.add
                local.tee 3
                local.get 2
                i32.ne
                br_if 0 (;@6;)
              end
              br 2 (;@3;)
            end
            block  ;; label = @5
              local.get 2
              i32.const 0
              i32.lt_s
              if (result i32)  ;; label = @6
                local.get 1
                call $fn_218
              else
                local.get 2
              end
              i32.const 2
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              i32.load8_s
              i32.const 223
              i32.and
              i32.const 65
              i32.sub
              i32.const 255
              i32.and
              i32.const 26
              i32.ge_u
              if  ;; label = @6
                local.get 1
                i32.load8_u
                i32.const 48
                i32.sub
                i32.const 255
                i32.and
                i32.const 9
                i32.gt_u
                br_if 1 (;@5;)
              end
              local.get 1
              i32.load8_s offset=1
              i32.const 223
              i32.and
              i32.const 65
              i32.sub
              i32.const 255
              i32.and
              i32.const 26
              i32.lt_u
              br_if 4 (;@1;)
            end
            local.get 2
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 1
              call $fn_218
              local.set 2
            end
            local.get 2
            i32.const 3
            i32.sub
            i32.const 5
            i32.gt_u
            br_if 1 (;@3;)
            loop  ;; label = @5
              local.get 1
              local.get 3
              i32.add
              local.tee 5
              i32.load8_s
              i32.const 223
              i32.and
              i32.const 65
              i32.sub
              i32.const 255
              i32.and
              i32.const 26
              i32.ge_u
              if  ;; label = @6
                local.get 5
                i32.load8_u
                i32.const 48
                i32.sub
                i32.const 255
                i32.and
                i32.const 9
                i32.gt_u
                br_if 3 (;@3;)
              end
              local.get 3
              i32.const 1
              i32.add
              local.tee 3
              local.get 2
              i32.ne
              br_if 0 (;@5;)
            end
            i32.const 2
            local.set 2
            br 2 (;@2;)
          end
          block  ;; label = @4
            local.get 2
            i32.const 0
            i32.lt_s
            if (result i32)  ;; label = @5
              local.get 1
              call $fn_218
            else
              local.get 2
            end
            i32.const 2
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            i32.load8_s
            i32.const 223
            i32.and
            i32.const 65
            i32.sub
            i32.const 255
            i32.and
            i32.const 26
            i32.ge_u
            if  ;; label = @5
              local.get 1
              i32.load8_u
              i32.const 48
              i32.sub
              i32.const 255
              i32.and
              i32.const 9
              i32.gt_u
              br_if 1 (;@4;)
            end
            local.get 1
            i32.load8_s offset=1
            i32.const 223
            i32.and
            i32.const 65
            i32.sub
            i32.const 255
            i32.and
            i32.const 26
            i32.ge_u
            br_if 0 (;@4;)
            i32.const 1
            local.set 2
            br 2 (;@2;)
          end
          local.get 2
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 1
            call $fn_218
            local.set 2
          end
          local.get 2
          i32.const 3
          i32.sub
          i32.const 5
          i32.gt_u
          if  ;; label = @4
            i32.const 0
            return
          end
          loop  ;; label = @4
            block  ;; label = @5
              local.get 1
              local.get 3
              i32.add
              local.tee 0
              i32.load8_s
              i32.const 223
              i32.and
              i32.const 65
              i32.sub
              i32.const 255
              i32.and
              i32.const 26
              i32.lt_u
              br_if 0 (;@5;)
              local.get 0
              i32.load8_u
              i32.const 48
              i32.sub
              i32.const 255
              i32.and
              i32.const 9
              i32.le_u
              br_if 0 (;@5;)
              i32.const 0
              return
            end
            i32.const 1
            local.set 4
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 2
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 4
        return
      end
      local.get 0
      local.get 2
      i32.store
    end
    i32.const 1)
  ;; Function 5040
  ;; Public source: (anonymous namespace)::_isTransformedExtensionSubtag(int&, char const*, int) | third_party/externals/icu/source/common/uloc_tag.cpp | match: exact
  (func $fn_5040 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 2
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 1
      call $fn_218
      local.set 2
    end
    local.get 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 0
                      i32.load
                      i32.const 1
                      i32.add
                      br_table 4 (;@5;) 0 (;@9;) 1 (;@8;) 2 (;@7;) 3 (;@6;) 3 (;@6;) 6 (;@3;) 5 (;@4;) 6 (;@3;)
                    end
                    local.get 2
                    local.set 4
                    local.get 2
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 1
                      call $fn_218
                      local.set 4
                    end
                    block  ;; label = @9
                      local.get 4
                      i32.const 2
                      i32.sub
                      i32.const 6
                      i32.gt_u
                      br_if 0 (;@9;)
                      loop  ;; label = @10
                        local.get 1
                        local.get 3
                        i32.add
                        i32.load8_s
                        i32.const 223
                        i32.and
                        i32.const 65
                        i32.sub
                        i32.const 255
                        i32.and
                        i32.const 26
                        i32.lt_u
                        local.tee 0
                        if  ;; label = @11
                          local.get 3
                          i32.const 1
                          i32.add
                          local.tee 3
                          local.get 4
                          i32.ne
                          br_if 1 (;@10;)
                        end
                      end
                      local.get 0
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      i32.const 4
                      i32.eq
                      br_if 0 (;@9;)
                      i32.const 1
                      br 8 (;@1;)
                    end
                    i32.const 0
                    local.set 4
                    local.get 2
                    i32.const 0
                    i32.lt_s
                    if (result i32)  ;; label = @9
                      local.get 1
                      call $fn_218
                    else
                      local.get 2
                    end
                    i32.const 2
                    i32.ne
                    br_if 5 (;@3;)
                    local.get 1
                    i32.load8_s
                    i32.const 223
                    i32.and
                    i32.const 65
                    i32.sub
                    i32.const 255
                    i32.and
                    i32.const 26
                    i32.ge_u
                    br_if 5 (;@3;)
                    local.get 1
                    i32.load8_u offset=1
                    i32.const 48
                    i32.sub
                    i32.const 255
                    i32.and
                    i32.const 10
                    i32.ge_u
                    br_if 5 (;@3;)
                    br 6 (;@2;)
                  end
                  local.get 2
                  i32.const 0
                  i32.lt_s
                  if (result i32)  ;; label = @8
                    local.get 1
                    call $fn_218
                  else
                    local.get 2
                  end
                  i32.const 4
                  i32.ne
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    local.get 1
                    local.get 3
                    i32.add
                    i32.load8_s
                    i32.const 223
                    i32.and
                    i32.const 65
                    i32.sub
                    i32.const 255
                    i32.and
                    i32.const 26
                    i32.lt_u
                    local.tee 0
                    if  ;; label = @9
                      local.get 3
                      i32.const 1
                      i32.add
                      local.tee 3
                      i32.const 4
                      i32.ne
                      br_if 1 (;@8;)
                    end
                  end
                  local.get 0
                  i32.eqz
                  br_if 0 (;@7;)
                  i32.const 2
                  br 6 (;@1;)
                end
                i32.const 0
                local.set 3
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.const 0
                    i32.lt_s
                    if (result i32)  ;; label = @9
                      local.get 1
                      call $fn_218
                    else
                      local.get 2
                    end
                    i32.const 2
                    i32.sub
                    br_table 0 (;@8;) 1 (;@7;) 2 (;@6;)
                  end
                  loop  ;; label = @8
                    local.get 1
                    local.get 3
                    i32.add
                    i32.load8_s
                    i32.const 223
                    i32.and
                    i32.const 65
                    i32.sub
                    i32.const 255
                    i32.and
                    i32.const 26
                    i32.lt_u
                    local.tee 0
                    if  ;; label = @9
                      local.get 3
                      i32.const 1
                      i32.add
                      local.tee 3
                      i32.const 2
                      i32.ne
                      br_if 1 (;@8;)
                    end
                  end
                  local.get 0
                  i32.eqz
                  br_if 1 (;@6;)
                  i32.const 3
                  br 6 (;@1;)
                end
                local.get 1
                i32.load8_u
                i32.const 48
                i32.sub
                i32.const 255
                i32.and
                i32.const 9
                i32.gt_u
                br_if 0 (;@6;)
                local.get 1
                i32.load8_u offset=1
                i32.const 48
                i32.sub
                i32.const 255
                i32.and
                i32.const 9
                i32.gt_u
                br_if 0 (;@6;)
                local.get 1
                i32.load8_u offset=2
                i32.const 48
                i32.sub
                i32.const 255
                i32.and
                i32.const 10
                i32.ge_u
                br_if 0 (;@6;)
                i32.const 3
                br 5 (;@1;)
              end
              i32.const 4
              local.get 1
              local.get 2
              call $fn_1715
              br_if 4 (;@1;)
              drop
              local.get 2
              i32.const 0
              i32.lt_s
              if (result i32)  ;; label = @6
                local.get 1
                call $fn_218
              else
                local.get 2
              end
              i32.const 2
              i32.ne
              br_if 2 (;@3;)
              local.get 1
              i32.load8_s
              i32.const 223
              i32.and
              i32.const 65
              i32.sub
              i32.const 255
              i32.and
              i32.const 26
              i32.ge_u
              br_if 2 (;@3;)
              local.get 1
              i32.load8_u offset=1
              i32.const 48
              i32.sub
              i32.const 255
              i32.and
              i32.const 10
              i32.lt_u
              br_if 3 (;@2;)
              br 2 (;@3;)
            end
            local.get 2
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 1
              call $fn_218
              local.set 2
            end
            local.get 2
            i32.const 3
            i32.sub
            i32.const 5
            i32.gt_u
            br_if 1 (;@3;)
            loop  ;; label = @5
              local.get 1
              local.get 3
              i32.add
              local.tee 0
              i32.load8_s
              i32.const 223
              i32.and
              i32.const 65
              i32.sub
              i32.const 255
              i32.and
              i32.const 26
              i32.ge_u
              if  ;; label = @6
                local.get 0
                i32.load8_u
                i32.const 48
                i32.sub
                i32.const 255
                i32.and
                i32.const 9
                i32.gt_u
                br_if 3 (;@3;)
              end
              local.get 3
              i32.const 1
              i32.add
              local.tee 3
              local.get 2
              i32.ne
              br_if 0 (;@5;)
            end
            i32.const 6
            br 3 (;@1;)
          end
          block  ;; label = @4
            local.get 2
            i32.const 0
            i32.lt_s
            if (result i32)  ;; label = @5
              local.get 1
              call $fn_218
            else
              local.get 2
            end
            i32.const 2
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            i32.load8_s
            i32.const 223
            i32.and
            i32.const 65
            i32.sub
            i32.const 255
            i32.and
            i32.const 26
            i32.ge_u
            br_if 0 (;@4;)
            local.get 1
            i32.load8_u offset=1
            i32.const 48
            i32.sub
            i32.const 255
            i32.and
            i32.const 10
            i32.lt_u
            br_if 2 (;@2;)
          end
          local.get 2
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 1
            call $fn_218
            local.set 2
          end
          local.get 2
          i32.const 3
          i32.sub
          i32.const 5
          i32.gt_u
          if  ;; label = @4
            i32.const 0
            return
          end
          loop  ;; label = @4
            block  ;; label = @5
              local.get 1
              local.get 3
              i32.add
              local.tee 0
              i32.load8_s
              i32.const 223
              i32.and
              i32.const 65
              i32.sub
              i32.const 255
              i32.and
              i32.const 26
              i32.lt_u
              br_if 0 (;@5;)
              local.get 0
              i32.load8_u
              i32.const 48
              i32.sub
              i32.const 255
              i32.and
              i32.const 9
              i32.le_u
              br_if 0 (;@5;)
              i32.const 0
              return
            end
            i32.const 1
            local.set 4
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 2
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 4
        return
      end
      i32.const -1
    end
    i32.store
    i32.const 1)
  ;; Function 5041
  ;; Public source: ultag_getTKeyStart(char const*) | third_party/externals/icu/source/common/uloc_tag.cpp | match: exact
  (func $fn_5041 (type 1) (param i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.const 45
      call $via_make_webgl_gr_context_353
      local.tee 1
      if  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
            local.get 0
            i32.sub
            local.tee 2
            i32.const 0
            i32.lt_s
            if (result i32)  ;; label = @5
              local.get 0
              call $fn_218
            else
              local.get 2
            end
            i32.const 2
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load8_s
            i32.const 223
            i32.and
            i32.const 65
            i32.sub
            i32.const 255
            i32.and
            i32.const 26
            i32.ge_u
            br_if 0 (;@4;)
            local.get 0
            i32.load8_u offset=1
            i32.const 48
            i32.sub
            i32.const 255
            i32.and
            i32.const 10
            i32.lt_u
            br_if 3 (;@1;)
          end
          local.get 1
          i32.const 1
          i32.add
          local.tee 0
          i32.const 45
          call $via_make_webgl_gr_context_353
          local.tee 1
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.set 1
      i32.const 0
      local.set 0
      local.get 1
      call $fn_218
      i32.const 2
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load8_s
      i32.const 223
      i32.and
      i32.const 65
      i32.sub
      i32.const 255
      i32.and
      i32.const 26
      i32.ge_u
      br_if 0 (;@1;)
      local.get 1
      i32.const 0
      local.get 1
      i32.load8_u offset=1
      i32.const 48
      i32.sub
      i32.const 255
      i32.and
      i32.const 10
      i32.lt_u
      select
      local.set 0
    end
    local.get 0)
  ;; Function 5042
  ;; Public source: ultag_isUnicodeLocaleKey(char const*, int) | third_party/externals/icu/source/common/uloc_tag.cpp | match: exact
  (func $fn_5042 (type 3) (param i32 i32) (result i32)
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 0
        i32.lt_s
        if (result i32)  ;; label = @3
          local.get 0
          call $fn_218
        else
          local.get 1
        end
        i32.const 2
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load8_s
        i32.const 223
        i32.and
        i32.const 65
        i32.sub
        i32.const 255
        i32.and
        i32.const 26
        i32.ge_u
        if  ;; label = @3
          local.get 0
          i32.load8_u
          i32.const 48
          i32.sub
          i32.const 255
          i32.and
          i32.const 9
          i32.gt_u
          br_if 1 (;@2;)
        end
        i32.const 1
        local.get 0
        i32.load8_s offset=1
        i32.const 223
        i32.and
        i32.const 65
        i32.sub
        i32.const 255
        i32.and
        i32.const 26
        i32.lt_u
        br_if 1 (;@1;)
        drop
      end
      i32.const 0
    end)
  ;; Function 5043
  ;; Public source: ultag_isExtensionSubtags(char const*, int) | third_party/externals/icu/source/common/uloc_tag.cpp | match: exact
  (func $fn_5043 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      call $fn_218
      local.set 1
    end
    local.get 1
    i32.const 0
    i32.le_s
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    local.set 3
    block  ;; label = @1
      loop  ;; label = @2
        local.get 3
        i32.load8_u
        i32.const 45
        i32.eq
        if  ;; label = @3
          local.get 2
          i32.eqz
          if  ;; label = @4
            i32.const 0
            return
          end
          i32.const 0
          local.set 4
          local.get 3
          local.get 2
          i32.sub
          local.tee 5
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 2
            call $fn_218
            local.set 5
          end
          local.get 5
          i32.const 2
          i32.sub
          i32.const 6
          i32.gt_u
          br_if 2 (;@1;)
          loop  ;; label = @4
            local.get 2
            local.get 4
            i32.add
            local.tee 6
            i32.load8_s
            i32.const 223
            i32.and
            i32.const 65
            i32.sub
            i32.const 255
            i32.and
            i32.const 26
            i32.ge_u
            if  ;; label = @5
              local.get 6
              i32.load8_u
              i32.const 48
              i32.sub
              i32.const 255
              i32.and
              i32.const 9
              i32.gt_u
              br_if 4 (;@1;)
            end
            local.get 4
            i32.const 1
            i32.add
            local.tee 4
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          i32.const 0
          local.set 2
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 0
          i32.sub
          local.get 1
          i32.lt_s
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 2
        local.get 3
        local.get 2
        select
        local.set 2
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 0
        i32.sub
        local.get 1
        i32.lt_s
        br_if 0 (;@2;)
      end
      local.get 3
      local.get 2
      i32.sub
      local.tee 5
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        call $fn_218
        local.set 5
      end
      local.get 5
      i32.const 2
      i32.sub
      i32.const 6
      i32.gt_u
      if  ;; label = @2
        i32.const 0
        return
      end
      i32.const 0
      local.set 4
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          local.get 4
          i32.add
          local.tee 0
          i32.load8_s
          i32.const 223
          i32.and
          i32.const 65
          i32.sub
          i32.const 255
          i32.and
          i32.const 26
          i32.lt_u
          br_if 0 (;@3;)
          local.get 0
          i32.load8_u
          i32.const 48
          i32.sub
          i32.const 255
          i32.and
          i32.const 9
          i32.le_u
          br_if 0 (;@3;)
          i32.const 0
          return
        end
        i32.const 1
        local.set 7
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 5
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 7)
  ;; Function 5044
  ;; Public source: ultag_isScriptSubtag(char const*, int) | third_party/externals/icu/source/common/uloc_tag.cpp | match: exact
  (func $fn_5044 (type 3) (param i32 i32) (result i32)
    (local i32)
    block (result i32)  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      if (result i32)  ;; label = @2
        local.get 0
        call $fn_218
      else
        local.get 1
      end
      i32.const 4
      i32.eq
      if  ;; label = @2
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 0
          local.get 1
          i32.add
          i32.load8_s
          i32.const 223
          i32.and
          i32.const 65
          i32.sub
          i32.const 255
          i32.and
          i32.const 26
          i32.lt_u
          local.tee 2
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            i32.const 4
            i32.ne
            br_if 1 (;@3;)
          end
        end
        i32.const 1
        local.get 2
        br_if 1 (;@1;)
        drop
      end
      i32.const 0
    end)
  ;; Function 5045
  ;; Public source: ultag_isLanguageSubtag(char const*, int) | third_party/externals/icu/source/common/uloc_tag.cpp | match: exact
  (func $fn_5045 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    block (result i32)  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 0
        call $fn_218
        local.set 1
      end
      local.get 1
      i32.const 2
      i32.sub
      i32.const 6
      i32.le_u
      if  ;; label = @2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.add
          i32.load8_s
          i32.const 223
          i32.and
          i32.const 65
          i32.sub
          i32.const 255
          i32.and
          i32.const 26
          i32.lt_u
          local.tee 3
          if  ;; label = @4
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 1
            i32.ne
            br_if 1 (;@3;)
          end
        end
        i32.const 1
        local.get 3
        br_if 1 (;@1;)
        drop
      end
      i32.const 0
    end)
  ;; Function 5046
  (func $fn_5046 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 1
    i32.load
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 2
      if  ;; label = @2
        local.get 0
        i32.const 0
        local.get 1
        local.get 2
        call_indirect (type 5)
        return
      end
      local.get 1
      i32.const 16
      i32.store
    end
    i32.const 0)
  ;; Function 5047
  ;; Public source: icu::ByteSinkUtil::appendCodePoint(int, int, icu::ByteSink&, icu::Edits*) | third_party/externals/icu/source/common/bytesinkutil.cpp | match: exact
  (func $fn_5047 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    i32.const 1
    local.set 5
    block  ;; label = @1
      local.get 1
      i32.const 127
      i32.le_u
      if  ;; label = @2
        local.get 4
        local.get 1
        i32.store8 offset=12
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 1
        i32.const 2047
        i32.le_u
        if  ;; label = @3
          local.get 4
          local.get 1
          i32.const 6
          i32.shr_u
          i32.const 192
          i32.or
          i32.store8 offset=12
          br 1 (;@2;)
        end
        block (result i32)  ;; label = @3
          local.get 1
          i32.const 65535
          i32.le_u
          if  ;; label = @4
            local.get 4
            i32.const 13
            i32.add
            local.set 6
            local.get 1
            i32.const 12
            i32.shr_u
            i32.const -32
            i32.or
            local.set 7
            i32.const 2
            br 1 (;@3;)
          end
          local.get 4
          i32.const 14
          i32.add
          local.set 6
          local.get 4
          local.get 1
          i32.const 12
          i32.shr_u
          i32.const 63
          i32.and
          i32.const 128
          i32.or
          i32.store8 offset=13
          local.get 1
          i32.const 18
          i32.shr_u
          i32.const -16
          i32.or
          local.set 7
          i32.const 3
        end
        local.set 5
        local.get 4
        local.get 7
        i32.store8 offset=12
        local.get 6
        local.get 1
        i32.const 6
        i32.shr_u
        i32.const 63
        i32.and
        i32.const 128
        i32.or
        i32.store8
      end
      local.get 4
      i32.const 12
      i32.add
      local.get 5
      i32.add
      local.get 1
      i32.const 63
      i32.and
      i32.const 128
      i32.or
      i32.store8
      local.get 5
      i32.const 1
      i32.add
      local.set 5
    end
    local.get 3
    if  ;; label = @1
      local.get 3
      local.get 0
      local.get 5
      call $fn_1197
    end
    local.get 2
    local.get 4
    i32.const 12
    i32.add
    local.get 5
    local.get 2
    i32.load
    i32.load offset=8
    call_indirect (type 4)
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5048
  (func $fn_5048 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 92
    i32.store16 offset=14
    local.get 0
    local.get 2
    i32.const 14
    i32.add
    local.tee 3
    i32.const 0
    i32.const 1
    call $fn_372
    drop
    block  ;; label = @1
      local.get 1
      i32.const 65536
      i32.ge_u
      if  ;; label = @2
        local.get 2
        i32.const 85
        i32.store16 offset=14
        local.get 0
        local.get 3
        i32.const 0
        i32.const 1
        call $fn_372
        drop
        local.get 2
        local.get 1
        i32.const 27
        i32.shr_u
        i32.const 30
        i32.and
        i32.const 535360
        i32.add
        i32.load16_u
        i32.store16 offset=14
        local.get 0
        local.get 3
        i32.const 0
        i32.const 1
        call $fn_372
        drop
        local.get 2
        local.get 1
        i32.const 23
        i32.shr_u
        i32.const 30
        i32.and
        i32.const 535360
        i32.add
        i32.load16_u
        i32.store16 offset=14
        local.get 0
        local.get 3
        i32.const 0
        i32.const 1
        call $fn_372
        drop
        local.get 2
        local.get 1
        i32.const 19
        i32.shr_u
        i32.const 30
        i32.and
        i32.const 535360
        i32.add
        i32.load16_u
        i32.store16 offset=14
        local.get 0
        local.get 3
        i32.const 0
        i32.const 1
        call $fn_372
        drop
        local.get 2
        local.get 1
        i32.const 15
        i32.shr_u
        i32.const 30
        i32.and
        i32.const 535360
        i32.add
        i32.load16_u
        i32.store16 offset=14
        local.get 0
        local.get 3
        i32.const 0
        i32.const 1
        call $fn_372
        drop
        br 1 (;@1;)
      end
      local.get 2
      i32.const 117
      i32.store16 offset=14
      local.get 0
      local.get 2
      i32.const 14
      i32.add
      i32.const 0
      i32.const 1
      call $fn_372
      drop
    end
    local.get 2
    local.get 1
    i32.const 11
    i32.shr_u
    i32.const 30
    i32.and
    i32.const 535360
    i32.add
    i32.load16_u
    i32.store16 offset=14
    local.get 0
    local.get 2
    i32.const 14
    i32.add
    local.tee 3
    i32.const 0
    i32.const 1
    call $fn_372
    drop
    local.get 2
    local.get 1
    i32.const 7
    i32.shr_u
    i32.const 30
    i32.and
    i32.const 535360
    i32.add
    i32.load16_u
    i32.store16 offset=14
    local.get 0
    local.get 3
    i32.const 0
    i32.const 1
    call $fn_372
    drop
    local.get 2
    local.get 1
    i32.const 3
    i32.shr_u
    i32.const 30
    i32.and
    i32.const 535360
    i32.add
    i32.load16_u
    i32.store16 offset=14
    local.get 0
    local.get 3
    i32.const 0
    i32.const 1
    call $fn_372
    drop
    local.get 2
    local.get 1
    i32.const 15
    i32.and
    i32.const 1
    i32.shl
    i32.const 535360
    i32.add
    i32.load16_u
    i32.store16 offset=14
    local.get 0
    local.get 3
    i32.const 0
    i32.const 1
    call $fn_372
    drop
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5049
  ;; Public source: icu::ICU_Utility::shouldAlwaysBeEscaped(int) | third_party/externals/icu/source/common/util.cpp | match: likely
  (func $fn_5049 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 32
    i32.lt_s
    if  ;; label = @1
      i32.const 1
      return
    end
    block  ;; label = @1
      local.get 0
      i32.const 127
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 160
      i32.lt_u
      if  ;; label = @2
        i32.const 1
        return
      end
      local.get 0
      i32.const 55296
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 65534
      i32.and
      i32.const 65534
      i32.eq
      if  ;; label = @2
        i32.const 1
        return
      end
      local.get 0
      i32.const 57344
      i32.lt_u
      if  ;; label = @2
        i32.const 1
        return
      end
      i32.const 1
      local.set 1
      local.get 0
      i32.const 64976
      i32.sub
      i32.const 32
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 1114111
      i32.gt_u
      local.set 1
    end
    local.get 1)
  ;; Function 5050
  (func $fn_5050 (type 2) (param i32 i32)
    local.get 1
    i32.load
    i32.const 0
    i32.le_s
    if  ;; label = @1
      i32.const 943900
      i32.const 3798
      local.get 0
      call $fn_2449
    end)
  ;; Function 5051
  (func $fn_5051 (type 2) (param i32 i32)
    local.get 1
    i32.load
    i32.const 0
    i32.le_s
    if  ;; label = @1
      i32.const 943844
      i32.const 3798
      local.get 0
      call $fn_2449
      local.get 0
      i32.load
      i32.const 9
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 10
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 14
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 28
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 32
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 133
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 134
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 127
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 8202
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 8208
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 8298
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 8304
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 65279
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 65280
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 160
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 161
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 8199
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 8200
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 8239
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 8240
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 97
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 123
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 65
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 91
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 65345
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 65371
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 65313
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 65339
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 103
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 71
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 65351
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 65319
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 8288
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 65520
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 65532
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 917504
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 921600
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 847
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      i32.load
      i32.const 848
      local.get 0
      i32.load offset=4
      call_indirect (type 2)
    end)
  ;; Function 5052
  ;; Public source: ucptrie_internalU8PrevIndex | third_party/externals/icu/source/common/ucptrie.cpp | match: close
  (func $fn_5052 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 3
    local.get 2
    i32.sub
    local.tee 4
    i32.const 7
    local.get 4
    i32.const 8
    i32.lt_s
    local.tee 4
    select
    local.tee 6
    i32.store offset=12
    local.get 2
    local.get 3
    i32.const 7
    i32.sub
    local.get 4
    select
    local.get 5
    i32.const 12
    i32.add
    local.get 1
    i32.const -1
    call $fn_1338
    local.set 1
    local.get 5
    i32.load offset=12
    local.set 7
    block (result i32)  ;; label = @1
      local.get 1
      i32.const 65535
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.load
        local.get 1
        i32.const 5
        i32.shr_u
        i32.const 134217726
        i32.and
        i32.add
        i32.load16_u
        local.get 1
        i32.const 63
        i32.and
        i32.add
        br 1 (;@1;)
      end
      local.get 1
      i32.const 1114111
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        local.get 1
        i32.le_s
        if  ;; label = @3
          local.get 0
          i32.load offset=12
          i32.const 2
          i32.sub
          br 2 (;@1;)
        end
        local.get 0
        i32.load
        local.tee 2
        local.get 1
        i32.const 8
        i32.shr_u
        i32.const 62
        i32.and
        i32.add
        local.get 2
        local.get 1
        i32.const 13
        i32.shr_u
        i32.const 524286
        i32.and
        i32.add
        i32.const 128
        i32.const 2040
        local.get 0
        i32.load8_u offset=22
        select
        i32.add
        i32.load16_u
        i32.const 1
        i32.shl
        i32.add
        i32.load16_s
        local.tee 8
        i32.const 65535
        i32.and
        local.set 0
        local.get 1
        i32.const 4
        i32.shr_u
        local.tee 3
        i32.const 31
        i32.and
        local.set 4
        block (result i32)  ;; label = @3
          local.get 8
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 2
            local.get 4
            i32.const 1
            i32.shl
            i32.add
            local.get 0
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            br 1 (;@3;)
          end
          local.get 2
          local.get 0
          i32.const 32767
          i32.and
          i32.const 1
          i32.shl
          i32.add
          local.get 3
          i32.const 24
          i32.and
          i32.const 1
          i32.shl
          i32.add
          local.get 4
          i32.const 2
          i32.shr_u
          i32.const 6
          i32.and
          i32.add
          local.tee 0
          i32.load16_u
          local.get 3
          i32.const 7
          i32.and
          i32.const 1
          i32.shl
          local.tee 2
          i32.const 2
          i32.add
          i32.shl
          i32.const 196608
          i32.and
          local.get 0
          local.get 2
          i32.add
          i32.load16_u offset=2
          i32.or
        end
        local.get 1
        i32.const 15
        i32.and
        i32.add
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=12
      i32.const 1
      i32.sub
    end
    local.set 2
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 6
    local.get 7
    i32.sub
    local.get 2
    i32.const 3
    i32.shl
    i32.or)
  ;; Function 5053
  ;; Public source: charIterTextAccess(UText*, long long, signed char) | third_party/externals/icu/source/common/utext.cpp | match: exact
  ;; Initial table slot: 3794
  (func $fn_5053 (type 35) (param i32 i64 i32) (result i32)
    (local i32 i32 i32 i64 i64)
    block (result i32)  ;; label = @1
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.wrap_i64
          local.tee 3
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 2
            br_if 1 (;@3;)
            i32.const 0
            local.set 3
            i32.const 1
            local.set 5
            i32.const 0
            br 3 (;@1;)
          end
          local.get 3
          local.get 0
          i64.load offset=80
          local.tee 6
          i32.wrap_i64
          local.get 1
          i64.const 2147483647
          i64.and
          local.get 6
          i64.lt_s
          select
          local.set 3
          block  ;; label = @4
            local.get 2
            br_if 0 (;@4;)
            i32.const 1
            local.set 5
            local.get 3
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 3
            i32.const 1
            i32.sub
            br 3 (;@1;)
          end
          local.get 3
          i32.const 0
          i32.gt_s
          local.get 2
          br_if 1 (;@2;)
          drop
          i32.const 1
          local.set 5
          local.get 3
          br 2 (;@1;)
        end
        local.get 0
        i64.load offset=80
        local.set 6
        i32.const 0
        local.set 3
        i32.const 0
      end
      local.set 2
      i32.const 0
      local.set 5
      local.get 3
      local.get 2
      local.get 6
      local.get 3
      i64.extend_i32_s
      i64.eq
      i32.and
      i32.sub
    end
    local.set 2
    local.get 0
    local.get 3
    local.get 0
    i64.load offset=32
    local.tee 1
    local.get 2
    local.get 2
    i32.const 16
    i32.rem_s
    i32.sub
    local.tee 4
    i64.extend_i32_s
    local.tee 6
    i64.ne
    if (result i64)  ;; label = @1
      block  ;; label = @2
        local.get 4
        local.get 0
        i32.load offset=88
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.load offset=64
          local.set 3
          br 1 (;@2;)
        end
        local.get 4
        local.get 0
        i32.load offset=92
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.load offset=68
          local.set 3
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=60
        local.set 2
        local.get 0
        i32.load offset=64
        local.tee 3
        local.get 0
        i32.load offset=48
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.load offset=68
          local.set 3
        end
        local.get 2
        local.get 4
        local.get 2
        i32.load
        i32.load offset=60
        call_indirect (type 3)
        drop
        local.get 3
        local.get 2
        local.get 2
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        i32.store16
        local.get 0
        i64.load offset=80
        local.get 6
        i64.lt_s
        br_if 0 (;@2;)
        local.get 3
        local.get 2
        local.get 2
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        i32.store16 offset=2
        local.get 0
        i64.load offset=80
        local.get 6
        i64.le_s
        br_if 0 (;@2;)
        local.get 3
        local.get 2
        local.get 2
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        i32.store16 offset=4
        local.get 0
        i64.load offset=80
        local.get 6
        i64.const 2
        i64.add
        i64.lt_s
        br_if 0 (;@2;)
        local.get 3
        local.get 2
        local.get 2
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        i32.store16 offset=6
        local.get 0
        i64.load offset=80
        local.get 6
        i64.const 3
        i64.add
        i64.lt_s
        br_if 0 (;@2;)
        local.get 3
        local.get 2
        local.get 2
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        i32.store16 offset=8
        local.get 0
        i64.load offset=80
        local.get 6
        i64.const 4
        i64.add
        i64.lt_s
        br_if 0 (;@2;)
        local.get 3
        local.get 2
        local.get 2
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        i32.store16 offset=10
        local.get 0
        i64.load offset=80
        local.get 6
        i64.const 5
        i64.add
        i64.lt_s
        br_if 0 (;@2;)
        local.get 3
        local.get 2
        local.get 2
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        i32.store16 offset=12
        local.get 0
        i64.load offset=80
        local.get 6
        i64.const 6
        i64.add
        i64.lt_s
        br_if 0 (;@2;)
        local.get 3
        local.get 2
        local.get 2
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        i32.store16 offset=14
        local.get 0
        i64.load offset=80
        local.get 6
        i64.const 7
        i64.add
        i64.lt_s
        br_if 0 (;@2;)
        local.get 3
        local.get 2
        local.get 2
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        i32.store16 offset=16
        local.get 0
        i64.load offset=80
        local.get 6
        i64.const 8
        i64.add
        i64.lt_s
        br_if 0 (;@2;)
        local.get 3
        local.get 2
        local.get 2
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        i32.store16 offset=18
        local.get 0
        i64.load offset=80
        local.get 6
        i64.const 9
        i64.add
        i64.lt_s
        br_if 0 (;@2;)
        local.get 3
        local.get 2
        local.get 2
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        i32.store16 offset=20
        local.get 0
        i64.load offset=80
        local.get 6
        i64.const 10
        i64.add
        i64.lt_s
        br_if 0 (;@2;)
        local.get 3
        local.get 2
        local.get 2
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        i32.store16 offset=22
        local.get 0
        i64.load offset=80
        local.get 6
        i64.const 11
        i64.add
        i64.lt_s
        br_if 0 (;@2;)
        local.get 3
        local.get 2
        local.get 2
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        i32.store16 offset=24
        local.get 0
        i64.load offset=80
        local.get 6
        i64.const 12
        i64.add
        i64.lt_s
        br_if 0 (;@2;)
        local.get 3
        local.get 2
        local.get 2
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        i32.store16 offset=26
        local.get 0
        i64.load offset=80
        local.get 6
        i64.const 13
        i64.add
        i64.lt_s
        br_if 0 (;@2;)
        local.get 3
        local.get 2
        local.get 2
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        i32.store16 offset=28
        local.get 0
        i64.load offset=80
        local.get 6
        i64.const 14
        i64.add
        i64.lt_s
        br_if 0 (;@2;)
        local.get 3
        local.get 2
        local.get 2
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        i32.store16 offset=30
      end
      i32.const 16
      local.set 2
      local.get 0
      i32.const 16
      i32.store offset=44
      local.get 0
      local.get 3
      i32.store offset=48
      local.get 0
      local.get 6
      i64.store offset=32
      local.get 0
      local.get 4
      i32.const 16
      i32.add
      i64.extend_i32_s
      local.tee 7
      i64.store offset=16
      local.get 7
      local.get 0
      i64.load offset=80
      local.tee 1
      i64.gt_s
      if  ;; label = @2
        local.get 0
        local.get 1
        i64.store offset=16
        local.get 0
        local.get 1
        i32.wrap_i64
        local.get 4
        i32.sub
        local.tee 2
        i32.store offset=44
      end
      local.get 0
      local.get 2
      i32.store offset=28
      local.get 6
    else
      local.get 1
    end
    i32.wrap_i64
    i32.sub
    local.tee 2
    i32.store offset=40
    local.get 5
    i32.eqz
    if  ;; label = @1
      local.get 2
      local.get 0
      i32.load offset=44
      i32.lt_s
      return
    end
    local.get 2
    i32.const 0
    i32.gt_s)
  ;; Function 5054
  ;; Public source: SkSpan<SkPathVerb const, 4294967295ul>::subspan(unsigned long, unsigned long) const::'lambda'()::operator()() const | src/core/SkPathIter.cpp | match: likely
  (func $fn_5054 (type 25)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 285
    i32.store offset=4
    local.get 0
    i32.const 30928
    i32.store offset=8
    local.get 0
    i32.const 56835
    i32.store
    i32.const 125774
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 5055
  ;; Public source: utf8TextClose(UText*) | third_party/externals/icu/source/common/utext.cpp | match: exact
  ;; Initial table slot: 3779, 3791
  (func $fn_5055 (type 0) (param i32)
    local.get 0
    i32.load8_u offset=8
    i32.const 32
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=60
      call $fn_214
      local.get 0
      i32.const 0
      i32.store offset=60
    end)
  ;; Function 5056
  ;; Public source: utf8TextAccess(UText*, long long, signed char) | third_party/externals/icu/source/common/utext.cpp | match: close
  ;; Initial table slot: 3775
  (func $fn_5056 (type 35) (param i32 i64 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 14
    global.set 0
    local.get 0
    i32.load offset=60
    local.set 12
    block  ;; label = @1
      i64.const 2147483647
      local.get 1
      local.get 1
      i64.const 2147483647
      i64.ge_u
      select
      i32.wrap_i64
      i32.const 0
      local.get 1
      i64.const 0
      i64.ge_s
      select
      local.tee 6
      local.get 0
      i32.load offset=88
      local.tee 9
      i32.le_s
      br_if 0 (;@1;)
      local.get 9
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 9
        local.set 6
        br 1 (;@1;)
      end
      local.get 6
      local.get 0
      i32.load offset=92
      local.tee 4
      i32.lt_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 4
        local.get 6
        i32.ge_s
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 4
          local.get 12
          i32.add
          i32.load8_u
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          local.get 4
          i32.const 1
          i32.add
          local.tee 4
          i32.store offset=92
          local.get 4
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 6
        local.set 4
      end
      local.get 4
      local.get 12
      i32.add
      i32.load8_u
      br_if 0 (;@1;)
      local.get 0
      local.get 4
      i32.store offset=88
      local.get 0
      local.get 0
      i32.load offset=8
      i32.const -3
      i32.and
      i32.store offset=8
      local.get 4
      local.tee 6
      local.set 9
    end
    local.get 6
    i64.extend_i32_s
    local.set 21
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    if  ;; label = @9
                      block  ;; label = @10
                        local.get 21
                        local.get 0
                        i64.load offset=16
                        local.tee 1
                        i64.ne
                        if  ;; label = @11
                          local.get 0
                          i32.load offset=68
                          local.tee 5
                          i32.load
                          local.set 4
                          br 1 (;@10;)
                        end
                        local.get 6
                        local.get 9
                        i32.eq
                        if  ;; label = @11
                          local.get 0
                          local.get 0
                          i32.load offset=44
                          i32.store offset=40
                          br 10 (;@1;)
                        end
                        local.get 6
                        local.get 0
                        i32.load offset=68
                        local.tee 5
                        i32.load
                        local.tee 4
                        i32.lt_s
                        br_if 0 (;@10;)
                        local.get 6
                        local.get 5
                        i32.load offset=4
                        local.tee 2
                        i32.lt_s
                        br_if 2 (;@8;)
                      end
                      local.get 4
                      local.get 6
                      i32.le_s
                      if  ;; label = @10
                        local.get 6
                        local.get 5
                        i32.load offset=4
                        local.tee 2
                        i32.lt_s
                        br_if 2 (;@8;)
                      end
                      local.get 6
                      local.get 9
                      i32.eq
                      if  ;; label = @10
                        local.get 1
                        local.get 21
                        i64.ne
                        br_if 3 (;@7;)
                        local.get 0
                        local.get 0
                        i32.load offset=44
                        i32.store offset=40
                        br 9 (;@1;)
                      end
                      local.get 1
                      local.get 21
                      i64.le_s
                      br_if 4 (;@5;)
                      local.get 0
                      i64.load offset=32
                      local.get 21
                      i64.gt_s
                      br_if 4 (;@5;)
                      local.get 0
                      local.get 0
                      i32.load offset=64
                      local.tee 0
                      local.get 6
                      local.get 0
                      i32.load offset=20
                      i32.sub
                      i32.add
                      i32.load8_u offset=132
                      local.get 0
                      i32.load offset=8
                      i32.sub
                      i32.store offset=40
                      i32.const 1
                      local.set 3
                      br 8 (;@1;)
                    end
                    block  ;; label = @9
                      local.get 21
                      local.get 0
                      i64.load offset=32
                      local.tee 1
                      i64.ne
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=68
                        local.tee 5
                        i32.load
                        local.set 4
                        br 1 (;@9;)
                      end
                      local.get 6
                      i32.eqz
                      br_if 7 (;@2;)
                      local.get 6
                      local.get 0
                      i32.load offset=68
                      local.tee 5
                      i32.load
                      local.tee 4
                      i32.le_s
                      br_if 0 (;@9;)
                      local.get 6
                      local.get 5
                      i32.load offset=4
                      local.tee 2
                      i32.le_s
                      br_if 1 (;@8;)
                    end
                    local.get 4
                    local.get 6
                    i32.lt_s
                    if  ;; label = @9
                      local.get 6
                      local.get 5
                      i32.load offset=4
                      local.tee 2
                      i32.le_s
                      br_if 1 (;@8;)
                    end
                    local.get 6
                    i32.eqz
                    if  ;; label = @9
                      local.get 4
                      br_if 3 (;@6;)
                      i32.const 0
                      local.set 4
                      br 6 (;@3;)
                    end
                    local.get 1
                    local.get 21
                    i64.ge_s
                    br_if 4 (;@4;)
                    local.get 0
                    i64.load offset=16
                    local.get 21
                    i64.lt_s
                    br_if 4 (;@4;)
                    local.get 0
                    local.get 0
                    i32.load offset=64
                    local.tee 0
                    local.get 6
                    local.get 0
                    i32.load offset=20
                    i32.sub
                    i32.add
                    i32.load8_u offset=132
                    local.tee 2
                    local.get 0
                    i32.load offset=8
                    local.tee 0
                    i32.sub
                    i32.store offset=40
                    local.get 0
                    local.get 2
                    i32.ne
                    local.set 3
                    br 7 (;@1;)
                  end
                  local.get 0
                  local.get 0
                  i32.load offset=64
                  i32.store offset=68
                  local.get 0
                  local.get 5
                  i32.store offset=64
                  i32.const 1
                  local.set 3
                  local.get 0
                  local.get 5
                  local.get 5
                  i32.load offset=8
                  local.tee 10
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.const 24
                  i32.add
                  i32.store offset=48
                  local.get 5
                  i32.load offset=12
                  local.set 7
                  local.get 0
                  local.get 4
                  i64.extend_i32_s
                  i64.store offset=32
                  local.get 0
                  local.get 2
                  i64.extend_i32_s
                  i64.store offset=16
                  local.get 0
                  local.get 7
                  local.get 10
                  i32.sub
                  i32.store offset=44
                  local.get 0
                  local.get 5
                  i32.load offset=16
                  i32.store offset=28
                  local.get 0
                  local.get 5
                  local.get 6
                  local.get 5
                  i32.load offset=20
                  i32.sub
                  i32.add
                  i32.load8_u offset=132
                  local.get 10
                  i32.sub
                  i32.store offset=40
                  br 6 (;@1;)
                end
                local.get 6
                local.get 5
                i32.load offset=4
                i32.eq
                br_if 3 (;@3;)
              end
              local.get 5
              i32.const 0
              i32.store8 offset=132
              local.get 5
              i32.const 0
              i32.store8 offset=96
              local.get 5
              local.get 6
              i32.store offset=20
              local.get 5
              i32.const 0
              i32.store offset=16
              local.get 5
              i64.const 0
              i64.store offset=8 align=4
              local.get 5
              local.get 6
              i32.store offset=4
              local.get 5
              local.get 6
              i32.store
              local.get 0
              i32.load offset=68
              local.tee 5
              i32.load
              local.set 4
              br 2 (;@3;)
            end
            local.get 6
            local.get 12
            i32.add
            i32.load8_s
            i32.const -65
            i32.le_s
            if  ;; label = @5
              local.get 12
              local.get 6
              call $fn_3269
              local.set 6
              local.get 0
              i32.load offset=68
              local.set 5
              local.get 0
              i32.load offset=88
              local.set 9
            end
            local.get 0
            local.get 0
            i32.load offset=64
            i32.store offset=68
            local.get 0
            local.get 5
            i32.store offset=64
            i32.const 2147483647
            local.get 9
            local.get 9
            i32.const 2147483647
            i32.ge_u
            select
            local.set 10
            local.get 5
            i32.const 132
            i32.add
            local.set 20
            local.get 5
            i32.const 96
            i32.add
            local.set 18
            local.get 5
            i32.const 24
            i32.add
            local.set 17
            local.get 5
            local.get 6
            i32.sub
            i32.const 132
            i32.add
            local.set 15
            i32.const 0
            local.set 4
            local.get 6
            local.set 2
            block (result i32)  ;; label = @5
              loop  ;; label = @6
                local.get 10
                block (result i32)  ;; label = @7
                  local.get 2
                  local.get 12
                  i32.add
                  local.tee 7
                  i32.load8_s
                  local.tee 3
                  i32.const 0
                  i32.gt_s
                  if  ;; label = @8
                    local.get 17
                    local.get 4
                    i32.const 1
                    i32.shl
                    i32.add
                    local.get 3
                    i32.store16
                    local.get 4
                    local.get 18
                    i32.add
                    local.get 2
                    local.get 6
                    i32.sub
                    local.tee 3
                    i32.store8
                    local.get 3
                    local.get 20
                    i32.add
                    local.get 4
                    i32.store8
                    local.get 4
                    i32.const 1
                    i32.add
                    local.set 4
                    i32.const 0
                    local.set 13
                    local.get 2
                    i32.const 1
                    i32.add
                    br 1 (;@7;)
                  end
                  local.get 19
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    local.get 4
                    i32.store offset=16
                    i32.const 1
                    local.set 19
                    local.get 7
                    i32.load8_u
                    local.set 3
                  end
                  local.get 3
                  i32.const 255
                  i32.and
                  local.set 8
                  local.get 2
                  i32.const 1
                  i32.add
                  local.set 7
                  block  ;; label = @8
                    block  ;; label = @9
                      block (result i32)  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 3
                            i32.extend8_s
                            i32.const 0
                            i32.ge_s
                            if (result i32)  ;; label = @13
                              local.get 7
                            else
                              i32.const 65533
                              local.set 11
                              local.get 7
                              local.get 10
                              i32.eq
                              if  ;; label = @14
                                local.get 10
                                local.set 3
                                br 2 (;@12;)
                              end
                              block (result i32)  ;; label = @14
                                local.get 3
                                i32.const 255
                                i32.and
                                local.tee 3
                                i32.const 224
                                i32.ge_u
                                if  ;; label = @15
                                  block  ;; label = @16
                                    local.get 3
                                    i32.const 239
                                    i32.le_u
                                    if  ;; label = @17
                                      local.get 8
                                      i32.const 15
                                      i32.and
                                      local.tee 8
                                      i32.const 106686
                                      i32.add
                                      i32.load8_u
                                      local.get 7
                                      local.get 12
                                      i32.add
                                      i32.load8_u
                                      local.tee 3
                                      i32.const 5
                                      i32.shr_u
                                      i32.shr_u
                                      i32.const 1
                                      i32.and
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 7
                                        local.set 3
                                        br 6 (;@12;)
                                      end
                                      local.get 3
                                      i32.const 63
                                      i32.and
                                      local.set 13
                                      local.get 7
                                      local.set 3
                                      br 1 (;@16;)
                                    end
                                    local.get 3
                                    i32.const 244
                                    i32.gt_u
                                    if  ;; label = @17
                                      local.get 7
                                      local.set 3
                                      br 5 (;@12;)
                                    end
                                    local.get 7
                                    local.get 12
                                    i32.add
                                    i32.load8_u
                                    local.tee 16
                                    i32.const 4
                                    i32.shr_u
                                    i32.const 364284
                                    i32.add
                                    i32.load8_s
                                    local.get 8
                                    i32.const 240
                                    i32.sub
                                    local.tee 8
                                    i32.shr_u
                                    i32.const 1
                                    i32.and
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 7
                                      local.set 3
                                      br 5 (;@12;)
                                    end
                                    local.get 10
                                    local.get 2
                                    i32.const 2
                                    i32.add
                                    local.tee 3
                                    i32.eq
                                    if  ;; label = @17
                                      local.get 10
                                      local.set 3
                                      br 5 (;@12;)
                                    end
                                    local.get 3
                                    local.get 12
                                    i32.add
                                    i32.load8_u
                                    i32.const -128
                                    i32.xor
                                    local.tee 13
                                    i32.const 255
                                    i32.and
                                    i32.const 63
                                    i32.gt_u
                                    br_if 4 (;@12;)
                                    local.get 16
                                    i32.const 63
                                    i32.and
                                    local.get 8
                                    i32.const 6
                                    i32.shl
                                    i32.or
                                    local.set 8
                                  end
                                  local.get 10
                                  local.get 3
                                  i32.const 1
                                  i32.add
                                  local.tee 3
                                  i32.eq
                                  if  ;; label = @16
                                    local.get 10
                                    local.set 3
                                    br 4 (;@12;)
                                  end
                                  local.get 13
                                  i32.const 255
                                  i32.and
                                  local.get 8
                                  i32.const 6
                                  i32.shl
                                  i32.or
                                  br 1 (;@14;)
                                end
                                local.get 3
                                i32.const 194
                                i32.lt_u
                                if  ;; label = @15
                                  local.get 7
                                  local.set 3
                                  br 3 (;@12;)
                                end
                                local.get 7
                                local.set 3
                                local.get 8
                                i32.const 31
                                i32.and
                              end
                              local.get 3
                              local.get 12
                              i32.add
                              i32.load8_u
                              i32.const -128
                              i32.xor
                              i32.const 255
                              i32.and
                              local.tee 8
                              i32.const 63
                              i32.gt_u
                              br_if 1 (;@12;)
                              i32.const 6
                              i32.shl
                              local.get 8
                              i32.or
                              local.set 8
                              local.get 3
                              i32.const 1
                              i32.add
                            end
                            local.set 3
                            local.get 8
                            i32.eqz
                            local.get 9
                            i32.const 0
                            i32.lt_s
                            i32.and
                            br_if 3 (;@9;)
                            local.get 8
                            i32.const 65535
                            i32.gt_u
                            br_if 1 (;@11;)
                            local.get 8
                            local.set 11
                          end
                          local.get 17
                          local.get 4
                          i32.const 1
                          i32.shl
                          i32.add
                          local.get 11
                          i32.store16
                          local.get 11
                          i32.eqz
                          local.set 13
                          local.get 4
                          i32.const 1
                          i32.add
                          local.tee 11
                          br 1 (;@10;)
                        end
                        local.get 17
                        local.get 4
                        i32.const 1
                        i32.shl
                        i32.add
                        local.tee 11
                        local.get 8
                        i32.const 10
                        i32.shr_u
                        i32.const 10304
                        i32.sub
                        i32.store16
                        local.get 11
                        local.get 8
                        i32.const 1023
                        i32.and
                        i32.const 56320
                        i32.or
                        i32.store16 offset=2
                        local.get 4
                        i32.const 1
                        i32.add
                        local.set 11
                        i32.const 0
                        local.set 13
                        local.get 4
                        i32.const 2
                        i32.add
                      end
                      local.tee 8
                      local.get 11
                      local.get 8
                      local.get 11
                      i32.gt_s
                      select
                      local.get 4
                      i32.sub
                      local.tee 11
                      if  ;; label = @10
                        local.get 4
                        local.get 18
                        i32.add
                        local.get 2
                        local.get 6
                        i32.sub
                        local.get 11
                        memory.fill
                      end
                      local.get 3
                      local.get 7
                      local.get 3
                      local.get 7
                      i32.gt_s
                      select
                      local.get 2
                      i32.sub
                      local.tee 7
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 2
                      local.get 15
                      i32.add
                      local.get 4
                      local.get 7
                      memory.fill
                      br 1 (;@8;)
                    end
                    local.get 3
                    i32.const 1
                    i32.sub
                    local.set 2
                    i32.const 1
                    local.set 13
                    i32.const 0
                    br 3 (;@5;)
                  end
                  local.get 8
                  local.set 4
                  local.get 3
                end
                local.tee 2
                i32.gt_s
                local.get 4
                i32.const 32
                i32.lt_s
                i32.and
                br_if 0 (;@6;)
              end
              local.get 19
              i32.eqz
            end
            local.set 3
            local.get 4
            local.get 18
            i32.add
            local.get 2
            local.get 6
            i32.sub
            local.tee 7
            i32.store8
            local.get 7
            local.get 20
            i32.add
            local.get 4
            i32.store8
            local.get 5
            local.get 4
            i32.store offset=12
            local.get 5
            i32.const 0
            i32.store offset=8
            local.get 5
            local.get 2
            i32.store offset=4
            local.get 5
            local.get 6
            i32.store
            block (result i32)  ;; label = @5
              local.get 3
              i32.eqz
              if  ;; label = @6
                local.get 5
                i32.load offset=16
                br 1 (;@5;)
              end
              local.get 5
              local.get 4
              i32.store offset=16
              local.get 4
            end
            local.set 3
            local.get 5
            local.get 6
            i32.store offset=20
            local.get 0
            local.get 4
            i32.store offset=44
            local.get 0
            i32.const 0
            i32.store offset=40
            local.get 0
            local.get 17
            i32.store offset=48
            local.get 0
            local.get 6
            i64.extend_i32_s
            i64.store offset=32
            local.get 0
            local.get 3
            i32.store offset=28
            local.get 0
            local.get 2
            i64.extend_i32_s
            i64.store offset=16
            i32.const 1
            local.set 3
            local.get 9
            i32.const 0
            i32.ge_s
            br_if 3 (;@1;)
            local.get 2
            local.get 0
            i32.load offset=92
            i32.le_s
            br_if 3 (;@1;)
            local.get 0
            local.get 2
            i32.store offset=92
            local.get 13
            i32.eqz
            br_if 3 (;@1;)
            local.get 0
            local.get 2
            i32.store offset=88
            local.get 0
            local.get 0
            i32.load offset=8
            i32.const -3
            i32.and
            i32.store offset=8
            br 3 (;@1;)
          end
          block  ;; label = @4
            local.get 6
            local.get 9
            i32.eq
            br_if 0 (;@4;)
            local.get 6
            local.get 12
            i32.add
            i32.load8_s
            i32.const -65
            i32.gt_s
            br_if 0 (;@4;)
            local.get 12
            local.get 6
            call $fn_3269
            local.set 6
            local.get 0
            i32.load offset=68
            local.set 5
          end
          local.get 0
          local.get 0
          i32.load offset=64
          i32.store offset=68
          local.get 0
          local.get 5
          i32.store offset=64
          local.get 14
          local.get 6
          i32.store offset=12
          i32.const 34
          local.set 13
          local.get 5
          i32.const 34
          i32.store8 offset=233
          local.get 5
          i32.const 101
          i32.store8 offset=130
          local.get 5
          i32.const 132
          i32.add
          local.set 11
          local.get 5
          i32.const 96
          i32.add
          local.set 9
          local.get 5
          i32.const 24
          i32.add
          local.set 16
          local.get 6
          i32.const 101
          i32.sub
          local.set 15
          i32.const 34
          local.set 2
          block  ;; label = @4
            loop  ;; label = @5
              local.get 14
              i32.load offset=12
              local.tee 4
              i32.const 0
              i32.le_s
              br_if 1 (;@4;)
              local.get 4
              local.get 15
              i32.sub
              i32.const 6
              i32.lt_s
              br_if 1 (;@4;)
              local.get 14
              local.get 4
              i32.const 1
              i32.sub
              local.tee 4
              i32.store offset=12
              local.get 2
              i32.const 1
              i32.sub
              local.set 3
              block  ;; label = @6
                local.get 4
                local.get 12
                i32.add
                i32.load8_u
                local.tee 10
                i32.extend8_s
                local.tee 7
                i32.const 0
                i32.ge_s
                if  ;; label = @7
                  local.get 16
                  local.get 3
                  i32.const 1
                  i32.shl
                  i32.add
                  local.get 7
                  i32.store16
                  local.get 11
                  local.get 4
                  local.get 15
                  i32.sub
                  i32.add
                  local.get 3
                  i32.store8
                  local.get 3
                  local.get 9
                  i32.add
                  local.get 14
                  i32.load offset=12
                  local.get 15
                  i32.sub
                  i32.store8
                  local.get 3
                  local.set 2
                  br 1 (;@6;)
                end
                local.get 12
                local.get 14
                i32.const 12
                i32.add
                local.get 10
                i32.const -3
                call $fn_1338
                local.tee 8
                i32.const 65536
                i32.ge_s
                if  ;; label = @7
                  local.get 16
                  local.get 3
                  i32.const 1
                  i32.shl
                  i32.add
                  local.get 8
                  i32.const 1023
                  i32.and
                  i32.const 56320
                  i32.or
                  i32.store16
                  local.get 3
                  local.get 9
                  i32.add
                  local.get 14
                  i32.load offset=12
                  local.get 15
                  i32.sub
                  i32.store8
                  local.get 8
                  i32.const 10
                  i32.shr_u
                  i32.const 10304
                  i32.sub
                  local.set 8
                  local.get 2
                  i32.const 2
                  i32.sub
                  local.set 3
                end
                local.get 16
                local.get 3
                i32.const 1
                i32.shl
                i32.add
                local.get 8
                i32.store16
                local.get 3
                local.get 9
                i32.add
                local.get 14
                i32.load offset=12
                local.get 15
                i32.sub
                i32.store8
                loop  ;; label = @7
                  local.get 11
                  local.get 4
                  local.get 15
                  i32.sub
                  i32.add
                  local.get 3
                  i32.store8
                  local.get 4
                  local.get 14
                  i32.load offset=12
                  i32.gt_s
                  local.get 4
                  i32.const 1
                  i32.sub
                  local.set 4
                  br_if 0 (;@7;)
                end
                local.get 3
                local.tee 2
                local.set 13
              end
              local.get 2
              i32.const 2
              i32.gt_s
              br_if 0 (;@5;)
            end
            local.get 14
            i32.load offset=12
            local.set 4
          end
          local.get 5
          local.get 15
          i32.store offset=20
          local.get 5
          i32.const 34
          i32.store offset=12
          local.get 5
          local.get 2
          i32.store offset=8
          local.get 5
          local.get 6
          i32.store offset=4
          local.get 5
          local.get 4
          i32.store
          local.get 5
          local.get 13
          local.get 2
          i32.sub
          local.tee 10
          i32.store offset=16
          local.get 0
          i32.const 34
          local.get 2
          i32.sub
          local.tee 7
          i32.store offset=44
          i32.const 1
          local.set 3
          local.get 0
          local.get 16
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          i32.store offset=48
          local.get 0
          local.get 7
          i32.store offset=40
          local.get 0
          local.get 4
          i64.extend_i32_s
          i64.store offset=32
          local.get 0
          local.get 10
          i32.store offset=28
          local.get 0
          local.get 6
          i64.extend_i32_s
          i64.store offset=16
          br 2 (;@1;)
        end
        local.get 0
        local.get 0
        i32.load offset=64
        i32.store offset=68
        local.get 0
        local.get 5
        i32.store offset=64
        local.get 0
        local.get 5
        local.get 5
        i32.load offset=8
        local.tee 3
        i32.const 1
        i32.shl
        i32.add
        i32.const 24
        i32.add
        i32.store offset=48
        local.get 5
        i32.load offset=12
        local.set 2
        local.get 0
        local.get 4
        i64.extend_i32_s
        i64.store offset=32
        local.get 0
        local.get 2
        local.get 3
        i32.sub
        local.tee 3
        i32.store offset=44
        local.get 0
        local.get 5
        i32.load offset=4
        local.tee 2
        i64.extend_i32_s
        i64.store offset=16
        local.get 0
        local.get 5
        i32.load offset=16
        i32.store offset=28
        local.get 2
        local.get 6
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 3
        i32.store offset=40
        i32.const 0
        local.set 3
        br 1 (;@1;)
      end
      i32.const 0
      local.set 3
      local.get 0
      i32.const 0
      i32.store offset=40
    end
    local.get 14
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 5057
  ;; Public source: utext_openConstUnicodeString | third_party/externals/icu/source/common/utext.cpp | match: exact
  (func $fn_5057 (type 5) (param i32 i32 i32) (result i32)
    block  ;; label = @1
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u offset=4
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      local.get 2
      call $fn_1485
      local.set 1
      local.get 2
      i32.load
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 1
        i64.const 0
        i64.store offset=80
        local.get 1
        i32.const 4
        i32.store offset=8
        local.get 1
        i64.const 0
        i64.store offset=16
        local.get 1
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=28 align=4
        local.get 1
        i32.const 364282
        i32.store offset=60
        local.get 1
        i32.const 943716
        i32.store offset=52
        local.get 1
        i32.const 364282
        i32.store offset=48
        local.get 1
        i32.const 0
        i32.store offset=44
      end
      local.get 2
      i32.const 1
      i32.store
      local.get 0
      return
    end
    local.get 0
    i32.const 0
    local.get 2
    call $fn_1485
    local.set 0
    local.get 2
    i32.load
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.store offset=60
      local.get 0
      i32.const 4
      i32.store offset=8
      local.get 0
      i32.const 943652
      i32.store offset=52
      local.get 0
      block (result i32)  ;; label = @2
        i32.const 0
        local.get 1
        i32.load16_u offset=4
        local.tee 2
        i32.const 17
        i32.and
        br_if 0 (;@2;)
        drop
        local.get 1
        i32.const 6
        i32.add
        local.get 2
        i32.const 2
        i32.and
        br_if 0 (;@2;)
        drop
        local.get 1
        i32.load offset=16
      end
      i32.store offset=48
      local.get 1
      i32.load offset=8
      local.set 2
      local.get 1
      i32.load16_s offset=4
      local.set 1
      local.get 0
      i64.const 0
      i64.store offset=32
      local.get 0
      local.get 2
      local.get 1
      i32.const 5
      i32.shr_s
      local.get 1
      i32.const 0
      i32.lt_s
      select
      local.tee 1
      i32.store offset=44
      local.get 0
      local.get 1
      i32.store offset=28
      local.get 0
      local.get 1
      i64.extend_i32_s
      i64.store offset=16
    end
    local.get 0)
  ;; Function 5058
  ;; Public source: utext_getPreviousNativeIndex | third_party/externals/icu/source/common/utext.cpp | match: close
  (func $fn_5058 (type 16) (param i32) (result i64)
    (local i32 i32 i32 i64 i64)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=40
          local.tee 2
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 0
            i32.load offset=48
            local.get 2
            i32.const 1
            i32.sub
            local.tee 1
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            i32.const 64512
            i32.and
            i32.const 56320
            i32.eq
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=28
            local.get 1
            i32.ge_s
            if  ;; label = @5
              local.get 0
              i64.load offset=32
              local.get 1
              i64.extend_i32_u
              i64.add
              return
            end
            local.get 0
            local.get 1
            i32.store offset=40
            local.get 0
            local.get 0
            i32.load offset=52
            i32.load offset=40
            call_indirect (type 16)
            local.get 0
            local.get 0
            i32.load offset=40
            i32.const 1
            i32.add
            i32.store offset=40
            return
          end
          local.get 0
          i64.load offset=32
          local.set 4
          local.get 2
          i32.eqz
          if  ;; label = @4
            local.get 4
            i64.eqz
            br_if 3 (;@1;)
          end
          local.get 0
          local.get 4
          i32.const 0
          local.get 0
          i32.load offset=52
          i32.load offset=24
          call_indirect (type 35)
          local.get 0
          i32.load offset=40
          local.set 2
          i32.eqz
          br_if 1 (;@2;)
          local.get 2
          i32.const 1
          i32.sub
          local.set 1
        end
        local.get 0
        local.get 1
        i32.store offset=40
        local.get 0
        i32.load offset=48
        local.tee 3
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        i32.const 64512
        i32.and
        i32.const 56320
        i32.ne
        if  ;; label = @3
          local.get 1
          local.set 2
          br 1 (;@2;)
        end
        local.get 2
        i32.const 1
        i32.le_s
        if  ;; label = @3
          local.get 0
          local.get 0
          i64.load offset=32
          i32.const 0
          local.get 0
          i32.load offset=52
          i32.load offset=24
          call_indirect (type 35)
          local.get 0
          i32.load offset=40
          local.set 1
          i32.eqz
          if  ;; label = @4
            local.get 1
            local.set 2
            br 2 (;@2;)
          end
          local.get 0
          i32.load offset=48
          local.set 3
        end
        local.get 3
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        i32.const 2
        i32.sub
        i32.load16_u
        i32.const 64512
        i32.and
        i32.const 55296
        i32.ne
        if  ;; label = @3
          local.get 1
          local.set 2
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.const 1
        i32.sub
        local.tee 2
        i32.store offset=40
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=28
        local.get 2
        i32.ge_s
        if  ;; label = @3
          local.get 0
          i64.load offset=32
          local.get 2
          i64.extend_i32_s
          i64.add
          local.set 5
          br 1 (;@2;)
        end
        local.get 0
        local.get 0
        i32.load offset=52
        i32.load offset=40
        call_indirect (type 16)
        local.set 5
        local.get 0
        i32.load offset=40
        local.set 2
      end
      local.get 0
      i32.load offset=44
      local.get 2
      i32.le_s
      if  ;; label = @2
        local.get 0
        local.get 0
        i64.load offset=16
        i32.const 1
        local.get 0
        i32.load offset=52
        i32.load offset=24
        call_indirect (type 35)
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=40
        local.set 2
      end
      local.get 0
      local.get 2
      i32.const 1
      i32.add
      local.tee 1
      i32.store offset=40
      local.get 0
      i32.load offset=48
      local.tee 3
      local.get 2
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
      i32.const 64512
      i32.and
      i32.const 55296
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=44
      local.get 1
      i32.le_s
      if  ;; label = @2
        local.get 0
        local.get 0
        i64.load offset=16
        i32.const 1
        local.get 0
        i32.load offset=52
        i32.load offset=24
        call_indirect (type 35)
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=48
        local.set 3
        local.get 0
        i32.load offset=40
        local.set 1
      end
      local.get 3
      local.get 1
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
      i32.const 64512
      i32.and
      i32.const 56320
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 1
      i32.add
      i32.store offset=40
    end
    local.get 5)
  ;; Function 5059
  (func $fn_5059 (type 0) (param i32)
    (local i32 i32 i32 i32)
    i32.const 4
    local.set 1
    loop  ;; label = @1
      local.get 1
      local.set 4
      local.get 0
      i32.load offset=40
      local.tee 1
      local.get 0
      i32.load offset=44
      i32.ge_s
      if  ;; label = @2
        local.get 0
        local.get 0
        i64.load offset=16
        i32.const 1
        local.get 0
        i32.load offset=52
        i32.load offset=24
        call_indirect (type 35)
        i32.eqz
        if  ;; label = @3
          return
        end
        local.get 0
        i32.load offset=40
        local.set 1
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=48
        local.tee 2
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        local.tee 3
        i32.const 63488
        i32.and
        i32.const 55296
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.load offset=44
          local.get 1
          i32.le_s
          if  ;; label = @4
            local.get 0
            local.get 0
            i64.load offset=16
            i32.const 1
            local.get 0
            i32.load offset=52
            i32.load offset=24
            call_indirect (type 35)
            i32.eqz
            if  ;; label = @5
              return
            end
            local.get 0
            i32.load offset=48
            local.tee 2
            local.get 0
            i32.load offset=40
            local.tee 1
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            local.set 3
          end
          local.get 0
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          i32.store offset=40
          local.get 3
          i32.const 64512
          i32.and
          i32.const 55296
          i32.ne
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=44
          local.get 1
          i32.le_s
          if  ;; label = @4
            local.get 0
            local.get 0
            i64.load offset=16
            i32.const 1
            local.get 0
            i32.load offset=52
            i32.load offset=24
            call_indirect (type 35)
            i32.eqz
            br_if 2 (;@2;)
            local.get 0
            i32.load offset=48
            local.set 2
            local.get 0
            i32.load offset=40
            local.set 1
          end
          local.get 2
          local.get 1
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          i32.const 64512
          i32.and
          i32.const 56320
          i32.ne
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.const 1
        i32.add
        i32.store offset=40
      end
      local.get 4
      i32.const 1
      i32.sub
      local.set 1
      local.get 4
      i32.const 1
      i32.gt_s
      br_if 0 (;@1;)
    end)
  ;; Function 5060
  (func $fn_5060 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.const -1
      i32.const 1
      i32.const 0
      call $fn_1336
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.get 0
      i32.load16_s offset=4
      local.tee 3
      i32.const 5
      i32.shr_s
      local.get 3
      i32.const 0
      i32.lt_s
      select
      local.tee 2
      local.get 2
      i32.const 0
      local.get 2
      i32.const 0
      i32.le_s
      select
      local.tee 4
      i32.sub
      local.tee 2
      local.get 1
      i32.lt_s
      if  ;; label = @2
        local.get 2
        local.tee 1
        i32.const 2
        i32.lt_s
        br_if 1 (;@1;)
      end
      local.get 4
      i32.const 1
      i32.shl
      local.get 0
      i32.const 6
      i32.add
      local.tee 7
      local.get 0
      i32.load offset=16
      local.get 3
      i32.const 2
      i32.and
      select
      i32.add
      local.tee 2
      local.get 1
      i32.const 1
      i32.shl
      i32.add
      i32.const 2
      i32.sub
      local.set 3
      loop  ;; label = @2
        local.get 2
        i32.load16_u
        local.set 5
        local.get 2
        local.get 3
        i32.load16_u
        local.tee 8
        i32.store16
        local.get 3
        local.get 5
        i32.store16
        local.get 6
        local.get 5
        i32.const 64512
        i32.and
        i32.const 55296
        i32.eq
        i32.or
        local.get 8
        i32.const 64512
        i32.and
        i32.const 55296
        i32.eq
        i32.or
        local.set 6
        local.get 2
        i32.const 2
        i32.add
        local.tee 2
        local.get 3
        i32.const 2
        i32.sub
        local.tee 3
        i32.lt_u
        br_if 0 (;@2;)
      end
      local.get 6
      local.get 2
      i32.load16_u
      i32.const 64512
      i32.and
      i32.const 55296
      i32.eq
      i32.or
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 1
      i32.shl
      local.get 7
      local.get 0
      i32.load offset=16
      local.get 0
      i32.load8_u offset=4
      i32.const 2
      i32.and
      select
      i32.add
      local.tee 2
      local.get 2
      local.get 1
      i32.const 1
      i32.shl
      i32.add
      i32.const 2
      i32.sub
      local.tee 0
      i32.ge_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.load16_u
            local.tee 1
            i32.const 64512
            i32.and
            i32.const 56320
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            i32.load16_u offset=2
            local.tee 3
            i32.const 64512
            i32.and
            i32.const 55296
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            local.get 1
            i32.store16 offset=2
            local.get 2
            local.get 3
            i32.store16
            local.get 2
            i32.const 4
            i32.add
            br 1 (;@3;)
          end
          local.get 2
          i32.const 2
          i32.add
        end
        local.tee 2
        i32.gt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 5061
  (func $fn_5061 (type 4) (param i32 i32 i32)
    (local i32 i32)
    local.get 0
    i32.load16_s offset=4
    local.set 3
    local.get 0
    i32.load offset=8
    local.set 4
    block  ;; label = @1
      local.get 0
      i32.const -1
      i32.const -1
      i32.const 1
      i32.const 0
      call $fn_1336
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      local.get 3
      i32.const 5
      i32.shr_s
      local.get 3
      i32.const 0
      i32.lt_s
      select
      local.tee 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 3
      i32.const 1
      i32.sub
      local.get 1
      local.get 3
      i32.lt_s
      select
      i32.const 0
      local.get 1
      i32.const 0
      i32.ge_s
      select
      i32.const 1
      i32.shl
      local.get 0
      i32.const 6
      i32.add
      local.get 0
      i32.load offset=16
      local.get 0
      i32.load16_u offset=4
      i32.const 2
      i32.and
      select
      i32.add
      local.get 2
      i32.store16
    end)
  ;; Function 5062
  ;; Public source: icu::UnicodeString::indexOf(char16_t const*, int, int, int, int) const | third_party/externals/icu/source/common/unistr.cpp | match: exact
  (func $fn_5062 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    i32.const -1
    local.set 6
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load16_u offset=4
      local.tee 7
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 3
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 1
        local.get 2
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 6
      i32.add
      local.get 0
      i32.load offset=16
      local.get 7
      i32.extend16_s
      local.tee 6
      i32.const 2
      i32.and
      select
      local.tee 7
      local.get 4
      local.get 0
      i32.load offset=8
      local.get 6
      i32.const 5
      i32.shr_s
      local.get 6
      i32.const 0
      i32.lt_s
      select
      local.tee 0
      local.get 0
      local.get 4
      i32.gt_s
      select
      i32.const 0
      local.get 4
      i32.const 0
      i32.ge_s
      select
      local.tee 4
      i32.const 1
      i32.shl
      i32.add
      local.get 5
      local.get 0
      local.get 4
      i32.sub
      local.tee 0
      local.get 0
      local.get 5
      i32.gt_s
      select
      i32.const 0
      local.get 5
      i32.const 0
      i32.ge_s
      select
      local.get 1
      local.get 2
      i32.const 1
      i32.shl
      i32.add
      local.get 3
      call $fn_5068
      local.tee 0
      local.get 7
      i32.sub
      i32.const 1
      i32.shr_s
      i32.const -1
      local.get 0
      select
      local.set 6
    end
    local.get 6)
  ;; Function 5063
  ;; Public source: icu::UnicodeString::UnicodeString(int) | third_party/externals/icu/source/common/unistr.cpp | match: exact
  (func $fn_5063 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 2
    i32.store16 offset=4
    local.get 0
    i32.const 943520
    i32.store
    block  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 1
        i32.const 65535
        i32.le_u
        if  ;; label = @3
          i32.const 6
          local.set 2
          i32.const 34
          br 1 (;@2;)
        end
        local.get 1
        i32.const 1114111
        i32.gt_u
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        i32.const 10
        i32.shr_u
        i32.const 10304
        i32.sub
        i32.store16 offset=6
        local.get 1
        i32.const 1023
        i32.and
        i32.const -9216
        i32.or
        local.set 1
        i32.const 8
        local.set 2
        i32.const 66
      end
      local.set 3
      local.get 0
      local.get 2
      i32.add
      local.get 1
      i32.store16
      local.get 0
      local.get 3
      i32.store16 offset=4
    end
    local.get 0)
  ;; Function 5064
  (func $fn_5064 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 11
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load
        local.tee 12
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 2
        local.get 12
        i32.le_s
        br_if 0 (;@2;)
        i32.const 1
        local.set 7
        local.get 1
        local.get 12
        i32.const 1
        i32.add
        i32.store
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block (result i32)  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 12
                            local.get 3
                            local.get 0
                            call_indirect (type 3)
                            local.tee 4
                            i32.const 117
                            i32.sub
                            br_table 3 (;@9;) 2 (;@10;) 2 (;@10;) 0 (;@12;) 1 (;@11;)
                          end
                          i32.const 2
                          local.set 13
                          i32.const 1
                          local.get 2
                          local.get 1
                          i32.load
                          local.tee 4
                          i32.le_s
                          br_if 3 (;@8;)
                          drop
                          i32.const 1
                          local.get 4
                          local.get 3
                          local.get 0
                          call_indirect (type 3)
                          i32.const 123
                          i32.ne
                          br_if 3 (;@8;)
                          drop
                          local.get 1
                          local.get 1
                          i32.load
                          i32.const 1
                          i32.add
                          i32.store
                          i32.const 0
                          local.set 7
                          i32.const 8
                          local.set 13
                          i32.const 1
                          br 3 (;@8;)
                        end
                        i32.const 8
                        local.set 13
                        i32.const 8
                        local.get 4
                        i32.const 85
                        i32.eq
                        br_if 2 (;@8;)
                        drop
                      end
                      local.get 4
                      i32.const 48
                      i32.lt_u
                      br_if 2 (;@7;)
                      local.get 4
                      i32.const 65528
                      i32.and
                      i32.const 48
                      i32.ne
                      br_if 2 (;@7;)
                      local.get 4
                      i32.const 48
                      i32.sub
                      local.set 4
                      local.get 1
                      i32.load
                      local.tee 5
                      local.get 2
                      i32.ge_s
                      br_if 6 (;@3;)
                      i32.const 1
                      local.set 10
                      local.get 5
                      local.get 3
                      local.get 0
                      call_indirect (type 3)
                      local.tee 6
                      i32.const 65528
                      i32.and
                      i32.const 48
                      i32.eq
                      br_if 3 (;@6;)
                      br 4 (;@5;)
                    end
                    i32.const 4
                    local.set 13
                    i32.const 4
                  end
                  local.set 10
                  local.get 1
                  i32.load
                  local.tee 8
                  local.get 2
                  i32.ge_s
                  br_if 5 (;@2;)
                  i32.const 0
                  local.set 4
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 8
                      local.get 3
                      local.get 0
                      call_indirect (type 3)
                      local.tee 6
                      i32.const 48
                      i32.sub
                      local.tee 5
                      i32.const 65535
                      i32.and
                      i32.const 9
                      i32.le_u
                      br_if 0 (;@9;)
                      local.get 6
                      i32.const 65
                      i32.sub
                      i32.const 65535
                      i32.and
                      i32.const 5
                      i32.le_u
                      if  ;; label = @10
                        local.get 6
                        i32.const 55
                        i32.sub
                        local.set 5
                        br 1 (;@9;)
                      end
                      local.get 6
                      i32.const 97
                      i32.sub
                      i32.const 65535
                      i32.and
                      i32.const 5
                      i32.gt_u
                      br_if 5 (;@4;)
                      local.get 6
                      i32.const 87
                      i32.sub
                      local.set 5
                    end
                    local.get 5
                    i32.const 0
                    i32.lt_s
                    br_if 4 (;@4;)
                    local.get 1
                    local.get 1
                    i32.load
                    i32.const 1
                    i32.add
                    local.tee 8
                    i32.store
                    local.get 5
                    local.get 4
                    i32.const 4
                    i32.shl
                    i32.or
                    local.set 4
                    local.get 14
                    i32.const 1
                    i32.add
                    local.tee 14
                    i32.extend8_s
                    local.set 9
                    local.get 2
                    local.get 8
                    i32.le_s
                    br_if 4 (;@4;)
                    local.get 9
                    local.get 13
                    i32.lt_s
                    br_if 0 (;@8;)
                  end
                  br 3 (;@4;)
                end
                i32.const 1
                local.set 5
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 4
                        i32.const 97
                        i32.eq
                        br_if 0 (;@10;)
                        local.get 4
                        i32.const 97
                        i32.lt_u
                        br_if 1 (;@9;)
                        i32.const 3
                        local.set 5
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 4
                              i32.const 98
                              i32.sub
                              br_table 3 (;@10;) 0 (;@13;) 0 (;@13;) 1 (;@12;) 0 (;@13;)
                            end
                            local.get 4
                            i32.const 101
                            i32.lt_u
                            br_if 3 (;@9;)
                            i32.const 7
                            local.set 5
                            block  ;; label = @13
                              local.get 4
                              i32.const 102
                              i32.sub
                              br_table 3 (;@10;) 0 (;@13;) 0 (;@13;) 0 (;@13;) 0 (;@13;) 0 (;@13;) 0 (;@13;) 0 (;@13;) 2 (;@11;) 0 (;@13;)
                            end
                            local.get 4
                            i32.const 110
                            i32.lt_u
                            br_if 3 (;@9;)
                            local.get 4
                            i32.const 114
                            i32.eq
                            if  ;; label = @13
                              i32.const 11
                              local.set 5
                              br 3 (;@10;)
                            end
                            local.get 4
                            i32.const 114
                            i32.lt_u
                            br_if 3 (;@9;)
                            local.get 4
                            i32.const 116
                            i32.eq
                            if  ;; label = @13
                              i32.const 13
                              local.set 5
                              br 3 (;@10;)
                            end
                            local.get 4
                            i32.const 116
                            i32.lt_u
                            br_if 3 (;@9;)
                            i32.const 15
                            local.set 5
                            local.get 4
                            i32.const 99
                            i32.sub
                            br_table 4 (;@8;) 5 (;@7;) 5 (;@7;) 5 (;@7;) 5 (;@7;) 5 (;@7;) 5 (;@7;) 5 (;@7;) 5 (;@7;) 5 (;@7;) 5 (;@7;) 5 (;@7;) 5 (;@7;) 5 (;@7;) 5 (;@7;) 5 (;@7;) 5 (;@7;) 5 (;@7;) 5 (;@7;) 2 (;@10;) 5 (;@7;)
                          end
                          i32.const 5
                          local.set 5
                          br 1 (;@10;)
                        end
                        i32.const 9
                        local.set 5
                      end
                      local.get 5
                      i32.const 1
                      i32.shl
                      i32.const 364064
                      i32.add
                      i32.load16_u
                      local.set 4
                      br 8 (;@1;)
                    end
                    local.get 4
                    i32.const 99
                    i32.ne
                    br_if 1 (;@7;)
                  end
                  i32.const 99
                  local.set 4
                  local.get 1
                  i32.load
                  local.tee 5
                  local.get 2
                  i32.ge_s
                  br_if 6 (;@1;)
                  local.get 1
                  local.get 5
                  i32.const 1
                  i32.add
                  i32.store
                  block  ;; label = @8
                    local.get 5
                    local.get 3
                    local.get 0
                    call_indirect (type 3)
                    local.tee 5
                    i32.const 64512
                    i32.and
                    i32.const 55296
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 1
                    i32.load
                    local.tee 2
                    i32.le_s
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 3
                    local.get 0
                    call_indirect (type 3)
                    local.tee 0
                    i32.const 64512
                    i32.and
                    i32.const 56320
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 1
                    local.get 1
                    i32.load
                    i32.const 1
                    i32.add
                    i32.store
                    local.get 5
                    i32.const 10
                    i32.shl
                    local.get 0
                    i32.add
                    i32.const 56613888
                    i32.sub
                    local.set 5
                  end
                  local.get 5
                  i32.const 31
                  i32.and
                  local.set 4
                  br 6 (;@1;)
                end
                local.get 4
                i32.const 64512
                i32.and
                i32.const 55296
                i32.ne
                br_if 5 (;@1;)
                local.get 2
                local.get 1
                i32.load
                local.tee 2
                i32.le_s
                br_if 5 (;@1;)
                local.get 2
                local.get 3
                local.get 0
                call_indirect (type 3)
                local.tee 0
                i32.const 64512
                i32.and
                i32.const 56320
                i32.ne
                br_if 5 (;@1;)
                local.get 1
                local.get 1
                i32.load
                i32.const 1
                i32.add
                i32.store
                local.get 4
                i32.const 10
                i32.shl
                local.get 0
                i32.add
                i32.const 56613888
                i32.sub
                local.set 4
                br 5 (;@1;)
              end
              local.get 6
              i32.const 48
              i32.lt_u
              br_if 0 (;@5;)
              local.get 1
              local.get 1
              i32.load
              i32.const 1
              i32.add
              local.tee 5
              i32.store
              local.get 6
              local.get 4
              i32.const 3
              i32.shl
              i32.add
              i32.const 48
              i32.sub
              local.set 4
              i32.const 2
              local.set 9
              local.get 2
              local.get 5
              i32.gt_s
              if  ;; label = @6
                local.get 5
                local.get 3
                local.get 0
                call_indirect (type 3)
                local.tee 6
                i32.const 65528
                i32.and
                i32.const 48
                i32.ne
                if  ;; label = @7
                  br 3 (;@4;)
                end
                local.get 6
                i32.const 48
                i32.lt_u
                if  ;; label = @7
                  br 3 (;@4;)
                end
                local.get 1
                local.get 1
                i32.load
                i32.const 1
                i32.add
                i32.store
                i32.const 3
                local.set 9
                local.get 6
                local.get 4
                i32.const 3
                i32.shl
                i32.add
                i32.const 48
                i32.sub
                local.set 4
              end
              br 1 (;@4;)
            end
            i32.const 1
            local.set 9
          end
          local.get 9
          local.get 10
          i32.lt_s
          br_if 1 (;@2;)
          local.get 7
          br_if 0 (;@3;)
          local.get 6
          i32.const 125
          i32.ne
          br_if 1 (;@2;)
          local.get 1
          local.get 1
          i32.load
          i32.const 1
          i32.add
          i32.store
        end
        local.get 4
        i32.const 1114111
        i32.gt_u
        br_if 0 (;@2;)
        local.get 1
        i32.load
        local.tee 5
        local.get 2
        i32.ge_s
        br_if 1 (;@1;)
        local.get 4
        i32.const 2096128
        i32.and
        i32.const 55296
        i32.ne
        br_if 1 (;@1;)
        local.get 11
        local.get 5
        i32.const 1
        i32.add
        local.tee 6
        i32.store offset=12
        local.get 5
        local.get 3
        local.get 0
        call_indirect (type 3)
        local.tee 8
        i32.const 92
        i32.eq
        if  ;; label = @3
          local.get 2
          local.get 6
          i32.le_s
          br_if 2 (;@1;)
          local.get 0
          local.get 11
          i32.const 12
          i32.add
          local.get 5
          i32.const 12
          i32.add
          local.tee 0
          local.get 2
          local.get 0
          local.get 2
          i32.lt_s
          select
          local.get 3
          call $fn_5064
          local.set 8
        end
        local.get 8
        i32.const -1024
        i32.and
        i32.const 56320
        i32.ne
        br_if 1 (;@1;)
        local.get 1
        local.get 11
        i32.load offset=12
        i32.store
        local.get 4
        i32.const 10
        i32.shl
        local.get 8
        i32.add
        i32.const 56613888
        i32.sub
        local.set 4
        br 1 (;@1;)
      end
      local.get 1
      local.get 12
      i32.store
      i32.const -1
      local.set 4
    end
    local.get 11
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 5065
  ;; Public source: u_memcmp | third_party/externals/icu/source/common/ustring.cpp | match: exact
  (func $fn_5065 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.const 1
        i32.shl
        i32.add
        local.set 3
        loop  ;; label = @3
          local.get 0
          i32.load16_u
          local.get 1
          i32.load16_u
          i32.sub
          local.tee 2
          br_if 2 (;@1;)
          local.get 1
          i32.const 2
          i32.add
          local.set 1
          local.get 0
          i32.const 2
          i32.add
          local.tee 0
          local.get 3
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      i32.const 0
      local.set 2
    end
    local.get 2)
  ;; Function 5066
  (func $fn_5066 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 1
    i32.store16 offset=14
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.const 63488
      i32.and
      i32.const 55296
      i32.eq
      if  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 0
          local.get 6
          i32.const 14
          i32.add
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          drop
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.const -1
              i32.lt_s
              br_if 0 (;@5;)
              local.get 4
              i32.load16_u
              local.tee 5
              i32.const -2048
              i32.and
              i32.const 55296
              i32.ne
              if  ;; label = @6
                local.get 2
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 0
                    local.get 3
                    local.get 0
                    i32.load16_u
                    local.tee 1
                    local.get 5
                    i32.eq
                    select
                    local.set 3
                    local.get 0
                    i32.const 2
                    i32.add
                    local.set 0
                    local.get 1
                    br_if 0 (;@8;)
                    br 4 (;@4;)
                  end
                  unreachable
                end
                local.get 2
                i32.eqz
                br_if 2 (;@4;)
                local.get 0
                local.get 2
                i32.const 1
                i32.shl
                i32.add
                local.set 1
                loop  ;; label = @7
                  local.get 5
                  local.get 1
                  i32.const 2
                  i32.sub
                  local.tee 1
                  i32.load16_u
                  i32.eq
                  if  ;; label = @8
                    local.get 1
                    br 5 (;@3;)
                  end
                  local.get 0
                  local.get 1
                  i32.ne
                  br_if 0 (;@7;)
                end
                br 2 (;@4;)
              end
              local.get 2
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 0
                local.set 1
                loop  ;; label = @7
                  local.get 1
                  local.tee 2
                  i32.const 2
                  i32.add
                  local.set 1
                  local.get 2
                  i32.load16_u
                  br_if 0 (;@7;)
                end
                local.get 2
                local.get 0
                i32.sub
                i32.const 1
                i32.shr_s
                local.set 2
              end
              local.get 2
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              i32.const 64512
              i32.and
              i32.const 55296
              i32.ne
              local.set 9
              local.get 0
              local.tee 7
              local.get 2
              i32.const 1
              i32.shl
              i32.add
              local.tee 10
              local.set 0
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  local.tee 8
                  i32.const 2
                  i32.sub
                  local.tee 0
                  i32.load16_u
                  local.get 5
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 5
                  local.set 2
                  local.get 0
                  local.set 3
                  local.get 4
                  local.tee 1
                  local.get 4
                  i32.ne
                  if  ;; label = @8
                    loop  ;; label = @9
                      local.get 3
                      i32.const 2
                      i32.sub
                      local.tee 3
                      i32.load16_u
                      local.tee 2
                      local.get 1
                      i32.const 2
                      i32.sub
                      local.tee 1
                      i32.load16_u
                      i32.ne
                      br_if 2 (;@7;)
                      local.get 1
                      local.get 4
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  block  ;; label = @8
                    local.get 3
                    local.get 7
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 2
                    i32.const 64512
                    i32.and
                    i32.const 56320
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 3
                    i32.const 2
                    i32.sub
                    i32.load16_u
                    i32.const 64512
                    i32.and
                    i32.const 55296
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  local.get 8
                  local.get 10
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 9
                  br_if 3 (;@4;)
                  local.get 8
                  i32.load16_u
                  i32.const 64512
                  i32.and
                  i32.const 56320
                  i32.ne
                  br_if 3 (;@4;)
                end
                local.get 0
                local.get 7
                i32.ne
                br_if 0 (;@6;)
              end
            end
            i32.const 0
            local.set 3
          end
          local.get 3
        end
        local.set 4
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.const 1
      i32.shl
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 1
        local.get 2
        i32.const 2
        i32.sub
        local.tee 2
        i32.load16_u
        i32.eq
        if  ;; label = @3
          local.get 2
          local.set 4
          br 2 (;@1;)
        end
        local.get 0
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 5067
  ;; Public source: isMatchAtCPBoundary(char16_t const*, char16_t const*, char16_t const*, char16_t const*) | third_party/externals/icu/source/common/ustring.cpp | match: likely
  (func $fn_5067 (type 5) (param i32 i32 i32) (result i32)
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.load16_u
      i32.const -1024
      i32.and
      i32.const 56320
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.const 2
      i32.sub
      i32.load16_u
      i32.const 64512
      i32.and
      i32.const 55296
      i32.ne
      br_if 0 (;@1;)
      i32.const 0
      return
    end
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 2
      i32.sub
      i32.load16_u
      i32.const -1024
      i32.and
      i32.const 55296
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.load16_u
      i32.const 64512
      i32.and
      i32.const 56320
      i32.ne
      br_if 0 (;@1;)
      i32.const 0
      return
    end
    i32.const 1)
  ;; Function 5068
  ;; Public source: u_strFindFirst | third_party/externals/icu/source/common/ustring.cpp | match: close
  (func $fn_5068 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const -1
      i32.lt_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.lt_s
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            local.get 3
            i32.and
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 2
              i32.load16_u
              local.tee 6
              i32.eqz
              br_if 4 (;@1;)
              local.get 0
              i32.load16_u
              local.set 3
              local.get 2
              i32.const 2
              i32.add
              local.tee 8
              i32.load16_u
              local.set 7
              block  ;; label = @6
                local.get 6
                i32.const 63488
                i32.and
                i32.const 55296
                i32.eq
                br_if 0 (;@6;)
                local.get 7
                br_if 0 (;@6;)
                local.get 3
                i32.const 65535
                i32.and
                local.get 6
                i32.ne
                br_if 2 (;@4;)
                br 5 (;@1;)
              end
              local.get 3
              i32.const 65535
              i32.and
              i32.eqz
              br_if 3 (;@2;)
              local.get 6
              i32.const 64512
              i32.and
              i32.const 56320
              i32.ne
              local.set 9
              local.get 0
              local.set 5
              loop  ;; label = @6
                local.get 5
                local.tee 1
                i32.const 2
                i32.add
                local.set 5
                block  ;; label = @7
                  local.get 3
                  i32.const 65535
                  i32.and
                  local.get 6
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 5
                  local.set 3
                  local.get 8
                  local.set 2
                  local.get 7
                  local.tee 4
                  if  ;; label = @8
                    loop  ;; label = @9
                      local.get 3
                      i32.load16_u
                      local.tee 10
                      i32.eqz
                      br_if 7 (;@2;)
                      local.get 10
                      local.get 4
                      i32.const 65535
                      i32.and
                      i32.ne
                      br_if 2 (;@7;)
                      local.get 3
                      i32.const 2
                      i32.add
                      local.set 3
                      local.get 2
                      i32.load16_u offset=2
                      local.set 4
                      local.get 2
                      i32.const 2
                      i32.add
                      local.set 2
                      local.get 4
                      br_if 0 (;@9;)
                    end
                  end
                  block  ;; label = @8
                    local.get 0
                    local.get 1
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 9
                    br_if 0 (;@8;)
                    local.get 1
                    i32.const 2
                    i32.sub
                    i32.load16_u
                    i32.const 64512
                    i32.and
                    i32.const 55296
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  local.get 3
                  i32.const 2
                  i32.sub
                  i32.load16_u
                  i32.const 64512
                  i32.and
                  i32.const 55296
                  i32.ne
                  br_if 4 (;@3;)
                  local.get 3
                  i32.load16_u
                  i32.const 64512
                  i32.and
                  i32.const 56320
                  i32.ne
                  br_if 4 (;@3;)
                end
                local.get 5
                i32.load16_u
                local.tee 3
                br_if 0 (;@6;)
              end
              br 3 (;@2;)
            end
            local.get 3
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 2
              local.set 3
              loop  ;; label = @6
                local.get 3
                local.tee 4
                i32.const 2
                i32.add
                local.set 3
                local.get 4
                i32.load16_u
                br_if 0 (;@6;)
              end
              local.get 4
              local.get 2
              i32.sub
              i32.const 1
              i32.shr_s
              local.set 3
            end
            local.get 3
            i32.eqz
            br_if 3 (;@1;)
            local.get 2
            i32.load16_u
            local.set 7
            block  ;; label = @5
              local.get 3
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 7
              i32.const -2048
              i32.and
              i32.const 55296
              i32.eq
              br_if 0 (;@5;)
              local.get 1
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 0
                local.get 7
                call $fn_1108
                return
              end
              local.get 1
              i32.eqz
              br_if 3 (;@2;)
              local.get 0
              local.get 1
              i32.const 1
              i32.shl
              i32.add
              local.set 1
              loop  ;; label = @6
                local.get 7
                local.get 0
                i32.load16_u
                i32.eq
                br_if 5 (;@1;)
                local.get 0
                i32.const 2
                i32.add
                local.tee 0
                local.get 1
                i32.ne
                br_if 0 (;@6;)
              end
              br 3 (;@2;)
            end
            local.get 2
            i32.const 2
            i32.add
            local.set 8
            local.get 2
            local.get 3
            i32.const 1
            i32.shl
            local.tee 9
            i32.add
            local.set 10
            block  ;; label = @5
              local.get 1
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                i32.const 0
                local.set 1
                local.get 0
                i32.load16_u
                local.tee 6
                i32.eqz
                br_if 3 (;@3;)
                local.get 0
                i32.const 2
                i32.add
                local.set 5
                local.get 9
                i32.const 2
                i32.ne
                br_if 1 (;@5;)
                local.get 0
                local.set 4
                loop  ;; label = @7
                  local.get 5
                  local.set 2
                  local.get 6
                  local.get 7
                  i32.eq
                  if  ;; label = @8
                    local.get 0
                    local.get 4
                    local.tee 1
                    local.get 2
                    call $fn_5067
                    br_if 5 (;@3;)
                  end
                  local.get 2
                  i32.const 2
                  i32.add
                  local.set 5
                  i32.const 0
                  local.set 1
                  local.get 2
                  local.tee 4
                  i32.load16_u
                  local.tee 6
                  br_if 0 (;@7;)
                end
                br 3 (;@3;)
              end
              local.get 1
              local.get 3
              i32.lt_s
              br_if 3 (;@2;)
              local.get 0
              local.get 0
              local.get 1
              i32.const 1
              i32.shl
              i32.add
              local.tee 5
              i32.const 1
              local.get 3
              i32.sub
              i32.const 1
              i32.shl
              i32.add
              local.tee 6
              i32.eq
              br_if 3 (;@2;)
              local.get 7
              i32.const 64512
              i32.and
              i32.const 56320
              i32.ne
              local.set 11
              local.get 0
              local.set 2
              loop  ;; label = @6
                local.get 2
                local.tee 1
                i32.const 2
                i32.add
                local.set 2
                block  ;; label = @7
                  local.get 1
                  i32.load16_u
                  local.get 7
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  local.set 3
                  local.get 8
                  local.set 4
                  local.get 9
                  i32.const 2
                  i32.ne
                  if  ;; label = @8
                    loop  ;; label = @9
                      local.get 3
                      i32.load16_u
                      local.get 4
                      i32.load16_u
                      i32.ne
                      br_if 2 (;@7;)
                      local.get 3
                      i32.const 2
                      i32.add
                      local.set 3
                      local.get 4
                      i32.const 2
                      i32.add
                      local.tee 4
                      local.get 10
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  block  ;; label = @8
                    local.get 0
                    local.get 1
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 11
                    br_if 0 (;@8;)
                    local.get 1
                    i32.const 2
                    i32.sub
                    i32.load16_u
                    i32.const 64512
                    i32.and
                    i32.const 55296
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  local.get 3
                  local.get 5
                  i32.eq
                  br_if 4 (;@3;)
                  local.get 3
                  i32.const 2
                  i32.sub
                  i32.load16_u
                  i32.const -1024
                  i32.and
                  i32.const 55296
                  i32.ne
                  br_if 4 (;@3;)
                  local.get 3
                  i32.load16_u
                  i32.const 64512
                  i32.and
                  i32.const 56320
                  i32.ne
                  br_if 4 (;@3;)
                end
                local.get 2
                local.get 6
                i32.ne
                br_if 0 (;@6;)
              end
              br 3 (;@2;)
            end
            local.get 0
            local.set 2
            loop  ;; label = @5
              local.get 2
              local.set 1
              local.get 8
              local.set 4
              local.get 5
              local.tee 2
              local.set 3
              block  ;; label = @6
                local.get 6
                local.get 7
                i32.ne
                br_if 0 (;@6;)
                loop  ;; label = @7
                  local.get 3
                  i32.load16_u
                  local.tee 5
                  i32.eqz
                  br_if 5 (;@2;)
                  local.get 5
                  local.get 4
                  i32.load16_u
                  i32.ne
                  br_if 1 (;@6;)
                  local.get 3
                  i32.const 2
                  i32.add
                  local.set 3
                  local.get 4
                  i32.const 2
                  i32.add
                  local.tee 4
                  local.get 10
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 0
                local.get 1
                local.get 3
                call $fn_5067
                br_if 3 (;@3;)
              end
              local.get 2
              i32.const 2
              i32.add
              local.set 5
              i32.const 0
              local.set 1
              local.get 2
              i32.load16_u
              local.tee 6
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 3
            i32.const 65535
            i32.and
            i32.eqz
            br_if 2 (;@2;)
            local.get 0
            i32.load16_u offset=2
            local.set 3
            local.get 0
            i32.const 2
            i32.add
            local.tee 1
            local.set 0
            local.get 3
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 1
        return
      end
      i32.const 0
      return
    end
    local.get 0)
  ;; Function 5069
  (func $fn_5069 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const -1
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 0
        call $fn_218
        local.set 1
      end
      local.get 3
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        call $fn_577
        local.set 3
      end
      local.get 1
      local.get 3
      local.get 1
      local.get 3
      i32.lt_s
      select
      local.tee 6
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load8_s
            local.tee 4
            i32.const 0
            i32.ge_s
            if  ;; label = @5
              local.get 4
              i32.const 3
              i32.shr_u
              i32.const 536870908
              i32.and
              i32.const 364048
              i32.add
              i32.load
              local.get 4
              i32.shr_u
              i32.const 1
              i32.and
              br_if 1 (;@4;)
            end
            i32.const -1
            local.set 4
          end
          block  ;; label = @4
            local.get 2
            i32.load16_u
            local.tee 5
            i32.const 127
            i32.le_u
            if  ;; label = @5
              local.get 5
              i32.const 3
              i32.shr_u
              i32.const 8188
              i32.and
              i32.const 364048
              i32.add
              i32.load
              local.get 5
              i32.shr_u
              i32.const 1
              i32.and
              br_if 1 (;@4;)
            end
            i32.const -2
            local.set 5
          end
          local.get 4
          local.get 5
          i32.sub
          local.tee 4
          br_if 2 (;@1;)
          local.get 0
          i32.const 1
          i32.add
          local.set 0
          local.get 2
          i32.const 2
          i32.add
          local.set 2
          local.get 6
          i32.const 2
          i32.lt_s
          local.get 6
          i32.const 1
          i32.sub
          local.set 6
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      local.get 1
      local.get 3
      i32.sub
      local.set 4
    end
    local.get 4)
  ;; Function 5070
  ;; Public source: hb_language_matches | third_party/externals/harfbuzz/src/hb-common.cc | match: exact
  (func $fn_5070 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    i32.const 1
    local.set 2
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.eq
      br_if 0 (;@1;)
      i32.const 0
      local.set 2
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      call $fn_218
      local.tee 3
      local.get 1
      call $fn_218
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 3
      call $fn_273
      br_if 0 (;@1;)
      i32.const 1
      local.set 2
      local.get 1
      local.get 3
      i32.add
      i32.load8_u
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 45
      i32.eq
      local.set 2
    end
    local.get 2)
  ;; Function 5071
  ;; Public source: hb_tag_from_string | third_party/externals/harfbuzz/src/hb-common.cc | match: close
  (func $fn_5071 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 4
        local.tee 2
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 2
          br 1 (;@2;)
        end
        i32.const 4
        local.get 1
        local.get 1
        i32.const 4
        i32.ge_u
        select
        local.get 3
        local.get 2
        i32.store8 offset=12
        i32.const 1
        local.set 2
        block  ;; label = @3
          local.get 1
          i32.const 1
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          i32.load8_u offset=1
          local.tee 5
          i32.eqz
          br_if 1 (;@2;)
          local.get 3
          local.get 5
          i32.store8 offset=13
          i32.const 2
          local.set 2
          local.get 1
          i32.const 2
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          i32.load8_u offset=2
          local.tee 5
          i32.eqz
          br_if 1 (;@2;)
          local.get 3
          local.get 5
          i32.store8 offset=14
          i32.const 3
          local.set 2
          local.get 1
          i32.const 3
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          i32.load8_u offset=3
          local.tee 0
          i32.eqz
          br_if 1 (;@2;)
          local.get 3
          local.get 0
          i32.store8 offset=15
        end
        local.set 2
      end
      block  ;; label = @2
        local.get 2
        i32.const 3
        i32.gt_u
        br_if 0 (;@2;)
        i32.const 4
        local.get 2
        i32.sub
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const 12
        i32.add
        local.get 2
        i32.add
        i32.const 32
        local.get 0
        memory.fill
      end
      local.get 3
      i32.load offset=12 align=1
      local.tee 0
      i32.const 24
      i32.shl
      local.get 0
      i32.const 65280
      i32.and
      i32.const 8
      i32.shl
      i32.or
      local.get 0
      i32.const 8
      i32.shr_u
      i32.const 65280
      i32.and
      local.get 0
      i32.const 24
      i32.shr_u
      i32.or
      i32.or
      local.set 2
    end
    local.get 2)
  ;; Function 5072
  ;; Public source: skia_private::THashTable<SkLRUCache<skia::textlayout::ParagraphCacheKey, std::__2::unique_ptr<skia::textlayout::ParagraphCache::Entry, std::__2::default_delete<skia::textlayout::ParagraphCache::Entry>>, skia::textlayout::ParagraphCache::Cache::KeyHash, SkNoOpPurge>::Entry*, skia::textlayout::ParagraphCacheKey, SkLRUCache<skia::textlayout::ParagraphCacheKey, std::__2::unique_ptr<skia::textlayout::ParagraphCache::Entry, std::__2::default_delete<skia::textlayout::ParagraphCache::Entry>>, skia::textlayout::ParagraphCache::Cache::KeyHash, SkNoOpPurge>::Traits>::resize(int) | modules/skparagraph/src/ParagraphCache.cpp | match: exact
  (func $fn_5072 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.const 0
    i32.store
    local.get 0
    i32.load offset=4
    local.set 10
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.load offset=8
    local.set 7
    i32.const -1
    local.get 1
    i32.const 3
    i32.shl
    local.tee 5
    i32.const 4
    i32.or
    local.get 1
    i32.const 536870911
    i32.gt_u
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
      i32.const 7
      i32.and
      local.tee 8
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          i32.const 0
          i32.store
          local.get 2
          i32.const 8
          i32.add
          local.set 2
          local.get 4
          i32.const 1
          i32.add
          local.tee 4
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i32.const 1
      i32.sub
      i32.const 536870911
      i32.and
      i32.const 7
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      local.get 5
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 2
        i32.const 0
        i32.store offset=56
        local.get 2
        i32.const 0
        i32.store offset=48
        local.get 2
        i32.const 0
        i32.store offset=40
        local.get 2
        i32.const 0
        i32.store offset=32
        local.get 2
        i32.const 0
        i32.store offset=24
        local.get 2
        i32.const 0
        i32.store offset=16
        local.get 2
        i32.const 0
        i32.store offset=8
        local.get 2
        i32.const 0
        i32.store
        local.get 2
        i32.const -64
        i32.sub
        local.tee 2
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 3
    i32.store offset=8
    local.get 10
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 7
          local.get 11
          i32.const 3
          i32.shl
          i32.add
          local.tee 9
          i32.load
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=4
          local.tee 4
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 1
          local.get 9
          i32.load offset=4
          local.tee 8
          i32.load offset=384
          local.tee 1
          local.get 1
          i32.const 1
          i32.le_u
          select
          local.tee 5
          local.get 4
          i32.const 1
          i32.sub
          i32.and
          local.set 2
          i32.const 0
          local.set 1
          loop  ;; label = @4
            local.get 0
            i32.load offset=8
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            local.tee 6
            i32.load
            local.tee 3
            i32.eqz
            if  ;; label = @5
              local.get 9
              i32.load offset=4
              local.set 1
              local.get 6
              local.get 5
              i32.store
              local.get 6
              local.get 1
              i32.store offset=4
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
              local.get 5
              i32.eq
              if  ;; label = @6
                local.get 8
                local.get 6
                i32.load offset=4
                call $fn_1723
                br_if 1 (;@5;)
                local.get 0
                i32.load offset=4
                local.set 4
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
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              local.get 4
              i32.lt_s
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
          end
          local.get 9
          i32.load offset=4
          local.set 1
          local.get 6
          local.get 5
          i32.store
          local.get 6
          local.get 1
          i32.store offset=4
        end
        local.get 11
        i32.const 1
        i32.add
        local.tee 11
        local.get 10
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 7
    if  ;; label = @1
      block  ;; label = @2
        local.get 7
        i32.const 4
        i32.sub
        local.tee 13
        i32.load
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        local.get 0
        i32.const 3
        i32.shl
        i32.add
        local.set 2
        local.get 0
        i32.const 1
        i32.sub
        i32.const 536870911
        i32.and
        local.tee 0
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 2
          i32.const 32
          i32.sub
          local.set 4
          local.get 2
          i32.const 24
          i32.sub
          local.set 6
          local.get 2
          i32.const 16
          i32.sub
          local.set 9
          local.get 2
          i32.const 8
          i32.sub
          local.set 10
          local.get 2
          local.get 0
          i32.const 1
          i32.add
          local.tee 11
          i32.const 1073741820
          i32.and
          local.tee 12
          i32.const 3
          i32.shl
          i32.sub
          local.set 2
          i32.const 0
          local.set 1
          loop  ;; label = @4
            local.get 4
            local.get 1
            i32.const 3
            i32.shl
            local.tee 0
            i32.sub
            local.tee 5
            local.get 6
            local.get 0
            i32.sub
            local.tee 8
            local.get 9
            local.get 0
            i32.sub
            local.tee 3
            local.get 10
            local.get 0
            i32.sub
            local.tee 0
            v128.load32_zero
            v128.load32_lane 1
            v128.load32_lane 2
            v128.load32_lane 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i32x4.ne
            local.tee 14
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 0
              i32.const 0
              i32.store
            end
            local.get 14
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 3
              i32.const 0
              i32.store
            end
            local.get 14
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 8
              i32.const 0
              i32.store
            end
            local.get 14
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 5
              i32.const 0
              i32.store
            end
            local.get 1
            i32.const 4
            i32.add
            local.tee 1
            local.get 12
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 11
          local.get 12
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 2
          i32.const 8
          i32.sub
          local.tee 2
          i32.load
          if  ;; label = @4
            local.get 2
            i32.const 0
            i32.store
          end
          local.get 2
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 13
      call $free
    end)
  ;; Function 5073
  (func $fn_5073 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 2
      local.get 1
      i32.const 192
      i32.mul
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 2
        i32.const 188
        i32.add
        call $fn_209
        drop
        local.get 2
        i32.load8_u offset=88
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 2
          i32.load offset=80
          call $free_if_nonzero_208
        end
        block  ;; label = @3
          local.get 2
          i32.load offset=76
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
          call $free_if_nonzero_208
        end
        block  ;; label = @3
          local.get 2
          i32.load offset=20
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 2
        i32.const 192
        i32.add
        local.tee 2
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=8
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load
      call $free_if_nonzero_208
    end)
  ;; Function 5074
  ;; Public source: decltype(auto) std::__2::__variant_detail::__visitation::__base::__dispatcher<1ul>::__dispatch[abi:nn190106]<void std::__2::__variant_detail::__ctor<std::__2::__variant_detail::__traits<SkPaint, int>>::__generic_construct[abi:nn190106]<std::__2::__variant_detail::__copy_constructor<std::__2::__variant_detail::__traits<SkPaint, int>, (std::__2::__variant_detail::_Trait)1> const&>(std::__2::__variant_detail::__ctor<std::__2::__variant_detail::__traits<SkPaint, int>>&, std::__2::__variant_detail::__copy_constructor<std::__2::__variant_detail::__traits<SkPaint, int>, (std::__2::__variant_detail::_Trait)1> const&)::'lambda'(std::__2::__variant_detail::__copy_constructor<std::__2::__variant_detail::__traits<SkPaint, int>, (std::__2::__variant_detail::_Trait)1> const&)&&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int> const&>(std::__2::__variant_detail::__copy_constructor<std::__2::__variant_detail::__traits<SkPaint, int>, (std::__2::__variant_detail::_Trait)1> const&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int> const&) | modules/skparagraph/src/Decorations.cpp (shared by several files) | match: exact
  ;; Initial table slot: 3749, 6028
  (func $fn_5074 (type 2) (param i32 i32)
    local.get 0
    i32.load
    local.get 1
    i32.load
    i32.store)
  ;; Function 5075
  ;; Public source: decltype(auto) std::__2::__variant_detail::__visitation::__base::__dispatcher<0ul>::__dispatch[abi:nn190106]<std::__2::__variant_detail::__dtor<std::__2::__variant_detail::__traits<SkPaint, int>, (std::__2::__variant_detail::_Trait)1>::__destroy[abi:nn190106]()::'lambda'(auto&)&&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int>&>(auto, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int>&) | modules/skparagraph/src/Decorations.cpp (shared by several files) | match: exact
  ;; Initial table slot: 3740, 9052
  (func $fn_5075 (type 2) (param i32 i32)
    local.get 1
    call $fn_249
    drop)
  ;; Function 5076
  ;; Public source: skia::textlayout::FontArguments::FontArguments(skia::textlayout::FontArguments const&) | modules/skparagraph/src/Decorations.cpp (shared by several files) | match: exact
  (func $fn_5076 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    local.get 1
    i32.load
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    local.get 2
    i32.store
    block  ;; label = @1
      local.get 1
      i32.load offset=8
      local.tee 2
      local.get 1
      i32.load offset=4
      local.tee 4
      i32.ne
      if  ;; label = @2
        local.get 2
        local.get 4
        i32.sub
        local.tee 2
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 0
        local.get 2
        call $allocate_or_abort_207
        local.tee 3
        i32.store offset=8
        local.get 0
        local.get 3
        i32.store offset=4
        local.get 0
        local.get 2
        local.get 3
        i32.add
        local.tee 5
        i32.store offset=12
        local.get 2
        if  ;; label = @3
          local.get 3
          local.get 4
          local.get 2
          memory.copy
        end
        local.get 0
        local.get 5
        i32.store offset=8
      end
      local.get 1
      i32.load offset=16
      local.set 2
      local.get 0
      i32.const 0
      i32.store offset=28
      local.get 0
      i64.const 0
      i64.store offset=20 align=4
      local.get 0
      local.get 2
      i32.store offset=16
      local.get 1
      i32.load offset=24
      local.tee 2
      local.get 1
      i32.load offset=20
      local.tee 3
      i32.ne
      if  ;; label = @2
        local.get 2
        local.get 3
        i32.sub
        local.tee 1
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        call $allocate_or_abort_207
        local.tee 2
        i32.store offset=24
        local.get 0
        local.get 2
        i32.store offset=20
        local.get 0
        local.get 1
        local.get 2
        i32.add
        local.tee 4
        i32.store offset=28
        local.get 1
        if  ;; label = @3
          local.get 2
          local.get 3
          local.get 1
          memory.copy
        end
        local.get 0
        local.get 4
        i32.store offset=24
      end
      return
    end
    call $fn_225
    unreachable)
  ;; Function 5077
  (func $fn_5077 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i64.const 0
    i64.store align=4
    block  ;; label = @1
      local.get 1
      i32.load8_u offset=8
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 1
        i32.load offset=4
        local.set 2
        local.get 0
        local.get 1
        i32.load
        i32.store
        local.get 0
        local.get 2
        i32.const 1
        i32.shl
        i32.const 1
        i32.or
        i32.store offset=8
        local.get 1
        i32.const 1
        i32.store offset=8
        local.get 1
        i32.const 0
        i32.store
        local.get 1
        i32.load offset=4
        local.set 2
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=4
      local.set 2
      local.get 3
      i64.const 15123124
      i64.store offset=24
      local.get 3
      i32.const 284
      i32.store offset=16
      local.get 3
      i32.const 8
      i32.add
      local.get 3
      i32.const 16
      i32.add
      local.get 2
      f64.const 0x1p+0 (;=1;)
      call $fn_220
      local.get 3
      i32.load offset=12
      local.set 4
      local.get 0
      local.get 3
      i32.load offset=8
      local.tee 5
      i32.store
      local.get 0
      local.get 2
      i32.store offset=4
      local.get 0
      local.get 4
      i32.const 284
      i32.div_u
      i32.const 1
      i32.shl
      i32.const 1
      i32.or
      i32.store offset=8
      local.get 1
      i32.load offset=4
      local.tee 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 0
      local.set 4
      loop  ;; label = @2
        local.get 5
        local.get 4
        i32.const 284
        i32.mul
        local.tee 2
        i32.add
        local.tee 6
        local.get 1
        i32.load
        local.get 2
        i32.add
        local.tee 7
        i64.load align=4
        i64.store align=4
        local.get 6
        i32.const 8
        i32.add
        local.get 7
        i32.const 8
        i32.add
        call $fn_476
        drop
        local.get 1
        i32.load
        local.get 2
        i32.add
        i32.const 8
        i32.add
        call $fn_394
        drop
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 1
        i32.load offset=4
        local.tee 2
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 2
    i32.store offset=4
    local.get 1
    i32.const 0
    i32.store offset=4
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 5078
  (func $fn_5078 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i64.const 0
    i64.store align=4
    block  ;; label = @1
      local.get 1
      i32.load8_u offset=8
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 1
        i32.load offset=4
        local.set 2
        local.get 0
        local.get 1
        i32.load
        i32.store
        local.get 0
        local.get 2
        i32.const 1
        i32.shl
        i32.const 1
        i32.or
        i32.store offset=8
        local.get 1
        i32.const 1
        i32.store offset=8
        local.get 1
        i32.const 0
        i32.store
        local.get 1
        i32.load offset=4
        local.set 2
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=4
      local.set 2
      local.get 3
      i64.const 13421772
      i64.store offset=24
      local.get 3
      i32.const 320
      i32.store offset=16
      local.get 3
      i32.const 8
      i32.add
      local.get 3
      i32.const 16
      i32.add
      local.get 2
      f64.const 0x1p+0 (;=1;)
      call $fn_220
      local.get 3
      i32.load offset=12
      local.set 4
      local.get 0
      local.get 3
      i32.load offset=8
      local.tee 7
      i32.store
      local.get 0
      local.get 2
      i32.store offset=4
      local.get 0
      local.get 4
      i32.const 320
      i32.div_u
      i32.const 1
      i32.shl
      i32.const 1
      i32.or
      i32.store offset=8
      local.get 1
      i32.load offset=4
      local.tee 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 7
        local.get 5
        i32.const 320
        i32.mul
        local.tee 6
        i32.add
        local.tee 2
        local.get 1
        i32.load
        local.get 6
        i32.add
        local.tee 4
        v128.load align=4
        v128.store align=4
        local.get 2
        local.get 4
        i32.load offset=24
        i32.store offset=24
        local.get 2
        local.get 4
        i64.load offset=16 align=4
        i64.store offset=16 align=4
        local.get 2
        i32.const 28
        i32.add
        local.get 4
        i32.const 28
        i32.add
        call $fn_476
        drop
        local.get 2
        local.get 4
        v128.load offset=304 align=4
        v128.store offset=304 align=4
        local.get 1
        i32.load
        local.get 6
        i32.add
        i32.const 28
        i32.add
        call $fn_394
        drop
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 1
        i32.load offset=4
        local.tee 2
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 2
    i32.store offset=4
    local.get 1
    i32.const 0
    i32.store offset=4
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 5079
  ;; Public source: skia::textlayout::ParagraphCacheKey::ParagraphCacheKey(skia::textlayout::ParagraphImpl const*) | modules/skparagraph/src/ParagraphCache.cpp | match: exact
  (func $fn_5079 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 f32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    local.get 1
    i32.load offset=492
    local.tee 0
    i32.const 8
    i32.add
    local.get 0
    i32.load
    call $fn_592
    local.set 3
    local.get 1
    i32.load offset=480
    local.set 5
    local.get 1
    i32.load offset=484
    local.set 2
    local.get 3
    i64.const 0
    i64.store offset=4 align=4
    local.get 6
    i64.const 13421772
    i64.store offset=24
    local.get 6
    i32.const 320
    i32.store offset=16
    local.get 6
    i32.const 8
    i32.add
    local.get 6
    i32.const 16
    i32.add
    local.get 2
    f64.const 0x1p+0 (;=1;)
    call $fn_220
    local.get 6
    i32.load offset=12
    local.set 0
    local.get 3
    local.get 6
    i32.load offset=8
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 3
    local.get 0
    i32.const 320
    i32.div_u
    i32.const 1
    i32.shl
    i32.const 1
    i32.or
    i32.store offset=12
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 4
        i32.const 320
        i32.mul
        local.tee 0
        local.get 3
        i32.load offset=4
        i32.add
        local.tee 2
        local.get 0
        local.get 5
        i32.add
        local.tee 0
        v128.load align=4
        v128.store align=4
        local.get 2
        local.get 0
        i32.load offset=24
        i32.store offset=24
        local.get 2
        local.get 0
        i64.load offset=16 align=4
        i64.store offset=16 align=4
        local.get 2
        i32.const 28
        i32.add
        local.get 0
        i32.const 28
        i32.add
        call $fn_476
        drop
        local.get 2
        local.get 0
        v128.load offset=304 align=4
        v128.store offset=304 align=4
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 3
        i32.load offset=8
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 1
    i32.load offset=468
    local.set 2
    local.get 1
    i32.load offset=472
    local.set 5
    local.get 3
    i64.const 0
    i64.store offset=16 align=4
    local.get 6
    i64.const 15123124
    i64.store offset=24
    local.get 6
    i32.const 284
    i32.store offset=16
    local.get 6
    i32.const 8
    i32.add
    local.get 6
    i32.const 16
    i32.add
    local.get 5
    f64.const 0x1p+0 (;=1;)
    call $fn_220
    local.get 6
    i32.load offset=12
    local.set 0
    local.get 3
    local.get 6
    i32.load offset=8
    i32.store offset=16
    local.get 3
    local.get 5
    i32.store offset=20
    local.get 3
    local.get 0
    i32.const 284
    i32.div_u
    i32.const 1
    i32.shl
    i32.const 1
    i32.or
    i32.store offset=24
    local.get 5
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      i32.const 0
      local.set 0
      loop  ;; label = @2
        local.get 0
        i32.const 284
        i32.mul
        local.tee 5
        local.get 3
        i32.load offset=16
        i32.add
        local.tee 4
        local.get 2
        local.get 5
        i32.add
        local.tee 5
        i64.load align=4
        i64.store align=4
        local.get 4
        i32.const 8
        i32.add
        local.get 5
        i32.const 8
        i32.add
        call $fn_476
        drop
        local.get 0
        i32.const 1
        i32.add
        local.tee 0
        local.get 3
        i32.load offset=20
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.const 28
    i32.add
    local.get 1
    i32.const 8
    i32.add
    call $via_paragraph_builder_make_2459
    drop
    i32.const 0
    local.set 4
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    local.get 3
    i32.load offset=8
    local.tee 0
    if  ;; label = @1
      local.get 3
      i32.load offset=4
      local.tee 2
      local.get 0
      i32.const 320
      i32.mul
      i32.add
      local.set 1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load offset=4
          local.get 2
          i32.load
          i32.eq
          br_if 0 (;@3;)
          local.get 2
          i32.const 8
          i32.const 0
          call $fn_250
          local.get 4
          i32.add
          i32.const 1025
          i32.mul
          local.tee 0
          i32.const 6
          i32.shr_u
          local.get 0
          i32.xor
          local.get 2
          i32.const 28
          i32.add
          call $fn_5082
          block (result f32)  ;; label = @4
            local.get 2
            f32.load offset=12
            local.tee 8
            local.get 8
            f32.sub
            local.tee 9
            local.get 9
            f32.eq
            if  ;; label = @5
              local.get 8
              f32.const 0x1p+12 (;=4096;)
              f32.mul
              f64.promote_f32
              f64.const 0x1p-1 (;=0.5;)
              f64.add
              f64.floor
              f32.demote_f64
              f32.const 0x1p-12 (;=0.000244141;)
              f32.mul
              br 1 (;@4;)
            end
            f32.const nan (;=nan;)
            local.get 8
            local.get 8
            local.get 8
            f32.ne
            select
          end
          i32.reinterpret_f32
          local.tee 0
          i32.const 16
          i32.shr_u
          local.get 0
          i32.xor
          i32.const -2048144789
          i32.mul
          local.tee 0
          i32.const 13
          i32.shr_u
          local.get 0
          i32.xor
          i32.const -1028477387
          i32.mul
          local.tee 0
          i32.const 16
          i32.shr_u
          local.get 0
          i32.xor
          i32.add
          i32.const 1025
          i32.mul
          local.tee 0
          i32.const 6
          i32.shr_u
          local.get 0
          i32.xor
          block (result f32)  ;; label = @4
            local.get 2
            f32.load offset=8
            local.tee 8
            local.get 8
            f32.sub
            local.tee 9
            local.get 9
            f32.eq
            if  ;; label = @5
              local.get 8
              f32.const 0x1p+12 (;=4096;)
              f32.mul
              f64.promote_f32
              f64.const 0x1p-1 (;=0.5;)
              f64.add
              f64.floor
              f32.demote_f64
              f32.const 0x1p-12 (;=0.000244141;)
              f32.mul
              br 1 (;@4;)
            end
            f32.const nan (;=nan;)
            local.get 8
            local.get 8
            local.get 8
            f32.ne
            select
          end
          i32.reinterpret_f32
          local.tee 0
          i32.const 16
          i32.shr_u
          local.get 0
          i32.xor
          i32.const -2048144789
          i32.mul
          local.tee 0
          i32.const 13
          i32.shr_u
          local.get 0
          i32.xor
          i32.const -1028477387
          i32.mul
          local.tee 0
          i32.const 16
          i32.shr_u
          local.get 0
          i32.xor
          i32.add
          i32.const 1025
          i32.mul
          local.tee 0
          i32.const 6
          i32.shr_u
          local.get 0
          i32.xor
          local.get 2
          i32.load offset=16
          local.tee 5
          i32.const 16
          i32.shr_u
          local.get 5
          i32.xor
          i32.const -2048144789
          i32.mul
          local.tee 0
          i32.const 13
          i32.shr_u
          local.get 0
          i32.xor
          i32.const -1028477387
          i32.mul
          local.tee 0
          i32.const 16
          i32.shr_u
          local.get 0
          i32.xor
          i32.add
          i32.const 1025
          i32.mul
          local.tee 0
          i32.const 6
          i32.shr_u
          local.get 0
          i32.xor
          local.get 2
          i32.load offset=20
          local.tee 0
          i32.const 16
          i32.shr_u
          local.get 0
          i32.xor
          i32.const -2048144789
          i32.mul
          local.tee 0
          i32.const 13
          i32.shr_u
          local.get 0
          i32.xor
          i32.const -1028477387
          i32.mul
          local.tee 0
          i32.const 16
          i32.shr_u
          local.get 0
          i32.xor
          i32.add
          i32.const 1025
          i32.mul
          local.tee 0
          i32.const 6
          i32.shr_u
          local.get 0
          i32.xor
          local.set 4
          local.get 5
          br_if 0 (;@3;)
          local.get 4
          block (result f32)  ;; label = @4
            local.get 2
            f32.load offset=24
            local.tee 8
            local.get 8
            f32.sub
            local.tee 9
            local.get 9
            f32.eq
            if  ;; label = @5
              local.get 8
              f32.const 0x1p+12 (;=4096;)
              f32.mul
              f64.promote_f32
              f64.const 0x1p-1 (;=0.5;)
              f64.add
              f64.floor
              f32.demote_f64
              f32.const 0x1p-12 (;=0.000244141;)
              f32.mul
              br 1 (;@4;)
            end
            f32.const nan (;=nan;)
            local.get 8
            local.get 8
            local.get 8
            f32.ne
            select
          end
          i32.reinterpret_f32
          local.tee 0
          i32.const 16
          i32.shr_u
          local.get 0
          i32.xor
          i32.const -2048144789
          i32.mul
          local.tee 0
          i32.const 13
          i32.shr_u
          local.get 0
          i32.xor
          i32.const -1028477387
          i32.mul
          local.tee 0
          i32.const 16
          i32.shr_u
          local.get 0
          i32.xor
          i32.add
          i32.const 1025
          i32.mul
          local.tee 0
          i32.const 6
          i32.shr_u
          local.get 0
          i32.xor
          local.set 4
        end
        local.get 2
        i32.const 320
        i32.add
        local.tee 2
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.load offset=20
    local.tee 0
    if  ;; label = @1
      local.get 3
      i32.load offset=16
      local.tee 2
      local.get 0
      i32.const 284
      i32.mul
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 2
        i32.load8_u offset=232
        i32.eqz
        if  ;; label = @3
          local.get 4
          local.get 2
          i32.const 8
          i32.add
          call $fn_5082
          local.get 2
          i32.const 8
          i32.const 0
          call $fn_250
          i32.add
          i32.const 1025
          i32.mul
          local.tee 0
          i32.const 6
          i32.shr_u
          local.get 0
          i32.xor
          local.set 4
        end
        local.get 2
        i32.const 284
        i32.add
        local.tee 2
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.load offset=340
    local.tee 0
    i32.const 16
    i32.shr_u
    local.get 0
    i32.xor
    i32.const -2048144789
    i32.mul
    local.tee 0
    i32.const 13
    i32.shr_u
    local.get 0
    i32.xor
    i32.const -1028477387
    i32.mul
    local.tee 0
    i32.const 16
    i32.shr_u
    local.get 0
    i32.xor
    local.get 4
    i32.add
    i32.const 1025
    i32.mul
    local.tee 0
    i32.const 6
    i32.shr_u
    local.get 0
    i32.xor
    local.get 3
    i32.load8_u offset=373
    i32.const -2048144789
    i32.mul
    local.tee 0
    i32.const 13
    i32.shr_u
    local.get 0
    i32.xor
    i32.const -1028477387
    i32.mul
    local.tee 0
    i32.const 16
    i32.shr_u
    local.get 0
    i32.xor
    i32.add
    i32.const 1025
    i32.mul
    local.tee 0
    i32.const 6
    i32.shr_u
    local.get 0
    i32.xor
    local.get 3
    i32.load8_u offset=374
    i32.const -2048144789
    i32.mul
    local.tee 0
    i32.const 13
    i32.shr_u
    local.get 0
    i32.xor
    i32.const -1028477387
    i32.mul
    local.tee 0
    i32.const 16
    i32.shr_u
    local.get 0
    i32.xor
    i32.add
    i32.const 1025
    i32.mul
    local.tee 0
    i32.const 6
    i32.shr_u
    local.get 0
    i32.xor
    local.get 3
    i32.load8_u offset=376
    i32.const -2048144789
    i32.mul
    local.tee 0
    i32.const 13
    i32.shr_u
    local.get 0
    i32.xor
    i32.const -1028477387
    i32.mul
    local.tee 0
    i32.const 16
    i32.shr_u
    local.get 0
    i32.xor
    i32.add
    i32.const 1025
    i32.mul
    local.tee 0
    i32.const 6
    i32.shr_u
    local.get 0
    i32.xor
    local.set 4
    block  ;; label = @1
      local.get 3
      i32.load8_u offset=57
      i32.eqz
      br_if 0 (;@1;)
      block (result f32)  ;; label = @2
        local.get 3
        f32.load offset=48
        local.tee 8
        local.get 8
        f32.sub
        local.tee 9
        local.get 9
        f32.eq
        if  ;; label = @3
          local.get 8
          f32.const 0x1p+12 (;=4096;)
          f32.mul
          f64.promote_f32
          f64.const 0x1p-1 (;=0.5;)
          f64.add
          f64.floor
          f32.demote_f64
          f32.const 0x1p-12 (;=0.000244141;)
          f32.mul
          br 1 (;@2;)
        end
        f32.const nan (;=nan;)
        local.get 8
        local.get 8
        local.get 8
        f32.ne
        select
      end
      i32.reinterpret_f32
      local.tee 0
      i32.const 16
      i32.shr_u
      local.get 0
      i32.xor
      i32.const -2048144789
      i32.mul
      local.tee 0
      i32.const 13
      i32.shr_u
      local.get 0
      i32.xor
      i32.const -1028477387
      i32.mul
      local.tee 0
      i32.const 16
      i32.shr_u
      local.get 0
      i32.xor
      local.get 4
      i32.add
      i32.const 1025
      i32.mul
      local.tee 0
      i32.const 6
      i32.shr_u
      local.get 0
      i32.xor
      block (result f32)  ;; label = @2
        local.get 3
        f32.load offset=52
        local.tee 8
        local.get 8
        f32.sub
        local.tee 9
        local.get 9
        f32.eq
        if  ;; label = @3
          local.get 8
          f32.const 0x1p+12 (;=4096;)
          f32.mul
          f64.promote_f32
          f64.const 0x1p-1 (;=0.5;)
          f64.add
          f64.floor
          f32.demote_f64
          f32.const 0x1p-12 (;=0.000244141;)
          f32.mul
          br 1 (;@2;)
        end
        f32.const nan (;=nan;)
        local.get 8
        local.get 8
        local.get 8
        f32.ne
        select
      end
      i32.reinterpret_f32
      local.tee 0
      i32.const 16
      i32.shr_u
      local.get 0
      i32.xor
      i32.const -2048144789
      i32.mul
      local.tee 0
      i32.const 13
      i32.shr_u
      local.get 0
      i32.xor
      i32.const -1028477387
      i32.mul
      local.tee 0
      i32.const 16
      i32.shr_u
      local.get 0
      i32.xor
      i32.add
      i32.const 1025
      i32.mul
      local.tee 0
      i32.const 6
      i32.shr_u
      local.get 0
      i32.xor
      local.set 4
      block (result f32)  ;; label = @2
        local.get 3
        f32.load offset=44
        local.tee 8
        local.get 8
        f32.sub
        local.tee 9
        local.get 9
        f32.eq
        if  ;; label = @3
          local.get 8
          f32.const 0x1p+12 (;=4096;)
          f32.mul
          f64.promote_f32
          f64.const 0x1p-1 (;=0.5;)
          f64.add
          f64.floor
          f32.demote_f64
          f32.const 0x1p-12 (;=0.000244141;)
          f32.mul
          br 1 (;@2;)
        end
        f32.const nan (;=nan;)
        local.get 8
        local.get 8
        local.get 8
        f32.ne
        select
      end
      local.set 9
      local.get 7
      local.get 3
      i32.load8_u offset=58
      i32.store8 offset=15
      local.get 7
      i32.const 15
      i32.add
      i32.const 1
      i32.const 0
      call $fn_250
      local.set 5
      local.get 3
      i32.load offset=40
      local.set 2
      local.get 7
      local.get 3
      i32.load8_u offset=56
      i32.store8 offset=14
      local.get 7
      i32.const 14
      i32.add
      i32.const 1
      i32.const 0
      call $fn_250
      local.set 1
      local.get 7
      local.get 3
      i32.load8_u offset=59
      i32.store8 offset=13
      local.get 7
      i32.const 13
      i32.add
      i32.const 1
      i32.const 0
      call $fn_250
      local.get 1
      local.get 5
      local.get 4
      local.get 9
      i32.reinterpret_f32
      local.tee 0
      i32.const 16
      i32.shr_u
      local.get 0
      i32.xor
      i32.const -2048144789
      i32.mul
      local.tee 0
      i32.const 13
      i32.shr_u
      local.get 0
      i32.xor
      i32.const -1028477387
      i32.mul
      local.tee 0
      i32.const 16
      i32.shr_u
      local.get 0
      i32.xor
      i32.add
      i32.const 1025
      i32.mul
      local.tee 0
      i32.const 6
      i32.shr_u
      local.get 0
      i32.xor
      i32.add
      i32.const 1025
      i32.mul
      local.tee 0
      i32.const 6
      i32.shr_u
      local.get 0
      i32.xor
      local.get 2
      local.get 2
      i32.const 16
      i32.shr_u
      i32.xor
      i32.const -2048144789
      i32.mul
      local.tee 0
      i32.const 13
      i32.shr_u
      local.get 0
      i32.xor
      i32.const -1028477387
      i32.mul
      local.tee 0
      i32.const 16
      i32.shr_u
      local.get 0
      i32.xor
      i32.add
      i32.const 1025
      i32.mul
      local.tee 0
      i32.const 6
      i32.shr_u
      local.get 0
      i32.xor
      i32.add
      i32.const 1025
      i32.mul
      local.tee 0
      i32.const 6
      i32.shr_u
      local.get 0
      i32.xor
      i32.add
      i32.const 1025
      i32.mul
      local.tee 0
      i32.const 6
      i32.shr_u
      local.get 0
      i32.xor
      local.set 4
      local.get 3
      i32.load offset=28
      local.tee 2
      local.get 3
      i32.load offset=32
      local.tee 1
      i32.eq
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 2
        i32.load
        local.tee 0
        i32.const 8
        i32.add
        local.get 0
        i32.load
        i32.const 0
        call $fn_250
        local.get 4
        i32.add
        i32.const 1025
        i32.mul
        local.tee 0
        i32.const 6
        i32.shr_u
        local.get 0
        i32.xor
        local.set 4
        local.get 2
        i32.const 4
        i32.add
        local.tee 2
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.load
    local.tee 0
    i32.const 8
    i32.add
    local.get 0
    i32.load
    i32.const 0
    call $fn_250
    local.set 0
    local.get 7
    i32.const 16
    i32.add
    global.set 0
    local.get 3
    local.get 0
    local.get 4
    i32.add
    i32.const 1025
    i32.mul
    local.tee 0
    i32.const 6
    i32.shr_u
    local.get 0
    i32.xor
    i32.store offset=384
    local.get 6
    i32.const 32
    i32.add
    global.set 0
    local.get 3)
  ;; Function 5080
  ;; Public source: skia::textlayout::ParagraphCache::abandon() | modules/skparagraph/src/ParagraphCache.cpp | match: close
  ;; Direct callers in the API: pencil_font_collection_clear_caches
  (func $fn_5080 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.const 1
    i32.atomic.rmw.sub
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 0
      call $fn_253
    end
    local.get 0
    i32.load offset=40
    local.tee 4
    i32.const 0
    i32.store offset=44
    local.get 4
    i64.const 0
    i64.store offset=36 align=4
    local.get 4
    i64.const 0
    i64.store offset=4 align=4
    local.get 4
    i32.load offset=12
    local.set 3
    local.get 4
    i32.const 0
    i32.store offset=12
    local.get 3
    if  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.const 4
        i32.sub
        local.tee 7
        i32.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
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
          local.set 8
          local.get 1
          i32.const 24
          i32.sub
          local.set 9
          local.get 1
          i32.const 16
          i32.sub
          local.set 10
          local.get 1
          i32.const 8
          i32.sub
          local.set 11
          local.get 1
          local.get 2
          i32.const 1
          i32.add
          local.tee 12
          i32.const 1073741820
          i32.and
          local.tee 6
          i32.const 3
          i32.shl
          i32.sub
          local.set 1
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 8
            local.get 2
            i32.const 3
            i32.shl
            local.tee 5
            i32.sub
            local.tee 13
            local.get 9
            local.get 5
            i32.sub
            local.tee 14
            local.get 10
            local.get 5
            i32.sub
            local.tee 15
            local.get 11
            local.get 5
            i32.sub
            local.tee 5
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
              local.get 5
              i32.const 0
              i32.store
            end
            local.get 16
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 15
              i32.const 0
              i32.store
            end
            local.get 16
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 14
              i32.const 0
              i32.store
            end
            local.get 16
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 13
              i32.const 0
              i32.store
            end
            local.get 2
            i32.const 4
            i32.add
            local.tee 2
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 6
          local.get 12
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
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 7
      call $free
    end
    local.get 4
    i32.load offset=16
    local.tee 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.load offset=396
        local.set 3
        block  ;; label = @3
          local.get 1
          i32.load offset=392
          local.tee 2
          if  ;; label = @4
            local.get 2
            local.get 3
            i32.store offset=396
            br 1 (;@3;)
          end
          local.get 4
          local.get 3
          i32.store offset=16
        end
        block  ;; label = @3
          local.get 3
          if  ;; label = @4
            local.get 3
            local.get 2
            i32.store offset=392
            br 1 (;@3;)
          end
          local.get 4
          local.get 2
          i32.store offset=20
        end
        local.get 1
        i32.const 0
        i32.store offset=396
        local.get 1
        i32.load offset=388
        local.set 3
        local.get 1
        i64.const 0
        i64.store offset=388 align=4
        local.get 3
        if  ;; label = @3
          local.get 3
          i32.load
          local.set 2
          local.get 3
          i32.const 0
          i32.store
          local.get 2
          if  ;; label = @4
            local.get 2
            call $fn_3273
            call $free
          end
          local.get 3
          call $free
        end
        local.get 1
        call $fn_1722
        call $free
        local.get 4
        i32.load offset=16
        local.tee 1
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=40
    i32.const 0
    i32.store offset=32
    local.get 0
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.const 1
      call $fn_255
    end)
  ;; Function 5081
  (func $fn_5081 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.load offset=4
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 6
        i32.const 192
        i32.mul
        local.tee 4
        local.get 0
        i32.load
        i32.add
        local.tee 2
        local.get 1
        local.get 4
        i32.add
        local.tee 4
        v128.load align=4
        v128.store align=4
        local.get 2
        local.get 4
        i32.load offset=16
        i32.store offset=16
        local.get 4
        i32.load offset=20
        local.tee 3
        if  ;; label = @3
          local.get 3
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 2
        local.get 3
        i32.store offset=20
        local.get 2
        local.get 4
        i64.load offset=31 align=1
        i64.store offset=31 align=1
        local.get 2
        local.get 4
        i64.load offset=24 align=4
        i64.store offset=24 align=4
        local.get 2
        local.get 4
        i32.load offset=72
        i32.store offset=72
        local.get 2
        local.get 4
        v128.load offset=56 align=4
        v128.store offset=56 align=4
        local.get 2
        local.get 4
        v128.load offset=40 align=4
        v128.store offset=40 align=4
        local.get 4
        i32.load offset=76
        local.tee 3
        if  ;; label = @3
          local.get 3
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 2
        local.get 3
        i32.store offset=76
        local.get 4
        i32.load offset=80
        local.set 7
        local.get 4
        i32.load offset=84
        local.set 3
        local.get 2
        i64.const 0
        i64.store offset=80 align=4
        local.get 5
        i64.const 536870911
        i64.store offset=24
        local.get 5
        i32.const 8
        i32.store offset=16
        local.get 5
        i32.const 8
        i32.add
        local.get 5
        i32.const 16
        i32.add
        local.get 3
        f64.const 0x1p+0 (;=1;)
        call $fn_220
        local.get 5
        i32.load offset=12
        local.set 8
        local.get 2
        local.get 5
        i32.load offset=8
        local.tee 9
        i32.store offset=80
        local.get 2
        local.get 3
        i32.store offset=84
        local.get 2
        local.get 8
        i32.const 2
        i32.shr_u
        i32.const 1
        i32.or
        i32.store offset=88
        block  ;; label = @3
          local.get 7
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const 3
          i32.shl
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 9
          local.get 7
          local.get 3
          memory.copy
        end
        local.get 2
        i32.const 92
        i32.add
        local.get 4
        i32.const 92
        i32.add
        i32.const 96
        memory.copy
        local.get 2
        i32.const 188
        i32.add
        block  ;; label = @3
          local.get 4
          i32.load offset=188
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const 1853300
          i32.eq
          br_if 0 (;@3;)
          local.get 2
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 2
        i32.store
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 0
        i32.load offset=4
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 5082
  ;; Public source: skia::textlayout::ParagraphCacheKey::mixTextStyle(unsigned int, skia::textlayout::TextStyle const&) | modules/skparagraph/src/ParagraphCache.cpp | match: close
  (func $fn_5082 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 f32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    block (result f32)  ;; label = @1
      local.get 1
      f32.load offset=72
      local.tee 8
      local.get 8
      f32.sub
      local.tee 9
      local.get 9
      f32.eq
      if  ;; label = @2
        local.get 8
        f32.const 0x1p+12 (;=4096;)
        f32.mul
        f64.promote_f32
        f64.const 0x1p-1 (;=0.5;)
        f64.add
        f64.floor
        f32.demote_f64
        f32.const 0x1p-12 (;=0.000244141;)
        f32.mul
        br 1 (;@1;)
      end
      f32.const nan (;=nan;)
      local.get 8
      local.get 8
      local.get 8
      f32.ne
      select
    end
    i32.reinterpret_f32
    local.tee 2
    i32.const 16
    i32.shr_u
    local.get 2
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
    i32.add
    i32.const 1025
    i32.mul
    local.tee 0
    i32.const 6
    i32.shr_u
    local.get 0
    i32.xor
    local.set 4
    block (result f32)  ;; label = @1
      local.get 1
      f32.load offset=76
      local.tee 8
      local.get 8
      f32.sub
      local.tee 9
      local.get 9
      f32.eq
      if  ;; label = @2
        local.get 8
        f32.const 0x1p+12 (;=4096;)
        f32.mul
        f64.promote_f32
        f64.const 0x1p-1 (;=0.5;)
        f64.add
        f64.floor
        f32.demote_f64
        f32.const 0x1p-12 (;=0.000244141;)
        f32.mul
        br 1 (;@1;)
      end
      f32.const nan (;=nan;)
      local.get 8
      local.get 8
      local.get 8
      f32.ne
      select
    end
    local.set 8
    local.get 3
    i32.const 8
    i32.add
    local.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=68
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 1853300
      i32.eq
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    local.get 2
    i32.store
    local.get 0
    i32.load
    local.tee 2
    i32.const 8
    i32.add
    local.get 2
    i32.load
    i32.const 0
    call $fn_250
    local.get 0
    call $fn_209
    drop
    local.get 4
    local.get 8
    i32.reinterpret_f32
    local.tee 0
    i32.const 16
    i32.shr_u
    local.get 0
    i32.xor
    i32.const -2048144789
    i32.mul
    local.tee 0
    i32.const 13
    i32.shr_u
    local.get 0
    i32.xor
    i32.const -1028477387
    i32.mul
    local.tee 0
    i32.const 16
    i32.shr_u
    local.get 0
    i32.xor
    i32.add
    i32.const 1025
    i32.mul
    local.tee 0
    i32.const 6
    i32.shr_u
    local.get 0
    i32.xor
    i32.add
    i32.const 1025
    i32.mul
    local.tee 0
    i32.const 6
    i32.shr_u
    local.get 0
    i32.xor
    local.set 0
    block (result f32)  ;; label = @1
      local.get 1
      f32.load offset=52
      f32.const 0x0p+0 (;=0;)
      local.get 1
      i32.load8_u offset=56
      select
      local.tee 8
      local.get 8
      f32.sub
      local.tee 9
      local.get 9
      f32.eq
      if  ;; label = @2
        local.get 8
        f32.const 0x1p+12 (;=4096;)
        f32.mul
        f64.promote_f32
        f64.const 0x1p-1 (;=0.5;)
        f64.add
        f64.floor
        f32.demote_f64
        f32.const 0x1p-12 (;=0.000244141;)
        f32.mul
        br 1 (;@1;)
      end
      f32.const nan (;=nan;)
      local.get 8
      local.get 8
      local.get 8
      f32.ne
      select
    end
    local.set 8
    local.get 3
    local.get 1
    i32.load8_u offset=64
    i32.store8 offset=7
    local.get 3
    i32.const 7
    i32.add
    i32.const 1
    i32.const 0
    call $fn_250
    local.get 0
    local.get 8
    i32.reinterpret_f32
    local.tee 2
    i32.const 16
    i32.shr_u
    local.get 2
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
    i32.add
    i32.const 1025
    i32.mul
    local.tee 0
    i32.const 6
    i32.shr_u
    local.get 0
    i32.xor
    i32.add
    i32.const 1025
    i32.mul
    local.tee 0
    i32.const 6
    i32.shr_u
    local.get 0
    i32.xor
    block (result f32)  ;; label = @1
      local.get 1
      f32.load offset=60
      local.tee 8
      local.get 8
      f32.sub
      local.tee 9
      local.get 9
      f32.eq
      if  ;; label = @2
        local.get 8
        f32.const 0x1p+12 (;=4096;)
        f32.mul
        f64.promote_f32
        f64.const 0x1p-1 (;=0.5;)
        f64.add
        f64.floor
        f32.demote_f64
        f32.const 0x1p-12 (;=0.000244141;)
        f32.mul
        br 1 (;@1;)
      end
      f32.const nan (;=nan;)
      local.get 8
      local.get 8
      local.get 8
      f32.ne
      select
    end
    i32.reinterpret_f32
    local.tee 0
    i32.const 16
    i32.shr_u
    local.get 0
    i32.xor
    i32.const -2048144789
    i32.mul
    local.tee 0
    i32.const 13
    i32.shr_u
    local.get 0
    i32.xor
    i32.const -1028477387
    i32.mul
    local.tee 0
    i32.const 16
    i32.shr_u
    local.get 0
    i32.xor
    i32.add
    i32.const 1025
    i32.mul
    local.tee 0
    i32.const 6
    i32.shr_u
    local.get 0
    i32.xor
    local.set 5
    local.get 1
    i32.load offset=24
    local.tee 0
    local.get 1
    i32.load offset=28
    local.tee 2
    i32.ne
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.load
        local.tee 4
        i32.const 8
        i32.add
        local.get 4
        i32.load
        i32.const 0
        call $fn_250
        local.get 5
        i32.add
        i32.const 1025
        i32.mul
        local.tee 4
        i32.const 6
        i32.shr_u
        local.get 4
        i32.xor
        local.set 5
        local.get 0
        i32.const 4
        i32.add
        local.tee 0
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=232
      local.tee 6
      local.get 1
      i32.load offset=228
      local.tee 0
      i32.ne
      if  ;; label = @2
        local.get 6
        local.get 0
        i32.sub
        local.tee 2
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 2
        call $allocate_or_abort_207
        local.tee 4
        local.set 2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load
            local.tee 7
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            i32.const 1853300
            i32.eq
            br_if 0 (;@4;)
            local.get 7
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 2
          local.get 7
          i32.store
          local.get 2
          local.tee 7
          local.get 0
          i32.load offset=4
          i32.store offset=4
          local.get 2
          i32.const 8
          i32.add
          local.set 2
          local.get 0
          i32.const 8
          i32.add
          local.tee 0
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 4
        local.set 0
        loop  ;; label = @3
          local.get 5
          local.get 0
          i32.load offset=4
          local.tee 6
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
          local.get 6
          i32.xor
          i32.add
          i32.const 1025
          i32.mul
          local.tee 5
          i32.const 6
          i32.shr_u
          local.get 5
          i32.xor
          local.get 0
          i32.load
          local.tee 5
          i32.const 8
          i32.add
          local.get 5
          i32.load
          i32.const 0
          call $fn_250
          i32.add
          i32.const 1025
          i32.mul
          local.tee 5
          i32.const 6
          i32.shr_u
          local.get 5
          i32.xor
          local.set 5
          local.get 0
          local.get 7
          i32.eq
          local.get 0
          i32.const 8
          i32.add
          local.set 0
          i32.eqz
          br_if 0 (;@3;)
        end
        loop  ;; label = @3
          local.get 4
          local.get 2
          i32.const 8
          i32.sub
          call $fn_209
          local.tee 2
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 4
        call $free
      end
      i32.const 0
      local.set 0
      local.get 1
      i32.load8_u offset=272
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 1
        i32.const 240
        i32.add
        call $fn_2011
        local.set 0
      end
      local.get 1
      i32.load offset=20
      local.set 2
      block (result f32)  ;; label = @2
        local.get 1
        f32.load offset=36
        local.tee 8
        local.get 8
        f32.sub
        local.tee 9
        local.get 9
        f32.eq
        if  ;; label = @3
          local.get 8
          f32.const 0x1p+12 (;=4096;)
          f32.mul
          f64.promote_f32
          f64.const 0x1p-1 (;=0.5;)
          f64.add
          f64.floor
          f32.demote_f64
          f32.const 0x1p-12 (;=0.000244141;)
          f32.mul
          br 1 (;@2;)
        end
        f32.const nan (;=nan;)
        local.get 8
        local.get 8
        local.get 8
        f32.ne
        select
      end
      local.set 8
      local.get 1
      i32.load offset=48
      local.set 4
      local.get 1
      i32.load offset=40
      local.set 7
      local.get 3
      local.get 1
      i32.load8_u offset=44
      i32.store8 offset=6
      local.get 3
      i32.const 6
      i32.add
      i32.const 1
      i32.const 0
      call $fn_250
      local.get 3
      i32.const 16
      i32.add
      global.set 0
      local.get 8
      i32.reinterpret_f32
      local.tee 3
      i32.const 16
      i32.shr_u
      local.get 3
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
      local.get 2
      i32.const 16
      i32.shr_u
      local.get 2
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
      local.get 0
      local.get 5
      i32.add
      i32.const 1025
      i32.mul
      local.tee 0
      i32.const 6
      i32.shr_u
      local.get 0
      i32.xor
      i32.add
      i32.const 1025
      i32.mul
      local.tee 0
      i32.const 6
      i32.shr_u
      local.get 0
      i32.xor
      i32.add
      i32.const 1025
      i32.mul
      local.tee 0
      i32.const 6
      i32.shr_u
      local.get 0
      i32.xor
      local.get 7
      local.get 7
      i32.const 16
      i32.shr_u
      i32.xor
      i32.const -2048144789
      i32.mul
      local.tee 0
      i32.const 13
      i32.shr_u
      local.get 0
      i32.xor
      i32.const -1028477387
      i32.mul
      local.tee 0
      i32.const 16
      i32.shr_u
      local.get 0
      i32.xor
      i32.add
      i32.const 1025
      i32.mul
      local.tee 0
      i32.const 6
      i32.shr_u
      local.get 0
      i32.xor
      local.get 4
      local.get 4
      i32.const 16
      i32.shr_u
      i32.xor
      i32.const -2048144789
      i32.mul
      local.tee 0
      i32.const 13
      i32.shr_u
      local.get 0
      i32.xor
      i32.const -1028477387
      i32.mul
      local.tee 0
      i32.const 16
      i32.shr_u
      local.get 0
      i32.xor
      i32.add
      i32.const 1025
      i32.mul
      local.tee 0
      i32.const 6
      i32.shr_u
      local.get 0
      i32.xor
      i32.add
      i32.const 1025
      i32.mul
      local.tee 0
      i32.const 6
      i32.shr_u
      local.get 0
      i32.xor
      return
    end
    call $fn_225
    unreachable)
  ;; Function 5083
  ;; Public source: void std::__2::vector<SkFontArguments::VariationPosition::Coordinate, std::__2::allocator<SkFontArguments::VariationPosition::Coordinate>>::__assign_with_size[abi:nn190106]<SkFontArguments::VariationPosition::Coordinate*, SkFontArguments::VariationPosition::Coordinate*>(SkFontArguments::VariationPosition::Coordinate*, SkFontArguments::VariationPosition::Coordinate*, long) | modules/skparagraph/src/OneLineShaper.cpp (shared by several files) | match: exact
  ;; Direct call path from pencil_paragraph_style_set_text_style
  (func $via_paragraph_style_set_text_style_5083 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=8
    local.tee 4
    local.get 0
    i32.load
    local.tee 5
    i32.sub
    i32.const 3
    i32.shr_s
    local.get 3
    i32.ge_u
    if  ;; label = @1
      local.get 3
      local.get 0
      i32.load offset=4
      local.tee 4
      local.get 5
      i32.sub
      local.tee 6
      i32.const 3
      i32.shr_s
      i32.gt_u
      if  ;; label = @2
        local.get 4
        local.get 5
        i32.ne
        if  ;; label = @3
          local.get 6
          if  ;; label = @4
            local.get 5
            local.get 1
            local.get 6
            memory.copy
          end
          local.get 0
          i32.load offset=4
          local.set 4
        end
        local.get 2
        local.get 1
        local.get 6
        i32.add
        local.tee 3
        i32.sub
        local.set 1
        block  ;; label = @3
          local.get 2
          local.get 3
          i32.eq
          br_if 0 (;@3;)
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          local.get 3
          local.get 1
          memory.copy
        end
        local.get 0
        local.get 1
        local.get 4
        i32.add
        i32.store offset=4
        return
      end
      local.get 2
      local.get 1
      i32.sub
      local.set 3
      block  ;; label = @2
        local.get 1
        local.get 2
        i32.eq
        br_if 0 (;@2;)
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        local.get 1
        local.get 3
        memory.copy
      end
      local.get 0
      local.get 3
      local.get 5
      i32.add
      i32.store offset=4
      return
    end
    local.get 5
    if  ;; label = @1
      local.get 0
      local.get 5
      i32.store offset=4
      local.get 5
      call $free
      local.get 0
      i32.const 0
      i32.store offset=8
      local.get 0
      i64.const 0
      i64.store align=4
      i32.const 0
      local.set 4
    end
    block  ;; label = @1
      local.get 3
      i32.const 536870912
      i32.ge_u
      br_if 0 (;@1;)
      i32.const 536870911
      local.get 4
      i32.const 2
      i32.shr_s
      local.tee 5
      local.get 3
      local.get 3
      local.get 5
      i32.lt_u
      select
      local.get 4
      i32.const 2147483640
      i32.ge_u
      select
      local.tee 3
      i32.const 536870912
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      i32.const 3
      i32.shl
      local.tee 4
      call $allocate_or_abort_207
      local.tee 3
      i32.store offset=4
      local.get 0
      local.get 3
      i32.store
      local.get 0
      local.get 3
      local.get 4
      i32.add
      i32.store offset=8
      local.get 2
      local.get 1
      i32.sub
      local.set 4
      block  ;; label = @2
        local.get 1
        local.get 2
        i32.eq
        br_if 0 (;@2;)
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        local.get 4
        memory.copy
      end
      local.get 0
      local.get 3
      local.get 4
      i32.add
      i32.store offset=4
      return
    end
    call $fn_225
    unreachable)
  ;; Function 5084
  ;; Public source: skia::textlayout::TextStyle::matchOneAttribute(skia::textlayout::StyleType, skia::textlayout::TextStyle const&) const | modules/skparagraph/src/TextStyle.cpp | match: exact
  (func $fn_5084 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 1
                      i32.const 1
                      i32.sub
                      br_table 6 (;@3;) 7 (;@2;) 0 (;@9;) 1 (;@8;) 2 (;@7;) 3 (;@6;) 4 (;@5;) 5 (;@4;) 8 (;@1;)
                    end
                    local.get 2
                    i32.load8_u offset=148
                    local.set 1
                    block  ;; label = @9
                      local.get 0
                      i32.load8_u offset=148
                      local.tee 4
                      br_if 0 (;@9;)
                      local.get 1
                      i32.const 1
                      i32.and
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=84
                      local.get 2
                      i32.load offset=84
                      i32.eq
                      local.set 3
                      br 8 (;@1;)
                    end
                    local.get 4
                    i32.eqz
                    br_if 7 (;@1;)
                    local.get 1
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 7 (;@1;)
                    local.get 2
                    i32.load8_u offset=204
                    local.tee 4
                    local.get 0
                    i32.load8_u offset=204
                    local.tee 1
                    i32.eq
                    local.set 3
                    local.get 1
                    i32.const 255
                    i32.eq
                    br_if 7 (;@1;)
                    local.get 1
                    local.get 4
                    i32.ne
                    br_if 7 (;@1;)
                    local.get 5
                    local.get 5
                    i32.const 3
                    i32.add
                    i32.store offset=4
                    local.get 5
                    i32.const 943432
                    i64.load
                    i64.store offset=8
                    local.get 5
                    i32.const 4
                    i32.add
                    local.get 0
                    i32.const 152
                    i32.add
                    local.get 2
                    i32.const 152
                    i32.add
                    local.get 5
                    i32.const 8
                    i32.add
                    local.get 1
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    call_indirect (type 5)
                    local.set 3
                    br 7 (;@1;)
                  end
                  local.get 2
                  i32.load8_u offset=88
                  local.set 1
                  block  ;; label = @8
                    local.get 0
                    i32.load8_u offset=88
                    local.tee 4
                    br_if 0 (;@8;)
                    local.get 1
                    i32.const 1
                    i32.and
                    br_if 0 (;@8;)
                    i32.const 1
                    local.set 3
                    br 7 (;@1;)
                  end
                  local.get 4
                  i32.eqz
                  br_if 6 (;@1;)
                  local.get 1
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 6 (;@1;)
                  local.get 2
                  i32.load8_u offset=144
                  local.tee 4
                  local.get 0
                  i32.load8_u offset=144
                  local.tee 1
                  i32.eq
                  local.set 3
                  local.get 1
                  i32.const 255
                  i32.eq
                  br_if 6 (;@1;)
                  local.get 1
                  local.get 4
                  i32.ne
                  br_if 6 (;@1;)
                  local.get 5
                  local.get 5
                  i32.const 3
                  i32.add
                  i32.store offset=4
                  local.get 5
                  i32.const 943432
                  i64.load
                  i64.store offset=8
                  local.get 5
                  i32.const 4
                  i32.add
                  local.get 0
                  i32.const 92
                  i32.add
                  local.get 2
                  i32.const 92
                  i32.add
                  local.get 5
                  i32.const 8
                  i32.add
                  local.get 1
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  call_indirect (type 5)
                  local.set 3
                  br 6 (;@1;)
                end
                local.get 0
                i32.load offset=212
                local.get 0
                i32.load offset=208
                local.tee 1
                i32.sub
                local.tee 4
                local.get 2
                i32.load offset=212
                local.get 2
                i32.load offset=208
                i32.sub
                i32.ne
                br_if 5 (;@1;)
                local.get 4
                i32.const 24
                i32.lt_s
                if  ;; label = @7
                  i32.const 1
                  local.set 3
                  br 6 (;@1;)
                end
                loop  ;; label = @7
                  local.get 1
                  local.get 3
                  i32.const 24
                  i32.mul
                  local.tee 4
                  i32.add
                  local.get 2
                  i32.load offset=208
                  local.get 4
                  i32.add
                  call $fn_5091
                  local.tee 4
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    i32.const 1
                    i32.add
                    local.tee 3
                    local.get 0
                    i32.load offset=212
                    local.get 0
                    i32.load offset=208
                    local.tee 1
                    i32.sub
                    i32.const 24
                    i32.div_s
                    i32.lt_s
                    br_if 1 (;@7;)
                  end
                end
                local.get 4
                i32.const 1
                i32.xor
                local.set 3
                br 5 (;@1;)
              end
              local.get 0
              i32.load
              local.get 2
              i32.load
              i32.ne
              br_if 4 (;@1;)
              local.get 0
              i32.load offset=4
              local.get 2
              i32.load offset=4
              i32.ne
              br_if 4 (;@1;)
              local.get 0
              i32.load offset=8
              local.get 2
              i32.load offset=8
              i32.ne
              br_if 4 (;@1;)
              local.get 0
              i32.load offset=12
              local.get 2
              i32.load offset=12
              i32.ne
              br_if 4 (;@1;)
              local.get 0
              f32.load offset=16
              local.get 2
              f32.load offset=16
              f32.eq
              local.set 3
              br 4 (;@1;)
            end
            local.get 0
            f32.load offset=72
            local.get 2
            f32.load offset=72
            f32.eq
            local.set 3
            br 3 (;@1;)
          end
          local.get 0
          f32.load offset=76
          local.get 2
          f32.load offset=76
          f32.eq
          local.set 3
          br 2 (;@1;)
        end
        local.get 0
        local.get 2
        call $fn_5088
        local.set 3
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      call $fn_5085
      local.set 3
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 5085
  ;; Public source: skia::textlayout::(anonymous namespace)::shapeWithSameFont(skia::textlayout::TextStyle const&, skia::textlayout::TextStyle const&) | modules/skparagraph/src/TextStyle.cpp | match: likely
  (func $fn_5085 (type 3) (param i32 i32) (result i32)
    (local f32 f32 f32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=20
      local.get 1
      i32.load offset=20
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=28
      local.tee 8
      local.get 0
      i32.load offset=24
      local.tee 5
      i32.sub
      local.get 1
      i32.load offset=28
      local.get 1
      i32.load offset=24
      local.tee 6
      i32.sub
      i32.ne
      br_if 0 (;@1;)
      local.get 5
      local.get 8
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 5
          local.get 6
          call $fn_591
          i32.eqz
          br_if 2 (;@1;)
          local.get 6
          i32.const 4
          i32.add
          local.set 6
          local.get 5
          i32.const 4
          i32.add
          local.tee 5
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=272
          local.tee 5
          local.get 1
          i32.load8_u offset=272
          i32.ne
          local.tee 6
          br_if 0 (;@3;)
          local.get 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const 240
          i32.add
          local.get 1
          i32.const 240
          i32.add
          call $fn_1724
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 6
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        f32.load offset=36
        local.tee 2
        local.get 2
        f32.sub
        local.get 1
        f32.load offset=36
        local.tee 3
        f32.mul
        local.tee 4
        local.get 4
        f32.eq
        if  ;; label = @3
          local.get 2
          local.get 3
          f32.sub
          f32.abs
          f32.const 0x1p-12 (;=0.000244141;)
          f32.le
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 2
        local.get 3
        f32.eq
        br_if 0 (;@2;)
        local.get 2
        local.get 2
        f32.eq
        br_if 1 (;@1;)
        local.get 3
        local.get 3
        f32.eq
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        f32.load offset=52
        f32.const 0x0p+0 (;=0;)
        local.get 0
        i32.load8_u offset=56
        select
        local.tee 2
        local.get 2
        f32.sub
        local.get 1
        f32.load offset=52
        f32.const 0x0p+0 (;=0;)
        local.get 1
        i32.load8_u offset=56
        select
        local.tee 3
        f32.mul
        local.tee 4
        local.get 4
        f32.eq
        if  ;; label = @3
          local.get 2
          local.get 3
          f32.sub
          f32.abs
          f32.const 0x1p-12 (;=0.000244141;)
          f32.le
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 2
        local.get 3
        f32.eq
        br_if 0 (;@2;)
        local.get 2
        local.get 2
        f32.eq
        br_if 1 (;@1;)
        local.get 3
        local.get 3
        f32.eq
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load8_u offset=64
      local.get 1
      i32.load8_u offset=64
      i32.ne
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        f32.load offset=60
        local.tee 2
        local.get 2
        f32.sub
        local.get 1
        f32.load offset=60
        local.tee 3
        f32.mul
        local.tee 4
        local.get 4
        f32.eq
        if  ;; label = @3
          local.get 2
          local.get 3
          f32.sub
          f32.abs
          f32.const 0x1p-12 (;=0.000244141;)
          f32.le
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 2
        local.get 3
        f32.eq
        br_if 0 (;@2;)
        local.get 2
        local.get 2
        f32.eq
        br_if 1 (;@1;)
        local.get 3
        local.get 3
        f32.eq
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=40
      local.get 1
      i32.load offset=40
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=48
      local.get 1
      i32.load offset=48
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=44
      local.get 1
      i32.load8_u offset=44
      i32.ne
      br_if 0 (;@1;)
      local.get 7
      i32.const 12
      i32.add
      local.set 5
      block  ;; label = @2
        local.get 0
        i32.load offset=68
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 1853300
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 5
      local.get 0
      i32.store
      local.get 7
      i32.const 8
      i32.add
      local.set 0
      block  ;; label = @2
        local.get 1
        i32.load offset=68
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 1853300
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 0
      local.get 1
      i32.store
      local.get 5
      local.get 0
      call $fn_591
      local.set 9
      local.get 0
      call $fn_209
      drop
      local.get 5
      call $fn_209
      drop
    end
    local.get 7
    i32.const 16
    i32.add
    global.set 0
    local.get 9)
  ;; Function 5086
  ;; Public source: skia::textlayout::TextStyle::equalsByFonts(skia::textlayout::TextStyle const&) const | modules/skparagraph/src/TextStyle.cpp | match: exact
  (func $fn_5086 (type 3) (param i32 i32) (result i32)
    (local f32 f32 f32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=224
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u offset=224
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      call $fn_5085
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=232
      local.tee 8
      local.get 0
      i32.load offset=228
      local.tee 5
      i32.sub
      local.get 1
      i32.load offset=232
      local.get 1
      i32.load offset=228
      local.tee 7
      i32.sub
      i32.ne
      br_if 0 (;@1;)
      local.get 5
      local.get 8
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 5
          local.get 7
          call $fn_591
          i32.eqz
          br_if 2 (;@1;)
          local.get 5
          i32.load offset=4
          local.get 7
          i32.load offset=4
          i32.ne
          br_if 2 (;@1;)
          local.get 7
          i32.const 8
          i32.add
          local.set 7
          local.get 5
          i32.const 8
          i32.add
          local.tee 5
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 0
        f32.load offset=72
        local.tee 2
        local.get 2
        f32.sub
        local.get 1
        f32.load offset=72
        local.tee 3
        f32.mul
        local.tee 4
        local.get 4
        f32.eq
        if  ;; label = @3
          local.get 2
          local.get 3
          f32.sub
          f32.abs
          f32.const 0x1p-12 (;=0.000244141;)
          f32.le
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 2
        local.get 3
        f32.eq
        br_if 0 (;@2;)
        local.get 2
        local.get 2
        f32.eq
        br_if 1 (;@1;)
        local.get 3
        local.get 3
        f32.eq
        br_if 1 (;@1;)
      end
      local.get 0
      f32.load offset=76
      local.tee 2
      local.get 2
      f32.sub
      local.get 1
      f32.load offset=76
      local.tee 3
      f32.mul
      local.tee 4
      local.get 4
      f32.eq
      if  ;; label = @2
        local.get 2
        local.get 3
        f32.sub
        f32.abs
        f32.const 0x1p-12 (;=0.000244141;)
        f32.le
        return
      end
      i32.const 1
      local.set 6
      local.get 2
      local.get 3
      f32.eq
      br_if 0 (;@1;)
      i32.const 0
      local.set 6
      local.get 2
      local.get 2
      f32.eq
      br_if 0 (;@1;)
      local.get 3
      local.get 3
      f32.ne
      local.set 6
    end
    local.get 6)
  ;; Function 5087
  ;; Public source: bool std::__2::operator!=[abi:nn190106]<SkPaint, int>(std::__2::variant<SkPaint, int> const&, std::__2::variant<SkPaint, int> const&) | modules/skparagraph/src/TextStyle.cpp | match: exact
  (func $fn_5087 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load8_u offset=52
    local.tee 5
    local.get 0
    i32.load8_u offset=52
    local.tee 3
    i32.ne
    local.set 4
    block  ;; label = @1
      local.get 3
      i32.const 255
      i32.eq
      br_if 0 (;@1;)
      local.get 3
      local.get 5
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.const 3
      i32.add
      i32.store offset=4
      local.get 2
      i32.const 943424
      i64.load
      i64.store offset=8
      local.get 2
      i32.const 4
      i32.add
      local.get 0
      local.get 1
      local.get 2
      i32.const 8
      i32.add
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.load
      call_indirect (type 5)
      local.set 4
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 5088
  ;; Public source: skia::textlayout::TextStyle::equals(skia::textlayout::TextStyle const&) const | modules/skparagraph/src/TextStyle.cpp | match: likely
  (func $fn_5088 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 f32 f32)
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=224
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u offset=224
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 1
      i32.load offset=84
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.get 1
      i32.load
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      i32.load offset=4
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.get 1
      i32.load offset=8
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.get 1
      i32.load offset=12
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=16
      local.get 1
      f32.load offset=16
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=20
      local.get 1
      i32.load offset=20
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=28
      local.tee 5
      local.get 0
      i32.load offset=24
      local.tee 2
      i32.sub
      local.get 1
      i32.load offset=28
      local.get 1
      i32.load offset=24
      local.tee 4
      i32.sub
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      local.get 5
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          local.get 4
          call $fn_591
          i32.eqz
          br_if 2 (;@1;)
          local.get 4
          i32.const 4
          i32.add
          local.set 4
          local.get 2
          i32.const 4
          i32.add
          local.tee 2
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
      end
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
      f32.load offset=52
      local.get 1
      f32.load offset=52
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=56
      local.get 1
      i32.load8_u offset=56
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=64
      local.get 1
      i32.load8_u offset=64
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=60
      local.get 1
      f32.load offset=60
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=36
      local.get 1
      f32.load offset=36
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 68
      i32.add
      local.get 1
      i32.const 68
      i32.add
      call $fn_591
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=148
      local.get 1
      i32.load8_u offset=148
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 152
      i32.add
      local.get 1
      i32.const 152
      i32.add
      call $fn_5087
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=88
      local.get 1
      i32.load8_u offset=88
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 92
      i32.add
      local.get 1
      i32.const 92
      i32.add
      call $fn_5087
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=212
      local.tee 4
      local.get 0
      i32.load offset=208
      local.tee 2
      i32.sub
      local.get 1
      i32.load offset=212
      local.get 1
      i32.load offset=208
      i32.sub
      i32.ne
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        local.get 4
        i32.eq
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 2
          local.get 3
          i32.const 24
          i32.mul
          local.tee 4
          i32.add
          local.get 1
          i32.load offset=208
          local.get 4
          i32.add
          call $fn_5091
          i32.eqz
          if  ;; label = @4
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 0
            i32.load offset=212
            local.get 0
            i32.load offset=208
            local.tee 2
            i32.sub
            i32.const 24
            i32.div_s
            i32.lt_u
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
        end
        i32.const 0
        return
      end
      local.get 0
      i32.load offset=232
      local.tee 2
      local.get 0
      i32.load offset=228
      local.tee 4
      i32.sub
      local.get 1
      i32.load offset=232
      local.get 1
      i32.load offset=228
      i32.sub
      i32.ne
      if  ;; label = @2
        i32.const 0
        return
      end
      local.get 2
      local.get 4
      i32.ne
      if  ;; label = @2
        i32.const 0
        local.set 2
        loop  ;; label = @3
          i32.const 0
          local.set 3
          local.get 4
          local.get 2
          i32.const 3
          i32.shl
          local.tee 5
          i32.add
          local.tee 4
          local.get 1
          i32.load offset=228
          local.get 5
          i32.add
          local.tee 5
          call $fn_591
          i32.eqz
          br_if 2 (;@1;)
          local.get 4
          i32.load offset=4
          local.get 5
          i32.load offset=4
          i32.ne
          br_if 2 (;@1;)
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 0
          i32.load offset=232
          local.get 0
          i32.load offset=228
          local.tee 4
          i32.sub
          i32.const 3
          i32.shr_s
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=272
        local.tee 2
        local.get 1
        i32.load8_u offset=272
        i32.ne
        local.tee 3
        br_if 0 (;@2;)
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        block (result i32)  ;; label = @3
          i32.const 1
          local.set 4
          block  ;; label = @4
            local.get 0
            i32.load offset=240
            local.get 1
            i32.load offset=240
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=248
            local.tee 5
            local.get 0
            i32.load offset=244
            local.tee 2
            i32.sub
            local.get 1
            i32.load offset=248
            local.get 1
            i32.load offset=244
            local.tee 3
            i32.sub
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            local.get 5
            i32.ne
            if  ;; label = @5
              loop  ;; label = @6
                local.get 2
                i32.load
                local.get 3
                i32.load
                i32.ne
                br_if 2 (;@4;)
                local.get 2
                f32.load offset=4
                local.tee 6
                local.get 3
                f32.load offset=4
                local.tee 7
                f32.ne
                if  ;; label = @7
                  local.get 6
                  local.get 6
                  f32.eq
                  br_if 3 (;@4;)
                  local.get 7
                  local.get 7
                  f32.eq
                  br_if 3 (;@4;)
                end
                local.get 3
                i32.const 8
                i32.add
                local.set 3
                local.get 2
                i32.const 8
                i32.add
                local.tee 2
                local.get 5
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 0
            i32.load offset=256
            local.get 1
            i32.load offset=256
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=264
            local.tee 5
            local.get 0
            i32.load offset=260
            local.tee 2
            i32.sub
            local.get 1
            i32.load offset=264
            local.get 1
            i32.load offset=260
            local.tee 3
            i32.sub
            i32.ne
            br_if 0 (;@4;)
            i32.const 0
            local.get 2
            local.get 5
            i32.eq
            br_if 1 (;@3;)
            drop
            loop  ;; label = @5
              local.get 2
              i32.load16_u
              local.get 3
              i32.load16_u
              i32.ne
              local.get 2
              i32.load offset=4
              local.get 3
              i32.load offset=4
              i32.ne
              i32.or
              local.tee 4
              br_if 1 (;@4;)
              local.get 3
              i32.const 8
              i32.add
              local.set 3
              local.get 2
              i32.const 8
              i32.add
              local.tee 2
              local.get 5
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 4
        end
        local.set 3
      end
      local.get 3
      i32.const 1
      i32.xor
      local.set 3
    end
    local.get 3)
  ;; Function 5089
  ;; Public source: void std::__2::__optional_storage_base<skia::textlayout::FontArguments, false>::__assign_from[abi:nn190106]<std::__2::__optional_copy_assign_base<skia::textlayout::FontArguments, false> const&>(std::__2::__optional_copy_assign_base<skia::textlayout::FontArguments, false> const&) | modules/skparagraph/src/OneLineShaper.cpp (shared by several files) | match: exact
  ;; Direct call path from pencil_paragraph_style_set_text_style
  (func $via_paragraph_style_set_text_style_5089 (type 2) (param i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=32
      local.tee 2
      local.get 1
      i32.load8_u offset=32
      i32.eq
      if  ;; label = @2
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        i32.load
        i32.store
        local.get 0
        local.get 1
        i32.eq
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.load offset=16
          i32.store offset=16
          return
        end
        local.get 0
        i32.const 4
        i32.add
        local.get 1
        i32.load offset=4
        local.tee 2
        local.get 1
        i32.load offset=8
        local.tee 3
        local.get 3
        local.get 2
        i32.sub
        i32.const 3
        i32.shr_s
        call $via_paragraph_style_set_text_style_5083
        local.get 0
        local.get 1
        i32.load offset=16
        i32.store offset=16
        local.get 0
        i32.const 20
        i32.add
        local.get 1
        i32.load offset=20
        local.tee 0
        local.get 1
        i32.load offset=24
        local.tee 1
        local.get 1
        local.get 0
        i32.sub
        i32.const 3
        i32.shr_s
        call $via_paragraph_style_set_text_style_5083
        return
      end
      local.get 2
      if  ;; label = @2
        local.get 0
        i32.load offset=20
        local.tee 1
        if  ;; label = @3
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
        i32.load offset=4
        local.tee 1
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.store offset=8
          local.get 0
          i32.load offset=12
          drop
          local.get 1
          call $free
        end
        local.get 0
        i32.const 0
        i32.store8 offset=32
        return
      end
      local.get 0
      local.get 1
      call $fn_5076
      local.get 0
      i32.const 1
      i32.store8 offset=32
    end)
  ;; Function 5090
  ;; Direct call path from pencil_paragraph_style_set_text_style
  (func $via_paragraph_style_set_text_style_5090 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=8
    local.tee 5
    local.get 0
    i32.load
    local.tee 4
    i32.sub
    i32.const 3
    i32.shr_s
    local.get 3
    i32.ge_u
    if  ;; label = @1
      local.get 3
      local.get 0
      i32.load offset=4
      local.tee 6
      local.get 4
      i32.sub
      local.tee 5
      i32.const 3
      i32.shr_s
      i32.gt_u
      if  ;; label = @2
        local.get 1
        local.get 5
        i32.add
        local.set 5
        local.get 4
        local.get 6
        i32.ne
        if  ;; label = @3
          loop  ;; label = @4
            local.get 4
            local.get 1
            call $fn_550
            local.get 4
            local.get 1
            i32.load offset=4
            i32.store offset=4
            local.get 4
            i32.const 8
            i32.add
            local.set 4
            local.get 1
            i32.const 8
            i32.add
            local.tee 1
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 0
          i32.load offset=4
          local.set 6
        end
        local.get 6
        local.set 1
        local.get 2
        local.get 5
        i32.ne
        if  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 5
              i32.load
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.const 1853300
              i32.eq
              br_if 0 (;@5;)
              local.get 3
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 1
            local.get 3
            i32.store
            local.get 1
            local.get 5
            i32.load offset=4
            i32.store offset=4
            local.get 1
            i32.const 8
            i32.add
            local.set 1
            local.get 5
            i32.const 8
            i32.add
            local.tee 5
            local.get 2
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        local.get 6
        local.get 1
        local.get 6
        i32.sub
        i32.add
        i32.store offset=4
        return
      end
      local.get 1
      local.get 2
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 4
          local.get 1
          call $fn_550
          local.get 4
          local.get 1
          i32.load offset=4
          i32.store offset=4
          local.get 4
          i32.const 8
          i32.add
          local.set 4
          local.get 1
          i32.const 8
          i32.add
          local.tee 1
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=4
        local.set 6
      end
      local.get 4
      local.get 6
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 4
          local.get 6
          i32.const 8
          i32.sub
          call $fn_209
          local.tee 6
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 4
      i32.store offset=4
      return
    end
    local.get 4
    if  ;; label = @1
      local.get 4
      local.set 6
      local.get 0
      i32.load offset=4
      local.tee 5
      local.get 4
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 4
          local.get 5
          i32.const 8
          i32.sub
          call $fn_209
          local.tee 5
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=8
        drop
        local.get 0
        i32.load
        local.set 6
      end
      local.get 0
      local.get 4
      i32.store offset=4
      local.get 6
      call $free
      local.get 0
      i32.const 0
      i32.store offset=8
      local.get 0
      i64.const 0
      i64.store align=4
      i32.const 0
      local.set 5
    end
    block  ;; label = @1
      local.get 3
      i32.const 536870912
      i32.ge_u
      br_if 0 (;@1;)
      i32.const 536870911
      local.get 5
      i32.const 2
      i32.shr_s
      local.tee 6
      local.get 3
      local.get 3
      local.get 6
      i32.lt_u
      select
      local.get 5
      i32.const 2147483640
      i32.ge_u
      select
      local.tee 3
      i32.const 536870912
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      i32.const 3
      i32.shl
      local.tee 3
      call $allocate_or_abort_207
      local.tee 4
      i32.store offset=4
      local.get 0
      local.get 4
      i32.store
      local.get 0
      local.get 3
      local.get 4
      i32.add
      i32.store offset=8
      local.get 1
      local.get 2
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.const 1853300
            i32.eq
            br_if 0 (;@4;)
            local.get 3
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 4
          local.get 3
          i32.store
          local.get 4
          local.get 1
          i32.load offset=4
          i32.store offset=4
          local.get 4
          i32.const 8
          i32.add
          local.set 4
          local.get 1
          i32.const 8
          i32.add
          local.tee 1
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 4
      i32.store offset=4
      return
    end
    call $fn_225
    unreachable)
  ;; Function 5091
  ;; Public source: skia::textlayout::TextShadow::operator!=(skia::textlayout::TextShadow const&) const | modules/skparagraph/src/TextShadow.cpp | match: exact
  (func $fn_5091 (type 3) (param i32 i32) (result i32)
    (local i32)
    i32.const 1
    local.set 2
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
      f64.load offset=16
      local.get 1
      f64.load offset=16
      f64.ne
      local.set 2
    end
    local.get 2)
  ;; Function 5092
  ;; Public source: SkBlenderBase::affectsTransparentBlack() const | src/core/SkBlendModeBlender.cpp | match: exact
  (func $fn_5092 (type 1) (param i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i32.const 8
    i32.add
    local.get 0
    local.get 0
    i32.load
    i32.load offset=28
    call_indirect (type 2)
    block (result i32)  ;; label = @1
      i32.const 1
      local.get 1
      i32.load8_u offset=12
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      drop
      i32.const 0
      local.get 1
      i32.load offset=8
      local.get 1
      i32.const 4
      i32.add
      local.get 1
      call $fn_1497
      i32.eqz
      br_if 0 (;@1;)
      drop
      i32.const 1
      local.get 1
      i32.load
      local.tee 0
      i32.const 7
      i32.gt_u
      br_if 0 (;@1;)
      drop
      i32.const 117
      local.get 0
      i32.shr_u
    end
    local.get 1
    i32.const 16
    i32.add
    global.set 0
    i32.const 1
    i32.and)
  ;; Function 5093
  (func $fn_5093 (type 1) (param i32) (result i32)
    (local i32)
    block  ;; label = @1
      block (result i32)  ;; label = @2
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
                                                            block  ;; label = @29
                                                              block  ;; label = @30
                                                                block  ;; label = @31
                                                                  local.get 0
                                                                  br_table 0 (;@31;) 1 (;@30;) 2 (;@29;) 3 (;@28;) 4 (;@27;) 5 (;@26;) 6 (;@25;) 7 (;@24;) 8 (;@23;) 9 (;@22;) 10 (;@21;) 11 (;@20;) 12 (;@19;) 13 (;@18;) 14 (;@17;) 15 (;@16;) 16 (;@15;) 17 (;@14;) 18 (;@13;) 19 (;@12;) 20 (;@11;) 21 (;@10;) 22 (;@9;) 23 (;@8;) 24 (;@7;) 25 (;@6;) 26 (;@5;) 27 (;@4;) 28 (;@3;) 30 (;@1;)
                                                                end
                                                                i32.const 1855936
                                                                i32.atomic.load8_u
                                                                i32.const 1
                                                                i32.and
                                                                if  ;; label = @31
                                                                  i32.const 1855924
                                                                  return
                                                                end
                                                                i32.const 1855936
                                                                call $fn_215
                                                                i32.eqz
                                                                if  ;; label = @31
                                                                  i32.const 1855924
                                                                  return
                                                                end
                                                                i32.const 1855924
                                                                local.tee 1
                                                                i64.const 1
                                                                i64.store offset=4 align=4
                                                                i32.const 1855924
                                                                i32.const 943360
                                                                i32.store
                                                                i32.const 1855936
                                                                br 28 (;@2;)
                                                              end
                                                              i32.const 1855952
                                                              i32.atomic.load8_u
                                                              i32.const 1
                                                              i32.and
                                                              if  ;; label = @30
                                                                i32.const 1855940
                                                                return
                                                              end
                                                              i32.const 1855952
                                                              call $fn_215
                                                              i32.eqz
                                                              if  ;; label = @30
                                                                i32.const 1855940
                                                                return
                                                              end
                                                              i32.const 1855940
                                                              local.tee 1
                                                              i64.const 4294967297
                                                              i64.store offset=4 align=4
                                                              i32.const 1855940
                                                              i32.const 943360
                                                              i32.store
                                                              i32.const 1855952
                                                              br 27 (;@2;)
                                                            end
                                                            i32.const 1855968
                                                            i32.atomic.load8_u
                                                            i32.const 1
                                                            i32.and
                                                            if  ;; label = @29
                                                              i32.const 1855956
                                                              return
                                                            end
                                                            i32.const 1855968
                                                            call $fn_215
                                                            i32.eqz
                                                            if  ;; label = @29
                                                              i32.const 1855956
                                                              return
                                                            end
                                                            i32.const 1855956
                                                            local.tee 1
                                                            i64.const 8589934593
                                                            i64.store offset=4 align=4
                                                            i32.const 1855956
                                                            i32.const 943360
                                                            i32.store
                                                            i32.const 1855968
                                                            br 26 (;@2;)
                                                          end
                                                          i32.const 1855984
                                                          i32.atomic.load8_u
                                                          i32.const 1
                                                          i32.and
                                                          if  ;; label = @28
                                                            i32.const 1855972
                                                            return
                                                          end
                                                          i32.const 1855984
                                                          call $fn_215
                                                          i32.eqz
                                                          if  ;; label = @28
                                                            i32.const 1855972
                                                            return
                                                          end
                                                          i32.const 1855972
                                                          local.tee 1
                                                          i64.const 12884901889
                                                          i64.store offset=4 align=4
                                                          i32.const 1855972
                                                          i32.const 943360
                                                          i32.store
                                                          i32.const 1855984
                                                          br 25 (;@2;)
                                                        end
                                                        i32.const 1856000
                                                        i32.atomic.load8_u
                                                        i32.const 1
                                                        i32.and
                                                        if  ;; label = @27
                                                          i32.const 1855988
                                                          return
                                                        end
                                                        i32.const 1856000
                                                        call $fn_215
                                                        i32.eqz
                                                        if  ;; label = @27
                                                          i32.const 1855988
                                                          return
                                                        end
                                                        i32.const 1855988
                                                        local.tee 1
                                                        i64.const 17179869185
                                                        i64.store offset=4 align=4
                                                        i32.const 1855988
                                                        i32.const 943360
                                                        i32.store
                                                        i32.const 1856000
                                                        br 24 (;@2;)
                                                      end
                                                      i32.const 1856016
                                                      i32.atomic.load8_u
                                                      i32.const 1
                                                      i32.and
                                                      if  ;; label = @26
                                                        i32.const 1856004
                                                        return
                                                      end
                                                      i32.const 1856016
                                                      call $fn_215
                                                      i32.eqz
                                                      if  ;; label = @26
                                                        i32.const 1856004
                                                        return
                                                      end
                                                      i32.const 1856004
                                                      local.tee 1
                                                      i64.const 21474836481
                                                      i64.store offset=4 align=4
                                                      i32.const 1856004
                                                      i32.const 943360
                                                      i32.store
                                                      i32.const 1856016
                                                      br 23 (;@2;)
                                                    end
                                                    i32.const 1856032
                                                    i32.atomic.load8_u
                                                    i32.const 1
                                                    i32.and
                                                    if  ;; label = @25
                                                      i32.const 1856020
                                                      return
                                                    end
                                                    i32.const 1856032
                                                    call $fn_215
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      i32.const 1856020
                                                      return
                                                    end
                                                    i32.const 1856020
                                                    local.tee 1
                                                    i64.const 25769803777
                                                    i64.store offset=4 align=4
                                                    i32.const 1856020
                                                    i32.const 943360
                                                    i32.store
                                                    i32.const 1856032
                                                    br 22 (;@2;)
                                                  end
                                                  i32.const 1856048
                                                  i32.atomic.load8_u
                                                  i32.const 1
                                                  i32.and
                                                  if  ;; label = @24
                                                    i32.const 1856036
                                                    return
                                                  end
                                                  i32.const 1856048
                                                  call $fn_215
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    i32.const 1856036
                                                    return
                                                  end
                                                  i32.const 1856036
                                                  local.tee 1
                                                  i64.const 30064771073
                                                  i64.store offset=4 align=4
                                                  i32.const 1856036
                                                  i32.const 943360
                                                  i32.store
                                                  i32.const 1856048
                                                  br 21 (;@2;)
                                                end
                                                i32.const 1856064
                                                i32.atomic.load8_u
                                                i32.const 1
                                                i32.and
                                                if  ;; label = @23
                                                  i32.const 1856052
                                                  return
                                                end
                                                i32.const 1856064
                                                call $fn_215
                                                i32.eqz
                                                if  ;; label = @23
                                                  i32.const 1856052
                                                  return
                                                end
                                                i32.const 1856052
                                                local.tee 1
                                                i64.const 34359738369
                                                i64.store offset=4 align=4
                                                i32.const 1856052
                                                i32.const 943360
                                                i32.store
                                                i32.const 1856064
                                                br 20 (;@2;)
                                              end
                                              i32.const 1856080
                                              i32.atomic.load8_u
                                              i32.const 1
                                              i32.and
                                              if  ;; label = @22
                                                i32.const 1856068
                                                return
                                              end
                                              i32.const 1856080
                                              call $fn_215
                                              i32.eqz
                                              if  ;; label = @22
                                                i32.const 1856068
                                                return
                                              end
                                              i32.const 1856068
                                              local.tee 1
                                              i64.const 38654705665
                                              i64.store offset=4 align=4
                                              i32.const 1856068
                                              i32.const 943360
                                              i32.store
                                              i32.const 1856080
                                              br 19 (;@2;)
                                            end
                                            i32.const 1856096
                                            i32.atomic.load8_u
                                            i32.const 1
                                            i32.and
                                            if  ;; label = @21
                                              i32.const 1856084
                                              return
                                            end
                                            i32.const 1856096
                                            call $fn_215
                                            i32.eqz
                                            if  ;; label = @21
                                              i32.const 1856084
                                              return
                                            end
                                            i32.const 1856084
                                            local.tee 1
                                            i64.const 42949672961
                                            i64.store offset=4 align=4
                                            i32.const 1856084
                                            i32.const 943360
                                            i32.store
                                            i32.const 1856096
                                            br 18 (;@2;)
                                          end
                                          i32.const 1856112
                                          i32.atomic.load8_u
                                          i32.const 1
                                          i32.and
                                          if  ;; label = @20
                                            i32.const 1856100
                                            return
                                          end
                                          i32.const 1856112
                                          call $fn_215
                                          i32.eqz
                                          if  ;; label = @20
                                            i32.const 1856100
                                            return
                                          end
                                          i32.const 1856100
                                          local.tee 1
                                          i64.const 47244640257
                                          i64.store offset=4 align=4
                                          i32.const 1856100
                                          i32.const 943360
                                          i32.store
                                          i32.const 1856112
                                          br 17 (;@2;)
                                        end
                                        i32.const 1856128
                                        i32.atomic.load8_u
                                        i32.const 1
                                        i32.and
                                        if  ;; label = @19
                                          i32.const 1856116
                                          return
                                        end
                                        i32.const 1856128
                                        call $fn_215
                                        i32.eqz
                                        if  ;; label = @19
                                          i32.const 1856116
                                          return
                                        end
                                        i32.const 1856116
                                        local.tee 1
                                        i64.const 51539607553
                                        i64.store offset=4 align=4
                                        i32.const 1856116
                                        i32.const 943360
                                        i32.store
                                        i32.const 1856128
                                        br 16 (;@2;)
                                      end
                                      i32.const 1856144
                                      i32.atomic.load8_u
                                      i32.const 1
                                      i32.and
                                      if  ;; label = @18
                                        i32.const 1856132
                                        return
                                      end
                                      i32.const 1856144
                                      call $fn_215
                                      i32.eqz
                                      if  ;; label = @18
                                        i32.const 1856132
                                        return
                                      end
                                      i32.const 1856132
                                      local.tee 1
                                      i64.const 55834574849
                                      i64.store offset=4 align=4
                                      i32.const 1856132
                                      i32.const 943360
                                      i32.store
                                      i32.const 1856144
                                      br 15 (;@2;)
                                    end
                                    i32.const 1856160
                                    i32.atomic.load8_u
                                    i32.const 1
                                    i32.and
                                    if  ;; label = @17
                                      i32.const 1856148
                                      return
                                    end
                                    i32.const 1856160
                                    call $fn_215
                                    i32.eqz
                                    if  ;; label = @17
                                      i32.const 1856148
                                      return
                                    end
                                    i32.const 1856148
                                    local.tee 1
                                    i64.const 60129542145
                                    i64.store offset=4 align=4
                                    i32.const 1856148
                                    i32.const 943360
                                    i32.store
                                    i32.const 1856160
                                    br 14 (;@2;)
                                  end
                                  i32.const 1856176
                                  i32.atomic.load8_u
                                  i32.const 1
                                  i32.and
                                  if  ;; label = @16
                                    i32.const 1856164
                                    return
                                  end
                                  i32.const 1856176
                                  call $fn_215
                                  i32.eqz
                                  if  ;; label = @16
                                    i32.const 1856164
                                    return
                                  end
                                  i32.const 1856164
                                  local.tee 1
                                  i64.const 64424509441
                                  i64.store offset=4 align=4
                                  i32.const 1856164
                                  i32.const 943360
                                  i32.store
                                  i32.const 1856176
                                  br 13 (;@2;)
                                end
                                i32.const 1856192
                                i32.atomic.load8_u
                                i32.const 1
                                i32.and
                                if  ;; label = @15
                                  i32.const 1856180
                                  return
                                end
                                i32.const 1856192
                                call $fn_215
                                i32.eqz
                                if  ;; label = @15
                                  i32.const 1856180
                                  return
                                end
                                i32.const 1856180
                                local.tee 1
                                i64.const 68719476737
                                i64.store offset=4 align=4
                                i32.const 1856180
                                i32.const 943360
                                i32.store
                                i32.const 1856192
                                br 12 (;@2;)
                              end
                              i32.const 1856208
                              i32.atomic.load8_u
                              i32.const 1
                              i32.and
                              if  ;; label = @14
                                i32.const 1856196
                                return
                              end
                              i32.const 1856208
                              call $fn_215
                              i32.eqz
                              if  ;; label = @14
                                i32.const 1856196
                                return
                              end
                              i32.const 1856196
                              local.tee 1
                              i64.const 73014444033
                              i64.store offset=4 align=4
                              i32.const 1856196
                              i32.const 943360
                              i32.store
                              i32.const 1856208
                              br 11 (;@2;)
                            end
                            i32.const 1856224
                            i32.atomic.load8_u
                            i32.const 1
                            i32.and
                            if  ;; label = @13
                              i32.const 1856212
                              return
                            end
                            i32.const 1856224
                            call $fn_215
                            i32.eqz
                            if  ;; label = @13
                              i32.const 1856212
                              return
                            end
                            i32.const 1856212
                            local.tee 1
                            i64.const 77309411329
                            i64.store offset=4 align=4
                            i32.const 1856212
                            i32.const 943360
                            i32.store
                            i32.const 1856224
                            br 10 (;@2;)
                          end
                          i32.const 1856240
                          i32.atomic.load8_u
                          i32.const 1
                          i32.and
                          if  ;; label = @12
                            i32.const 1856228
                            return
                          end
                          i32.const 1856240
                          call $fn_215
                          i32.eqz
                          if  ;; label = @12
                            i32.const 1856228
                            return
                          end
                          i32.const 1856228
                          local.tee 1
                          i64.const 81604378625
                          i64.store offset=4 align=4
                          i32.const 1856228
                          i32.const 943360
                          i32.store
                          i32.const 1856240
                          br 9 (;@2;)
                        end
                        i32.const 1856256
                        i32.atomic.load8_u
                        i32.const 1
                        i32.and
                        if  ;; label = @11
                          i32.const 1856244
                          return
                        end
                        i32.const 1856256
                        call $fn_215
                        i32.eqz
                        if  ;; label = @11
                          i32.const 1856244
                          return
                        end
                        i32.const 1856244
                        local.tee 1
                        i64.const 85899345921
                        i64.store offset=4 align=4
                        i32.const 1856244
                        i32.const 943360
                        i32.store
                        i32.const 1856256
                        br 8 (;@2;)
                      end
                      i32.const 1856272
                      i32.atomic.load8_u
                      i32.const 1
                      i32.and
                      if  ;; label = @10
                        i32.const 1856260
                        return
                      end
                      i32.const 1856272
                      call $fn_215
                      i32.eqz
                      if  ;; label = @10
                        i32.const 1856260
                        return
                      end
                      i32.const 1856260
                      local.tee 1
                      i64.const 90194313217
                      i64.store offset=4 align=4
                      i32.const 1856260
                      i32.const 943360
                      i32.store
                      i32.const 1856272
                      br 7 (;@2;)
                    end
                    i32.const 1856288
                    i32.atomic.load8_u
                    i32.const 1
                    i32.and
                    if  ;; label = @9
                      i32.const 1856276
                      return
                    end
                    i32.const 1856288
                    call $fn_215
                    i32.eqz
                    if  ;; label = @9
                      i32.const 1856276
                      return
                    end
                    i32.const 1856276
                    local.tee 1
                    i64.const 94489280513
                    i64.store offset=4 align=4
                    i32.const 1856276
                    i32.const 943360
                    i32.store
                    i32.const 1856288
                    br 6 (;@2;)
                  end
                  i32.const 1856304
                  i32.atomic.load8_u
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    i32.const 1856292
                    return
                  end
                  i32.const 1856304
                  call $fn_215
                  i32.eqz
                  if  ;; label = @8
                    i32.const 1856292
                    return
                  end
                  i32.const 1856292
                  local.tee 1
                  i64.const 98784247809
                  i64.store offset=4 align=4
                  i32.const 1856292
                  i32.const 943360
                  i32.store
                  i32.const 1856304
                  br 5 (;@2;)
                end
                i32.const 1856320
                i32.atomic.load8_u
                i32.const 1
                i32.and
                if  ;; label = @7
                  i32.const 1856308
                  return
                end
                i32.const 1856320
                call $fn_215
                i32.eqz
                if  ;; label = @7
                  i32.const 1856308
                  return
                end
                i32.const 1856308
                local.tee 1
                i64.const 103079215105
                i64.store offset=4 align=4
                i32.const 1856308
                i32.const 943360
                i32.store
                i32.const 1856320
                br 4 (;@2;)
              end
              i32.const 1856336
              i32.atomic.load8_u
              i32.const 1
              i32.and
              if  ;; label = @6
                i32.const 1856324
                return
              end
              i32.const 1856336
              call $fn_215
              i32.eqz
              if  ;; label = @6
                i32.const 1856324
                return
              end
              i32.const 1856324
              local.tee 1
              i64.const 107374182401
              i64.store offset=4 align=4
              i32.const 1856324
              i32.const 943360
              i32.store
              i32.const 1856336
              br 3 (;@2;)
            end
            i32.const 1856352
            i32.atomic.load8_u
            i32.const 1
            i32.and
            if  ;; label = @5
              i32.const 1856340
              return
            end
            i32.const 1856352
            call $fn_215
            i32.eqz
            if  ;; label = @5
              i32.const 1856340
              return
            end
            i32.const 1856340
            local.tee 1
            i64.const 111669149697
            i64.store offset=4 align=4
            i32.const 1856340
            i32.const 943360
            i32.store
            i32.const 1856352
            br 2 (;@2;)
          end
          i32.const 1856368
          i32.atomic.load8_u
          i32.const 1
          i32.and
          if  ;; label = @4
            i32.const 1856356
            return
          end
          i32.const 1856368
          call $fn_215
          i32.eqz
          if  ;; label = @4
            i32.const 1856356
            return
          end
          i32.const 1856356
          local.tee 1
          i64.const 115964116993
          i64.store offset=4 align=4
          i32.const 1856356
          i32.const 943360
          i32.store
          i32.const 1856368
          br 1 (;@2;)
        end
        i32.const 1856384
        i32.atomic.load8_u
        i32.const 1
        i32.and
        if  ;; label = @3
          i32.const 1856372
          return
        end
        i32.const 1856384
        call $fn_215
        i32.eqz
        if  ;; label = @3
          i32.const 1856372
          return
        end
        i32.const 1856372
        local.tee 1
        i64.const 120259084289
        i64.store offset=4 align=4
        i32.const 1856372
        i32.const 943360
        i32.store
        i32.const 1856384
      end
      i32.const 257
      i32.store16 align=1
    end
    local.get 1)
  ;; Function 5094
  ;; Public source: SkImageGenerator::~SkImageGenerator() | match: likely
  ;; Initial table slot: 3723, 3731
  (func $fn_5094 (type 0) (param i32)
    local.get 0
    i32.const 943316
    i32.store
    local.get 0
    i32.const 4
    i32.add
    call $fn_211
    drop
    local.get 0
    call $free)
  ;; Function 5095
  (func $fn_5095 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 10
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=97
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=40
        local.tee 4
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 0
          i32.load
          local.tee 1
          i32.const 3
          i32.and
          i32.eqz
          local.get 0
          i32.load offset=4
          local.tee 2
          local.get 1
          i32.sub
          i32.const 3
          i32.gt_u
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.store8 offset=97
            local.get 0
            local.get 2
            i32.store
            br 3 (;@1;)
          end
          local.get 1
          i32.load
          local.set 3
          local.get 0
          local.get 1
          i32.const 4
          i32.add
          local.tee 1
          i32.store
          local.get 3
          i32.eqz
          br_if 2 (;@1;)
          local.get 3
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.store8 offset=97
            local.get 0
            local.get 2
            i32.store
            br 3 (;@1;)
          end
          local.get 4
          local.get 3
          i32.const 1
          i32.sub
          local.tee 3
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.store8 offset=97
            local.get 0
            local.get 2
            i32.store
            br 3 (;@1;)
          end
          local.get 0
          i32.load offset=36
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 3
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=4
        local.tee 1
        local.get 0
        i32.load
        local.tee 2
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.store8 offset=97
          br 2 (;@1;)
        end
        local.get 2
        i32.const 3
        i32.and
        i32.eqz
        local.get 1
        local.get 2
        i32.sub
        i32.const 3
        i32.gt_u
        i32.and
        local.set 3
        block  ;; label = @3
          local.get 2
          i32.load8_u
          if  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.const 1
                i32.store8 offset=97
                local.get 0
                local.get 1
                i32.store
                i32.const 0
                local.set 1
                br 1 (;@5;)
              end
              local.get 2
              i32.load
              local.set 1
              local.get 0
              local.get 2
              i32.const 4
              i32.add
              i32.store
            end
            local.get 0
            i32.load8_u offset=97
            local.set 2
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i32.const 1
                  i32.add
                  i64.extend_i32_u
                  local.tee 13
                  i32.wrap_i64
                  local.tee 3
                  local.get 3
                  i32.const 3
                  i32.add
                  i32.const -4
                  i32.and
                  local.tee 4
                  i32.le_u
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const 1
                  i32.and
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=4
                  local.set 2
                  br 1 (;@6;)
                end
                local.get 2
                i32.const 1
                i32.and
                local.tee 6
                local.get 0
                i32.load
                local.tee 3
                i32.const 3
                i32.and
                i32.eqz
                local.get 4
                local.get 0
                i32.load offset=4
                local.tee 2
                local.get 3
                i32.sub
                i32.le_u
                i32.and
                i32.or
                i32.eqz
                br_if 0 (;@6;)
                local.get 6
                if  ;; label = @7
                  i32.const 0
                  local.set 3
                  br 4 (;@3;)
                end
                local.get 0
                local.get 3
                local.get 4
                i32.add
                i32.store
                local.get 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                local.get 3
                i32.add
                i32.load8_u
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 0
              i32.const 1
              i32.store8 offset=97
              local.get 0
              local.get 2
              i32.store
              i32.const 0
              local.set 3
              br 2 (;@3;)
            end
            block (result i32)  ;; label = @5
              local.get 3
              local.set 4
              call $via_picture_serialize_5158
              i32.const 0
              i32.const 1855888
              i32.load
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              drop
              i32.const 1854864
              local.tee 5
              local.get 1
              i32.const 3
              i32.shl
              i32.add
              local.set 2
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  local.get 1
                  i32.const 1
                  i32.shr_u
                  local.tee 3
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 6
                  i32.load
                  local.tee 7
                  local.get 4
                  call $fn_235
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 6
                    i32.const 8
                    i32.add
                    local.set 5
                    local.get 1
                    local.get 3
                    i32.const -1
                    i32.xor
                    i32.add
                    local.set 1
                    br 1 (;@7;)
                  end
                  local.get 4
                  local.get 7
                  call $fn_235
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 6
                    local.set 2
                    local.get 3
                    local.set 1
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.const 1
                  i32.ne
                  if  ;; label = @8
                    loop  ;; label = @9
                      local.get 5
                      local.get 3
                      i32.const 1
                      i32.shr_u
                      local.tee 1
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 7
                      i32.const 8
                      i32.add
                      local.get 5
                      local.get 7
                      i32.load
                      local.get 4
                      call $fn_235
                      i32.const 0
                      i32.lt_s
                      local.tee 7
                      select
                      local.set 5
                      local.get 3
                      local.get 1
                      i32.const -1
                      i32.xor
                      i32.add
                      local.get 1
                      local.get 7
                      select
                      local.tee 3
                      br_if 0 (;@9;)
                    end
                  end
                  block  ;; label = @8
                    local.get 6
                    i32.const 8
                    i32.add
                    local.tee 1
                    local.get 2
                    i32.eq
                    if  ;; label = @9
                      local.get 2
                      local.set 1
                      br 1 (;@8;)
                    end
                    local.get 2
                    local.get 1
                    i32.sub
                    i32.const 3
                    i32.shr_s
                    local.set 3
                    loop  ;; label = @9
                      local.get 1
                      local.get 1
                      local.get 3
                      i32.const 1
                      i32.shr_u
                      local.tee 2
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 1
                      i32.const 8
                      i32.add
                      local.get 4
                      local.get 1
                      i32.load
                      call $fn_235
                      i32.const 0
                      i32.lt_s
                      local.tee 6
                      select
                      local.set 1
                      local.get 2
                      local.get 3
                      local.get 2
                      i32.const -1
                      i32.xor
                      i32.add
                      local.get 6
                      select
                      local.tee 3
                      br_if 0 (;@9;)
                    end
                  end
                  i32.const 0
                  local.get 1
                  local.get 5
                  i32.eq
                  br_if 2 (;@5;)
                  drop
                  local.get 5
                  i32.load offset=4
                  br 2 (;@5;)
                end
                local.get 1
                br_if 0 (;@6;)
              end
              i32.const 0
            end
            local.set 3
            local.get 0
            i32.const 12
            i32.add
            local.set 5
            local.get 0
            i32.load offset=16
            local.tee 1
            i32.const 3
            i32.mul
            local.get 0
            i32.load offset=12
            local.tee 2
            i32.const 2
            i32.shl
            i32.le_s
            if  ;; label = @5
              local.get 5
              i32.const 4
              local.get 1
              i32.const 1
              i32.shl
              local.get 1
              i32.const 0
              i32.le_s
              select
              call $fn_2012
              local.get 0
              i32.load offset=16
              local.set 1
            end
            local.get 1
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
            i32.const 1
            local.get 2
            i32.const 1
            i32.add
            local.tee 7
            i32.const 16
            i32.shr_u
            local.get 7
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
            local.tee 9
            local.get 1
            i32.const 1
            i32.sub
            i32.and
            local.set 2
            local.get 0
            i32.load offset=20
            local.set 11
            i32.const 0
            local.set 6
            loop  ;; label = @5
              local.get 11
              local.get 2
              i32.const 12
              i32.mul
              i32.add
              local.tee 4
              i32.load
              local.tee 12
              i32.eqz
              if  ;; label = @6
                local.get 4
                local.get 3
                i32.store offset=8
                local.get 4
                local.get 7
                i32.store offset=4
                local.get 4
                local.get 9
                i32.store
                local.get 5
                local.get 5
                i32.load
                i32.const 1
                i32.add
                i32.store
                br 3 (;@3;)
              end
              block  ;; label = @6
                local.get 9
                local.get 12
                i32.ne
                br_if 0 (;@6;)
                local.get 7
                local.get 4
                i32.load offset=4
                i32.ne
                br_if 0 (;@6;)
                local.get 4
                local.get 9
                i32.store
                local.get 4
                local.get 3
                i32.store offset=8
                br 3 (;@3;)
              end
              local.get 2
              local.get 1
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
              local.get 1
              i32.ne
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 3
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.store8 offset=97
            local.get 0
            local.get 1
            i32.store
            br 3 (;@1;)
          end
          local.get 2
          i32.load
          local.set 1
          local.get 0
          local.get 2
          i32.const 4
          i32.add
          i32.store
          local.get 1
          i32.const 256
          i32.lt_u
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=16
          local.tee 4
          i32.const 0
          i32.le_s
          if  ;; label = @4
            i32.const 0
            local.set 3
            br 1 (;@3;)
          end
          i32.const 1
          local.get 1
          i32.const 8
          i32.shr_u
          local.tee 5
          local.get 1
          i32.const 24
          i32.shr_u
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
          local.tee 7
          local.get 4
          i32.const 1
          i32.sub
          i32.and
          local.set 2
          local.get 0
          i32.load offset=20
          local.set 9
          loop  ;; label = @4
            local.get 9
            local.get 2
            i32.const 12
            i32.mul
            i32.add
            local.tee 1
            i32.load
            local.tee 3
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 3
              br 2 (;@3;)
            end
            block  ;; label = @5
              local.get 3
              local.get 7
              i32.eq
              if  ;; label = @6
                local.get 5
                local.get 1
                i32.load offset=4
                i32.eq
                br_if 1 (;@5;)
              end
              i32.const 0
              local.set 3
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
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
          end
          local.get 1
          i32.load offset=8
          local.set 3
        end
        local.get 0
        i32.load8_u offset=97
        local.set 1
        block  ;; label = @3
          local.get 3
          br_if 0 (;@3;)
          local.get 1
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          local.get 0
          i32.const 1
          i32.store8 offset=97
          local.get 0
          local.get 0
          i32.load offset=4
          i32.store
          br 2 (;@1;)
        end
        local.get 3
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.const 1
        i32.and
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=4
        local.set 2
        local.get 0
        i32.load
        local.set 1
      end
      block  ;; label = @2
        local.get 1
        i32.const 3
        i32.and
        i32.const 0
        i32.ne
        local.get 2
        local.get 1
        i32.sub
        i32.const 4
        i32.lt_u
        i32.or
        local.tee 4
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.store8 offset=97
          local.get 0
          local.get 2
          i32.store
          local.get 2
          local.set 1
          br 1 (;@2;)
        end
        local.get 1
        i32.load
        local.set 8
        local.get 0
        local.get 1
        i32.const 4
        i32.add
        local.tee 1
        i32.store
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            if  ;; label = @5
              local.get 0
              i32.load offset=8
              local.set 4
              local.get 10
              i32.const 12
              i32.add
              local.get 0
              local.get 3
              call_indirect (type 2)
              local.get 10
              i32.load offset=12
              local.set 2
              local.get 0
              i32.load8_u offset=97
              local.set 3
              local.get 8
              local.get 4
              local.get 0
              i32.load
              i32.add
              local.get 1
              local.get 0
              i32.load offset=8
              i32.add
              i32.sub
              i32.eq
              br_if 1 (;@4;)
              local.get 3
              i32.const 1
              i32.and
              br_if 3 (;@2;)
              local.get 0
              i32.const 1
              i32.store8 offset=97
              local.get 0
              local.get 0
              i32.load offset=4
              i32.store
              br 3 (;@2;)
            end
            local.get 8
            i32.const 3
            i32.add
            i32.const -4
            i32.and
            local.tee 3
            local.get 8
            i32.ge_u
            local.get 4
            i32.or
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            i32.const 3
            i32.and
            i32.eqz
            local.get 3
            local.get 2
            local.get 1
            i32.sub
            i32.le_u
            i32.and
            local.get 4
            i32.or
            i32.eqz
            br_if 1 (;@3;)
            i32.const 0
            local.set 8
            local.get 4
            br_if 3 (;@1;)
            local.get 0
            local.get 1
            local.get 3
            i32.add
            i32.store
            br 3 (;@1;)
          end
          local.get 3
          i32.const 1
          i32.and
          br_if 1 (;@2;)
          local.get 2
          local.set 8
          br 2 (;@1;)
        end
        local.get 0
        i32.const 1
        i32.store8 offset=97
        local.get 0
        local.get 2
        i32.store
        i32.const 0
        local.set 8
        br 1 (;@1;)
      end
      i32.const 0
      local.set 8
      local.get 2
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
    local.get 10
    i32.const 16
    i32.add
    global.set 0
    local.get 8)
  ;; Function 5096
  (func $fn_5096 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 v128)
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=97
      if  ;; label = @2
        i32.const 1
        local.set 7
        br 1 (;@1;)
      end
      local.get 1
      local.set 11
      local.get 0
      i32.load
      local.tee 1
      local.set 3
      local.get 0
      i32.load offset=4
      local.get 1
      i32.sub
      local.set 1
      global.get 0
      i32.const -64
      i32.add
      local.tee 2
      global.set 0
      local.get 2
      local.get 3
      i32.store offset=36
      local.get 2
      local.get 3
      i32.store offset=32
      local.get 2
      i32.const 1
      i32.store8 offset=44
      local.get 2
      local.get 1
      local.get 3
      i32.add
      i32.store offset=40
      local.get 2
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=8 align=8
      local.get 2
      i32.const -1
      i32.store offset=24
      block  ;; label = @2
        local.get 2
        i32.const 32
        i32.add
        local.tee 7
        local.get 2
        i32.const 4
        i32.add
        i32.const 4
        call $fn_1141
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=4
        local.tee 1
        i32.const -1
        i32.lt_s
        br_if 0 (;@2;)
        block  ;; label = @3
          block (result i32)  ;; label = @4
            i32.const -1
            local.get 1
            i32.const 0
            i32.lt_s
            br_if 0 (;@4;)
            drop
            local.get 7
            local.get 2
            i32.const 8
            i32.add
            i32.const 16
            call $fn_1141
            i32.eqz
            br_if 2 (;@2;)
            local.get 2
            i64.load32_s offset=16
            local.get 2
            i64.load32_s offset=8
            i64.sub
            local.tee 18
            i64.const 0
            i64.le_s
            br_if 2 (;@2;)
            local.get 2
            i64.load32_s offset=20
            local.get 2
            i64.load32_s offset=12
            i64.sub
            local.tee 17
            i64.const 0
            i64.le_s
            br_if 2 (;@2;)
            local.get 17
            local.get 18
            i64.or
            i64.const 2147483647
            i64.gt_u
            br_if 2 (;@2;)
            i32.const 0
            local.get 2
            i32.load offset=4
            i32.eqz
            br_if 0 (;@4;)
            drop
            local.get 7
            local.get 2
            i32.const 48
            i32.add
            i32.const 4
            call $fn_1141
            i32.eqz
            br_if 1 (;@3;)
            local.get 7
            local.get 2
            i32.const 4
            call $fn_1141
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=40
            local.get 2
            i32.load offset=36
            local.tee 1
            i32.sub
            local.get 2
            i32.load offset=4
            local.tee 4
            i32.const 2
            i32.shl
            i32.lt_u
            br_if 1 (;@3;)
            local.get 3
            local.get 1
            local.get 2
            i32.load offset=32
            i32.sub
            i32.add
            local.set 1
            local.get 2
            i32.load offset=48
            local.set 9
            local.get 2
            i32.load
            local.set 12
            global.get 0
            i32.const 32
            i32.sub
            local.tee 5
            global.set 0
            block  ;; label = @5
              local.get 9
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 12
              i32.const 2
              i32.lt_s
              br_if 0 (;@5;)
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              local.get 12
              i64.extend_i32_u
              local.tee 19
              local.get 9
              i64.extend_i32_u
              local.tee 17
              local.get 9
              i32.const 2
              i32.add
              i64.extend_i32_s
              i64.add
              local.tee 20
              i64.extend32_s
              local.get 17
              i64.add
              local.tee 21
              i64.extend32_s
              i64.add
              local.tee 18
              i64.extend32_s
              local.get 19
              i64.add
              local.tee 17
              i64x2.splat
              local.get 18
              i64x2.replace_lane 1
              v128.const i32x4 0x80000000 0xffffffff 0x80000000 0xffffffff
              i64x2.add
              local.tee 22
              i64x2.extract_lane 0
              i64.const -4294967296
              i64.lt_u
              select
              i64.const -1
              i64.const 0
              local.get 22
              i64x2.extract_lane 1
              i64.const -4294967296
              i64.lt_u
              select
              i64x2.replace_lane 1
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              local.get 21
              i64x2.splat
              local.get 20
              i64x2.replace_lane 1
              v128.const i32x4 0x80000000 0xffffffff 0x80000000 0xffffffff
              i64x2.add
              local.tee 22
              i64x2.extract_lane 0
              i64.const -4294967296
              i64.lt_u
              select
              i64.const -1
              i64.const 0
              local.get 22
              i64x2.extract_lane 1
              i64.const -4294967296
              i64.lt_u
              select
              i64x2.replace_lane 1
              i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
              v128.any_true
              br_if 0 (;@5;)
              local.get 4
              local.get 17
              i32.wrap_i64
              i32.ne
              br_if 0 (;@5;)
              local.get 9
              i32.const 2147483645
              i32.gt_u
              br_if 0 (;@5;)
              local.get 1
              local.get 4
              i32.const 2
              i32.shl
              i32.add
              local.tee 15
              i32.const 4
              i32.sub
              i32.load
              i32.const 2147483647
              i32.ne
              br_if 0 (;@5;)
              local.get 15
              i32.const 8
              i32.sub
              i32.load
              i32.const 2147483647
              i32.ne
              br_if 0 (;@5;)
              local.get 5
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=16 align=8
              local.get 5
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=8
              local.get 5
              local.get 1
              i32.load
              local.tee 10
              i32.store offset=4
              local.get 10
              i32.const 2147483647
              i32.eq
              br_if 0 (;@5;)
              local.get 10
              local.get 2
              i32.load offset=12
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              i32.const 4
              i32.add
              local.set 3
              i32.const 1
              local.set 6
              block  ;; label = @6
                loop  ;; label = @7
                  local.get 9
                  i32.const 0
                  i32.le_s
                  br_if 2 (;@5;)
                  local.get 5
                  local.get 3
                  i32.load
                  local.tee 1
                  i32.store offset=12
                  local.get 1
                  i32.const 2147483647
                  i32.eq
                  br_if 2 (;@5;)
                  local.get 1
                  local.get 2
                  i32.load offset=20
                  i32.gt_s
                  br_if 2 (;@5;)
                  local.get 1
                  local.get 10
                  i32.le_s
                  br_if 2 (;@5;)
                  local.get 3
                  i32.load offset=4
                  local.tee 13
                  i32.const 0
                  i32.lt_s
                  br_if 1 (;@6;)
                  local.get 12
                  local.get 13
                  i32.lt_s
                  br_if 1 (;@6;)
                  local.get 3
                  i32.const 12
                  i32.add
                  local.get 13
                  i32.const 3
                  i32.shl
                  i32.add
                  local.get 15
                  i32.gt_u
                  br_if 1 (;@6;)
                  local.get 6
                  local.get 13
                  i32.eqz
                  local.tee 8
                  i32.and
                  br_if 1 (;@6;)
                  local.get 3
                  i32.const 8
                  i32.add
                  local.set 4
                  block  ;; label = @8
                    local.get 13
                    i32.const 0
                    i32.le_s
                    if  ;; label = @9
                      local.get 3
                      local.set 1
                      local.get 4
                      local.set 3
                      br 1 (;@8;)
                    end
                    local.get 5
                    local.get 4
                    i32.load
                    local.tee 1
                    i32.store
                    local.get 5
                    local.get 3
                    i32.load offset=12
                    local.tee 6
                    i32.store offset=8
                    local.get 1
                    i32.const 2147483647
                    i32.eq
                    br_if 2 (;@6;)
                    local.get 6
                    i32.const 2147483647
                    i32.eq
                    br_if 2 (;@6;)
                    local.get 1
                    local.get 6
                    i32.ge_s
                    br_if 2 (;@6;)
                    local.get 3
                    i32.const 16
                    i32.add
                    local.set 3
                    local.get 5
                    i32.const 16
                    i32.add
                    local.get 5
                    call $fn_576
                    local.get 4
                    local.set 1
                    local.get 13
                    local.tee 10
                    i32.const 1
                    i32.eq
                    br_if 0 (;@8;)
                    loop  ;; label = @9
                      local.get 5
                      local.get 3
                      local.tee 1
                      i32.load
                      local.tee 3
                      i32.store
                      local.get 5
                      local.get 4
                      i32.load offset=12
                      local.tee 4
                      i32.store offset=8
                      local.get 3
                      i32.const 2147483647
                      i32.eq
                      br_if 3 (;@6;)
                      local.get 4
                      i32.const 2147483647
                      i32.eq
                      br_if 3 (;@6;)
                      local.get 3
                      local.get 4
                      i32.ge_s
                      br_if 3 (;@6;)
                      local.get 3
                      local.get 6
                      i32.le_s
                      br_if 3 (;@6;)
                      local.get 1
                      i32.const 8
                      i32.add
                      local.set 3
                      local.get 10
                      i32.const 2
                      i32.gt_s
                      local.get 5
                      i32.const 16
                      i32.add
                      local.get 5
                      call $fn_576
                      local.get 10
                      i32.const 1
                      i32.sub
                      local.set 10
                      local.get 4
                      local.set 6
                      local.get 1
                      local.set 4
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 3
                  i32.load
                  i32.const 2147483647
                  i32.ne
                  br_if 1 (;@6;)
                  local.get 9
                  i32.const 1
                  i32.sub
                  local.set 9
                  local.get 12
                  local.get 13
                  i32.sub
                  local.set 12
                  local.get 5
                  local.get 5
                  i32.load offset=12
                  local.tee 10
                  i32.store offset=4
                  local.get 1
                  i32.const 12
                  i32.add
                  local.set 3
                  local.get 8
                  local.set 6
                  local.get 1
                  i32.load offset=12
                  i32.const 2147483647
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 9
                local.get 12
                i32.or
                br_if 0 (;@6;)
                local.get 2
                i32.load offset=8
                local.get 5
                i32.load offset=16
                i32.ne
                br_if 0 (;@6;)
                local.get 2
                i32.load offset=12
                local.get 5
                i32.load offset=20
                i32.ne
                br_if 0 (;@6;)
                local.get 2
                i32.load offset=16
                local.get 5
                i32.load offset=24
                i32.ne
                br_if 0 (;@6;)
                i32.const 1
                local.set 14
                local.get 2
                i32.load offset=20
                local.get 5
                i32.load offset=28
                i32.eq
                br_if 1 (;@5;)
              end
              i32.const 0
              local.set 14
            end
            local.get 5
            i32.const 32
            i32.add
            global.set 0
            local.get 14
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=4
            local.set 8
            local.get 2
            i32.load offset=48
            local.set 3
            local.get 2
            i32.load
            local.set 4
            i32.const 0
            local.set 1
            global.get 0
            i32.const 16
            i32.sub
            local.tee 6
            global.set 0
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 8
                  i32.const 7
                  i32.lt_s
                  br_if 0 (;@7;)
                  local.get 3
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 4
                  i32.const 2
                  i32.lt_s
                  br_if 0 (;@7;)
                  local.get 8
                  i32.const 536870908
                  i32.ge_u
                  br_if 1 (;@6;)
                  local.get 8
                  i32.const 2
                  i32.shl
                  i32.const 16
                  i32.add
                  i32.const 2
                  call $fn_313
                  local.tee 1
                  i32.const 1
                  i32.atomic.store
                  local.get 1
                  local.get 4
                  i32.store offset=12
                  local.get 1
                  local.get 3
                  i32.store offset=8
                  local.get 1
                  local.get 8
                  i32.store offset=4
                end
                local.get 2
                local.get 1
                i32.store offset=24
                local.get 6
                i32.const 16
                i32.add
                global.set 0
                br 1 (;@5;)
              end
              local.get 6
              i32.const 88
              i32.store offset=4
              local.get 6
              i32.const 56146
              i32.store
              i32.const 122359
              local.get 6
              call $fn_231
              unreachable
            end
            local.get 7
            local.get 2
            i32.load offset=24
            i32.const 16
            i32.add
            local.get 2
            i32.load offset=4
            i32.const 2
            i32.shl
            call $fn_1141
            drop
            local.get 2
            i32.load offset=24
          end
          local.set 4
          local.get 2
          local.get 11
          v128.load align=4
          v128.store offset=48 align=8
          local.get 11
          local.get 2
          i64.load offset=16
          i64.store offset=8 align=4
          local.get 11
          local.get 2
          i64.load offset=8
          i64.store align=4
          local.get 2
          local.get 2
          i64.load offset=56
          i64.store offset=16
          local.get 2
          local.get 2
          i64.load offset=48
          i64.store offset=8
          local.get 11
          i32.load offset=16
          local.set 1
          local.get 11
          local.get 4
          i32.store offset=16
          local.get 2
          local.get 1
          i32.store offset=24
          local.get 2
          i32.load offset=36
          local.get 2
          i32.load offset=32
          i32.sub
          local.set 4
          br 1 (;@2;)
        end
        i32.const 0
        local.set 4
      end
      block  ;; label = @2
        local.get 2
        i32.load offset=24
        local.tee 1
        i32.const 1
        i32.add
        i32.const 2
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        i32.const 1
        i32.atomic.rmw.sub
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=24
        call $free_if_nonzero_208
      end
      local.get 2
      i32.const -64
      i32.sub
      global.set 0
      local.get 4
      local.set 3
      i32.const 0
      local.set 7
      local.get 0
      i32.load8_u offset=97
      local.set 6
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            local.get 3
            i32.const 3
            i32.add
            i32.const -4
            i32.and
            local.tee 8
            i32.eq
            local.get 3
            i32.const 0
            i32.ne
            i32.and
            local.tee 1
            br_if 0 (;@4;)
            local.get 6
            i32.const 1
            i32.and
            br_if 0 (;@4;)
            local.get 0
            i32.const 1
            i32.store8 offset=97
            local.get 0
            local.get 0
            i32.load offset=4
            i32.store
            br 1 (;@3;)
          end
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.const 1
          i32.and
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 11
        call $fn_970
        drop
        local.get 0
        i32.load8_u offset=97
        local.set 7
      end
      local.get 3
      local.get 8
      i32.le_u
      br_if 0 (;@1;)
      local.get 7
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.store8 offset=97
      local.get 0
      local.get 0
      i32.load offset=4
      i32.store
      return
    end
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 4
      i32.const 3
      i32.and
      i32.eqz
      local.get 8
      local.get 0
      i32.load offset=4
      local.tee 1
      local.get 4
      i32.sub
      i32.le_u
      i32.and
      br_if 0 (;@1;)
      local.get 7
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.store8 offset=97
      local.get 0
      local.get 1
      i32.store
      return
    end
    local.get 7
    i32.const 1
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 4
      local.get 8
      i32.add
      i32.store
    end)
  ;; Function 5097
  (func $fn_5097 (type 2) (param i32 i32)
    (local i32 i32 i32)
    local.get 0
    i32.load8_u offset=97
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 2
      i32.const 3
      i32.and
      i32.eqz
      local.get 0
      i32.load offset=4
      local.tee 4
      local.get 2
      i32.sub
      i32.const 4
      i32.ge_u
      i32.and
      br_if 0 (;@1;)
      local.get 3
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.store8 offset=97
      local.get 0
      local.get 4
      i32.store
      return
    end
    block  ;; label = @1
      local.get 3
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.const 4
      i32.add
      i32.store
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.load align=1
      i32.store align=1
    end)
  ;; Function 5098
  ;; Initial table slot: 3709, 6012
  (func $fn_5098 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.const 943136
    i32.store
    local.get 0
    i32.const 76
    i32.add
    call $fn_962
    block  ;; label = @1
      local.get 0
      i32.load offset=72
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
    i32.const 60
    i32.add
    call $fn_339
    drop
    block  ;; label = @1
      local.get 0
      i32.load offset=56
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
      i32.const 8
      i32.add
      call $fn_339
      drop
      local.get 1
      i32.load offset=4
      local.set 2
      local.get 1
      i32.const 0
      i32.store offset=4
      local.get 2
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 1
      call $free
    end
    local.get 0
    call $fn_1563
    call $free)
  ;; Function 5099
  ;; Direct call path from pencil_images_deferred_from_encoded_data
  (func $via_images_deferred_from_encoded_data_5099 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    local.get 1
    if  ;; label = @1
      i32.const 20
      call $allocate_or_abort_207
      local.tee 3
      i32.const 0
      i32.store offset=16
      local.get 3
      i32.const 0
      i32.store8 offset=12
      local.get 3
      i32.const 1
      i32.store offset=8
      local.get 3
      local.get 1
      i32.store offset=4
      local.get 3
      i32.const 1
      i32.store
    end
    local.get 4
    i32.const 0
    i32.store offset=4
    local.get 4
    local.get 3
    i32.store offset=8
    local.get 4
    i32.const 12
    i32.add
    local.get 4
    i32.const 8
    i32.add
    i32.const 0
    local.get 4
    i32.const 4
    i32.add
    call $fn_2465
    local.set 3
    block  ;; label = @1
      local.get 4
      i32.load offset=8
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
      i32.const 8
      i32.add
      call $fn_339
      drop
      local.get 1
      i32.load offset=4
      local.set 2
      local.get 1
      i32.const 0
      i32.store offset=4
      local.get 2
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 1
      call $free
    end
    block  ;; label = @1
      local.get 3
      i32.load
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 1
        br 1 (;@1;)
      end
      i32.const 108
      call $allocate_or_abort_207
      local.get 3
      i32.load offset=28
      local.set 2
      local.get 4
      i32.const 0
      i32.store offset=44
      local.get 3
      i32.const 4
      i32.add
      local.get 2
      local.get 4
      i32.const 44
      i32.add
      call $fn_1806
      local.set 1
      block  ;; label = @2
        local.get 4
        i32.load offset=44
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
      local.get 1
      i32.const 943136
      i32.store
      local.get 3
      i32.load
      local.set 2
      local.get 3
      i32.const 0
      i32.store
      local.get 1
      i64.const 0
      i64.store offset=68 align=4
      local.get 1
      i32.const 0
      i32.store8 offset=64
      local.get 1
      i32.const 1
      i32.store offset=60
      local.get 1
      local.get 2
      i32.store offset=56
      local.get 1
      i32.const 76
      i32.add
      local.tee 2
      i32.const 0
      i32.store offset=8
      local.get 2
      i32.const 0
      i32.store8 offset=4
      local.get 2
      i32.const 1
      i32.store
      local.get 2
      i64.const 17179869184
      i64.store offset=24 align=4
      local.get 2
      local.get 2
      i32.const 12
      i32.add
      i32.store offset=20
    end
    local.get 0
    local.get 1
    i32.store
    block  ;; label = @1
      local.get 3
      i32.load offset=24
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
    local.get 3
    i32.const 4
    i32.add
    call $fn_211
    drop
    block  ;; label = @1
      local.get 3
      i32.load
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
      i32.const 8
      i32.add
      call $fn_339
      drop
      local.get 0
      i32.load offset=4
      local.set 1
      local.get 0
      i32.const 0
      i32.store offset=4
      local.get 1
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 0
      call $free
    end
    local.get 4
    i32.const 48
    i32.add
    global.set 0)
