  ;; Function 2000
  ;; Public source: udata_openChoice | third_party/externals/icu/source/common/udata.cpp | match: exact
  (func $fn_2000 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32)
    local.get 5
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 5
    i32.load
    i32.const 0
    i32.le_s
    if (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.load8_u
          br_if 1 (;@2;)
        end
        local.get 5
        i32.const 1
        i32.store
        i32.const 0
        return
      end
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      local.get 5
      call $fn_5023
    else
      i32.const 0
    end)
  ;; Function 2001
  ;; Public source: UDataMemory_createNewInstance | third_party/externals/icu/source/common/udatamem.cpp | match: exact
  (func $fn_2001 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load
    i32.const 0
    i32.le_s
    if  ;; label = @1
      i32.const 28
      call $fn_228
      local.tee 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 7
        i32.store
        i32.const 0
        return
      end
      local.get 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 1
      i32.const -1
      i32.store offset=24
      local.get 1
      i64.const 0
      i64.store offset=16 align=4
      local.get 1
      i32.const 1
      i32.store8 offset=12
    end
    local.get 1)
  ;; Function 2002
  ;; Public source: icu::CheckedArrayByteSink::CheckedArrayByteSink(char*, int) | third_party/externals/icu/source/common/bytestream.cpp | match: exact
  (func $fn_2002 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    i64.const 0
    i64.store offset=12 align=4
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.const 0
    i32.store8 offset=20
    local.get 0
    local.get 2
    i32.const 0
    local.get 2
    i32.const 0
    i32.gt_s
    select
    i32.store offset=8
    local.get 0
    i32.const 944004
    i32.store
    local.get 0)
  ;; Function 2003
  ;; Public source: u_getUnicodeProperties | third_party/externals/icu/source/common/uchar.cpp | match: close
  (func $fn_2003 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 1
    i32.const 2
    i32.le_s
    if (result i32)  ;; label = @1
      local.get 1
      block (result i32)  ;; label = @2
        local.get 0
        i32.const 55295
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.const 31
          i32.and
          local.get 0
          i32.const 4
          i32.shr_u
          i32.const 268435454
          i32.and
          i32.const 440928
          i32.add
          i32.load16_u
          i32.const 2
          i32.shl
          i32.add
          br 1 (;@2;)
        end
        local.get 0
        i32.const 65535
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.const 31
          i32.and
          local.get 0
          i32.const 4
          i32.shr_u
          i32.const 268435454
          i32.and
          i32.const 441568
          i32.const 440928
          local.get 0
          i32.const 56320
          i32.lt_u
          select
          i32.add
          i32.load16_u
          i32.const 2
          i32.shl
          i32.add
          br 1 (;@2;)
        end
        i32.const 6052
        local.get 0
        i32.const 1114111
        i32.gt_u
        br_if 0 (;@2;)
        drop
        local.get 0
        i32.const 31
        i32.and
        local.get 0
        i32.const 4
        i32.shr_u
        i32.const 126
        i32.and
        i32.const 440928
        i32.add
        local.get 0
        i32.const 10
        i32.shr_u
        i32.const 4194302
        i32.and
        i32.const 440928
        i32.add
        i32.load16_u offset=4160
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        i32.const 2
        i32.shl
        i32.add
      end
      i32.const 1
      i32.shl
      i32.const 440928
      i32.add
      i32.load16_u
      i32.add
      i32.const 2
      i32.shl
      i32.const 364304
      i32.add
      i32.load
    else
      i32.const 0
    end)
  ;; Function 2004
  ;; Public source: ucptrie_internalSmallU8Index | third_party/externals/icu/source/common/ucptrie.cpp | match: close
  (func $fn_2004 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 1
    i32.const 12
    i32.shl
    local.tee 4
    local.get 2
    i32.const 6
    i32.shl
    local.get 3
    i32.or
    i32.or
    local.tee 2
    local.get 0
    i32.load offset=16
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      i32.const 2
      i32.sub
      return
    end
    local.get 0
    i32.load
    local.tee 1
    local.get 2
    i32.const 8
    i32.shr_u
    i32.const 62
    i32.and
    i32.add
    local.get 1
    local.get 4
    i32.const 14
    i32.shr_s
    i32.const 1
    i32.shl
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
    local.tee 5
    i32.const 65535
    i32.and
    local.set 0
    local.get 2
    i32.const 4
    i32.shr_u
    local.tee 2
    i32.const 31
    i32.and
    local.set 4
    block (result i32)  ;; label = @1
      local.get 5
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 1
        local.get 4
        i32.const 1
        i32.shl
        i32.add
        local.get 0
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        br 1 (;@1;)
      end
      local.get 1
      local.get 0
      i32.const 32767
      i32.and
      i32.const 1
      i32.shl
      i32.add
      local.get 2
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
      local.get 2
      i32.const 7
      i32.and
      i32.const 1
      i32.shl
      local.tee 1
      i32.const 2
      i32.add
      i32.shl
      i32.const 196608
      i32.and
      local.get 0
      local.get 1
      i32.add
      i32.load16_u offset=2
      i32.or
    end
    local.get 3
    i32.const 15
    i32.and
    i32.add)
  ;; Function 2005
  ;; Public source: utext_openUChars | third_party/externals/icu/source/common/utext.cpp | match: exact
  ;; Initial table slot: 4370
  (func $fn_2005 (type 68) (param i32 i32 i64 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 3
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        i64.const 2147483648
        i64.sub
        i64.const -2147483649
        i64.ge_u
        if  ;; label = @3
          local.get 1
          i32.const 364282
          local.get 1
          local.get 2
          i64.eqz
          select
          local.get 1
          select
          local.tee 1
          br_if 1 (;@2;)
        end
        local.get 3
        i32.const 1
        i32.store
        i32.const 0
        return
      end
      local.get 0
      i32.const 0
      local.get 3
      call $fn_1485
      local.set 4
      local.get 3
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 4
      local.get 1
      i32.store offset=60
      local.get 4
      local.get 2
      i64.store offset=80
      local.get 4
      local.get 1
      i32.store offset=48
      local.get 4
      i64.const 0
      i64.store offset=32
      local.get 4
      i32.const 0
      i32.store offset=40
      local.get 4
      i32.const 943716
      i32.store offset=52
      local.get 4
      i32.const 6
      i32.const 4
      local.get 2
      i64.const -1
      i64.eq
      select
      i32.store offset=8
      local.get 4
      local.get 2
      i64.const 0
      local.get 2
      i64.const 0
      i64.gt_s
      select
      local.tee 2
      i64.store offset=16
      local.get 4
      local.get 2
      i32.wrap_i64
      local.tee 0
      i32.store offset=44
      local.get 4
      local.get 0
      i32.store offset=28
    end
    local.get 4)
  ;; Function 2006
  (func $fn_2006 (type 11) (param i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    i32.const 6
    i32.add
    local.get 3
    i32.load offset=16
    local.get 3
    i32.load16_u offset=4
    local.tee 0
    i32.const 2
    i32.and
    select
    local.get 4
    local.get 3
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
    local.tee 1
    local.get 5
    local.get 0
    local.get 1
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
    call $fn_854
    drop)
  ;; Function 2007
  (func $fn_2007 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 2
      i32.const 12
      i32.add
      i32.const 0
      block (result i32)  ;; label = @2
        local.get 1
        i32.const 65535
        i32.le_u
        if  ;; label = @3
          local.get 2
          local.get 1
          i32.store16 offset=12
          i32.const 1
          br 1 (;@2;)
        end
        local.get 1
        i32.const 1114111
        i32.gt_u
        br_if 1 (;@1;)
        local.get 2
        local.get 1
        i32.const 1023
        i32.and
        i32.const 56320
        i32.or
        i32.store16 offset=14
        local.get 2
        local.get 1
        i32.const 10
        i32.shr_u
        i32.const 10304
        i32.sub
        i32.store16 offset=12
        i32.const 2
      end
      call $fn_372
      drop
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2008
  (func $fn_2008 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 2
    i32.store16 offset=4
    local.get 0
    i32.const 943520
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 2
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 1
        call $fn_218
        local.set 2
      end
      local.get 0
      local.get 2
      local.get 2
      i32.const 0
      i32.const 0
      call $fn_1336
      local.get 0
      i32.load16_u offset=4
      local.set 3
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.const 6
        i32.add
        local.get 0
        i32.load offset=16
        local.get 3
        i32.const 2
        i32.and
        select
        local.get 2
        call $fn_1721
        local.get 0
        i32.load16_u offset=4
        local.set 1
        local.get 2
        i32.const 1023
        i32.le_s
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.const 31
          i32.and
          local.get 2
          i32.const 5
          i32.shl
          i32.or
          i32.store16 offset=4
          local.get 0
          return
        end
        local.get 0
        local.get 2
        i32.store offset=8
        local.get 0
        local.get 1
        i32.const 65504
        i32.or
        i32.store16 offset=4
        local.get 0
        return
      end
      block  ;; label = @2
        local.get 3
        i32.const 4
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=16
        i32.const 4
        i32.sub
        i32.const 1
        i32.atomic.rmw.sub
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=16
        i32.const 4
        i32.sub
        call $fn_214
      end
      local.get 0
      i32.const 1
      i32.store16 offset=4
      local.get 0
      i64.const 0
      i64.store offset=12 align=4
    end
    local.get 0)
  ;; Function 2009
  (func $fn_2009 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 6
    i32.load
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      return
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 4
        i32.const -1
        i32.lt_s
        br_if 0 (;@2;)
        local.get 3
        i32.eqz
        local.get 4
        i32.const 0
        i32.ne
        i32.and
        br_if 0 (;@2;)
        local.get 0
        i32.eqz
        local.get 1
        i32.const 0
        i32.ne
        i32.and
        br_if 0 (;@2;)
        local.get 5
        i32.const 1114111
        i32.gt_s
        br_if 0 (;@2;)
        local.get 5
        i32.const -2048
        i32.and
        i32.const 55296
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 6
      i32.const 1
      i32.store
      return
    end
    local.get 0
    local.get 1
    i32.add
    i32.const 0
    local.get 0
    select
    local.set 10
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.const -1
            i32.eq
            if  ;; label = @5
              local.get 3
              i32.load16_u
              local.tee 7
              i32.eqz
              if  ;; label = @6
                local.get 0
                local.set 4
                br 3 (;@3;)
              end
              local.get 0
              local.set 4
              loop  ;; label = @6
                local.get 3
                i32.const 2
                i32.add
                local.set 8
                block (result i32)  ;; label = @7
                  local.get 7
                  i32.const 65535
                  i32.and
                  local.tee 9
                  i32.const 127
                  i32.le_u
                  if  ;; label = @8
                    local.get 4
                    local.get 10
                    i32.ge_u
                    if  ;; label = @9
                      i32.const 1
                      local.set 9
                      br 5 (;@4;)
                    end
                    local.get 4
                    local.get 7
                    i32.store8
                    local.get 4
                    i32.const 1
                    i32.add
                    br 1 (;@7;)
                  end
                  local.get 9
                  i32.const 2047
                  i32.le_u
                  if  ;; label = @8
                    i32.const 2
                    local.set 9
                    local.get 10
                    local.get 4
                    i32.sub
                    i32.const 2
                    i32.lt_s
                    br_if 4 (;@4;)
                    local.get 4
                    local.get 7
                    i32.const 63
                    i32.and
                    i32.const 128
                    i32.or
                    i32.store8 offset=1
                    local.get 4
                    local.get 7
                    i32.const 6
                    i32.shr_u
                    i32.const 192
                    i32.or
                    i32.store8
                    local.get 4
                    i32.const 2
                    i32.add
                    br 1 (;@7;)
                  end
                  local.get 7
                  i32.const -8192
                  i32.sub
                  i32.const 65535
                  i32.and
                  i32.const 63487
                  i32.le_u
                  if  ;; label = @8
                    i32.const 3
                    local.set 9
                    local.get 10
                    local.get 4
                    i32.sub
                    i32.const 3
                    i32.lt_s
                    br_if 4 (;@4;)
                    local.get 4
                    local.get 7
                    i32.const 63
                    i32.and
                    i32.const 128
                    i32.or
                    i32.store8 offset=2
                    local.get 4
                    local.get 7
                    i32.const 6
                    i32.shr_u
                    i32.const 63
                    i32.and
                    i32.const 128
                    i32.or
                    i32.store8 offset=1
                    local.get 4
                    local.get 7
                    i32.const 61440
                    i32.and
                    i32.const 12
                    i32.shr_u
                    i32.const 224
                    i32.or
                    i32.store8
                    local.get 4
                    i32.const 3
                    i32.add
                    br 1 (;@7;)
                  end
                  block  ;; label = @8
                    block (result i32)  ;; label = @9
                      block  ;; label = @10
                        local.get 9
                        i32.const 1024
                        i32.and
                        br_if 0 (;@10;)
                        local.get 8
                        i32.load16_u
                        local.tee 7
                        i32.const 64512
                        i32.and
                        i32.const 56320
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 3
                        i32.const 4
                        i32.add
                        local.set 8
                        local.get 9
                        i32.const 10
                        i32.shl
                        local.get 7
                        i32.add
                        i32.const 56613888
                        i32.sub
                        br 1 (;@9;)
                      end
                      local.get 5
                      i32.const 0
                      i32.lt_s
                      br_if 8 (;@1;)
                      local.get 12
                      i32.const 1
                      i32.add
                      local.set 12
                      local.get 5
                    end
                    local.tee 3
                    i32.const 128
                    i32.ge_u
                    if  ;; label = @9
                      local.get 3
                      i32.const 2048
                      i32.ge_u
                      if  ;; label = @10
                        block (result i32)  ;; label = @11
                          i32.const 3
                          local.get 3
                          i32.const 55296
                          i32.lt_u
                          br_if 0 (;@11;)
                          drop
                          i32.const 0
                          local.get 3
                          i32.const 1114112
                          i32.sub
                          i32.const -1056768
                          i32.lt_u
                          br_if 0 (;@11;)
                          drop
                          i32.const 3
                          i32.const 4
                          local.get 3
                          i32.const 65536
                          i32.lt_u
                          select
                        end
                        local.tee 9
                        local.get 10
                        local.get 4
                        i32.sub
                        i32.gt_s
                        br_if 6 (;@4;)
                        local.get 3
                        i32.const 65535
                        i32.gt_u
                        br_if 2 (;@8;)
                        local.get 4
                        local.get 3
                        i32.const 63
                        i32.and
                        i32.const 128
                        i32.or
                        i32.store8 offset=2
                        local.get 4
                        local.get 3
                        i32.const 12
                        i32.shr_u
                        i32.const 224
                        i32.or
                        i32.store8
                        local.get 4
                        local.get 3
                        i32.const 6
                        i32.shr_u
                        i32.const 63
                        i32.and
                        i32.const 128
                        i32.or
                        i32.store8 offset=1
                        local.get 4
                        i32.const 3
                        i32.add
                        br 3 (;@7;)
                      end
                      i32.const 2
                      local.set 9
                      local.get 10
                      local.get 4
                      i32.sub
                      i32.const 2
                      i32.lt_s
                      br_if 5 (;@4;)
                      local.get 4
                      local.get 3
                      i32.const 63
                      i32.and
                      i32.const 128
                      i32.or
                      i32.store8 offset=1
                      local.get 4
                      local.get 3
                      i32.const 6
                      i32.shr_u
                      i32.const 192
                      i32.or
                      i32.store8
                      local.get 4
                      i32.const 2
                      i32.add
                      br 2 (;@7;)
                    end
                    i32.const 1
                    local.set 9
                    local.get 10
                    local.get 4
                    i32.sub
                    i32.const 0
                    i32.le_s
                    br_if 4 (;@4;)
                    local.get 4
                    local.get 3
                    i32.store8
                    local.get 4
                    i32.const 1
                    i32.add
                    br 1 (;@7;)
                  end
                  local.get 4
                  local.get 3
                  i32.const 63
                  i32.and
                  i32.const 128
                  i32.or
                  i32.store8 offset=3
                  local.get 4
                  local.get 3
                  i32.const 18
                  i32.shr_u
                  i32.const 240
                  i32.or
                  i32.store8
                  local.get 4
                  local.get 3
                  i32.const 6
                  i32.shr_u
                  i32.const 63
                  i32.and
                  i32.const 128
                  i32.or
                  i32.store8 offset=2
                  local.get 4
                  local.get 3
                  i32.const 12
                  i32.shr_u
                  i32.const 63
                  i32.and
                  i32.const 128
                  i32.or
                  i32.store8 offset=1
                  local.get 4
                  i32.const 4
                  i32.add
                end
                local.set 4
                local.get 8
                local.tee 3
                i32.load16_u
                local.tee 7
                br_if 0 (;@6;)
              end
              i32.const 0
              local.set 9
              br 2 (;@3;)
            end
            block  ;; label = @5
              local.get 10
              local.get 0
              i32.sub
              i32.const 3
              i32.div_s
              local.tee 8
              local.get 3
              local.get 4
              i32.const 1
              i32.shl
              i32.add
              i32.const 0
              local.get 3
              select
              local.tee 13
              local.get 3
              i32.sub
              i32.const 1
              i32.shr_s
              local.tee 4
              local.get 4
              local.get 8
              i32.gt_s
              select
              local.tee 8
              i32.const 3
              i32.lt_s
              if  ;; label = @6
                local.get 0
                local.set 4
                br 1 (;@5;)
              end
              local.get 5
              i32.const 6
              i32.shr_u
              local.tee 4
              i32.const -64
              i32.or
              local.set 17
              local.get 5
              i32.const 12
              i32.shr_u
              local.tee 7
              i32.const -32
              i32.or
              local.set 18
              local.get 5
              i32.const 63
              i32.and
              i32.const -128
              i32.or
              local.set 14
              local.get 5
              i32.const 18
              i32.shr_u
              i32.const -16
              i32.or
              local.set 19
              local.get 4
              i32.const 63
              i32.and
              i32.const -128
              i32.or
              local.set 16
              local.get 7
              i32.const 63
              i32.and
              i32.const -128
              i32.or
              local.set 20
              local.get 0
              local.set 4
              loop  ;; label = @6
                local.get 3
                i32.const 2
                i32.add
                local.set 15
                block  ;; label = @7
                  block (result i32)  ;; label = @8
                    block  ;; label = @9
                      local.get 3
                      i32.load16_u
                      local.tee 11
                      i32.const 127
                      i32.le_u
                      if  ;; label = @10
                        local.get 4
                        local.get 11
                        i32.store8
                        local.get 4
                        i32.const 1
                        i32.add
                        local.set 4
                        br 1 (;@9;)
                      end
                      local.get 11
                      i32.const 2047
                      i32.le_u
                      if  ;; label = @10
                        local.get 4
                        local.get 11
                        i32.const 63
                        i32.and
                        i32.const 128
                        i32.or
                        i32.store8 offset=1
                        local.get 4
                        local.get 11
                        i32.const 6
                        i32.shr_u
                        i32.const 192
                        i32.or
                        i32.store8
                        local.get 4
                        i32.const 2
                        i32.add
                        local.set 4
                        br 1 (;@9;)
                      end
                      local.get 11
                      i32.const -8192
                      i32.sub
                      i32.const 65535
                      i32.and
                      i32.const 63487
                      i32.le_u
                      if  ;; label = @10
                        local.get 4
                        local.get 11
                        i32.const 63
                        i32.and
                        i32.const 128
                        i32.or
                        i32.store8 offset=2
                        local.get 4
                        local.get 11
                        i32.const 12
                        i32.shr_u
                        i32.const 224
                        i32.or
                        i32.store8
                        local.get 4
                        local.get 11
                        i32.const 6
                        i32.shr_u
                        i32.const 63
                        i32.and
                        i32.const 128
                        i32.or
                        i32.store8 offset=1
                        local.get 4
                        i32.const 3
                        i32.add
                        local.set 4
                        br 1 (;@9;)
                      end
                      local.get 8
                      i32.const 1
                      i32.sub
                      local.tee 7
                      i32.eqz
                      br_if 2 (;@7;)
                      block  ;; label = @10
                        local.get 11
                        i32.const 1024
                        i32.and
                        br_if 0 (;@10;)
                        local.get 15
                        i32.load16_u
                        local.tee 8
                        i32.const 64512
                        i32.and
                        i32.const 56320
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 4
                        local.get 8
                        i32.const 63
                        i32.and
                        i32.const 128
                        i32.or
                        i32.store8 offset=3
                        local.get 4
                        local.get 11
                        i32.const 10
                        i32.shl
                        local.get 8
                        i32.add
                        i32.const 56613888
                        i32.sub
                        local.tee 8
                        i32.const 18
                        i32.shr_u
                        i32.const 240
                        i32.or
                        i32.store8
                        local.get 4
                        local.get 8
                        i32.const 6
                        i32.shr_u
                        i32.const 63
                        i32.and
                        i32.const 128
                        i32.or
                        i32.store8 offset=2
                        local.get 4
                        local.get 8
                        i32.const 12
                        i32.shr_u
                        i32.const 63
                        i32.and
                        i32.const 128
                        i32.or
                        i32.store8 offset=1
                        local.get 4
                        i32.const 4
                        i32.add
                        local.set 4
                        local.get 3
                        i32.const 4
                        i32.add
                        br 2 (;@8;)
                      end
                      block (result i32)  ;; label = @10
                        block  ;; label = @11
                          local.get 5
                          i32.const 0
                          i32.ge_s
                          if  ;; label = @12
                            local.get 12
                            i32.const 1
                            i32.add
                            local.set 12
                            local.get 5
                            i32.const 127
                            i32.le_u
                            if  ;; label = @13
                              local.get 4
                              local.get 5
                              i32.store8
                              local.get 4
                              i32.const 1
                              i32.add
                              br 3 (;@10;)
                            end
                            local.get 5
                            i32.const 2047
                            i32.le_u
                            if  ;; label = @13
                              local.get 4
                              local.get 14
                              i32.store8 offset=1
                              local.get 4
                              local.get 17
                              i32.store8
                              local.get 4
                              i32.const 2
                              i32.add
                              br 3 (;@10;)
                            end
                            local.get 5
                            i32.const 65535
                            i32.gt_u
                            br_if 1 (;@11;)
                            local.get 4
                            local.get 14
                            i32.store8 offset=2
                            local.get 4
                            local.get 16
                            i32.store8 offset=1
                            local.get 4
                            local.get 18
                            i32.store8
                            local.get 4
                            i32.const 3
                            i32.add
                            br 2 (;@10;)
                          end
                          br 10 (;@1;)
                        end
                        local.get 4
                        local.get 14
                        i32.store8 offset=3
                        local.get 4
                        local.get 16
                        i32.store8 offset=2
                        local.get 4
                        local.get 20
                        i32.store8 offset=1
                        local.get 4
                        local.get 19
                        i32.store8
                        local.get 4
                        i32.const 4
                        i32.add
                      end
                      local.set 4
                      local.get 15
                      br 1 (;@8;)
                    end
                    local.get 8
                    local.set 7
                    local.get 15
                  end
                  local.set 3
                  local.get 7
                  i32.const 1
                  i32.sub
                  local.set 8
                  local.get 7
                  i32.const 1
                  i32.gt_s
                  br_if 1 (;@6;)
                end
                local.get 10
                local.get 4
                i32.sub
                i32.const 3
                i32.div_s
                local.tee 8
                local.get 13
                local.get 3
                i32.sub
                i32.const 1
                i32.shr_s
                local.tee 7
                local.get 7
                local.get 8
                i32.gt_s
                select
                local.tee 8
                i32.const 3
                i32.ge_s
                br_if 0 (;@6;)
              end
            end
            block  ;; label = @5
              local.get 3
              local.get 13
              i32.lt_u
              if  ;; label = @6
                local.get 5
                i32.const 0
                i32.lt_s
                local.set 11
                loop  ;; label = @7
                  local.get 3
                  i32.const 2
                  i32.add
                  local.set 8
                  block (result i32)  ;; label = @8
                    local.get 3
                    i32.load16_u
                    local.tee 7
                    i32.const 127
                    i32.le_u
                    if  ;; label = @9
                      local.get 4
                      local.get 10
                      i32.ge_u
                      if  ;; label = @10
                        i32.const 1
                        local.set 9
                        br 5 (;@5;)
                      end
                      local.get 4
                      local.get 7
                      i32.store8
                      local.get 4
                      i32.const 1
                      i32.add
                      br 1 (;@8;)
                    end
                    local.get 7
                    i32.const 2047
                    i32.le_u
                    if  ;; label = @9
                      i32.const 2
                      local.set 9
                      local.get 10
                      local.get 4
                      i32.sub
                      i32.const 2
                      i32.lt_s
                      br_if 4 (;@5;)
                      local.get 4
                      local.get 7
                      i32.const 63
                      i32.and
                      i32.const 128
                      i32.or
                      i32.store8 offset=1
                      local.get 4
                      local.get 7
                      i32.const 6
                      i32.shr_u
                      i32.const 192
                      i32.or
                      i32.store8
                      local.get 4
                      i32.const 2
                      i32.add
                      br 1 (;@8;)
                    end
                    local.get 7
                    i32.const -8192
                    i32.sub
                    i32.const 65535
                    i32.and
                    i32.const 63487
                    i32.le_u
                    if  ;; label = @9
                      i32.const 3
                      local.set 9
                      local.get 10
                      local.get 4
                      i32.sub
                      i32.const 3
                      i32.lt_s
                      br_if 4 (;@5;)
                      local.get 4
                      local.get 7
                      i32.const 63
                      i32.and
                      i32.const 128
                      i32.or
                      i32.store8 offset=2
                      local.get 4
                      local.get 7
                      i32.const 12
                      i32.shr_u
                      i32.const 224
                      i32.or
                      i32.store8
                      local.get 4
                      local.get 7
                      i32.const 6
                      i32.shr_u
                      i32.const 63
                      i32.and
                      i32.const 128
                      i32.or
                      i32.store8 offset=1
                      local.get 4
                      i32.const 3
                      i32.add
                      br 1 (;@8;)
                    end
                    block (result i32)  ;; label = @9
                      i32.const 1
                      block (result i32)  ;; label = @10
                        block  ;; label = @11
                          local.get 7
                          i32.const 1024
                          i32.and
                          br_if 0 (;@11;)
                          local.get 8
                          local.get 13
                          i32.ge_u
                          br_if 0 (;@11;)
                          local.get 8
                          i32.load16_u
                          local.tee 9
                          i32.const 64512
                          i32.and
                          i32.const 56320
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 3
                          i32.const 4
                          i32.add
                          local.set 8
                          local.get 7
                          i32.const 10
                          i32.shl
                          local.get 9
                          i32.add
                          i32.const 56613888
                          i32.sub
                          br 1 (;@10;)
                        end
                        local.get 11
                        br_if 9 (;@1;)
                        local.get 12
                        i32.const 1
                        i32.add
                        local.set 12
                        local.get 5
                      end
                      local.tee 3
                      i32.const 128
                      i32.lt_u
                      br_if 0 (;@9;)
                      drop
                      i32.const 2
                      local.get 3
                      i32.const 2048
                      i32.lt_u
                      br_if 0 (;@9;)
                      drop
                      i32.const 3
                      local.get 3
                      i32.const 55296
                      i32.lt_u
                      br_if 0 (;@9;)
                      drop
                      i32.const 0
                      local.get 3
                      i32.const 1114112
                      i32.sub
                      i32.const -1056768
                      i32.lt_u
                      br_if 0 (;@9;)
                      drop
                      i32.const 3
                      i32.const 4
                      local.get 3
                      i32.const 65536
                      i32.lt_u
                      select
                    end
                    local.tee 9
                    local.get 10
                    local.get 4
                    i32.sub
                    i32.gt_s
                    br_if 3 (;@5;)
                    block (result i32)  ;; label = @9
                      local.get 3
                      i32.const 127
                      i32.le_u
                      if  ;; label = @10
                        local.get 4
                        local.get 3
                        i32.store8
                        local.get 4
                        i32.const 1
                        i32.add
                        br 1 (;@9;)
                      end
                      local.get 3
                      i32.const 2047
                      i32.le_u
                      if  ;; label = @10
                        local.get 4
                        local.get 3
                        i32.const 63
                        i32.and
                        i32.const 128
                        i32.or
                        i32.store8 offset=1
                        local.get 4
                        local.get 3
                        i32.const 6
                        i32.shr_u
                        i32.const 192
                        i32.or
                        i32.store8
                        local.get 4
                        i32.const 2
                        i32.add
                        br 1 (;@9;)
                      end
                      local.get 3
                      i32.const 65535
                      i32.le_u
                      if  ;; label = @10
                        local.get 4
                        local.get 3
                        i32.const 63
                        i32.and
                        i32.const 128
                        i32.or
                        i32.store8 offset=2
                        local.get 4
                        local.get 3
                        i32.const 12
                        i32.shr_u
                        i32.const 224
                        i32.or
                        i32.store8
                        local.get 4
                        local.get 3
                        i32.const 6
                        i32.shr_u
                        i32.const 63
                        i32.and
                        i32.const 128
                        i32.or
                        i32.store8 offset=1
                        local.get 4
                        i32.const 3
                        i32.add
                        br 1 (;@9;)
                      end
                      local.get 4
                      local.get 3
                      i32.const 63
                      i32.and
                      i32.const 128
                      i32.or
                      i32.store8 offset=3
                      local.get 4
                      local.get 3
                      i32.const 18
                      i32.shr_u
                      i32.const 240
                      i32.or
                      i32.store8
                      local.get 4
                      local.get 3
                      i32.const 6
                      i32.shr_u
                      i32.const 63
                      i32.and
                      i32.const 128
                      i32.or
                      i32.store8 offset=2
                      local.get 4
                      local.get 3
                      i32.const 12
                      i32.shr_u
                      i32.const 63
                      i32.and
                      i32.const 128
                      i32.or
                      i32.store8 offset=1
                      local.get 4
                      i32.const 4
                      i32.add
                    end
                  end
                  local.set 4
                  local.get 8
                  local.tee 3
                  local.get 13
                  i32.lt_u
                  br_if 0 (;@7;)
                end
                i32.const 0
                local.set 9
              end
              local.get 3
              local.set 8
            end
            local.get 8
            local.get 13
            i32.ge_u
            br_if 1 (;@3;)
            i32.const 3
            i32.const 1
            i32.const 2
            local.get 5
            i32.const 128
            i32.lt_u
            select
            local.get 5
            i32.const 2048
            i32.ge_u
            select
            i32.const 3
            i32.const 4
            local.get 5
            i32.const 65536
            i32.lt_u
            select
            i32.const 0
            local.get 5
            i32.const 57344
            i32.ge_u
            select
            local.get 5
            i32.const 55296
            i32.lt_u
            select
            local.set 10
            block  ;; label = @5
              loop  ;; label = @6
                local.get 8
                i32.const 2
                i32.add
                local.set 3
                local.get 13
                block (result i32)  ;; label = @7
                  block (result i32)  ;; label = @8
                    local.get 9
                    i32.const 1
                    i32.add
                    local.get 8
                    i32.load16_u
                    local.tee 7
                    i32.const 127
                    i32.le_u
                    br_if 0 (;@8;)
                    drop
                    local.get 9
                    i32.const 2
                    i32.add
                    local.get 7
                    i32.const 2047
                    i32.le_u
                    br_if 0 (;@8;)
                    drop
                    local.get 9
                    i32.const 3
                    i32.add
                    local.get 7
                    i32.const 63488
                    i32.and
                    i32.const 55296
                    i32.ne
                    br_if 0 (;@8;)
                    drop
                    block  ;; label = @9
                      local.get 7
                      i32.const 1024
                      i32.and
                      br_if 0 (;@9;)
                      local.get 3
                      local.get 13
                      i32.ge_u
                      br_if 0 (;@9;)
                      local.get 3
                      i32.load16_u
                      i32.const 64512
                      i32.and
                      i32.const 56320
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 9
                      i32.const 4
                      i32.add
                      local.set 9
                      local.get 8
                      i32.const 4
                      i32.add
                      br 2 (;@7;)
                    end
                    local.get 5
                    i32.const 0
                    i32.lt_s
                    br_if 3 (;@5;)
                    local.get 12
                    i32.const 1
                    i32.add
                    local.set 12
                    local.get 9
                    local.get 10
                    i32.add
                  end
                  local.set 9
                  local.get 3
                end
                local.tee 8
                i32.gt_u
                br_if 0 (;@6;)
              end
              br 2 (;@3;)
            end
            br 3 (;@1;)
          end
          local.get 8
          i32.load16_u
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          i32.const 3
          i32.const 1
          i32.const 2
          local.get 5
          i32.const 128
          i32.lt_u
          select
          local.get 5
          i32.const 2048
          i32.ge_u
          select
          i32.const 3
          i32.const 4
          local.get 5
          i32.const 65536
          i32.lt_u
          select
          i32.const 0
          local.get 5
          i32.const 57344
          i32.ge_u
          select
          local.get 5
          i32.const 55296
          i32.lt_u
          select
          local.set 10
          loop  ;; label = @4
            local.get 8
            i32.const 2
            i32.add
            local.set 7
            block (result i32)  ;; label = @5
              block (result i32)  ;; label = @6
                local.get 9
                i32.const 1
                i32.add
                local.get 3
                i32.const 65535
                i32.and
                local.tee 3
                i32.const 127
                i32.le_u
                br_if 0 (;@6;)
                drop
                local.get 9
                i32.const 2
                i32.add
                local.get 3
                i32.const 2047
                i32.le_u
                br_if 0 (;@6;)
                drop
                local.get 9
                i32.const 3
                i32.add
                local.get 3
                i32.const 63488
                i32.and
                i32.const 55296
                i32.ne
                br_if 0 (;@6;)
                drop
                block  ;; label = @7
                  local.get 3
                  i32.const 1024
                  i32.and
                  br_if 0 (;@7;)
                  local.get 7
                  i32.load16_u
                  i32.const 64512
                  i32.and
                  i32.const 56320
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 9
                  i32.const 4
                  i32.add
                  local.set 9
                  local.get 8
                  i32.const 4
                  i32.add
                  br 2 (;@5;)
                end
                local.get 5
                i32.const 0
                i32.lt_s
                br_if 4 (;@2;)
                local.get 12
                i32.const 1
                i32.add
                local.set 12
                local.get 9
                local.get 10
                i32.add
              end
              local.set 9
              local.get 7
            end
            local.tee 8
            i32.load16_u
            local.tee 3
            br_if 0 (;@4;)
          end
        end
        local.get 4
        local.get 0
        i32.sub
        local.get 9
        i32.add
        local.set 3
        local.get 2
        if  ;; label = @3
          local.get 2
          local.get 3
          i32.store
        end
        local.get 0
        local.get 1
        local.get 3
        local.get 6
        call $fn_1488
        drop
        return
      end
      local.get 6
      i32.const 10
      i32.store
      return
    end
    local.get 6
    i32.const 10
    i32.store)
  ;; Function 2010
  ;; Public source: skia::textlayout::TextStyle::TextStyle() | modules/skparagraph/src/OneLineShaper.cpp (shared by several files) | match: close
  ;; Direct callers in the API: pencil_paragraph_style_make, pencil_text_style_make
  (func $fn_2010 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i64.const 1409093935824896
    i64.store offset=16 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000001 0x00000000 0x00000000
    v128.store align=4
    i32.const 1856396
    i32.load
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    i64.const 0
    i64.store offset=24 align=4
    block  ;; label = @1
      local.get 1
      i32.load offset=4
      local.tee 4
      local.get 1
      i32.load
      local.tee 3
      i32.ne
      if  ;; label = @2
        local.get 4
        local.get 3
        i32.sub
        local.tee 2
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 0
        local.get 2
        call $allocate_or_abort_207
        local.tee 1
        i32.store offset=28
        local.get 0
        local.get 1
        i32.store offset=24
        local.get 0
        local.get 1
        local.get 2
        i32.add
        i32.store offset=32
        loop  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.load
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const 1853300
            i32.eq
            br_if 0 (;@4;)
            local.get 2
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 1
          local.get 2
          i32.store
          local.get 1
          i32.const 4
          i32.add
          local.set 1
          local.get 3
          i32.const 4
          i32.add
          local.tee 3
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        local.get 1
        i32.store offset=28
      end
      local.get 0
      i32.const 0
      i32.store8 offset=64
      local.get 0
      i32.const 0
      i32.store offset=60
      local.get 0
      i32.const 0
      i32.store8 offset=56
      local.get 0
      i64.const 4575657221408423937
      i64.store offset=48 align=4
      local.get 0
      i32.const 1
      i32.store8 offset=44
      local.get 0
      i64.const 5391777792
      i64.store offset=36 align=4
      local.get 0
      i32.const 68
      i32.add
      i32.const 1853300
      i32.store
      local.get 0
      i32.const 0
      i32.store8 offset=88
      local.get 0
      i64.const -4294967296
      i64.store offset=80 align=4
      local.get 0
      i64.const 0
      i64.store offset=72 align=4
      local.get 0
      i32.const 92
      i32.add
      local.tee 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 1
      i32.const 0
      i32.store offset=48
      local.get 1
      i64.const 4647714815446351872
      i64.store offset=40 align=4
      local.get 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=4
      local.get 1
      i64.const 4575657221408423936
      i64.store offset=32 align=4
      local.get 0
      i32.const 0
      i32.store8 offset=148
      local.get 0
      i32.const 0
      i32.store8 offset=144
      local.get 0
      i32.const 152
      i32.add
      local.tee 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 1
      i32.const 0
      i32.store offset=48
      local.get 1
      i64.const 4647714815446351872
      i64.store offset=40 align=4
      local.get 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=4
      local.get 1
      i64.const 4575657221408423936
      i64.store offset=32 align=4
      local.get 0
      i32.const 0
      i32.store8 offset=272
      local.get 0
      i32.const 0
      i32.store8 offset=204
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=208 align=4
      local.get 0
      i32.const 0
      i32.store8 offset=224
      local.get 0
      i64.const 0
      i64.store offset=228 align=4
      local.get 0
      i64.const 0
      i64.store offset=233 align=1
      local.get 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 2011
  ;; Public source: std::__2::hash<skia::textlayout::FontArguments>::operator()(skia::textlayout::FontArguments const&) const | modules/skparagraph/src/FontArguments.cpp | match: exact
  (func $fn_2011 (type 1) (param i32) (result i32)
    (local v128 v128 v128 i32 i32 i32 i32 i32 i32 i32 f32)
    local.get 0
    i32.load
    local.set 4
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 6
      local.get 0
      i32.load offset=8
      local.tee 7
      i32.eq
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 7
        local.get 6
        i32.sub
        i32.const 8
        i32.sub
        local.tee 5
        i32.const 24
        i32.lt_u
        if  ;; label = @3
          local.get 6
          local.set 5
          br 1 (;@2;)
        end
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 4
        i32x4.replace_lane 0
        local.set 1
        local.get 6
        local.get 5
        i32.const 3
        i32.shr_u
        i32.const 1
        i32.add
        local.tee 9
        i32.const 1073741820
        i32.and
        local.tee 8
        i32.const 3
        i32.shl
        i32.add
        local.set 5
        i32.const 0
        local.set 4
        loop  ;; label = @3
          local.get 6
          local.get 4
          i32.const 3
          i32.shl
          i32.add
          local.tee 10
          v128.load align=4
          local.tee 2
          local.get 10
          v128.load offset=16 align=4
          local.tee 3
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          local.get 1
          v128.xor
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x7fc00000 0x7fc00000 0x7fc00000 0x7fc00000
          local.get 2
          local.get 3
          i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
          local.tee 1
          local.get 1
          local.get 1
          f32x4.ne
          v128.bitselect
          local.tee 1
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          f32x4.eq
          v128.bitselect
          v128.xor
          local.set 1
          local.get 4
          i32.const 4
          i32.add
          local.tee 4
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 1
        local.get 1
        local.get 1
        i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
        v128.xor
        local.tee 1
        local.get 1
        local.get 1
        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
        v128.xor
        i32x4.extract_lane 0
        local.set 4
        local.get 8
        local.get 9
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 5
        i32.load
        local.get 4
        i32.xor
        f32.const nan (;=nan;)
        local.get 5
        f32.load offset=4
        local.tee 11
        local.get 11
        local.get 11
        f32.ne
        select
        local.tee 11
        i32.reinterpret_f32
        i32.const 0
        local.get 11
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        i32.xor
        local.set 4
        local.get 5
        i32.const 8
        i32.add
        local.tee 5
        local.get 7
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=16
    local.get 4
    i32.xor
    local.set 4
    local.get 0
    i32.load offset=20
    local.tee 6
    local.get 0
    i32.load offset=24
    local.tee 7
    i32.ne
    if  ;; label = @1
      block  ;; label = @2
        local.get 7
        local.get 6
        i32.sub
        i32.const 8
        i32.sub
        local.tee 0
        i32.const 32
        i32.lt_u
        if  ;; label = @3
          local.get 6
          local.set 5
          br 1 (;@2;)
        end
        local.get 6
        local.get 0
        i32.const 3
        i32.shr_u
        i32.const 1
        i32.add
        local.tee 0
        local.get 0
        i32.const 3
        i32.and
        local.tee 0
        i32.const 4
        local.get 0
        select
        i32.sub
        local.tee 8
        i32.const 3
        i32.shl
        i32.add
        local.set 5
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 4
        i32x4.replace_lane 0
        local.set 1
        i32.const 0
        local.set 0
        loop  ;; label = @3
          local.get 1
          local.get 6
          local.get 0
          i32.const 3
          i32.shl
          i32.add
          local.tee 4
          v128.load align=4
          local.get 4
          v128.load offset=16 align=4
          i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          v128.xor
          local.get 4
          v128.load offset=4 align=4
          local.get 4
          v128.load offset=20 align=4
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          v128.xor
          local.set 1
          local.get 0
          i32.const 4
          i32.add
          local.tee 0
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 1
        local.get 1
        local.get 1
        i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
        v128.xor
        local.tee 1
        local.get 1
        local.get 1
        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
        v128.xor
        i32x4.extract_lane 0
        local.set 4
      end
      loop  ;; label = @2
        local.get 5
        i32.load offset=4
        local.get 4
        local.get 5
        i32.load16_u
        i32.xor
        i32.xor
        local.set 4
        local.get 5
        i32.const 8
        i32.add
        local.tee 5
        local.get 7
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 4)
  ;; Function 2012
  ;; Public source: skia_private::THashTable<skia_private::THashMap<unsigned int, sk_sp<SkFlattenable> (*)(SkReadBuffer&), SkGoodHash>::Pair, unsigned int, skia_private::THashMap<unsigned int, sk_sp<SkFlattenable> (*)(SkReadBuffer&), SkGoodHash>::Pair>::resize(int) | src/core/SkReadBuffer.cpp | match: likely
  (func $fn_2012 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 v128)
    local.get 0
    i32.const 0
    i32.store
    local.get 0
    i32.load offset=4
    local.set 11
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.load offset=8
    local.set 7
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
      local.tee 5
      i32.const 12
      i32.sub
      local.tee 6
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
      local.get 6
      i32.const 84
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      local.get 5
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
    local.get 11
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 7
          local.get 12
          i32.const 12
          i32.mul
          i32.add
          local.tee 9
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
          local.get 9
          i32.load offset=4
          local.tee 6
          i32.const 16
          i32.shr_u
          local.get 6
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
          local.tee 5
          local.get 10
          i32.const 1
          i32.sub
          i32.and
          local.set 2
          local.get 0
          i32.load offset=8
          local.set 8
          i32.const 0
          local.set 1
          loop  ;; label = @4
            local.get 8
            local.get 2
            i32.const 12
            i32.mul
            i32.add
            local.tee 4
            i32.load
            local.tee 3
            i32.eqz
            if  ;; label = @5
              local.get 9
              i64.load offset=4 align=4
              local.set 14
              local.get 4
              local.get 5
              i32.store
              local.get 4
              local.get 14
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
              local.get 5
              i32.ne
              br_if 0 (;@5;)
              local.get 6
              local.get 4
              i32.load offset=4
              i32.ne
              br_if 0 (;@5;)
              local.get 4
              i32.const 0
              i32.store
              local.get 9
              i64.load offset=4 align=4
              local.set 14
              local.get 4
              local.get 5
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
        local.get 12
        i32.const 1
        i32.add
        local.tee 12
        local.get 11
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
        local.tee 4
        i32.load
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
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
          local.set 9
          local.get 2
          i32.const 36
          i32.sub
          local.set 10
          local.get 2
          i32.const 24
          i32.sub
          local.set 11
          local.get 2
          i32.const 12
          i32.sub
          local.set 12
          local.get 2
          local.get 0
          i32.const 1
          i32.add
          local.tee 5
          i32.const 1073741820
          i32.and
          local.tee 13
          i32.const -12
          i32.mul
          i32.add
          local.set 2
          i32.const 0
          local.set 1
          loop  ;; label = @4
            local.get 9
            local.get 1
            i32.const -12
            i32.mul
            local.tee 0
            i32.add
            local.tee 6
            local.get 0
            local.get 10
            i32.add
            local.tee 8
            local.get 0
            local.get 11
            i32.add
            local.tee 3
            local.get 0
            local.get 12
            i32.add
            local.tee 0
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
              local.get 0
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 3
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 8
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 6
              i32.const 0
              i32.store
            end
            local.get 1
            i32.const 4
            i32.add
            local.tee 1
            local.get 13
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 13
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
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      call $free
    end)
  ;; Function 2013
  (func $fn_2013 (type 2) (param i32 i32)
    (local i32 i32 i32)
    local.get 1
    i32.load8_u offset=97
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load
        local.tee 2
        i32.const 3
        i32.and
        i32.eqz
        local.get 1
        i32.load offset=4
        local.tee 4
        local.get 2
        i32.sub
        i32.const 15
        i32.gt_u
        i32.and
        br_if 0 (;@2;)
        local.get 3
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 1
        i32.const 1
        i32.store8 offset=97
        local.get 1
        local.get 4
        i32.store
        br 1 (;@1;)
      end
      local.get 3
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.const 16
      i32.add
      i32.store
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      v128.load align=1
      v128.store align=1
      return
    end
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4)
  ;; Function 2014
  ;; Public source: SkIDChangeListener::List::reset() | src/core/SkIDChangeListener.cpp | match: likely
  (func $fn_2014 (type 0) (param i32)
    (local i32 i32 i32)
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
    i32.load offset=24
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=20
      local.tee 2
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load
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
        i32.const 4
        i32.add
        local.tee 2
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 0
    i32.store offset=24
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
  ;; Function 2015
  (func $fn_2015 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 0
    local.get 1
    i32.ne
    if  ;; label = @1
      local.get 1
      i32.load
      local.set 3
      local.get 1
      i32.const 0
      i32.store
      local.get 0
      i32.load
      local.set 2
      local.get 0
      local.get 3
      i32.store
      block  ;; label = @2
        local.get 2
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
      local.get 0
      local.get 1
      i64.load offset=4 align=4
      i64.store offset=4 align=4
      local.get 0
      i32.const 12
      i32.add
      local.get 1
      i32.const 12
      i32.add
      call $fn_390
      local.get 0
      local.get 1
      i64.load offset=24 align=4
      i64.store offset=24 align=4
      local.get 1
      i32.const 4
      i32.add
      call $fn_762
    end)
  ;; Function 2016
  (func $fn_2016 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 0
    local.get 1
    i32.ne
    if  ;; label = @1
      local.get 1
      i32.load
      local.tee 3
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 0
      i32.load
      local.set 2
      local.get 0
      local.get 3
      i32.store
      block  ;; label = @2
        local.get 2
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
      local.get 0
      local.get 1
      i64.load offset=4 align=4
      i64.store offset=4 align=4
      local.get 0
      i32.const 12
      i32.add
      local.get 1
      i32.const 12
      i32.add
      call $fn_360
      local.get 0
      local.get 1
      i64.load offset=24 align=4
      i64.store offset=24 align=4
    end)
  ;; Function 2017
  ;; Public source: SkIDChangeListener::List::changed() | src/core/SkIDChangeListener.cpp | match: likely
  (func $fn_2017 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 1
    i32.atomic.rmw.sub
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 0
      call $fn_253
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=20
      local.tee 3
      local.set 1
      local.get 2
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 3
        i32.load
        local.tee 1
        i32.atomic.load8_u offset=8
        i32.const 1
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=12
          call_indirect (type 0)
        end
        local.get 3
        i32.const 4
        i32.add
        local.set 1
      end
      local.get 2
      i32.const 1073741823
      i32.and
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 3
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.set 3
        loop  ;; label = @3
          local.get 1
          i32.load
          local.tee 2
          i32.atomic.load8_u offset=8
          i32.const 1
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 2
            local.get 2
            i32.load
            i32.load offset=12
            call_indirect (type 0)
          end
          local.get 1
          i32.load offset=4
          local.tee 2
          i32.atomic.load8_u offset=8
          i32.const 1
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 2
            local.get 2
            i32.load
            i32.load offset=12
            call_indirect (type 0)
          end
          local.get 1
          i32.const 8
          i32.add
          local.tee 1
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=24
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=20
      local.tee 1
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      local.set 2
      loop  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load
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
    i32.const 0
    i32.store offset=24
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
  ;; Function 2018
  ;; Public source: SkCanvas::drawTextBlob(SkTextBlob const*, float, float, SkPaint const&) | src/core/SkCanvas.cpp | match: likely
  ;; Direct callers in the API: pencil_canvas_draw_text_blob
  (func $fn_2018 (type 50) (param i32 i32 f32 f32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 1
      f32.load offset=4
      f32.add
      local.tee 13
      local.get 13
      f32.sub
      local.get 3
      local.get 1
      f32.load offset=8
      f32.add
      f32.mul
      local.get 2
      local.get 1
      f32.load offset=12
      f32.add
      f32.mul
      local.get 3
      local.get 1
      f32.load offset=16
      f32.add
      f32.mul
      local.tee 13
      local.get 13
      f32.ne
      br_if 0 (;@1;)
      local.get 8
      i32.const 12
      i32.add
      local.tee 9
      local.get 1
      i32.const 32
      i32.add
      i32.store
      loop  ;; label = @2
        local.get 9
        i32.load
        local.tee 6
        if  ;; label = @3
          local.get 8
          if  ;; label = @4
            local.get 8
            local.get 6
            i32.load
            i32.store
            local.get 6
            i32.load offset=20
            local.set 5
            local.get 8
            local.get 6
            i32.const 36
            i32.add
            i32.store offset=8
            local.get 8
            local.get 5
            i32.store offset=4
          end
          local.get 9
          local.get 6
          i32.load offset=32
          local.tee 5
          i32.const 4
          i32.and
          if (result i32)  ;; label = @4
            i32.const 0
          else
            local.get 6
            i32.load offset=20
            local.tee 7
            i32.const 1
            i32.shl
            i32.const 3
            i32.add
            i32.const -4
            i32.and
            local.set 10
            block  ;; label = @5
              local.get 5
              i32.const 8
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 7
                local.get 5
                i32.const 3
                i32.and
                i32.const 316432
                i32.add
                i32.load8_u
                i32.mul
                i32.const 2
                i32.shl
                local.set 5
                i32.const 0
                local.set 7
                br 1 (;@5;)
              end
              local.get 7
              i32.const 2
              i32.shl
              local.tee 12
              local.get 6
              local.get 10
              i32.add
              local.get 7
              local.get 5
              i32.const 3
              i32.and
              i32.const 316432
              i32.add
              i32.load8_u
              local.tee 5
              i32.mul
              i32.const 2
              i32.shl
              i32.add
              i32.load offset=36
              local.tee 7
              i32.add
              i32.const 4
              i32.add
              i32.const 0
              local.get 7
              select
              local.set 7
              local.get 5
              local.get 12
              i32.mul
              local.set 5
            end
            local.get 6
            local.get 5
            local.get 10
            i32.add
            local.get 7
            i32.add
            i32.const 39
            i32.add
            i32.const -4
            i32.and
            i32.add
          end
          i32.store
        end
        local.get 6
        if  ;; label = @3
          i32.const 2097152
          local.get 11
          i32.sub
          local.set 6
          local.get 8
          i32.load offset=4
          local.tee 5
          local.get 11
          i32.add
          local.set 11
          local.get 5
          local.get 6
          i32.le_s
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      local.get 0
      i32.load
      i32.load offset=124
      call_indirect (type 50)
    end
    local.get 8
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2019
  ;; Public source: SkCanvas::clipPath(SkPath const&, SkClipOp, bool) | src/core/SkCanvas.cpp | match: close
  ;; Direct callers in the API: pencil_canvas_clip_path
  (func $fn_2019 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.load offset=2596
    i32.load offset=76
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=52
      call_indirect (type 0)
      local.get 0
      i32.load offset=2596
      local.tee 4
      local.get 4
      i32.load offset=76
      i32.const 1
      i32.sub
      i32.store offset=76
      local.get 0
      i32.const 2564
      i32.add
      call $fn_670
      local.set 4
      local.get 0
      i32.load offset=2596
      local.set 6
      local.get 4
      i32.const 0
      i32.store
      local.get 6
      i32.load offset=4
      local.set 7
      local.get 4
      i32.const 0
      i32.store offset=8
      local.get 4
      local.get 7
      i32.store offset=4
      local.get 4
      local.get 6
      v128.load offset=12 align=4
      v128.store offset=12 align=4
      local.get 4
      local.get 6
      v128.load offset=28 align=4
      v128.store offset=28 align=4
      local.get 4
      local.get 6
      v128.load offset=44 align=4
      v128.store offset=44 align=4
      local.get 4
      local.get 6
      v128.load offset=60 align=4
      v128.store offset=60 align=4
      local.get 4
      i32.const 0
      i32.store offset=76
      local.get 0
      local.get 4
      i32.store offset=2596
      local.get 7
      local.get 7
      i32.load
      i32.load offset=20
      call_indirect (type 0)
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load8_u offset=4
          i32.const 2
          i32.and
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=2596
          local.tee 4
          f32.load offset=12
          local.set 8
          local.get 4
          f32.load offset=28
          local.set 9
          local.get 4
          f32.load offset=60
          local.set 10
          local.get 4
          f32.load offset=16
          local.set 11
          local.get 4
          f32.load offset=32
          local.set 12
          local.get 4
          f32.load offset=64
          local.set 13
          local.get 4
          f32.load offset=24
          local.set 14
          local.get 4
          f32.load offset=40
          local.set 15
          local.get 4
          f32.load offset=72
          local.set 16
          local.get 5
          i32.const 128
          i32.store offset=44
          local.get 5
          local.get 16
          f32.store offset=40
          local.get 5
          local.get 15
          f32.store offset=36
          local.get 5
          local.get 14
          f32.store offset=32
          local.get 5
          local.get 13
          f32.store offset=28
          local.get 5
          local.get 12
          f32.store offset=24
          local.get 5
          local.get 11
          f32.store offset=20
          local.get 5
          local.get 10
          f32.store offset=16
          local.get 5
          local.get 9
          f32.store offset=12
          local.get 5
          local.get 8
          f32.store offset=8
          local.get 5
          i32.const 8
          i32.add
          call $fn_252
          i32.const 16
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=64 align=8
          local.get 1
          local.get 5
          i32.const -64
          i32.sub
          local.tee 4
          i32.const 0
          i32.const 0
          call $fn_1049
          if  ;; label = @4
            local.get 0
            local.get 4
            local.get 2
            local.get 3
            local.get 0
            i32.load
            i32.load offset=188
            call_indirect (type 6)
            br 3 (;@1;)
          end
          local.get 5
          i32.const 0
          i32.store offset=56
          local.get 5
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=40 align=8
          local.get 5
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=24 align=8
          local.get 5
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=8 align=8
          local.get 1
          local.get 5
          i32.const -64
          i32.sub
          local.tee 4
          call $fn_2623
          if  ;; label = @4
            local.get 5
            i32.const 8
            i32.add
            local.get 4
            call $fn_875
            br 2 (;@2;)
          end
          local.get 1
          local.get 5
          i32.const 8
          i32.add
          call $fn_3525
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        local.get 0
        i32.load
        i32.load offset=196
        call_indirect (type 6)
        br 1 (;@1;)
      end
      local.get 0
      local.get 5
      i32.const 8
      i32.add
      local.get 2
      local.get 3
      local.get 0
      i32.load
      i32.load offset=192
      call_indirect (type 6)
    end
    local.get 5
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 2020
  ;; Public source: SkCanvas::concat(SkM44 const&) | src/core/SkCanvas.cpp | match: close
  ;; Direct callers in the API: pencil_canvas_concat_4x4
  (func $fn_2020 (type 2) (param i32 i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=2596
    local.tee 2
    i32.load offset=76
    i32.const 0
    i32.gt_s
    if (result i32)  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=52
      call_indirect (type 0)
      local.get 0
      i32.load offset=2596
      local.tee 2
      local.get 2
      i32.load offset=76
      i32.const 1
      i32.sub
      i32.store offset=76
      local.get 0
      i32.const 2564
      i32.add
      call $fn_670
      local.set 2
      local.get 0
      i32.load offset=2596
      local.set 3
      local.get 2
      i32.const 0
      i32.store
      local.get 3
      i32.load offset=4
      local.set 4
      local.get 2
      i32.const 0
      i32.store offset=8
      local.get 2
      local.get 4
      i32.store offset=4
      local.get 2
      local.get 3
      v128.load offset=12 align=4
      v128.store offset=12 align=4
      local.get 2
      local.get 3
      v128.load offset=28 align=4
      v128.store offset=28 align=4
      local.get 2
      local.get 3
      v128.load offset=44 align=4
      v128.store offset=44 align=4
      local.get 2
      local.get 3
      v128.load offset=60 align=4
      v128.store offset=60 align=4
      local.get 2
      i32.const 0
      i32.store offset=76
      local.get 0
      local.get 2
      i32.store offset=2596
      local.get 4
      local.get 4
      i32.load
      i32.load offset=20
      call_indirect (type 0)
      local.get 0
      i32.load offset=2596
    else
      local.get 2
    end
    i32.const 12
    i32.add
    local.tee 2
    local.get 2
    local.get 1
    call $fn_700
    local.get 0
    i32.load offset=2596
    local.tee 2
    i32.load offset=4
    local.get 2
    i32.const 12
    i32.add
    call $fn_1349
    local.get 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=72
    call_indirect (type 2))
  ;; Function 2021
  ;; Public source: SkCanvas::getLocalClipBounds() const | src/core/SkCanvas.cpp | match: exact
  (func $fn_2021 (type 2) (param i32 i32)
    (local i32 i64 i64 i64 i64 i64 i64 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 96
    i32.add
    local.get 1
    call $fn_5143
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i64.load32_s offset=104
          local.tee 3
          local.get 2
          i64.load32_s offset=96
          local.tee 4
          i64.sub
          local.tee 7
          i64.const 0
          i64.le_s
          br_if 0 (;@3;)
          local.get 2
          i64.load32_s offset=108
          local.tee 5
          local.get 2
          i64.load32_s offset=100
          local.tee 6
          i64.sub
          local.tee 8
          i64.const 0
          i64.le_s
          br_if 0 (;@3;)
          local.get 7
          local.get 8
          i64.or
          i64.const 2147483648
          i64.lt_u
          br_if 1 (;@2;)
        end
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=2596
      local.tee 1
      f32.load offset=12
      local.set 9
      local.get 1
      f32.load offset=28
      local.set 10
      local.get 1
      f32.load offset=60
      local.set 11
      local.get 1
      f32.load offset=16
      local.set 12
      local.get 1
      f32.load offset=32
      local.set 13
      local.get 1
      f32.load offset=64
      local.set 14
      local.get 1
      f32.load offset=24
      local.set 15
      local.get 1
      f32.load offset=40
      local.set 16
      local.get 1
      f32.load offset=72
      local.set 17
      local.get 2
      i32.const 128
      i32.store offset=48
      local.get 2
      local.get 17
      f32.store offset=44
      local.get 2
      local.get 16
      f32.store offset=40
      local.get 2
      local.get 15
      f32.store offset=36
      local.get 2
      local.get 14
      f32.store offset=32
      local.get 2
      local.get 13
      f32.store offset=28
      local.get 2
      local.get 12
      f32.store offset=24
      local.get 2
      local.get 11
      f32.store offset=20
      local.get 2
      local.get 10
      f32.store offset=16
      local.get 2
      local.get 9
      f32.store offset=12
      local.get 2
      i32.const 52
      i32.add
      local.get 2
      i32.const 12
      i32.add
      call $fn_303
      local.get 2
      i32.load8_u offset=92
      i32.eqz
      if  ;; label = @2
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        br 1 (;@1;)
      end
      local.get 2
      i64.const 2147483646
      local.get 5
      local.get 5
      i64.const 2147483646
      i64.ge_s
      select
      i32.wrap_i64
      i32.const 1
      i32.add
      f32.convert_i32_s
      f32.store offset=24
      local.get 2
      i64.const 2147483646
      local.get 3
      local.get 3
      i64.const 2147483646
      i64.ge_s
      select
      i32.wrap_i64
      i32.const 1
      i32.add
      f32.convert_i32_s
      f32.store offset=20
      local.get 2
      i64.const -2147483646
      local.get 6
      local.get 6
      i64.const -2147483646
      i64.le_s
      select
      i32.wrap_i64
      i32.const 1
      i32.sub
      f32.convert_i32_s
      f32.store offset=16
      local.get 2
      i64.const -2147483646
      local.get 4
      local.get 4
      i64.const -2147483646
      i64.le_s
      select
      i32.wrap_i64
      i32.const 1
      i32.sub
      f32.convert_i32_s
      f32.store offset=12
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 2
      i32.const 52
      i32.add
      local.get 0
      local.get 2
      i32.const 12
      i32.add
      call $fn_259
      drop
    end
    local.get 2
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 2022
  ;; Public source: std::__2::default_delete<sktext::GlyphRunBuilder>::operator()[abi:nn190106](sktext::GlyphRunBuilder*) const | src/core/SkCanvas.cpp | match: close
  ;; Direct callers in the API: pencil_canvas_draw_glyphs, pencil_canvas_draw_simple_text
  (func $fn_2022 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    if  ;; label = @1
      local.get 0
      i32.load offset=72
      local.tee 1
      if  ;; label = @2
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
      i32.load offset=16
      local.tee 2
      if  ;; label = @2
        local.get 2
        local.tee 1
        local.get 0
        i32.load offset=20
        local.tee 3
        i32.ne
        if  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.const 20
              i32.sub
              i32.load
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
            local.get 2
            local.get 3
            i32.const 56
            i32.sub
            local.tee 3
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 0
          i32.load offset=16
          local.set 1
        end
        local.get 0
        local.get 2
        i32.store offset=20
        local.get 0
        i32.load offset=24
        drop
        local.get 1
        call $free
      end
      local.get 0
      i32.load offset=12
      local.set 1
      local.get 0
      i32.const 0
      i32.store offset=12
      local.get 1
      if  ;; label = @2
        local.get 1
        call $free_if_nonzero_208
      end
      local.get 0
      i32.load offset=4
      local.set 1
      local.get 0
      i32.const 0
      i32.store offset=4
      local.get 1
      if  ;; label = @2
        local.get 1
        call $free_if_nonzero_208
      end
      local.get 0
      call $free
    end)
  ;; Function 2023
  (func $fn_2023 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load
      br_if 0 (;@1;)
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=32 align=8
      i32.const 388
      call $allocate_or_abort_207
      local.get 3
      i32.const 32
      i32.add
      local.get 0
      i32.const 2604
      i32.add
      call $fn_5226
      local.set 4
      local.get 1
      i32.load
      local.set 2
      local.get 1
      local.get 4
      i32.store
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
    local.get 0
    i32.const 1
    i32.store offset=2620
    local.get 0
    i32.const 2564
    i32.add
    call $fn_670
    local.set 2
    local.get 1
    i32.load
    local.set 4
    local.get 2
    i32.const 0
    i32.store offset=8
    local.get 2
    local.get 4
    i32.store offset=4
    local.get 2
    i32.const 0
    i32.store
    local.get 2
    i32.const 362324
    v128.load align=4
    v128.store offset=12 align=4
    local.get 2
    i32.const 362340
    v128.load align=4
    v128.store offset=28 align=4
    local.get 2
    i32.const 362356
    v128.load align=4
    v128.store offset=44 align=4
    local.get 2
    i32.const 362372
    v128.load align=4
    v128.store offset=60 align=4
    local.get 2
    i32.const 0
    i32.store offset=76
    local.get 0
    i32.const 0
    i32.store offset=2628
    local.get 0
    local.get 2
    i32.store offset=2596
    local.get 1
    i32.load
    local.set 2
    local.get 1
    i32.const 0
    i32.store
    local.get 0
    i32.load offset=2600
    local.set 1
    local.get 0
    local.get 2
    i32.store offset=2600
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
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    i32.const 84
    call $allocate_or_abort_207
    local.tee 1
    i32.const 0
    i32.const 84
    memory.fill
    local.get 3
    local.get 1
    i32.store offset=32
    local.get 0
    i32.const 2676
    i32.add
    local.get 3
    i32.const 32
    i32.add
    local.tee 2
    call $fn_311
    drop
    local.get 3
    i32.load offset=32
    local.set 1
    local.get 3
    i32.const 0
    i32.store offset=32
    local.get 1
    if  ;; label = @1
      local.get 1
      call $fn_2022
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      local.tee 1
      local.get 1
      i32.load
      i32.load offset=52
      call_indirect (type 1)
      if  ;; label = @2
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store
        br 1 (;@1;)
      end
      local.get 3
      i32.const 16
      i32.add
      local.get 1
      local.get 1
      i32.load
      i32.load offset=16
      call_indirect (type 2)
      local.get 3
      local.get 3
      v128.load offset=16
      f32x4.convert_i32x4_s
      v128.store offset=32
      local.get 3
      local.get 1
      i32.const 108
      i32.add
      local.get 3
      i32.const 32
      i32.add
      call $fn_699
      local.get 3
      local.get 3
      v128.load
      v128.const i32x4 0xbf800000 0xbf800000 0x3f800000 0x3f800000
      f32x4.add
      v128.store
    end
    local.get 0
    local.get 3
    v128.load
    v128.store offset=2652 align=4
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 2024
  (func $fn_2024 (type 2) (param i32 i32)
    local.get 0
    i32.const 0
    i32.const 68
    call $fn_395
    local.get 0
    i32.load
    i32.load offset=12
    local.tee 0
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.store align=1
      local.get 0
      local.get 1
      i64.load offset=12 align=1
      i64.store offset=4 align=1
      local.get 0
      local.get 1
      v128.load offset=20 align=1
      v128.store offset=12 align=1
      local.get 0
      local.get 1
      i32.load offset=36 align=1
      i32.store offset=28 align=1
      local.get 0
      local.get 1
      v128.load offset=56 align=1
      v128.store offset=48 align=1
      local.get 0
      local.get 1
      v128.load offset=40 align=1
      v128.store offset=32 align=1
      local.get 0
      i32.const -64
      i32.sub
      local.get 1
      i32.load offset=72 align=1
      i32.store align=1
    end)
  ;; Function 2025
  ;; Direct callers in the API: pencil_path_effect_make_dash, pencil_path_make_dashed
  (func $fn_2025 (type 34) (param i32 i32 f32)
    (local i32 i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 1
    i64.load align=4
    local.tee 7
    i64.store offset=8
    local.get 3
    local.get 7
    i64.store offset=16
    i32.const 0
    local.set 1
    block  ;; label = @1
      local.get 2
      local.get 3
      i32.const 8
      i32.add
      call $fn_5251
      if  ;; label = @2
        i32.const 32
        call $allocate_or_abort_207
        local.tee 1
        i32.const 941052
        i32.store
        local.get 1
        i32.const 1
        i32.store offset=4
        local.get 7
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.set 5
        local.get 7
        i64.const 4294967296
        i64.ge_u
        if  ;; label = @3
          local.get 7
          i64.const 4611686018427387904
          i64.ge_u
          br_if 2 (;@1;)
          local.get 5
          i32.const 2
          i32.shl
          local.tee 6
          call $allocate_or_abort_207
          local.set 4
        end
        local.get 1
        i64.const 0
        i64.store offset=24 align=4
        local.get 1
        i64.const -4647714815446351872
        i64.store offset=16 align=4
        local.get 1
        local.get 5
        i32.store offset=12
        local.get 1
        local.get 4
        i32.store offset=8
        local.get 6
        if  ;; label = @3
          local.get 4
          local.get 7
          i32.wrap_i64
          local.get 6
          memory.copy
        end
        local.get 3
        local.get 5
        i32.store offset=28
        local.get 3
        local.get 4
        i32.store offset=24
        local.get 3
        local.get 3
        i64.load offset=24 align=4
        i64.store
        local.get 2
        local.get 3
        local.get 1
        i32.const 20
        i32.add
        local.get 1
        i32.const 28
        i32.add
        local.get 1
        i32.const 24
        i32.add
        local.get 1
        i32.const 16
        i32.add
        call $fn_3349
      end
      local.get 0
      local.get 1
      i32.store
      local.get 3
      i32.const 32
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 2026
  ;; Public source: SkColorSpace::gammaIsLinear() const | src/core/SkColorSpace.cpp | match: exact
  (func $fn_2026 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 12
    i32.add
    i32.const 129660
    i32.const 28
    call $fn_219
    i32.eqz)
  ;; Function 2027
  (func $fn_2027 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 f32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        f32.load offset=8
        local.tee 7
        f32.const 0x0p+0 (;=0;)
        f32.lt
        i32.eqz
        if  ;; label = @3
          local.get 7
          local.get 7
          f32.sub
          local.get 2
          f32.load offset=12
          f32.mul
          local.get 2
          f32.load offset=4
          f32.mul
          local.tee 7
          local.get 7
          f32.eq
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          f32.load offset=8
          local.tee 7
          local.get 7
          f32.sub
          local.get 1
          f32.load offset=12
          f32.mul
          local.tee 7
          local.get 7
          f32.ne
          br_if 0 (;@3;)
          local.get 1
          f32.load offset=20
          local.tee 7
          local.get 7
          f32.sub
          local.get 1
          f32.load offset=24
          f32.mul
          local.tee 7
          local.get 7
          f32.ne
          br_if 0 (;@3;)
          local.get 1
          f32.load offset=36
          local.tee 7
          f32.abs
          f32.const 0x1p+0 (;=1;)
          f32.gt
          br_if 0 (;@3;)
          local.get 1
          f32.load offset=32
          local.tee 8
          local.get 8
          f32.sub
          local.get 7
          f32.mul
          local.get 1
          f32.load offset=16
          f32.mul
          local.get 1
          f32.load offset=28
          f32.mul
          local.tee 7
          local.get 7
          f32.eq
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 3
      i32.load
      local.set 6
      local.get 3
      i32.const 0
      i32.store
      local.get 0
      local.get 6
      i32.store
      block  ;; label = @2
        local.get 4
        i32.load8_u offset=16
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        local.get 6
        i32.store offset=24
        local.get 5
        i32.const 28
        i32.add
        local.get 4
        local.get 5
        i32.const 24
        i32.add
        call $fn_5173
        local.get 5
        i32.load offset=28
        local.set 3
        local.get 5
        i32.const 0
        i32.store offset=28
        local.get 0
        local.get 3
        i32.store
        local.get 5
        i32.load offset=24
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        local.get 3
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      i32.const 96
      call $allocate_or_abort_207
      local.get 5
      local.get 0
      i32.load
      i32.store offset=20
      local.get 5
      i32.const 0
      i32.store16 offset=14
      local.get 5
      i32.const 0
      i32.store16 offset=28 align=1
      local.get 5
      i32.const 20
      i32.add
      i32.const 1
      local.get 5
      i32.const 14
      i32.add
      call $fn_582
      local.tee 3
      i32.const 940656
      i32.store
      local.get 3
      local.get 1
      i64.load align=4
      i64.store offset=40 align=4
      local.get 3
      local.get 1
      v128.load offset=8 align=4
      v128.store offset=48 align=4
      local.get 3
      i32.const -64
      i32.sub
      local.get 1
      v128.load offset=24 align=4
      v128.store align=4
      local.get 3
      local.get 2
      v128.load align=4
      v128.store offset=80 align=4
      local.get 0
      local.get 3
      i32.store
      block  ;; label = @2
        local.get 5
        i32.load offset=20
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
      local.get 4
      i32.load8_u offset=16
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 5
      local.get 0
      i32.load
      i32.store offset=16
      local.get 5
      i32.const 28
      i32.add
      local.get 4
      local.get 5
      i32.const 16
      i32.add
      call $fn_5173
      local.get 5
      i32.load offset=28
      local.set 1
      local.get 5
      i32.const 0
      i32.store offset=28
      local.get 0
      local.get 1
      i32.store
      local.get 5
      i32.load offset=16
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
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 2028
  ;; Direct call path from pencil_image_filter_make_shader
  ;; Direct callers in the API: pencil_image_filter_make_shader
  (func $via_image_filter_make_shader_2028 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 5
      i32.eqz
      if  ;; label = @2
        local.get 0
        call $fn_1350
        br 1 (;@1;)
      end
      i32.const 48
      call $allocate_or_abort_207
      local.get 1
      i32.const 0
      i32.store
      local.get 4
      i32.const 0
      i32.store16 offset=2
      local.get 4
      i32.const 0
      i32.store16 offset=10 align=1
      i32.const 0
      i32.const 0
      local.get 4
      i32.const 2
      i32.add
      call $fn_582
      local.tee 1
      local.get 2
      i32.store8 offset=44
      local.get 1
      local.get 5
      i32.store offset=40
      local.get 1
      i32.const 940588
      i32.store
      local.get 0
      local.get 1
      i32.store
      local.get 3
      i32.load8_u offset=16
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store
      local.get 4
      local.get 1
      i32.store offset=12
      local.get 4
      i32.const 4
      i32.add
      local.get 3
      i32.const 3
      local.get 4
      i32.const 12
      i32.add
      call $fn_784
      block  ;; label = @2
        local.get 4
        i32.load offset=12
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
      local.get 4
      i32.load offset=4
      local.set 2
      local.get 4
      i32.const 0
      i32.store offset=4
      local.get 0
      i32.load
      local.set 1
      local.get 0
      local.get 2
      i32.store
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
      local.get 4
      i32.load offset=4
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
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2029
  (func $fn_2029 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 16
    i32.add
    local.tee 4
    local.get 1
    call $fn_537
    local.get 3
    i32.const 0
    i32.store offset=12
    local.get 0
    local.get 4
    local.get 3
    i32.const 12
    i32.add
    local.get 2
    call $fn_1738
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 2030
  ;; Public source: skif::FilterResult::applyCrop(skif::Context const&, skif::LayerSpace<SkIRect> const&, SkTileMode) const | src/core/SkImageFilterTypes.cpp | match: close
  (func $fn_2030 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 f64 f64 f64 f64 f64 f64 f64 f64 f64 f32 f32 f32 f32)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      i32.const 1854548
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1854548
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1854548
      i32.const 257
      i32.store16 align=1
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load offset=8
          local.get 3
          i32.load
          i32.le_s
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=12
          local.get 3
          i32.load offset=4
          i32.le_s
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=204
          local.get 2
          i32.load offset=196
          i32.le_s
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=208
          local.get 2
          i32.load offset=200
          i32.gt_s
          br_if 1 (;@2;)
        end
        local.get 0
        i64.const 0
        i64.store align=4
        local.get 0
        i32.const 3
        i32.store offset=32
        local.get 0
        i32.const 362388
        i64.load align=4
        i64.store offset=8 align=4
        local.get 0
        i32.const 362396
        v128.load align=4
        v128.store offset=16 align=4
        local.get 5
        i64.const 69784829952
        i64.store offset=48
        local.get 5
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=32
        local.get 5
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=16
        local.get 5
        i32.const 16
        i32.add
        f32.const 0x0p+0 (;=0;)
        f32.const 0x0p+0 (;=0;)
        call $fn_292
        local.get 0
        local.get 5
        i64.load offset=48
        i64.store offset=68 align=4
        local.get 0
        local.get 5
        v128.load offset=32
        v128.store offset=52 align=4
        local.get 0
        local.get 5
        v128.load offset=16
        v128.store offset=36 align=4
        i32.const 0
        local.set 2
        local.get 0
        i32.const 0
        i32.store offset=76
        i32.const 0
        local.set 1
        local.get 0
        i32.load
        local.tee 3
        if  ;; label = @3
          local.get 3
          i32.load offset=20
          local.get 3
          i32.load offset=12
          i32.sub
          local.set 2
          local.get 3
          i32.load offset=16
          local.get 3
          i32.load offset=8
          i32.sub
          local.set 1
        end
        local.get 5
        local.get 2
        i32.store offset=28
        local.get 5
        local.get 1
        i32.store offset=24
        local.get 5
        i64.const 0
        i64.store offset=16 align=4
        local.get 0
        i32.const 80
        i32.add
        local.get 5
        i32.const 16
        i32.add
        local.get 0
        i32.const 36
        i32.add
        call $fn_415
        br 1 (;@1;)
      end
      local.get 5
      local.get 3
      v128.load align=4
      v128.store offset=80
      block  ;; label = @2
        local.get 1
        i32.load
        if  ;; label = @3
          local.get 5
          i32.const 80
          i32.add
          local.tee 6
          local.get 6
          local.get 1
          i32.const 80
          i32.add
          call $fn_248
          br_if 1 (;@2;)
        end
        local.get 0
        i64.const 0
        i64.store align=4
        local.get 0
        i32.const 3
        i32.store offset=32
        local.get 0
        i32.const 362388
        i64.load align=4
        i64.store offset=8 align=4
        local.get 0
        i32.const 362396
        v128.load align=4
        v128.store offset=16 align=4
        local.get 5
        i64.const 69784829952
        i64.store offset=48
        local.get 5
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=32
        local.get 5
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=16
        local.get 5
        i32.const 16
        i32.add
        f32.const 0x0p+0 (;=0;)
        f32.const 0x0p+0 (;=0;)
        call $fn_292
        local.get 0
        local.get 5
        i64.load offset=48
        i64.store offset=68 align=4
        local.get 0
        local.get 5
        v128.load offset=32
        v128.store offset=52 align=4
        local.get 0
        local.get 5
        v128.load offset=16
        v128.store offset=36 align=4
        i32.const 0
        local.set 2
        local.get 0
        i32.const 0
        i32.store offset=76
        i32.const 0
        local.set 1
        local.get 0
        i32.load
        local.tee 3
        if  ;; label = @3
          local.get 3
          i32.load offset=20
          local.get 3
          i32.load offset=12
          i32.sub
          local.set 2
          local.get 3
          i32.load offset=16
          local.get 3
          i32.load offset=8
          i32.sub
          local.set 1
        end
        local.get 5
        local.get 2
        i32.store offset=28
        local.get 5
        local.get 1
        i32.store offset=24
        local.get 5
        i64.const 0
        i64.store offset=16 align=4
        local.get 0
        i32.const 80
        i32.add
        local.get 5
        i32.const 16
        i32.add
        local.get 0
        i32.const 36
        i32.add
        call $fn_415
        br 1 (;@1;)
      end
      local.get 5
      local.get 2
      i32.const 196
      i32.add
      local.tee 6
      v128.load align=4
      v128.store offset=96 align=8
      local.get 5
      local.get 3
      v128.load align=4
      v128.store offset=64 align=8
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          br_table 0 (;@3;) 1 (;@2;) 1 (;@2;) 0 (;@3;) 1 (;@2;)
        end
        local.get 5
        i32.const -64
        i32.sub
        local.tee 3
        local.get 3
        local.get 5
        i32.const 96
        i32.add
        call $fn_248
        br_if 0 (;@2;)
        local.get 4
        i32.const 3
        i32.eq
        if  ;; label = @3
          local.get 5
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=64 align=8
          br 1 (;@2;)
        end
        local.get 5
        local.get 5
        v128.load offset=64 align=8
        v128.store offset=16 align=8
        local.get 5
        local.get 5
        v128.load offset=96 align=8
        v128.store offset=128 align=8
        local.get 5
        i32.const 112
        i32.add
        local.get 5
        i32.const 16
        i32.add
        local.get 5
        i32.const 128
        i32.add
        call $fn_1934
        local.get 5
        local.get 5
        v128.load offset=112 align=8
        v128.store offset=64 align=8
      end
      local.get 5
      i32.const 80
      i32.add
      local.tee 3
      local.get 3
      local.get 5
      i32.const -64
      i32.sub
      call $fn_248
      i32.eqz
      if  ;; label = @2
        local.get 0
        i64.const 0
        i64.store align=4
        local.get 0
        i32.const 3
        i32.store offset=32
        local.get 0
        i32.const 362388
        i64.load align=4
        i64.store offset=8 align=4
        local.get 0
        i32.const 362396
        v128.load align=4
        v128.store offset=16 align=4
        local.get 5
        i64.const 69784829952
        i64.store offset=48
        local.get 5
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=32
        local.get 5
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=16
        local.get 5
        i32.const 16
        i32.add
        f32.const 0x0p+0 (;=0;)
        f32.const 0x0p+0 (;=0;)
        call $fn_292
        local.get 0
        local.get 5
        i64.load offset=48
        i64.store offset=68 align=4
        local.get 0
        local.get 5
        v128.load offset=32
        v128.store offset=52 align=4
        local.get 0
        local.get 5
        v128.load offset=16
        v128.store offset=36 align=4
        i32.const 0
        local.set 2
        local.get 0
        i32.const 0
        i32.store offset=76
        i32.const 0
        local.set 1
        local.get 0
        i32.load
        local.tee 3
        if  ;; label = @3
          local.get 3
          i32.load offset=20
          local.get 3
          i32.load offset=12
          i32.sub
          local.set 2
          local.get 3
          i32.load offset=16
          local.get 3
          i32.load offset=8
          i32.sub
          local.set 1
        end
        local.get 5
        local.get 2
        i32.store offset=28
        local.get 5
        local.get 1
        i32.store offset=24
        local.get 5
        i64.const 0
        i64.store offset=16 align=4
        local.get 0
        i32.const 80
        i32.add
        local.get 5
        i32.const 16
        i32.add
        local.get 0
        i32.const 36
        i32.add
        call $fn_415
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          br_table 1 (;@2;) 0 (;@3;) 0 (;@3;) 1 (;@2;) 0 (;@3;)
        end
        local.get 2
        i32.load offset=204
        f64.convert_i32_s
        local.get 5
        i32.load offset=64
        f64.convert_i32_s
        local.tee 9
        f64.sub
        local.get 5
        i32.load offset=72
        f64.convert_i32_s
        local.get 9
        f64.sub
        local.tee 14
        f64.div
        f64.ceil
        local.get 2
        i32.load offset=196
        f64.convert_i32_s
        local.get 9
        f64.sub
        local.get 14
        f64.div
        f64.floor
        local.tee 11
        f64.sub
        f64.const 0x1p+0 (;=1;)
        f64.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=208
        f64.convert_i32_s
        local.get 5
        i32.load offset=68
        f64.convert_i32_s
        local.tee 10
        f64.sub
        local.get 5
        i32.load offset=76
        f64.convert_i32_s
        local.get 10
        f64.sub
        local.tee 15
        f64.div
        f64.ceil
        local.get 2
        i32.load offset=200
        f64.convert_i32_s
        local.get 10
        f64.sub
        local.get 15
        f64.div
        f64.floor
        local.tee 13
        f64.sub
        f64.const 0x1p+0 (;=1;)
        f64.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 10
        f64.neg
        local.set 16
        local.get 9
        f64.neg
        local.set 12
        f32.const 0x1p+0 (;=1;)
        local.set 19
        block  ;; label = @3
          local.get 4
          i32.const 2
          i32.ne
          if  ;; label = @4
            f32.const 0x1p+0 (;=1;)
            local.set 18
            br 1 (;@3;)
          end
          local.get 14
          local.get 9
          f64.add
          local.get 12
          local.get 11
          local.get 11
          f64.const 0x1p-1 (;=0.5;)
          f64.mul
          f64.trunc
          local.tee 12
          local.get 12
          f64.add
          f64.sub
          local.get 11
          f64.copysign
          f64.const 0x1p-12 (;=0.000244141;)
          f64.gt
          local.tee 3
          select
          local.set 12
          f32.const -0x1p+0 (;=-1;)
          local.set 18
          f32.const -0x1p+0 (;=-1;)
          f32.const 0x1p+0 (;=1;)
          local.get 3
          select
          local.set 19
          local.get 13
          local.get 13
          f64.const 0x1p-1 (;=0.5;)
          f64.mul
          f64.trunc
          local.tee 17
          local.get 17
          f64.add
          f64.sub
          local.get 13
          f64.copysign
          f64.const 0x1p-12 (;=0.000244141;)
          f64.gt
          i32.eqz
          if  ;; label = @4
            f32.const 0x1p+0 (;=1;)
            local.set 18
            br 1 (;@3;)
          end
          local.get 15
          local.get 10
          f64.add
          local.set 16
        end
        local.get 14
        local.get 11
        f64.mul
        local.get 9
        f64.add
        local.get 12
        f64.add
        local.tee 9
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        local.get 9
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        f64.lt
        select
        local.tee 11
        f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
        local.get 11
        f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
        f64.gt
        select
        i32.trunc_sat_f64_s
        f32.convert_i32_s
        local.get 9
        f32.demote_f64
        local.tee 20
        f32.ne
        br_if 0 (;@2;)
        local.get 15
        local.get 13
        f64.mul
        local.get 10
        f64.add
        local.get 16
        f64.add
        local.tee 9
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        local.get 9
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        f64.lt
        select
        local.tee 10
        f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
        local.get 10
        f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
        f64.gt
        select
        i32.trunc_sat_f64_s
        f32.convert_i32_s
        local.get 9
        f32.demote_f64
        local.tee 21
        f32.ne
        br_if 0 (;@2;)
        local.get 5
        i32.const 128
        i32.add
        local.get 19
        local.get 18
        local.get 20
        local.get 21
        call $fn_757
        local.get 5
        i32.const 1
        i32.store8 offset=56
        local.get 5
        local.get 5
        i32.load offset=164
        i32.store offset=52
        local.get 5
        local.get 5
        f32.load offset=160
        f32.store offset=48
        local.get 5
        local.get 5
        v128.load offset=144
        v128.store offset=32
        local.get 5
        local.get 5
        v128.load offset=128
        v128.store offset=16
        local.get 0
        local.get 1
        local.get 2
        local.get 5
        i32.const 16
        i32.add
        i32.const 362388
        call $fn_1740
        br 1 (;@1;)
      end
      local.get 5
      i32.const 80
      i32.add
      local.tee 8
      local.set 3
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.const 3
            i32.eq
            br_if 0 (;@4;)
            local.get 5
            i32.const -64
            i32.sub
            local.tee 7
            local.get 6
            local.tee 3
            call $fn_1526
            br_if 0 (;@4;)
            local.get 8
            local.get 7
            call $fn_1526
            br_if 1 (;@3;)
            local.get 4
            br_if 2 (;@2;)
            local.get 1
            i32.load offset=32
            i32.const 3
            i32.ne
            br_if 2 (;@2;)
            local.get 5
            local.get 5
            v128.load offset=80
            v128.const i32x4 0x80000002 0x80000002 0x80000002 0x80000002
            i32x4.max_s
            local.get 5
            v128.load64_zero offset=88
            v128.const i32x4 0x7ffffffe 0x7ffffffe 0x7ffffffe 0x7ffffffe
            i32x4.min_s
            i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
            v128.const i32x4 0xffffffff 0xffffffff 0x00000001 0x00000001
            i32x4.add
            v128.store offset=80
            local.get 7
            local.get 7
            local.get 8
            call $fn_248
            drop
            br 2 (;@2;)
          end
          local.get 5
          local.get 3
          v128.load align=4
          v128.store offset=64 align=8
          i32.const 3
          local.set 4
        end
        local.get 1
        i32.load offset=32
        local.set 3
        local.get 5
        i32.const 128
        i32.add
        local.get 1
        i32.const 36
        i32.add
        local.get 5
        i32.const 16
        i32.add
        call $fn_3327
        block  ;; label = @3
          local.get 5
          i32.load8_u offset=128
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 5
          i32.load8_u offset=129
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 4
          i32.or
          local.tee 7
          if  ;; label = @4
            global.get 0
            i32.const 16
            i32.sub
            local.tee 3
            global.set 0
            local.get 3
            local.get 5
            i32.const -64
            i32.sub
            v128.load align=4
            v128.store align=8
            local.get 1
            i32.const 908636
            local.get 3
            i32.const 0
            call $fn_1345
            local.get 3
            i32.const 16
            i32.add
            global.set 0
            i32.const 2
            i32.and
            br_if 1 (;@3;)
          end
          local.get 0
          local.get 1
          local.get 5
          i32.const 16
          i32.add
          local.get 5
          i32.const -64
          i32.sub
          local.get 7
          i32.eqz
          call $fn_1741
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              local.get 4
              i32.store offset=32
              local.get 4
              i32.const 3
              i32.eq
              br_if 0 (;@5;)
              local.get 0
              local.get 6
              v128.load align=4
              v128.store offset=80 align=4
              local.get 0
              i32.const 4
              i32.add
              local.set 3
              br 1 (;@4;)
            end
            local.get 0
            i32.const 4
            i32.add
            local.set 3
            local.get 4
            i32.const 3
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=4
            i32.const 2
            i32.ne
            br_if 3 (;@1;)
          end
          local.get 3
          i32.const 0
          i32.store
          br 2 (;@1;)
        end
        local.get 4
        i32.const 3
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        i32.load
        local.tee 2
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 0
        local.get 2
        i32.store
        local.get 0
        i32.const 4
        i32.add
        local.get 1
        i32.const 4
        i32.add
        i32.const 72
        memory.copy
        local.get 1
        i32.load offset=76
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 0
        local.get 1
        i32.store offset=76
        local.get 0
        local.get 5
        v128.load offset=64 align=8
        v128.store offset=80 align=4
        br 1 (;@1;)
      end
      local.get 5
      local.get 5
      v128.load offset=64 align=8
      v128.store align=8
      local.get 0
      local.get 1
      local.get 2
      local.get 5
      i32.const 1
      call $fn_1506
      local.get 0
      i32.load
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 4
      i32.store offset=32
      local.get 0
      local.get 6
      v128.load align=4
      v128.store offset=80 align=4
    end
    local.get 5
    i32.const 176
    i32.add
    global.set 0)
  ;; Function 2031
  ;; Public source: skif::LayerSpace<SkMatrix>::inverseMapRect(skif::LayerSpace<SkIRect> const&, skif::LayerSpace<SkIRect>*) const | src/core/SkImageFilterTypes.cpp | match: exact
  (func $fn_2031 (type 5) (param i32 i32 i32) (result i32)
    (local f64 f64 f64 f64 f64 i32 i32 i32 f32 f32 f32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=8
        local.get 1
        i32.load
        i32.gt_s
        if  ;; label = @3
          local.get 1
          i32.load offset=12
          local.get 1
          i32.load offset=4
          i32.gt_s
          br_if 1 (;@2;)
        end
        local.get 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        i32.const 1
        local.set 9
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=36
      local.tee 9
      i32.const 128
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 0
        call $fn_252
        local.tee 9
        i32.store offset=36
      end
      local.get 9
      i32.const 12
      i32.and
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 9
        local.get 0
        f32.load
        local.tee 11
        f32.const 0x0p+0 (;=0;)
        f32.eq
        br_if 1 (;@1;)
        local.get 0
        f32.load offset=16
        local.tee 12
        f32.const 0x0p+0 (;=0;)
        f32.eq
        br_if 1 (;@1;)
        local.get 1
        i32.load
        local.set 9
        local.get 1
        i32.load offset=8
        local.set 10
        local.get 0
        f32.load offset=8
        local.set 13
        local.get 2
        local.get 1
        i32.load offset=12
        f64.convert_i32_s
        local.get 0
        f32.load offset=20
        f64.promote_f32
        local.tee 5
        f64.sub
        local.get 12
        f64.promote_f32
        local.tee 4
        f64.div
        local.tee 3
        local.get 1
        i32.load offset=4
        f64.convert_i32_s
        local.get 5
        f64.sub
        local.get 4
        f64.div
        local.tee 5
        local.get 3
        local.get 5
        f64.gt
        select
        f64.const -0x1.0624dep-10 (;=-0.001;)
        f64.add
        f64.ceil
        local.tee 4
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        local.get 4
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        f64.lt
        select
        local.tee 4
        f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
        local.get 4
        f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
        f64.gt
        select
        i32.trunc_sat_f64_s
        i32.store offset=12
        local.get 2
        local.get 10
        f64.convert_i32_s
        local.get 13
        f64.promote_f32
        local.tee 6
        f64.sub
        local.get 11
        f64.promote_f32
        local.tee 7
        f64.div
        local.tee 4
        local.get 9
        f64.convert_i32_s
        local.get 6
        f64.sub
        local.get 7
        f64.div
        local.tee 6
        local.get 4
        local.get 6
        f64.gt
        select
        f64.const -0x1.0624dep-10 (;=-0.001;)
        f64.add
        f64.ceil
        local.tee 7
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        local.get 7
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        f64.lt
        select
        local.tee 7
        f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
        local.get 7
        f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
        f64.gt
        select
        i32.trunc_sat_f64_s
        i32.store offset=8
        local.get 2
        local.get 3
        local.get 5
        local.get 3
        local.get 5
        f64.lt
        select
        f64.const 0x1.0624dep-10 (;=0.001;)
        f64.add
        f64.floor
        local.tee 3
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        local.get 3
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        f64.lt
        select
        local.tee 3
        f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
        local.get 3
        f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
        f64.gt
        select
        i32.trunc_sat_f64_s
        i32.store offset=4
        local.get 2
        local.get 4
        local.get 6
        local.get 4
        local.get 6
        f64.lt
        select
        f64.const 0x1.0624dep-10 (;=0.001;)
        f64.add
        f64.floor
        local.tee 3
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        local.get 3
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        f64.lt
        select
        local.tee 3
        f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
        local.get 3
        f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
        f64.gt
        select
        i32.trunc_sat_f64_s
        i32.store
        i32.const 1
        local.set 9
        br 1 (;@1;)
      end
      local.get 8
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=8
      local.get 8
      local.get 1
      v128.load align=4
      f32x4.convert_i32x4_s
      v128.store
      local.get 0
      local.get 8
      i32.const 16
      i32.add
      local.get 8
      call $fn_2032
      local.tee 9
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      f32.load offset=16
      local.set 11
      local.get 8
      f32.load offset=20
      local.set 12
      local.get 8
      f32.load offset=24
      local.set 13
      local.get 2
      local.get 8
      f32.load offset=28
      f32.const -0x1.0624dep-10 (;=-0.001;)
      f32.add
      f32.ceil
      local.tee 14
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 14
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 14
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 14
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      i32.store offset=12
      local.get 2
      local.get 13
      f32.const -0x1.0624dep-10 (;=-0.001;)
      f32.add
      f32.ceil
      local.tee 13
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 13
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 13
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 13
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      i32.store offset=8
      local.get 2
      local.get 12
      f32.const 0x1.0624dep-10 (;=0.001;)
      f32.add
      f32.floor
      local.tee 12
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 12
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 12
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 12
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      i32.store offset=4
      local.get 2
      local.get 11
      f32.const 0x1.0624dep-10 (;=0.001;)
      f32.add
      f32.floor
      local.tee 11
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 11
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 11
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 11
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      i32.store
    end
    local.get 8
    i32.const 32
    i32.add
    global.set 0
    local.get 9)
  ;; Function 2032
  ;; Public source: SkMatrixPriv::InverseMapRect(SkMatrix const&, SkRect*, SkRect const&) | src/core/SkImageFilterTypes.cpp (shared by several files) | match: exact
  (func $fn_2032 (type 5) (param i32 i32 i32) (result i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 12
    global.set 0
    local.get 0
    i32.load offset=36
    local.tee 11
    i32.const 128
    i32.and
    if  ;; label = @1
      local.get 0
      local.get 0
      call $fn_252
      local.tee 11
      i32.store offset=36
    end
    block  ;; label = @1
      local.get 11
      i32.const 12
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 0
        f32.load
        f32.const 0x0p+0 (;=0;)
        f32.eq
        br_if 1 (;@1;)
        local.get 0
        f32.load offset=16
        f32.const 0x0p+0 (;=0;)
        f32.eq
        br_if 1 (;@1;)
        local.get 0
        f32.load offset=20
        local.set 3
        local.get 2
        f32.load offset=12
        local.get 0
        f32.load offset=8
        local.set 5
        local.get 2
        f32.load offset=8
        local.set 6
        local.get 2
        f32.load offset=4
        local.set 7
        local.get 2
        f32.load
        local.set 8
        local.get 11
        i32.const 128
        i32.and
        if  ;; label = @3
          local.get 0
          local.get 0
          call $fn_252
          local.tee 11
          i32.store offset=36
        end
        local.get 3
        f32.sub
        local.set 4
        local.get 6
        local.get 5
        f32.sub
        local.set 6
        local.get 7
        local.get 3
        f32.sub
        local.set 3
        local.get 8
        local.get 5
        f32.sub
        local.set 5
        block  ;; label = @3
          local.get 11
          i32.const 14
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          f32.const 0x1p+0 (;=1;)
          local.get 0
          f32.load offset=16
          f32.div
          local.tee 9
          f32.mul
          local.set 7
          local.get 6
          f32.const 0x1p+0 (;=1;)
          local.get 0
          f32.load
          f32.div
          local.tee 10
          f32.mul
          local.set 6
          local.get 3
          local.get 9
          f32.mul
          local.set 4
          local.get 5
          local.get 10
          f32.mul
          local.set 8
          block  ;; label = @4
            local.get 10
            f32.const 0x0p+0 (;=0;)
            f32.lt
            local.tee 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 9
            f32.const 0x0p+0 (;=0;)
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            local.set 5
            local.get 7
            local.set 3
            local.get 8
            local.set 6
            br 1 (;@3;)
          end
          local.get 0
          if  ;; label = @4
            local.get 6
            local.set 5
            local.get 4
            local.set 3
            local.get 8
            local.set 6
            local.get 7
            local.set 4
            br 1 (;@3;)
          end
          local.get 9
          f32.const 0x0p+0 (;=0;)
          f32.lt
          i32.eqz
          if  ;; label = @4
            local.get 8
            local.set 5
            local.get 4
            local.set 3
            local.get 7
            local.set 4
            br 1 (;@3;)
          end
          local.get 8
          local.set 5
          local.get 7
          local.set 3
        end
        local.get 1
        local.get 4
        f32.store offset=12 align=1
        local.get 1
        local.get 6
        f32.store offset=8 align=1
        local.get 1
        local.get 3
        f32.store offset=4 align=1
        local.get 1
        local.get 5
        f32.store align=1
        i32.const 1
        local.set 13
        br 1 (;@1;)
      end
      local.get 12
      i32.const 4
      i32.add
      local.tee 11
      local.get 0
      call $fn_303
      local.get 12
      i32.load8_u offset=44
      local.tee 13
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 11
      local.get 1
      local.get 2
      call $fn_259
      drop
    end
    local.get 12
    i32.const 48
    i32.add
    global.set 0
    local.get 13)
  ;; Function 2033
  ;; Public source: skif::LayerSpace<SkSize>::round() const | src/core/SkImageFilterTypes.cpp | match: exact
  (func $fn_2033 (type 2) (param i32 i32)
    (local v128 v128)
    local.get 0
    v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
    local.get 1
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
    f64x2.add
    f64x2.floor
    local.tee 2
    f64x2.extract_lane 0
    f32.demote_f64
    f32x4.splat
    local.get 2
    f64x2.extract_lane 1
    f32.demote_f64
    f32x4.replace_lane 1
    f32x4.pmin
    local.tee 2
    f32x4.extract_lane 1
    i32.trunc_sat_f32_s
    i64.extend_i32_u
    i64.const 32
    i64.shl
    i64.const -9223371487098961920
    local.get 2
    v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
    f32x4.gt
    local.tee 3
    i64x2.extend_low_i32x4_s
    i32x4.extract_lane 2
    i32.const 1
    i32.and
    select
    local.get 2
    f32x4.extract_lane 0
    i32.trunc_sat_f32_s
    i64.extend_i32_u
    i64.const 2147483776
    local.get 3
    i32x4.extract_lane 0
    i32.const 1
    i32.and
    select
    i64.or
    i64.store align=4)
  ;; Function 2034
  ;; Public source: skif::Vector skif::Mapping::map<skif::Vector>(skif::Vector const&, SkMatrix const&) | src/core/SkImageFilterTypes.cpp | match: exact
  (func $fn_2034 (type 4) (param i32 i32 i32)
    (local i32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 1
    i64.load align=4
    i64.store offset=24
    local.get 3
    i32.const 1
    i32.store offset=36
    local.get 3
    local.get 3
    i32.const 24
    i32.add
    local.tee 1
    i64.extend_i32_u
    i64.const 4294967296
    i64.or
    local.tee 4
    i64.store offset=16
    local.get 3
    local.get 4
    i64.store offset=40
    local.get 3
    local.get 1
    i32.store offset=32
    local.get 3
    local.get 3
    i64.load offset=32 align=4
    i64.store offset=8
    local.get 2
    local.get 3
    i32.const 16
    i32.add
    local.get 3
    i32.const 8
    i32.add
    call $via_picture_recorder_finish_587
    local.get 0
    local.get 3
    i64.load offset=24
    i64.store align=4
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 2035
  ;; Initial table slot: 3162, 3163, 3164, 3165, 3166
  (func $fn_2035 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 17
    i32.sub
    local.tee 0
    local.get 0
    i32.load
    i32.load
    call_indirect (type 1)
    drop
    local.get 0)
  ;; Function 2036
  ;; Initial table slot: 3154
  (func $fn_2036 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 939204
    i32.store
    local.get 0
    i32.load offset=36
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 0
      i32.store offset=2628
      local.get 0
      local.get 0
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      local.tee 1
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.load offset=36
        local.get 1
        i32.load
        i32.load offset=24
        call_indirect (type 2)
      end
      local.get 0
      i32.const 0
      i32.store offset=36
    end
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
      i32.load offset=44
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
    i32.load offset=40
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=40
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 2037
  (func $fn_2037 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i64)
    local.get 2
    i32.eqz
    if  ;; label = @1
      local.get 1
      i32.load offset=4
      local.tee 2
      i32.const 30
      i32.ge_u
      if  ;; label = @2
        unreachable
      end
      local.get 1
      i64.load32_s offset=12
      local.get 2
      i32.const 2
      i32.shl
      i32.const 129996
      i32.add
      i64.load32_s
      i64.mul
      local.tee 6
      i32.wrap_i64
      i32.const 0
      local.get 6
      i64.const 2147483648
      i64.lt_u
      select
      local.set 2
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=16
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      local.tee 4
      i32.const 29
      i32.gt_u
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      i32.const 3
      i32.gt_u
      br_if 0 (;@1;)
      local.get 4
      i32.const 30
      i32.ge_u
      if  ;; label = @2
        unreachable
      end
      local.get 2
      i64.extend_i32_u
      local.get 4
      i32.const 2
      i32.shl
      i32.const 129996
      i32.add
      i64.load32_s
      local.get 3
      i64.extend_i32_u
      i64.mul
      i64.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      local.tee 3
      i32.const 30
      i32.ge_u
      if  ;; label = @2
        unreachable
      end
      i32.const -1
      local.get 3
      i32.const 2
      i32.shl
      i32.const 129760
      i32.add
      i32.load
      i32.shl
      local.get 2
      i32.and
      local.get 2
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      call $fn_857
      local.tee 3
      i32.const -1
      i32.eq
      br_if 0 (;@1;)
      local.get 3
      i32.const 1
      call $fn_313
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      i32.const 88
      call $allocate_or_abort_207
      local.get 1
      i32.load offset=12
      local.get 1
      i32.load offset=16
      local.get 3
      local.get 2
      call $fn_5113
      local.tee 5
      i32.const 939048
      i32.store
    end
    local.get 0
    local.get 5
    i32.store)
  ;; Function 2038
  ;; Public source: SkSpecialImages::AsBitmap(SkSpecialImage const*, SkBitmap*) | src/core/SkSpecialImage.cpp | match: exact
  (func $fn_2038 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=28
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.const 56
      i32.add
      local.get 1
      local.get 0
      i32.const 8
      i32.add
      call $fn_1202
      local.set 2
    end
    local.get 2)
  ;; Function 2039
  ;; Public source: SkDevice::scalerContextFlags() const | src/core/SkDevice.cpp | match: exact
  (func $fn_2039 (type 1) (param i32) (result i32)
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 0
      if  ;; label = @2
        i32.const 2
        local.get 0
        call $fn_2026
        br_if 1 (;@1;)
        drop
      end
      i32.const 3
    end)
  ;; Function 2040
  ;; Public source: SkDevice::SkDevice(SkImageInfo const&, SkSurfaceProps const&) | src/core/SkDevice.cpp | match: close
  (func $fn_2040 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 v128)
    local.get 0
    i32.const 1
    i32.store offset=4
    local.get 0
    i32.const 937960
    i32.store
    local.get 0
    i32.const 8
    i32.add
    local.set 3
    local.get 1
    i32.load
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 3
    local.get 4
    i32.store
    local.get 3
    local.get 1
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 0
    local.get 1
    i64.load offset=12 align=4
    i64.store offset=20 align=4
    local.get 2
    v128.load align=4
    local.set 5
    local.get 0
    i32.const 361440
    v128.load align=4
    v128.store offset=44 align=4
    local.get 0
    i32.const 361456
    v128.load align=4
    v128.store offset=60 align=4
    local.get 0
    i32.const 361472
    v128.load align=4
    v128.store offset=76 align=4
    local.get 0
    i32.const 361488
    v128.load align=4
    v128.store offset=92 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x3f800000 0x00000000 0x00000000
    v128.store offset=248 align=4
    local.get 0
    i32.const 16
    i32.store offset=272
    local.get 0
    i32.const 1
    i32.store8 offset=276
    local.get 0
    i64.const 4575657221408423936
    i64.store offset=264 align=4
    local.get 0
    i32.const 1065353216
    i32.store offset=108
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=112 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=132 align=4
    local.get 0
    i32.const 1065353216
    i32.store offset=128
    local.get 0
    local.get 5
    v128.store offset=28 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=152 align=4
    local.get 0
    i32.const 1065353216
    i32.store offset=148
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=176 align=4
    local.get 0
    i64.const 4575657222473777152
    i64.store offset=168 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=196 align=4
    local.get 0
    i32.const 1065353216
    i32.store offset=192
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=216 align=4
    local.get 0
    i32.const 1065353216
    i32.store offset=212
    local.get 0
    v128.const i32x4 0x3f800000 0x3f800000 0x00000000 0x00000000
    v128.store offset=232 align=4
    local.get 0)
  ;; Function 2041
  ;; Direct callers in the API: pencil_image_filter_make_blur
  (func $fn_2041 (type 189) (param i32 f32 f32 i32 i32 i32)
    (local i32 i32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          f32.const 0x0p+0 (;=0;)
          f32.lt
          br_if 0 (;@3;)
          local.get 1
          f32.const 0x0p+0 (;=0;)
          f32.lt
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          f32.sub
          local.get 2
          f32.mul
          local.tee 8
          local.get 8
          f32.eq
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 3
        i32.const 3
        i32.eq
        if  ;; label = @3
          local.get 4
          i32.load
          local.set 3
          local.get 4
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 5
        i32.load8_u offset=16
        i32.eqz
        if  ;; label = @3
          i32.const 56
          call $allocate_or_abort_207
          local.get 4
          i32.load
          local.set 7
          local.get 4
          i32.const 0
          i32.store
          local.get 6
          local.get 7
          i32.store offset=24
          local.get 6
          i32.const 0
          i32.store16 offset=14
          local.get 6
          i32.const 0
          i32.store16 offset=30 align=1
          local.get 6
          i32.const 24
          i32.add
          i32.const 1
          local.get 6
          i32.const 14
          i32.add
          call $fn_582
          local.tee 4
          local.get 3
          i32.store offset=48
          local.get 4
          local.get 2
          f32.store offset=44
          local.get 4
          local.get 1
          f32.store offset=40
          local.get 4
          i32.const 937556
          i32.store
          block  ;; label = @4
            local.get 6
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
          local.get 0
          local.get 4
          i32.store
          br 2 (;@1;)
        end
        local.get 4
        i32.load
        local.set 7
        local.get 4
        i32.const 0
        i32.store
        local.get 6
        local.get 7
        i32.store offset=20
        local.get 6
        i32.const 24
        i32.add
        local.get 5
        local.get 3
        local.get 6
        i32.const 20
        i32.add
        call $fn_784
        local.get 6
        i32.load offset=24
        local.set 3
        local.get 6
        i32.const 0
        i32.store offset=24
        local.get 0
        local.get 3
        i32.store
        block  ;; label = @3
          local.get 6
          i32.load offset=20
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
        local.get 0
        i32.load
        local.set 3
      end
      i32.const 56
      call $allocate_or_abort_207
      local.get 0
      i32.const 0
      i32.store
      local.get 6
      local.get 3
      i32.store offset=24
      local.get 6
      i32.const 0
      i32.store16 offset=12
      local.get 6
      i32.const 0
      i32.store16 offset=30 align=1
      local.get 6
      i32.const 24
      i32.add
      i32.const 1
      local.get 6
      i32.const 12
      i32.add
      call $fn_582
      local.tee 3
      i32.const 3
      i32.store offset=48
      local.get 3
      local.get 2
      f32.store offset=44
      local.get 3
      local.get 1
      f32.store offset=40
      local.get 3
      i32.const 937556
      i32.store
      block  ;; label = @2
        local.get 6
        i32.load offset=24
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 4
        local.get 4
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 0
      i32.load
      local.set 4
      local.get 0
      local.get 3
      i32.store
      block  ;; label = @2
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 4
        local.get 4
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 5
      i32.load8_u offset=16
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 6
      local.get 0
      i32.load
      i32.store offset=16
      local.get 6
      i32.const 24
      i32.add
      local.get 5
      i32.const 3
      local.get 6
      i32.const 16
      i32.add
      call $fn_784
      local.get 6
      i32.load offset=24
      local.set 3
      local.get 6
      i32.const 0
      i32.store offset=24
      local.get 0
      local.get 3
      i32.store
      local.get 6
      i32.load offset=16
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
    local.get 6
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 2042
  ;; Public source: GrPathUtils::generateCubicPoints(SkPoint const&, SkPoint const&, SkPoint const&, SkPoint const&, float, SkPoint**, unsigned int) | src/gpu/ganesh/geometry/GrPathUtils.cpp | match: exact
  (func $fn_2042 (type 129) (param i32 i32 i32 i32 f32 i32 i32) (result i32)
    (local i32 f64 f64 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 7
    global.set 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 6
        i32.const 2
        i32.ge_u
        if  ;; label = @3
          local.get 1
          local.get 0
          local.get 3
          call $fn_1007
          local.get 4
          f32.lt
          i32.eqz
          br_if 1 (;@2;)
          local.get 2
          local.get 0
          local.get 3
          call $fn_1007
          local.get 4
          f32.lt
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 5
        i32.load
        local.get 3
        i64.load align=4
        i64.store align=4
        local.get 5
        local.get 5
        i32.load
        i32.const 8
        i32.add
        i32.store
        i32.const 1
        br 1 (;@1;)
      end
      local.get 7
      local.get 0
      f32.load
      f64.promote_f32
      local.get 1
      f32.load
      f64.promote_f32
      local.tee 8
      f64.add
      f64.const 0x1p-1 (;=0.5;)
      f64.mul
      f32.demote_f64
      local.tee 10
      f32.store offset=32
      local.get 7
      local.get 0
      f32.load offset=4
      f64.promote_f32
      local.get 1
      f32.load offset=4
      f64.promote_f32
      local.tee 9
      f64.add
      f64.const 0x1p-1 (;=0.5;)
      f64.mul
      f32.demote_f64
      local.tee 11
      f32.store offset=36
      local.get 7
      local.get 8
      local.get 2
      f32.load
      f64.promote_f32
      local.tee 8
      f64.add
      f64.const 0x1p-1 (;=0.5;)
      f64.mul
      f32.demote_f64
      local.tee 12
      f32.store offset=40
      local.get 7
      local.get 9
      local.get 2
      f32.load offset=4
      f64.promote_f32
      local.tee 9
      f64.add
      f64.const 0x1p-1 (;=0.5;)
      f64.mul
      f32.demote_f64
      local.tee 13
      f32.store offset=44
      local.get 7
      local.get 8
      local.get 3
      f32.load
      f64.promote_f32
      f64.add
      f64.const 0x1p-1 (;=0.5;)
      f64.mul
      f32.demote_f64
      local.tee 14
      f32.store offset=48
      local.get 7
      local.get 9
      local.get 3
      f32.load offset=4
      f64.promote_f32
      f64.add
      f64.const 0x1p-1 (;=0.5;)
      f64.mul
      f32.demote_f64
      local.tee 15
      f32.store offset=52
      local.get 7
      local.get 12
      f64.promote_f32
      local.tee 8
      local.get 14
      f64.promote_f32
      f64.add
      f64.const 0x1p-1 (;=0.5;)
      f64.mul
      f32.demote_f64
      local.tee 12
      f32.store offset=24
      local.get 7
      local.get 10
      f64.promote_f32
      local.get 8
      f64.add
      f64.const 0x1p-1 (;=0.5;)
      f64.mul
      f32.demote_f64
      local.tee 10
      f32.store offset=16
      local.get 7
      local.get 13
      f64.promote_f32
      local.tee 8
      local.get 15
      f64.promote_f32
      f64.add
      f64.const 0x1p-1 (;=0.5;)
      f64.mul
      f32.demote_f64
      local.tee 13
      f32.store offset=28
      local.get 7
      local.get 11
      f64.promote_f32
      local.get 8
      f64.add
      f64.const 0x1p-1 (;=0.5;)
      f64.mul
      f32.demote_f64
      local.tee 11
      f32.store offset=20
      local.get 7
      local.get 10
      f64.promote_f32
      local.get 12
      f64.promote_f32
      f64.add
      f64.const 0x1p-1 (;=0.5;)
      f64.mul
      f32.demote_f64
      f32.store offset=8
      local.get 7
      local.get 11
      f64.promote_f32
      local.get 13
      f64.promote_f32
      f64.add
      f64.const 0x1p-1 (;=0.5;)
      f64.mul
      f32.demote_f64
      f32.store offset=12
      local.get 0
      local.get 7
      i32.const 32
      i32.add
      local.get 7
      i32.const 16
      i32.add
      local.tee 1
      local.get 7
      i32.const 8
      i32.add
      local.tee 2
      local.get 4
      local.get 5
      local.get 6
      i32.const 1
      i32.shr_u
      local.tee 0
      call $fn_2042
      local.get 2
      local.get 1
      i32.const 8
      i32.or
      local.get 7
      i32.const 48
      i32.add
      local.get 3
      local.get 4
      local.get 5
      local.get 0
      call $fn_2042
      i32.add
    end
    local.get 7
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 2043
  ;; Direct call path from pencil_picture_recorder_begin_recording
  ;; Direct callers in the API: pencil_picture_recorder_begin_recording
  (func $via_picture_recorder_begin_recording_2043 (type 3) (param i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store offset=12
    local.get 0
    local.get 1
    local.get 2
    i32.const 12
    i32.add
    call $via_picture_recorder_begin_recording_5279
    block  ;; label = @1
      local.get 2
      i32.load offset=12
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
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2044
  (func $fn_2044 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      i32.const 1854196
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1854196
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 1
      i64.const 1
      i64.store offset=4 align=4
      local.get 1
      i32.const 936452
      i32.store
      i32.const 1854192
      local.get 1
      i32.store
      i32.const 1854196
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1854192
    i32.load
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    local.get 1
    i32.store)
  ;; Function 2045
  ;; Public source: SkSL::RP::Generator::foldComparisonOp(SkSL::Operator, int) | src/sksl/codegen/SkSLRasterPipelineCodeGenerator.cpp | match: exact
  (func $fn_2045 (type 4) (param i32 i32 i32)
    (local i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.const 255
            i32.and
            i32.const 16
            i32.sub
            br_table 0 (;@4;) 1 (;@3;) 3 (;@1;)
          end
          local.get 2
          i32.const 8
          i32.lt_s
          if  ;; label = @4
            local.get 2
            local.set 1
            br 2 (;@2;)
          end
          local.get 0
          i32.const 24
          i32.add
          local.set 3
          loop  ;; label = @4
            local.get 3
            i32.const 262
            i32.const 4
            call $fn_402
            local.get 2
            i32.const 11
            i32.gt_u
            local.get 2
            i32.const 4
            i32.sub
            local.tee 1
            local.set 2
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 2
          i32.const 8
          i32.lt_s
          if  ;; label = @4
            local.get 2
            local.set 1
            br 1 (;@3;)
          end
          local.get 0
          i32.const 24
          i32.add
          local.set 3
          loop  ;; label = @4
            local.get 3
            i32.const 267
            i32.const 4
            call $fn_402
            local.get 2
            i32.const 11
            i32.gt_u
            local.get 2
            i32.const 4
            i32.sub
            local.tee 1
            local.set 2
            br_if 0 (;@4;)
          end
        end
        block  ;; label = @3
          local.get 1
          i32.const 6
          i32.lt_s
          if  ;; label = @4
            local.get 1
            local.set 2
            br 1 (;@3;)
          end
          local.get 0
          i32.const 24
          i32.add
          local.set 3
          loop  ;; label = @4
            local.get 3
            i32.const 267
            i32.const 3
            call $fn_402
            local.get 1
            i32.const 8
            i32.gt_u
            local.get 1
            i32.const 3
            i32.sub
            local.tee 2
            local.set 1
            br_if 0 (;@4;)
          end
        end
        block  ;; label = @3
          local.get 2
          i32.const 4
          i32.ge_s
          if  ;; label = @4
            local.get 0
            i32.const 24
            i32.add
            local.set 3
            local.get 2
            local.set 1
            loop  ;; label = @5
              local.get 3
              i32.const 267
              i32.const 2
              call $fn_402
              local.get 1
              i32.const 5
              i32.gt_u
              local.get 1
              i32.const 2
              i32.sub
              local.tee 2
              local.set 1
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 2
          i32.const 2
          i32.lt_s
          br_if 2 (;@1;)
        end
        local.get 0
        i32.const 24
        i32.add
        local.set 0
        loop  ;; label = @3
          local.get 0
          i32.const 267
          i32.const 1
          call $fn_402
          local.get 2
          i32.const 2
          i32.gt_u
          local.get 2
          i32.const 1
          i32.sub
          local.set 2
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 1
        i32.const 6
        i32.lt_s
        if  ;; label = @3
          local.get 1
          local.set 2
          br 1 (;@2;)
        end
        local.get 0
        i32.const 24
        i32.add
        local.set 3
        loop  ;; label = @3
          local.get 3
          i32.const 262
          i32.const 3
          call $fn_402
          local.get 1
          i32.const 8
          i32.gt_u
          local.get 1
          i32.const 3
          i32.sub
          local.tee 2
          local.set 1
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 2
        i32.const 4
        i32.ge_s
        if  ;; label = @3
          local.get 0
          i32.const 24
          i32.add
          local.set 3
          local.get 2
          local.set 1
          loop  ;; label = @4
            local.get 3
            i32.const 262
            i32.const 2
            call $fn_402
            local.get 1
            i32.const 5
            i32.gt_u
            local.get 1
            i32.const 2
            i32.sub
            local.tee 2
            local.set 1
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 2
        i32.const 2
        i32.lt_s
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 24
      i32.add
      local.set 0
      loop  ;; label = @2
        local.get 0
        i32.const 262
        i32.const 1
        call $fn_402
        local.get 2
        i32.const 2
        i32.gt_u
        local.get 2
        i32.const 1
        i32.sub
        local.set 2
        br_if 0 (;@2;)
      end
    end)
  ;; Function 2046
  ;; Public source: SkSL::RP::SlotManager::addSlotDebugInfoForGroup(std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>> const&, SkSL::Type const&, SkSL::Position, int*, bool) | src/sksl/codegen/SkSLRasterPipelineCodeGenerator.cpp | match: exact
  (func $fn_2046 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.load8_u offset=28
              br_table 0 (;@5;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 1 (;@4;) 2 (;@3;)
            end
            local.get 2
            local.get 2
            i32.load
            i32.load offset=48
            call_indirect (type 1)
            local.set 10
            local.get 2
            local.get 2
            i32.load
            i32.load offset=40
            call_indirect (type 1)
            local.set 11
            local.get 10
            i32.const 0
            i32.le_s
            br_if 2 (;@2;)
            local.get 3
            i32.load
            local.set 8
            loop  ;; label = @5
              local.get 1
              i32.load offset=4
              local.get 1
              i32.load8_s offset=11
              local.tee 2
              local.get 2
              i32.const 0
              i32.lt_s
              local.tee 12
              select
              local.tee 2
              i32.const 1
              i32.add
              local.tee 3
              i32.const 2147483640
              i32.ge_u
              br_if 4 (;@1;)
              block  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  i32.const 11
                  i32.ge_u
                  if  ;; label = @8
                    local.get 3
                    i32.const 7
                    i32.or
                    local.tee 13
                    i32.const 1
                    i32.add
                    call $allocate_or_abort_207
                    local.set 9
                    local.get 6
                    local.get 3
                    i32.store offset=68
                    local.get 6
                    local.get 9
                    i32.store offset=64
                    local.get 6
                    local.get 13
                    i32.const 2147483647
                    i32.sub
                    i32.store offset=72
                    br 1 (;@7;)
                  end
                  local.get 6
                  i32.const 0
                  i32.store offset=72
                  local.get 6
                  i64.const 0
                  i64.store offset=64
                  local.get 6
                  local.get 3
                  i32.store8 offset=75
                  local.get 6
                  i32.const -64
                  i32.sub
                  local.set 9
                  local.get 2
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 9
                local.get 1
                i32.load
                local.get 1
                local.get 12
                select
                local.get 2
                memory.copy
              end
              local.get 2
              local.get 9
              i32.add
              i32.const 91
              i32.store16 align=1
              local.get 6
              i32.const 52
              i32.add
              local.tee 2
              local.get 7
              call $fn_383
              local.get 6
              local.get 6
              i32.const -64
              i32.sub
              local.get 6
              i32.load offset=52
              local.get 2
              local.get 6
              i32.load8_s offset=63
              local.tee 2
              i32.const 0
              i32.lt_s
              local.tee 3
              select
              local.get 6
              i32.load offset=56
              local.get 2
              local.get 3
              select
              call $fn_212
              local.tee 2
              i32.load offset=8
              i32.store offset=88
              local.get 6
              local.get 2
              i64.load align=4
              i64.store offset=80
              local.get 2
              i64.const 0
              i64.store align=4
              local.get 2
              i32.const 0
              i32.store offset=8
              local.get 6
              local.get 6
              i32.const 80
              i32.add
              i32.const 70302
              i32.const 1
              call $fn_212
              local.tee 2
              i32.load offset=8
              i32.store offset=16
              local.get 6
              local.get 2
              i64.load align=4
              i64.store offset=8
              local.get 2
              i64.const 0
              i64.store align=4
              local.get 2
              i32.const 0
              i32.store offset=8
              local.get 6
              local.get 8
              i32.store
              local.get 6
              local.get 8
              i32.store offset=48
              local.get 0
              local.get 6
              i32.const 8
              i32.add
              local.get 11
              local.get 6
              local.get 4
              local.get 5
              call $fn_2046
              local.get 6
              i32.load8_s offset=19
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 6
                i32.load offset=16
                drop
                local.get 6
                i32.load offset=8
                call $free
              end
              local.get 6
              i32.load8_s offset=91
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 6
                i32.load offset=88
                drop
                local.get 6
                i32.load offset=80
                call $free
              end
              local.get 6
              i32.load8_s offset=63
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 6
                i32.load offset=60
                drop
                local.get 6
                i32.load offset=52
                call $free
              end
              local.get 6
              i32.load8_s offset=75
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 6
                i32.load offset=72
                drop
                local.get 6
                i32.load offset=64
                call $free
              end
              local.get 7
              i32.const 1
              i32.add
              local.tee 7
              local.get 10
              i32.ne
              br_if 0 (;@5;)
            end
            br 2 (;@2;)
          end
          local.get 6
          i32.const 52
          i32.add
          local.get 2
          local.get 2
          i32.load
          i32.load offset=72
          call_indirect (type 2)
          local.get 6
          i32.load offset=56
          local.tee 2
          i32.eqz
          br_if 1 (;@2;)
          local.get 6
          i32.load offset=52
          local.tee 10
          local.get 2
          i32.const 72
          i32.mul
          i32.add
          local.set 8
          loop  ;; label = @4
            local.get 1
            i32.load offset=4
            local.get 1
            i32.load8_s offset=11
            local.tee 2
            local.get 2
            i32.const 0
            i32.lt_s
            local.tee 11
            select
            local.tee 2
            i32.const 1
            i32.add
            local.tee 7
            i32.const 2147483640
            i32.ge_u
            br_if 3 (;@1;)
            block  ;; label = @5
              block  ;; label = @6
                local.get 7
                i32.const 11
                i32.ge_u
                if  ;; label = @7
                  local.get 7
                  i32.const 7
                  i32.or
                  local.tee 12
                  i32.const 1
                  i32.add
                  call $allocate_or_abort_207
                  local.set 9
                  local.get 6
                  local.get 7
                  i32.store offset=84
                  local.get 6
                  local.get 9
                  i32.store offset=80
                  local.get 6
                  local.get 12
                  i32.const 2147483647
                  i32.sub
                  i32.store offset=88
                  br 1 (;@6;)
                end
                local.get 6
                i32.const 0
                i32.store offset=88
                local.get 6
                i64.const 0
                i64.store offset=80
                local.get 6
                local.get 7
                i32.store8 offset=91
                local.get 6
                i32.const 80
                i32.add
                local.set 9
                local.get 2
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 9
              local.get 1
              i32.load
              local.get 1
              local.get 11
              select
              local.get 2
              memory.copy
            end
            local.get 2
            local.get 9
            i32.add
            i32.const 46
            i32.store16 align=1
            local.get 10
            i32.load offset=64
            local.tee 2
            i32.const 2147483640
            i32.ge_u
            br_if 3 (;@1;)
            local.get 10
            i32.load offset=60
            local.set 9
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.const 11
                i32.ge_u
                if  ;; label = @7
                  local.get 2
                  i32.const 7
                  i32.or
                  local.tee 11
                  i32.const 1
                  i32.add
                  call $allocate_or_abort_207
                  local.set 7
                  local.get 6
                  local.get 11
                  i32.const 2147483647
                  i32.sub
                  i32.store offset=72
                  local.get 6
                  local.get 7
                  i32.store offset=64
                  local.get 6
                  local.get 2
                  i32.store offset=68
                  br 1 (;@6;)
                end
                local.get 6
                local.get 2
                i32.store8 offset=75
                local.get 6
                i32.const -64
                i32.sub
                local.set 7
                local.get 2
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              local.get 9
              local.get 2
              memory.copy
            end
            local.get 2
            local.get 7
            i32.add
            i32.const 0
            i32.store8
            local.get 6
            local.get 6
            i32.const 80
            i32.add
            local.get 6
            i32.load offset=64
            local.get 6
            i32.const -64
            i32.sub
            local.get 6
            i32.load8_s offset=75
            local.tee 2
            i32.const 0
            i32.lt_s
            local.tee 7
            select
            local.get 6
            i32.load offset=68
            local.get 2
            local.get 7
            select
            call $fn_212
            local.tee 2
            i32.load offset=8
            i32.store offset=16
            local.get 6
            local.get 2
            i64.load align=4
            i64.store offset=8
            local.get 2
            i64.const 0
            i64.store align=4
            local.get 2
            i32.const 0
            i32.store offset=8
            local.get 10
            i32.load offset=68
            local.set 2
            local.get 6
            local.get 3
            i32.load
            local.tee 7
            i32.store offset=4
            local.get 6
            local.get 7
            i32.store offset=44
            local.get 0
            local.get 6
            i32.const 8
            i32.add
            local.get 2
            local.get 6
            i32.const 4
            i32.add
            local.get 4
            local.get 5
            call $fn_2046
            local.get 6
            i32.load8_s offset=19
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 6
              i32.load offset=16
              drop
              local.get 6
              i32.load offset=8
              call $free
            end
            local.get 6
            i32.load8_s offset=75
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 6
              i32.load offset=72
              drop
              local.get 6
              i32.load offset=64
              call $free
            end
            local.get 6
            i32.load8_s offset=91
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 6
              i32.load offset=88
              drop
              local.get 6
              i32.load offset=80
              call $free
            end
            local.get 10
            i32.const 72
            i32.add
            local.tee 10
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 2
        local.get 2
        i32.load
        i32.load offset=40
        call_indirect (type 1)
        local.tee 7
        local.get 7
        i32.load
        i32.load offset=32
        call_indirect (type 1)
        local.set 13
        local.get 2
        local.get 2
        i32.load
        i32.load offset=64
        call_indirect (type 1)
        local.tee 14
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const 1
        i32.const -1
        local.get 5
        select
        local.set 15
        local.get 3
        i32.load
        local.set 16
        loop  ;; label = @3
          local.get 6
          i32.const 0
          i32.store offset=16
          local.get 6
          i64.const 0
          i64.store offset=8
          local.get 6
          i32.const -1
          i32.store offset=40
          local.get 6
          i64.const 72057589742960640
          i64.store offset=32
          local.get 6
          i32.const 4
          i32.store8 offset=28
          local.get 6
          i32.const 0
          i32.store offset=24
          local.get 6
          i32.const 0
          i32.store8 offset=22
          local.get 6
          i32.const 257
          i32.store16 offset=20
          block  ;; label = @4
            local.get 6
            i32.const 8
            i32.add
            local.get 1
            i32.eq
            br_if 0 (;@4;)
            local.get 1
            i32.load8_s offset=11
            i32.const 0
            i32.ge_s
            if  ;; label = @5
              local.get 6
              local.get 1
              i32.load offset=8
              i32.store offset=16
              local.get 6
              local.get 1
              i64.load align=4
              i64.store offset=8
              br 1 (;@4;)
            end
            local.get 6
            i32.const 8
            i32.add
            local.get 1
            i32.load
            local.get 1
            i32.load offset=4
            call $fn_2686
          end
          local.get 6
          local.get 2
          local.get 2
          i32.load
          i32.load offset=48
          call_indirect (type 1)
          i32.store8 offset=20
          local.get 2
          local.get 2
          i32.load
          i32.load offset=52
          call_indirect (type 1)
          local.set 3
          local.get 6
          local.get 9
          i32.store8 offset=22
          local.get 6
          local.get 3
          i32.store8 offset=21
          local.get 4
          local.get 4
          i32.load
          local.tee 3
          i32.const 1
          i32.add
          i32.store
          local.get 6
          local.get 15
          i32.store offset=40
          local.get 6
          local.get 16
          i32.store offset=36
          local.get 6
          local.get 13
          i32.store8 offset=28
          local.get 6
          local.get 3
          i32.store offset=24
          block (result i32)  ;; label = @4
            local.get 0
            i32.load offset=20
            local.tee 8
            i32.load offset=4
            local.tee 3
            local.get 8
            i32.load offset=8
            i32.lt_u
            if  ;; label = @5
              local.get 3
              local.get 6
              i64.load offset=8
              i64.store align=4
              local.get 3
              local.get 6
              i32.load offset=16
              i32.store offset=8
              local.get 6
              i32.const 0
              i32.store offset=16
              local.get 6
              i64.const 0
              i64.store offset=8
              local.get 3
              local.get 6
              i64.load offset=36 align=4
              i64.store offset=28 align=4
              local.get 3
              local.get 6
              v128.load offset=20 align=4
              v128.store offset=12 align=4
              local.get 3
              i32.const 36
              i32.add
              br 1 (;@4;)
            end
            block (result i32)  ;; label = @5
              block  ;; label = @6
                local.get 8
                i32.load offset=4
                local.get 8
                i32.load
                local.tee 5
                i32.sub
                local.tee 7
                i32.const 36
                i32.div_s
                i32.const 1
                i32.add
                local.tee 3
                i32.const 119304648
                i32.lt_u
                if  ;; label = @7
                  i32.const 119304647
                  local.get 8
                  i32.load offset=8
                  local.get 5
                  i32.sub
                  i32.const 36
                  i32.div_s
                  local.tee 5
                  i32.const 1
                  i32.shl
                  local.tee 10
                  local.get 3
                  local.get 3
                  local.get 10
                  i32.lt_u
                  select
                  local.get 5
                  i32.const 59652323
                  i32.ge_u
                  select
                  local.tee 3
                  i32.const 119304648
                  i32.ge_u
                  br_if 1 (;@6;)
                  local.get 3
                  i32.const 36
                  i32.mul
                  local.tee 17
                  call $allocate_or_abort_207
                  local.tee 18
                  local.get 7
                  i32.add
                  local.tee 11
                  local.get 6
                  i64.load offset=8 align=4
                  i64.store align=4
                  local.get 11
                  local.get 6
                  i32.load offset=16
                  i32.store offset=8
                  local.get 6
                  i64.const 0
                  i64.store offset=8 align=4
                  local.get 6
                  i32.const 0
                  i32.store offset=16
                  local.get 11
                  local.get 6
                  i64.load offset=36 align=4
                  i64.store offset=28 align=4
                  local.get 11
                  local.get 6
                  v128.load offset=20 align=4
                  v128.store offset=12 align=4
                  local.get 11
                  local.get 8
                  i32.load offset=4
                  local.tee 12
                  local.get 8
                  i32.load
                  local.tee 3
                  i32.sub
                  i32.const -36
                  i32.div_s
                  i32.const 36
                  i32.mul
                  i32.add
                  local.set 10
                  local.get 3
                  local.get 12
                  i32.ne
                  if  ;; label = @8
                    local.get 3
                    local.set 5
                    local.get 10
                    local.set 7
                    loop  ;; label = @9
                      local.get 7
                      local.get 5
                      i64.load align=4
                      i64.store align=4
                      local.get 7
                      local.get 5
                      i32.load offset=8
                      i32.store offset=8
                      local.get 5
                      i64.const 0
                      i64.store align=4
                      local.get 5
                      i32.const 0
                      i32.store offset=8
                      local.get 7
                      local.get 5
                      i64.load offset=28 align=4
                      i64.store offset=28 align=4
                      local.get 7
                      local.get 5
                      v128.load offset=12 align=4
                      v128.store offset=12 align=4
                      local.get 7
                      i32.const 36
                      i32.add
                      local.set 7
                      local.get 5
                      i32.const 36
                      i32.add
                      local.tee 5
                      local.get 12
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    loop  ;; label = @9
                      local.get 3
                      i32.load8_s offset=11
                      i32.const 0
                      i32.lt_s
                      if  ;; label = @10
                        local.get 3
                        i32.load offset=8
                        drop
                        local.get 3
                        i32.load
                        call $free
                      end
                      local.get 3
                      i32.const 36
                      i32.add
                      local.tee 3
                      local.get 12
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 8
                    i32.load
                    local.set 3
                  end
                  local.get 8
                  local.get 11
                  i32.const 36
                  i32.add
                  local.tee 5
                  i32.store offset=4
                  local.get 8
                  local.get 10
                  i32.store
                  local.get 8
                  i32.load offset=8
                  drop
                  local.get 8
                  local.get 17
                  local.get 18
                  i32.add
                  i32.store offset=8
                  local.get 3
                  if  ;; label = @8
                    local.get 3
                    call $free
                  end
                  local.get 5
                  br 2 (;@5;)
                end
                call $fn_225
                unreachable
              end
              call $fn_237
              unreachable
            end
          end
          local.set 3
          local.get 8
          local.get 3
          i32.store offset=4
          local.get 6
          i32.load8_s offset=19
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 6
            i32.load offset=16
            drop
            local.get 6
            i32.load offset=8
            call $free
          end
          local.get 9
          i32.const 1
          i32.add
          local.tee 9
          local.get 14
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 6
      i32.const 96
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 2047
  ;; Public source: SkSL::RP::Builder::branch_if_no_lanes_active(int) | src/sksl/codegen/SkSLRasterPipelineBuilder.cpp | match: exact
  (func $fn_2047 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 3
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.get 3
        i32.const 5
        i32.shl
        i32.add
        i32.const 32
        i32.sub
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.load
        i32.const 255
        i32.sub
        i32.const -3
        i32.and
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 2
      i32.const 0
      i32.store offset=24
      local.get 2
      i64.const 0
      i64.store offset=16 align=4
      local.get 2
      local.get 1
      i32.store offset=12
      local.get 2
      i32.const -1
      i32.store offset=8
      local.get 2
      i64.const -4294967041
      i64.store align=4
      local.get 2
      local.get 0
      i32.load offset=20
      i32.store offset=28
      local.get 0
      local.get 2
      call $fn_337
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 2048
  ;; Public source: SkSL::Compiler::convertProgram(SkSL::ProgramKind, std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>, SkSL::ProgramSettings const&) | src/sksl/SkSLCompiler.cpp | match: close
  (func $fn_2048 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 i64 i64)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 18
    global.set 0
    i32.const 12
    call $allocate_or_abort_207
    local.tee 20
    local.get 2
    i32.load offset=8
    i32.store offset=8
    local.get 20
    local.get 2
    i64.load align=4
    i64.store align=4
    local.get 2
    i64.const 0
    i64.store align=4
    local.get 2
    i32.const 0
    i32.store offset=8
    local.get 18
    i32.const 52
    i32.add
    local.set 2
    block  ;; label = @1
      i32.const 1854164
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1854164
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1854120
      i64.const 0
      i64.store align=4
      i32.const 1854116
      i32.const 0
      i32.store8
      i32.const 1854112
      i32.const 1
      i32.store
      i32.const 1854128
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      i32.const 1854144
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      i32.const 1854160
      i32.const 0
      i32.store
      global.get 0
      i32.const 96
      i32.sub
      local.tee 4
      global.set 0
      i32.const 24
      call $allocate_or_abort_207
      local.tee 7
      i64.const 0
      i64.store offset=16 align=4
      local.get 7
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 7
      i32.const 1
      i32.store8 offset=20
      i32.const 36
      call $allocate_or_abort_207
      local.tee 5
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 5
      i32.const 1
      i32.store16 offset=16
      local.get 5
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=20 align=4
      local.get 7
      local.get 5
      i32.store offset=4
      call $fn_3401
      local.set 9
      loop  ;; label = @2
        local.get 5
        local.get 9
        local.get 6
        i32.const 342048
        i32.add
        i32.load
        i32.add
        i32.load
        call $fn_416
        local.get 6
        i32.const 4
        i32.add
        local.tee 6
        i32.const 272
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 5
      local.get 9
      i32.load offset=336
      call $fn_416
      local.get 5
      local.get 9
      i32.load offset=340
      call $fn_416
      local.get 5
      local.get 9
      i32.load offset=344
      call $fn_416
      local.get 5
      local.get 9
      i32.load offset=352
      call $fn_416
      local.get 5
      local.get 9
      i32.load offset=356
      call $fn_416
      local.get 5
      local.get 9
      i32.load offset=348
      call $fn_416
      local.get 5
      local.get 9
      i32.load offset=300
      call $fn_416
      local.get 5
      local.get 9
      i32.load offset=312
      call $fn_416
      local.get 5
      local.get 9
      i32.load offset=316
      call $fn_416
      local.get 5
      local.get 9
      i32.load offset=320
      call $fn_416
      local.get 5
      local.get 9
      i32.load offset=324
      call $fn_416
      local.get 5
      local.get 9
      i32.load offset=328
      call $fn_416
      local.get 5
      local.get 9
      i32.load offset=332
      call $fn_416
      local.get 5
      local.get 9
      i32.load offset=452
      call $fn_416
      local.get 5
      local.get 9
      i32.load offset=456
      call $fn_416
      local.get 4
      i32.const 16777215
      i32.store offset=88
      local.get 4
      i32.const 16777215
      i32.store offset=92
      local.get 4
      i64.const -1
      i64.store offset=48 align=4
      local.get 4
      i64.const -1
      i64.store offset=56 align=4
      local.get 4
      i32.const -64
      i32.sub
      i64.const -1
      i64.store align=4
      local.get 4
      i64.const -1
      i64.store offset=72 align=4
      local.get 4
      i64.const -1
      i64.store offset=80 align=4
      local.get 4
      i64.const -1
      i64.store offset=40 align=4
      local.get 4
      i32.const 0
      i32.store offset=36
      local.get 9
      i32.load offset=436
      local.set 9
      local.get 4
      i32.const 7
      i32.store offset=32
      local.get 4
      i32.const 34160
      i32.store offset=28
      local.get 4
      i32.const 0
      i32.store8 offset=27
      local.get 4
      i32.const 0
      i32.store8 offset=16
      local.get 4
      i32.const 16777215
      i32.store offset=12
      local.get 4
      i32.const 16777215
      i32.store offset=8
      local.get 4
      local.get 4
      i64.load offset=28 align=4
      i64.store
      local.get 5
      local.get 5
      local.get 4
      i32.const 12
      i32.add
      local.get 4
      i32.const 8
      i32.add
      local.get 4
      i32.const 36
      i32.add
      i32.const 0
      local.get 9
      local.get 4
      local.get 4
      i32.const 16
      i32.add
      i32.const 0
      i32.const 0
      call $fn_5467
      call $fn_531
      call $fn_416
      local.get 4
      i32.load8_s offset=27
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 4
        i32.load offset=24
        drop
        local.get 4
        i32.load offset=16
        call $free
      end
      i32.const 1854124
      local.get 7
      call $fn_647
      local.get 4
      i32.const 96
      i32.add
      global.set 0
      i32.const 1854164
      i32.const 257
      i32.store16 align=1
    end
    local.get 2
    i32.const 0
    i32.store
    local.get 2
    i32.const 1854112
    i32.store offset=4
    i32.const 1854112
    i32.const 1
    i32.atomic.rmw.sub
    i32.const 0
    i32.le_s
    if  ;; label = @1
      i32.const 1854112
      call $fn_253
    end
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 1
                      br_table 7 (;@2;) 0 (;@9;) 1 (;@8;) 2 (;@7;) 3 (;@6;) 5 (;@4;) 5 (;@4;) 5 (;@4;) 4 (;@5;) 4 (;@5;) 4 (;@5;) 5 (;@4;) 5 (;@4;) 6 (;@3;)
                    end
                    local.get 2
                    local.get 0
                    call $fn_5417
                    br 7 (;@1;)
                  end
                  global.get 0
                  i32.const 16
                  i32.sub
                  local.tee 4
                  global.set 0
                  block  ;; label = @8
                    local.get 2
                    i32.load offset=4
                    i32.load offset=32
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 0
                    call $fn_3400
                    local.set 5
                    local.get 4
                    i32.const 4
                    i32.add
                    local.tee 9
                    i32.const 3
                    call $fn_1122
                    local.get 0
                    i32.const 2
                    i32.const 3
                    local.get 9
                    local.get 5
                    call $fn_1121
                    local.set 5
                    local.get 2
                    i32.load offset=4
                    i32.const 32
                    i32.add
                    local.get 5
                    call $fn_647
                    local.get 4
                    i32.load8_s offset=15
                    i32.const 0
                    i32.ge_s
                    br_if 0 (;@8;)
                    local.get 4
                    i32.load offset=12
                    drop
                    local.get 4
                    i32.load offset=4
                    call $free
                  end
                  local.get 2
                  i32.load offset=4
                  i32.load offset=32
                  local.get 4
                  i32.const 16
                  i32.add
                  global.set 0
                  br 6 (;@1;)
                end
                global.get 0
                i32.const 16
                i32.sub
                local.tee 4
                global.set 0
                block  ;; label = @7
                  local.get 2
                  i32.load offset=4
                  i32.load offset=40
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 0
                  call $fn_5418
                  local.set 5
                  local.get 4
                  i32.const 4
                  i32.add
                  local.tee 9
                  i32.const 9
                  call $fn_1122
                  local.get 0
                  i32.const 3
                  i32.const 9
                  local.get 9
                  local.get 5
                  call $fn_1121
                  local.set 5
                  local.get 2
                  i32.load offset=4
                  i32.const 40
                  i32.add
                  local.get 5
                  call $fn_647
                  local.get 4
                  i32.load8_s offset=15
                  i32.const 0
                  i32.ge_s
                  br_if 0 (;@7;)
                  local.get 4
                  i32.load offset=12
                  drop
                  local.get 4
                  i32.load offset=4
                  call $free
                end
                local.get 2
                i32.load offset=4
                i32.load offset=40
                local.get 4
                i32.const 16
                i32.add
                global.set 0
                br 5 (;@1;)
              end
              global.get 0
              i32.const 16
              i32.sub
              local.tee 4
              global.set 0
              block  ;; label = @6
                local.get 2
                i32.load offset=4
                i32.load offset=36
                br_if 0 (;@6;)
                local.get 2
                local.get 0
                call $fn_5417
                local.set 5
                local.get 4
                i32.const 4
                i32.add
                local.tee 9
                i32.const 10
                call $fn_1122
                local.get 0
                i32.const 4
                i32.const 10
                local.get 9
                local.get 5
                call $fn_1121
                local.set 5
                local.get 2
                i32.load offset=4
                i32.const 36
                i32.add
                local.get 5
                call $fn_647
                local.get 4
                i32.load8_s offset=15
                i32.const 0
                i32.ge_s
                br_if 0 (;@6;)
                local.get 4
                i32.load offset=12
                drop
                local.get 4
                i32.load offset=4
                call $free
              end
              local.get 2
              i32.load offset=4
              i32.load offset=36
              local.get 4
              i32.const 16
              i32.add
              global.set 0
              br 4 (;@1;)
            end
            global.get 0
            i32.const 16
            i32.sub
            local.tee 4
            global.set 0
            block  ;; label = @5
              local.get 2
              i32.load offset=4
              i32.load offset=48
              br_if 0 (;@5;)
              local.get 2
              local.get 0
              call $fn_5419
              local.set 5
              local.get 4
              i32.const 4
              i32.add
              local.tee 9
              i32.const 7
              call $fn_1122
              local.get 0
              i32.const 0
              i32.const 7
              local.get 9
              local.get 5
              call $fn_1121
              local.set 5
              local.get 2
              i32.load offset=4
              i32.const 48
              i32.add
              local.get 5
              call $fn_647
              local.get 4
              i32.load8_s offset=15
              i32.const 0
              i32.ge_s
              br_if 0 (;@5;)
              local.get 4
              i32.load offset=12
              drop
              local.get 4
              i32.load offset=4
              call $free
            end
            local.get 2
            i32.load offset=4
            i32.load offset=48
            local.get 4
            i32.const 16
            i32.add
            global.set 0
            br 3 (;@1;)
          end
          local.get 2
          local.get 0
          call $fn_5419
          br 2 (;@1;)
        end
        unreachable
      end
      local.get 2
      local.get 0
      call $fn_5418
    end
    local.set 5
    local.get 2
    i32.load offset=4
    local.tee 4
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 4
      i32.const 1
      call $fn_255
    end
    local.get 2
    i32.load
    local.set 4
    local.get 2
    i32.const 0
    i32.store
    local.get 4
    if  ;; label = @1
      local.get 4
      i32.const 48
      i32.add
      i32.const 0
      call $fn_647
      local.get 4
      i32.const 44
      i32.add
      i32.const 0
      call $fn_647
      local.get 4
      i32.const 40
      i32.add
      i32.const 0
      call $fn_647
      local.get 4
      i32.const 36
      i32.add
      i32.const 0
      call $fn_647
      local.get 4
      i32.const 32
      i32.add
      i32.const 0
      call $fn_647
      local.get 4
      i32.const 28
      i32.add
      i32.const 0
      call $fn_647
      local.get 4
      i32.const 24
      i32.add
      i32.const 0
      call $fn_647
      local.get 4
      i32.const 20
      i32.add
      i32.const 0
      call $fn_647
      local.get 4
      i32.const 16
      i32.add
      i32.const 0
      call $fn_647
      local.get 4
      i32.const 12
      i32.add
      i32.const 0
      call $fn_647
      local.get 4
      call $fn_339
      call $free
    end
    local.get 20
    i32.load
    local.set 4
    local.get 18
    local.get 20
    i32.load offset=4
    local.get 20
    i32.load8_s offset=11
    local.tee 9
    local.get 9
    i32.const 0
    i32.lt_s
    local.tee 9
    select
    i32.store offset=156
    local.get 18
    local.get 4
    local.get 20
    local.get 9
    select
    i32.store offset=152
    local.get 18
    local.get 3
    v128.load offset=8 align=4
    v128.store offset=16 align=8
    local.get 18
    local.get 3
    v128.load offset=24 align=4
    v128.store offset=32 align=8
    local.get 18
    local.get 3
    i32.load offset=40
    i32.store offset=48
    local.get 18
    local.get 3
    i64.load align=4
    i64.store offset=8
    local.get 18
    local.get 18
    i64.load offset=152 align=4
    i64.store
    local.get 0
    local.get 5
    local.get 1
    local.get 18
    i32.const 8
    i32.add
    local.get 18
    i32.const 0
    call $fn_5336
    local.get 2
    local.get 0
    local.get 3
    local.get 1
    local.get 20
    call $fn_5380
    local.tee 24
    local.set 1
    i32.const 0
    local.set 6
    global.get 0
    i32.const 16
    i32.sub
    local.tee 17
    global.set 0
    local.get 1
    call $fn_5377
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 9
      i32.load offset=20
      i32.load offset=8
      i32.load offset=12
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.load offset=56
        local.set 4
        local.get 17
        local.get 1
        i32.load offset=60
        i32.store offset=4
        local.get 17
        local.get 1
        i32.load offset=64
        i32.store offset=8
        local.get 17
        local.get 1
        i32.load offset=68
        i32.store offset=12
        local.get 1
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=56 align=4
        global.get 0
        i32.const 32
        i32.sub
        local.tee 14
        global.set 0
        local.get 9
        i32.load offset=36
        local.set 20
        i32.const 56
        call $allocate_or_abort_207
        local.set 3
        local.get 9
        i32.load offset=32
        local.set 5
        local.get 9
        i32.const 0
        i32.store offset=32
        local.get 14
        local.get 9
        i32.load offset=20
        i32.store offset=24
        local.get 14
        local.get 9
        i32.load offset=24
        local.tee 2
        i32.store offset=28
        local.get 20
        local.set 1
        local.get 2
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          local.get 9
          i32.load offset=36
          local.set 1
        end
        local.get 14
        local.get 17
        i32.load offset=4
        i32.store offset=12
        local.get 14
        local.get 17
        i32.load offset=8
        i32.store offset=16
        local.get 14
        local.get 17
        i32.load offset=12
        i32.store offset=20
        local.get 17
        i32.const 0
        i32.store offset=12
        local.get 17
        i64.const 0
        i64.store offset=4 align=4
        local.get 9
        i32.const 0
        i32.store offset=36
        local.get 9
        i32.load offset=28
        local.set 7
        local.get 9
        i32.const 0
        i32.store offset=28
        local.get 14
        local.get 14
        i64.load offset=24 align=4
        i64.store
        local.get 3
        local.get 5
        i32.store offset=4
        local.get 3
        local.get 4
        i32.store
        local.get 3
        local.get 14
        i32.load
        i32.store offset=8
        local.get 3
        local.get 14
        i32.load offset=4
        local.tee 2
        i32.store offset=12
        local.get 2
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 3
        i32.const 0
        i32.store offset=36
        local.get 3
        i64.const 0
        i64.store offset=28 align=4
        local.get 3
        local.get 1
        i32.store offset=24
        local.get 3
        local.get 7
        i32.store offset=20
        local.get 3
        i32.const 0
        i32.store offset=16
        local.get 3
        local.get 14
        i32.load offset=12
        i32.store offset=28
        local.get 3
        local.get 14
        i32.load offset=16
        i32.store offset=32
        local.get 3
        local.get 14
        i32.load offset=20
        i32.store offset=36
        local.get 14
        i32.const 0
        i32.store offset=20
        local.get 14
        i64.const 0
        i64.store offset=12 align=4
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=40 align=4
        global.get 0
        i32.const 16
        i32.sub
        local.tee 1
        global.set 0
        i32.const 36
        call $allocate_or_abort_207
        local.tee 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        local.get 4
        i32.const 0
        i32.store offset=32
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=4
        local.get 1
        i32.const 1
        i32.store offset=12
        local.get 1
        local.get 4
        i32.store offset=8
        local.get 1
        i32.const 933968
        i32.store offset=4
        local.get 1
        i32.const 4
        i32.add
        local.get 3
        call $fn_5421
        local.get 1
        i32.const 16
        i32.add
        global.set 0
        local.get 3
        i32.load offset=16
        local.set 1
        local.get 3
        local.get 4
        i32.store offset=16
        local.get 1
        if  ;; label = @3
          local.get 1
          call $fn_3385
          call $free
        end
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
            local.tee 1
            if  ;; label = @5
              local.get 2
              local.get 1
              i32.const 1
              i32.sub
              i32.store offset=8
              local.get 1
              br_if 1 (;@4;)
            end
            local.get 2
            local.get 2
            i32.load
            i32.load offset=16
            call_indirect (type 0)
          end
        end
        local.get 14
        i32.load offset=12
        local.tee 1
        if  ;; label = @3
          local.get 1
          local.tee 2
          local.get 14
          i32.load offset=16
          local.tee 7
          i32.ne
          if  ;; label = @4
            loop  ;; label = @5
              local.get 7
              i32.const 4
              i32.sub
              local.tee 7
              i32.load
              local.set 2
              local.get 7
              i32.const 0
              i32.store
              local.get 2
              if  ;; label = @6
                local.get 2
                local.get 2
                i32.load
                i32.load offset=4
                call_indirect (type 0)
              end
              local.get 1
              local.get 7
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 14
            i32.load offset=12
            local.set 2
          end
          local.get 14
          local.get 1
          i32.store offset=16
          local.get 14
          i32.load offset=20
          drop
          local.get 2
          call $free
        end
        i32.const 0
        local.set 7
        local.get 9
        i32.load offset=20
        i32.const 0
        i32.store offset=16
        i32.const 0
        local.set 1
        local.get 3
        i32.load offset=8
        local.set 15
        local.get 3
        i32.load offset=16
        local.set 8
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                loop  ;; label = @7
                  local.get 6
                  local.get 1
                  i32.sub
                  local.tee 19
                  i32.const 2
                  i32.shr_s
                  local.set 4
                  local.get 8
                  i32.load offset=16
                  local.tee 10
                  i32.const 0
                  i32.le_s
                  br_if 2 (;@5;)
                  local.get 8
                  i32.load offset=20
                  local.set 2
                  i32.const 0
                  local.set 5
                  loop  ;; label = @8
                    local.get 2
                    local.get 5
                    i32.const 12
                    i32.mul
                    i32.add
                    i32.load
                    i32.eqz
                    if  ;; label = @9
                      local.get 5
                      i32.const 1
                      i32.add
                      local.tee 5
                      local.get 10
                      i32.ne
                      br_if 1 (;@8;)
                      br 4 (;@5;)
                    end
                  end
                  local.get 5
                  local.get 10
                  i32.ge_s
                  br_if 2 (;@5;)
                  local.get 8
                  i32.load offset=20
                  local.set 12
                  block  ;; label = @8
                    block  ;; label = @9
                      loop  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 12
                            local.get 5
                            i32.const 12
                            i32.mul
                            i32.add
                            local.tee 12
                            i32.load offset=4
                            local.tee 2
                            i32.load8_u offset=53
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 12
                            i32.load offset=8
                            i32.eqz
                            br_if 0 (;@12;)
                            block  ;; label = @13
                              local.get 2
                              i32.load8_u offset=52
                              i32.const 23
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 15
                              i32.load offset=4
                              i32.load8_u offset=7
                              br_if 0 (;@13;)
                              local.get 3
                              local.get 3
                              i32.load8_u offset=52
                              i32.const 4
                              i32.or
                              i32.store8 offset=52
                            end
                            local.get 2
                            i32.load offset=24
                            local.tee 2
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 1
                            local.get 2
                            local.get 6
                            local.get 1
                            i32.sub
                            local.tee 12
                            i32.const 2
                            i32.shr_s
                            local.tee 13
                            call $fn_2703
                            local.tee 16
                            i32.const 0
                            local.get 6
                            local.get 16
                            i32.ne
                            select
                            br_if 0 (;@12;)
                            local.get 6
                            local.get 11
                            i32.lt_u
                            if  ;; label = @13
                              local.get 6
                              local.get 2
                              i32.store
                              local.get 6
                              i32.const 4
                              i32.add
                              local.set 6
                              br 1 (;@12;)
                            end
                            local.get 13
                            i32.const 1
                            i32.add
                            local.tee 6
                            i32.const 1073741824
                            i32.ge_u
                            br_if 1 (;@11;)
                            local.get 12
                            i32.const 1073741823
                            local.get 11
                            local.get 1
                            i32.sub
                            local.tee 11
                            i32.const 1
                            i32.shr_s
                            local.tee 16
                            local.get 6
                            local.get 6
                            local.get 16
                            i32.lt_u
                            select
                            local.get 11
                            i32.const 2147483644
                            i32.ge_u
                            select
                            local.tee 11
                            if (result i32)  ;; label = @13
                              local.get 11
                              i32.const 1073741824
                              i32.ge_u
                              br_if 4 (;@9;)
                              local.get 11
                              i32.const 2
                              i32.shl
                              call $allocate_or_abort_207
                            else
                              i32.const 0
                            end
                            local.tee 16
                            i32.add
                            local.tee 6
                            local.get 2
                            i32.store
                            local.get 6
                            local.get 13
                            i32.const 2
                            i32.shl
                            i32.sub
                            local.set 2
                            local.get 12
                            if  ;; label = @13
                              local.get 2
                              local.get 1
                              local.get 12
                              memory.copy
                            end
                            local.get 6
                            i32.const 4
                            i32.add
                            local.set 6
                            local.get 16
                            local.get 11
                            i32.const 2
                            i32.shl
                            i32.add
                            local.set 11
                            local.get 1
                            if  ;; label = @13
                              local.get 1
                              call $free
                            end
                            local.get 2
                            local.set 1
                          end
                          local.get 8
                          i32.load offset=16
                          local.tee 13
                          local.get 5
                          i32.const 1
                          i32.add
                          local.tee 2
                          local.get 2
                          local.get 13
                          i32.lt_s
                          select
                          local.tee 2
                          i32.const 1
                          i32.sub
                          local.set 16
                          local.get 8
                          i32.load offset=20
                          local.set 12
                          loop  ;; label = @12
                            block  ;; label = @13
                              local.get 5
                              local.get 16
                              i32.eq
                              if  ;; label = @14
                                local.get 2
                                local.set 5
                                br 1 (;@13;)
                              end
                              local.get 12
                              local.get 5
                              i32.const 1
                              i32.add
                              local.tee 5
                              i32.const 12
                              i32.mul
                              i32.add
                              i32.load
                              i32.eqz
                              br_if 1 (;@12;)
                            end
                          end
                          local.get 10
                          local.get 5
                          local.get 13
                          local.get 5
                          local.get 13
                          i32.lt_s
                          select
                          local.tee 5
                          i32.ne
                          br_if 1 (;@10;)
                          br 3 (;@8;)
                        end
                      end
                      call $fn_225
                      unreachable
                    end
                    call $fn_237
                    unreachable
                  end
                  local.get 6
                  local.get 1
                  i32.sub
                  i32.const 2
                  i32.shr_s
                  local.tee 2
                  local.get 4
                  i32.eq
                  br_if 2 (;@5;)
                  local.get 1
                  local.get 19
                  i32.add
                  local.tee 5
                  local.get 6
                  i32.const 62
                  local.get 6
                  local.get 5
                  i32.sub
                  i32.const 2
                  i32.shr_s
                  i32.clz
                  i32.const 1
                  i32.shl
                  i32.sub
                  i32.const 0
                  local.get 5
                  local.get 6
                  i32.ne
                  select
                  i32.const 1
                  call $fn_5350
                  local.get 2
                  local.get 4
                  i32.le_u
                  br_if 1 (;@6;)
                  local.get 8
                  i32.load offset=12
                  local.set 5
                  loop  ;; label = @8
                    local.get 8
                    local.get 1
                    local.get 4
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    call $fn_3403
                    local.get 4
                    i32.const 1
                    i32.add
                    local.tee 4
                    local.get 2
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 8
                  i32.load offset=12
                  local.get 5
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 3
                i32.const 40
                i32.add
                local.get 3
                i32.load offset=40
                local.get 6
                local.get 1
                local.get 2
                call $fn_5349
                br 2 (;@4;)
              end
              local.get 2
              local.set 4
            end
            local.get 3
            i32.const 40
            i32.add
            local.get 3
            i32.load offset=40
            local.get 6
            local.get 1
            local.get 4
            call $fn_5349
            local.get 1
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 1
          call $free
        end
        global.get 0
        i32.const 48
        i32.sub
        local.tee 8
        global.set 0
        local.get 3
        i32.load offset=20
        local.set 5
        local.get 3
        i32.load offset=8
        local.set 11
        local.get 8
        i32.const 0
        i32.store offset=32
        local.get 8
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 11
        i32x4.replace_lane 0
        local.get 5
        i32x4.replace_lane 1
        v128.store offset=16
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.load offset=4
            i32.load8_u offset=1
            br_table 0 (;@4;) 1 (;@3;) 1 (;@3;) 0 (;@4;) 1 (;@3;)
          end
          local.get 3
          i32.load offset=32
          local.tee 2
          local.get 3
          i32.load offset=28
          local.tee 1
          i32.eq
          br_if 0 (;@3;)
          loop  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load
              local.tee 4
              i32.load offset=8
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 4
              i32.load offset=12
              local.tee 4
              i32.load8_u offset=54
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 4
              i32.load offset=44
              local.tee 1
              local.get 11
              i32.load
              i32.load offset=28
              local.get 1
              i32.load
              i32.load offset=28
              call_indirect (type 3)
              i32.eqz
              br_if 2 (;@3;)
              local.get 8
              i32.const 12
              i32.store offset=44
              local.get 8
              i32.const 316500
              i32.store offset=40
              local.get 8
              local.get 8
              i64.load offset=40 align=4
              i64.store offset=8
              block (result i32)  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 5
                    i32.load8_u offset=16
                    i32.eqz
                    if  ;; label = @9
                      loop  ;; label = @10
                        local.get 5
                        i32.load
                        local.tee 5
                        i32.eqz
                        br_if 2 (;@8;)
                        local.get 5
                        i32.load8_u offset=16
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    i32.const 1
                    local.get 8
                    i64.load offset=8 align=4
                    local.tee 27
                    i32.wrap_i64
                    local.tee 12
                    local.get 27
                    i64.const 32
                    i64.shr_u
                    local.tee 27
                    i32.wrap_i64
                    local.tee 13
                    i32.const 0
                    call $fn_250
                    local.tee 1
                    local.get 1
                    i32.const 1
                    i32.le_u
                    select
                    local.set 6
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 5
                        i32.load offset=28
                        local.tee 2
                        i32.const 0
                        i32.le_s
                        br_if 0 (;@10;)
                        local.get 2
                        i32.const 1
                        i32.sub
                        local.get 6
                        i32.and
                        local.set 1
                        local.get 5
                        i32.load offset=32
                        local.set 15
                        i32.const 0
                        local.set 4
                        loop  ;; label = @11
                          local.get 15
                          local.get 1
                          i32.const 20
                          i32.mul
                          i32.add
                          local.tee 10
                          i32.load
                          local.tee 19
                          i32.eqz
                          br_if 1 (;@10;)
                          block  ;; label = @12
                            local.get 6
                            local.get 19
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 27
                            local.get 10
                            i64.load offset=4 align=4
                            local.tee 28
                            i64.const 32
                            i64.shr_u
                            i64.ne
                            br_if 0 (;@12;)
                            local.get 12
                            local.get 28
                            i32.wrap_i64
                            local.get 13
                            call $fn_219
                            i32.eqz
                            br_if 5 (;@7;)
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
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 5
                      i32.load
                      local.tee 5
                      br_if 0 (;@9;)
                    end
                  end
                  i32.const 0
                  br 1 (;@6;)
                end
                local.get 10
                i32.load offset=16
              end
              local.tee 1
              i32.eqz
              br_if 2 (;@3;)
              local.get 1
              i32.load offset=8
              i32.const 11
              i32.ne
              br_if 2 (;@3;)
              local.get 1
              i32.load offset=24
              local.tee 2
              if (result i32)  ;; label = @6
                local.get 2
                i32.const 0
                local.get 2
                i32.load offset=8
                i32.const 3
                i32.eq
                select
              else
                i32.const 0
              end
              local.tee 4
              i32.eqz
              if  ;; label = @6
                local.get 1
                local.get 1
                i32.load
                i32.load offset=16
                call_indirect (type 1)
                local.tee 4
                i32.eqz
                br_if 3 (;@3;)
              end
              local.get 8
              i32.const 16
              i32.add
              local.get 4
              call $fn_5346
              br 2 (;@3;)
            end
            local.get 1
            i32.const 4
            i32.add
            local.tee 1
            local.get 2
            i32.ne
            br_if 0 (;@4;)
          end
        end
        block  ;; label = @3
          local.get 3
          i32.load offset=16
          local.tee 6
          i32.load offset=28
          local.tee 5
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 6
          i32.load offset=32
          local.set 2
          i32.const 0
          local.set 1
          loop  ;; label = @4
            local.get 2
            local.get 1
            i32.const 20
            i32.mul
            i32.add
            i32.load
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              local.get 5
              i32.ne
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
          end
          local.get 1
          local.get 5
          i32.ge_s
          br_if 0 (;@3;)
          local.get 6
          i32.load offset=32
          local.set 4
          loop  ;; label = @4
            block  ;; label = @5
              local.get 4
              local.get 1
              i32.const 20
              i32.mul
              i32.add
              local.tee 10
              i32.load offset=4
              local.tee 2
              i32.load8_u offset=37
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get 2
                i32.load offset=8
                i32.const 11
                i32.ne
                br_if 0 (;@6;)
                local.get 2
                i32.load offset=24
                local.tee 4
                if (result i32)  ;; label = @7
                  local.get 4
                  i32.const 0
                  local.get 4
                  i32.load offset=8
                  i32.const 3
                  i32.eq
                  select
                else
                  i32.const 0
                end
                local.tee 4
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=16
                  call_indirect (type 1)
                  local.tee 4
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 8
                i32.const 16
                i32.add
                local.get 4
                call $fn_5346
              end
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 10
                          i32.load offset=4
                          local.tee 2
                          local.get 2
                          i32.load
                          i32.load offset=12
                          call_indirect (type 1)
                          i32.load offset=32
                          local.tee 2
                          i32.const 15
                          i32.sub
                          br_table 1 (;@10;) 6 (;@5;) 2 (;@9;) 6 (;@5;) 6 (;@5;) 6 (;@5;) 6 (;@5;) 6 (;@5;) 6 (;@5;) 6 (;@5;) 6 (;@5;) 6 (;@5;) 6 (;@5;) 6 (;@5;) 6 (;@5;) 6 (;@5;) 6 (;@5;) 6 (;@5;) 6 (;@5;) 6 (;@5;) 6 (;@5;) 5 (;@6;) 6 (;@5;) 6 (;@5;) 6 (;@5;) 5 (;@6;) 5 (;@6;) 0 (;@11;)
                        end
                        local.get 2
                        i32.const 10008
                        i32.sub
                        br_table 2 (;@8;) 5 (;@5;) 5 (;@5;) 5 (;@5;) 3 (;@7;) 5 (;@5;)
                      end
                      local.get 11
                      i32.load offset=4
                      i32.load8_u offset=7
                      br_if 4 (;@5;)
                      local.get 3
                      local.get 3
                      i32.load8_u offset=52
                      i32.const 1
                      i32.or
                      i32.store8 offset=52
                      br 4 (;@5;)
                    end
                    local.get 11
                    i32.load offset=4
                    i32.load8_u offset=7
                    br_if 3 (;@5;)
                    local.get 3
                    local.get 3
                    i32.load8_u offset=52
                    i32.const 2
                    i32.or
                    i32.store8 offset=52
                    br 3 (;@5;)
                  end
                  local.get 3
                  i32.const 1
                  i32.store8 offset=53
                  br 2 (;@5;)
                end
                local.get 3
                i32.const 1
                i32.store8 offset=54
                br 1 (;@5;)
              end
              local.get 3
              i32.const 1
              i32.store8 offset=55
            end
            local.get 6
            i32.load offset=28
            local.tee 10
            local.get 1
            i32.const 1
            i32.add
            local.tee 2
            local.get 2
            local.get 10
            i32.lt_s
            select
            local.tee 2
            i32.const 1
            i32.sub
            local.set 12
            local.get 6
            i32.load offset=32
            local.set 4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 1
                local.get 12
                i32.eq
                if  ;; label = @7
                  local.get 2
                  local.set 1
                  br 1 (;@6;)
                end
                local.get 4
                local.get 1
                i32.const 1
                i32.add
                local.tee 1
                i32.const 20
                i32.mul
                i32.add
                i32.load
                i32.eqz
                br_if 1 (;@5;)
              end
            end
            local.get 1
            local.get 10
            local.get 1
            local.get 10
            i32.lt_s
            select
            local.tee 1
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          i32.load offset=16
          local.set 6
        end
        block  ;; label = @3
          local.get 6
          i32.load offset=16
          local.tee 2
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 6
          i32.load offset=20
          local.set 4
          i32.const 0
          local.set 1
          loop  ;; label = @4
            local.get 4
            local.get 1
            i32.const 12
            i32.mul
            i32.add
            i32.load
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              local.get 2
              i32.ne
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
          end
          local.get 1
          local.get 2
          i32.ge_s
          br_if 0 (;@3;)
          local.get 6
          i32.load offset=20
          local.set 4
          loop  ;; label = @4
            block  ;; label = @5
              local.get 4
              local.get 1
              i32.const 12
              i32.mul
              i32.add
              local.tee 5
              i32.load offset=8
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 5
              i32.load offset=4
              i32.load8_u offset=52
              i32.const 87
              i32.sub
              i32.const 255
              i32.and
              i32.const 10
              i32.gt_u
              br_if 0 (;@5;)
              local.get 3
              i32.const 1
              i32.store8 offset=55
              br 2 (;@3;)
            end
            local.get 2
            local.get 1
            i32.const 1
            i32.add
            local.tee 5
            local.get 2
            local.get 5
            i32.gt_s
            select
            i32.const 1
            i32.sub
            local.set 5
            loop  ;; label = @5
              local.get 1
              local.get 5
              i32.eq
              br_if 2 (;@3;)
              local.get 4
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              i32.const 12
              i32.mul
              i32.add
              i32.load
              i32.eqz
              br_if 0 (;@5;)
            end
            local.get 1
            local.get 2
            local.get 1
            local.get 2
            i32.lt_s
            local.tee 5
            select
            local.set 1
            local.get 5
            br_if 0 (;@4;)
          end
        end
        local.get 8
        i32.load offset=24
        local.tee 2
        local.get 8
        i32.load offset=28
        local.tee 4
        i32.const 62
        local.get 4
        local.get 2
        i32.sub
        i32.const 2
        i32.shr_s
        local.tee 1
        i32.clz
        i32.const 1
        i32.shl
        i32.sub
        i32.const 0
        local.get 2
        local.get 4
        i32.ne
        local.tee 5
        select
        i32.const 1
        call $fn_5345
        local.get 3
        i32.const 40
        i32.add
        local.get 3
        i32.load offset=40
        local.get 2
        local.get 4
        local.get 1
        call $fn_5344
        local.get 5
        if  ;; label = @3
          local.get 2
          local.set 1
          loop  ;; label = @4
            local.get 3
            i32.load offset=16
            local.get 1
            i32.load
            call $fn_3403
            local.get 1
            i32.const 4
            i32.add
            local.tee 1
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 2
        if  ;; label = @3
          local.get 8
          i32.load offset=32
          drop
          local.get 2
          call $free
        end
        local.get 8
        i32.const 48
        i32.add
        global.set 0
        i32.const 0
        local.set 1
        global.get 0
        i32.const 16
        i32.sub
        local.tee 5
        global.set 0
        block  ;; label = @3
          local.get 3
          i32.load offset=16
          local.tee 6
          i32.load offset=4
          local.tee 8
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 6
          i32.load offset=8
          local.set 4
          loop  ;; label = @4
            local.get 4
            local.get 1
            i32.const 12
            i32.mul
            i32.add
            i32.load
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              local.get 8
              i32.ne
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
          end
          local.get 1
          local.get 8
          i32.ge_s
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 4
            local.get 1
            i32.const 12
            i32.mul
            i32.add
            i32.load offset=4
            local.tee 2
            local.get 2
            i32.load
            i32.load offset=12
            call_indirect (type 1)
            i32.eqz
            if  ;; label = @5
              local.get 6
              i32.load offset=4
              local.tee 11
              local.get 1
              i32.const 1
              i32.add
              local.tee 2
              local.get 2
              local.get 11
              i32.lt_s
              select
              local.tee 2
              i32.const 1
              i32.sub
              local.set 10
              local.get 6
              i32.load offset=8
              local.set 4
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  local.get 10
                  i32.eq
                  if  ;; label = @8
                    local.get 2
                    local.set 1
                    br 1 (;@7;)
                  end
                  local.get 4
                  local.get 1
                  i32.const 1
                  i32.add
                  local.tee 1
                  i32.const 12
                  i32.mul
                  i32.add
                  i32.load
                  i32.eqz
                  br_if 1 (;@6;)
                end
              end
              local.get 1
              local.get 11
              local.get 1
              local.get 11
              i32.lt_s
              select
              local.tee 1
              local.get 8
              i32.ne
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
          end
          local.get 5
          i32.const 0
          i32.store offset=12
          local.get 5
          i64.const 0
          i64.store offset=4 align=4
          local.get 3
          local.get 3
          i32.load offset=8
          i32.load offset=12
          local.get 5
          i32.const 4
          i32.add
          call $fn_5341
          local.get 3
          i32.const 40
          i32.add
          local.get 3
          i32.load offset=40
          local.get 5
          i32.load offset=4
          local.tee 2
          local.get 5
          i32.load offset=8
          local.tee 4
          local.get 4
          local.get 2
          i32.sub
          i32.const 2
          i32.shr_s
          call $fn_5344
          local.get 2
          local.get 4
          i32.ne
          if  ;; label = @4
            local.get 2
            local.set 1
            loop  ;; label = @5
              local.get 3
              i32.load offset=16
              local.get 1
              i32.load
              call $fn_3403
              local.get 1
              i32.const 4
              i32.add
              local.tee 1
              local.get 4
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.load offset=12
          drop
          local.get 2
          call $free
        end
        local.get 5
        i32.const 16
        i32.add
        global.set 0
        global.get 0
        i32.const -64
        i32.add
        local.tee 1
        global.set 0
        local.get 3
        i32.load offset=8
        local.set 2
        local.get 3
        i32.load offset=16
        local.set 4
        local.get 1
        i64.const -1
        i64.store offset=56 align=4
        local.get 1
        i64.const -4294967296
        i64.store offset=48 align=4
        local.get 1
        i64.const 0
        i64.store offset=40 align=4
        local.get 1
        local.get 4
        i32.store offset=36
        local.get 1
        local.get 2
        i32.store offset=32
        local.get 1
        i32.const 0
        i32.store offset=28
        local.get 1
        i32.const 935728
        i32.store offset=24
        local.get 3
        i32.load offset=28
        local.tee 2
        local.get 3
        i32.load offset=32
        local.tee 4
        i32.ne
        if  ;; label = @3
          loop  ;; label = @4
            local.get 1
            i32.const 24
            i32.add
            local.get 2
            i32.load
            call $fn_5340
            drop
            local.get 2
            i32.const 4
            i32.add
            local.tee 2
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
        end
        block  ;; label = @3
          local.get 3
          i32.load offset=4
          i32.load8_u offset=1
          i32.const 2
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=52
          i32.const 0
          i32.ge_s
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=56
          i32.const 0
          i32.ge_s
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=60
          i32.const 0
          i32.ge_s
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=8
          i32.load offset=8
          local.get 1
          i32.const 46
          i32.store offset=16
          local.get 1
          i32.const 58041
          i32.store offset=12
          local.get 1
          i32.const 16777215
          i32.store offset=20
          local.get 1
          i32.const 16777215
          i32.store offset=8
          local.get 1
          local.get 1
          i64.load offset=12 align=4
          i64.store
          local.get 1
          i32.const 8
          i32.add
          local.get 1
          call $fn_233
        end
        local.get 1
        i32.load offset=48
        local.set 5
        local.get 1
        i32.const 0
        i32.store offset=48
        local.get 1
        i32.const 935728
        i32.store offset=24
        local.get 5
        if  ;; label = @3
          local.get 5
          i32.const 8
          i32.sub
          block  ;; label = @4
            local.get 5
            i32.const 4
            i32.sub
            i32.load
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            local.get 4
            i32.const 4
            i32.shl
            i32.add
            local.set 2
            local.get 4
            i32.const 1
            i32.sub
            i32.const 268435455
            i32.and
            local.tee 4
            i32.const 3
            i32.ge_u
            if  ;; label = @5
              local.get 2
              i32.const -64
              i32.add
              local.set 10
              local.get 2
              i32.const 48
              i32.sub
              local.set 12
              local.get 2
              i32.const 32
              i32.sub
              local.set 13
              local.get 2
              i32.const 16
              i32.sub
              local.set 15
              local.get 2
              local.get 4
              i32.const 1
              i32.add
              local.tee 19
              i32.const 536870908
              i32.and
              local.tee 8
              i32.const 4
              i32.shl
              i32.sub
              local.set 2
              i32.const 0
              local.set 4
              loop  ;; label = @6
                local.get 10
                local.get 4
                i32.const 4
                i32.shl
                local.tee 6
                i32.sub
                local.tee 16
                local.get 12
                local.get 6
                i32.sub
                local.tee 21
                local.get 13
                local.get 6
                i32.sub
                local.tee 22
                local.get 15
                local.get 6
                i32.sub
                local.tee 6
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
                if  ;; label = @7
                  local.get 6
                  i32.const 0
                  i32.store
                end
                local.get 26
                i32x4.extract_lane 1
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 22
                  i32.const 0
                  i32.store
                end
                local.get 26
                i32x4.extract_lane 2
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 21
                  i32.const 0
                  i32.store
                end
                local.get 26
                i32x4.extract_lane 3
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 16
                  i32.const 0
                  i32.store
                end
                local.get 4
                i32.const 4
                i32.add
                local.tee 4
                local.get 8
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 8
              local.get 19
              i32.eq
              br_if 1 (;@4;)
            end
            loop  ;; label = @5
              local.get 2
              i32.const 16
              i32.sub
              local.tee 2
              i32.load
              if  ;; label = @6
                local.get 2
                i32.const 0
                i32.store
              end
              local.get 2
              local.get 5
              i32.ne
              br_if 0 (;@5;)
            end
          end
          call $free
        end
        local.get 1
        i32.const -64
        i32.sub
        global.set 0
        block  ;; label = @3
          local.get 9
          local.tee 1
          i32.load offset=20
          local.tee 2
          i32.load offset=4
          local.tee 4
          i32.load offset=40
          local.get 4
          i32.load offset=48
          i32.or
          br_if 0 (;@3;)
          local.get 4
          i32.load8_u offset=1
          i32.const 5
          i32.sub
          i32.const 255
          i32.and
          i32.const 7
          i32.gt_u
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=8
          i32.load offset=12
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=28
          local.tee 5
          local.get 3
          i32.load offset=32
          local.tee 10
          i32.eq
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 5
            i32.load
            local.set 2
            local.get 1
            i32.load offset=20
            i32.load offset=8
            local.set 4
            global.get 0
            i32.const 32
            i32.sub
            local.tee 9
            global.set 0
            local.get 9
            i32.const 0
            i32.store offset=28
            local.get 9
            i64.const 0
            i64.store offset=20 align=4
            local.get 9
            local.get 4
            i32.store offset=16
            local.get 9
            i32.const 930852
            i32.store offset=12
            local.get 9
            i32.const 12
            i32.add
            local.get 2
            call $fn_786
            drop
            local.get 9
            i32.const 930852
            i32.store offset=12
            local.get 9
            i32.load offset=28
            local.set 6
            local.get 9
            i32.const 0
            i32.store offset=28
            local.get 6
            if  ;; label = @5
              block  ;; label = @6
                local.get 6
                i32.const 4
                i32.sub
                local.tee 12
                i32.load
                local.tee 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 6
                local.get 4
                i32.const 3
                i32.shl
                i32.add
                local.set 2
                local.get 4
                i32.const 1
                i32.sub
                i32.const 536870911
                i32.and
                local.tee 4
                i32.const 3
                i32.ge_u
                if  ;; label = @7
                  local.get 2
                  i32.const 32
                  i32.sub
                  local.set 13
                  local.get 2
                  i32.const 24
                  i32.sub
                  local.set 15
                  local.get 2
                  i32.const 16
                  i32.sub
                  local.set 19
                  local.get 2
                  i32.const 8
                  i32.sub
                  local.set 16
                  local.get 2
                  local.get 4
                  i32.const 1
                  i32.add
                  local.tee 21
                  i32.const 1073741820
                  i32.and
                  local.tee 11
                  i32.const 3
                  i32.shl
                  i32.sub
                  local.set 2
                  i32.const 0
                  local.set 4
                  loop  ;; label = @8
                    local.get 13
                    local.get 4
                    i32.const 3
                    i32.shl
                    local.tee 8
                    i32.sub
                    local.tee 22
                    local.get 15
                    local.get 8
                    i32.sub
                    local.tee 23
                    local.get 19
                    local.get 8
                    i32.sub
                    local.tee 25
                    local.get 16
                    local.get 8
                    i32.sub
                    local.tee 8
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
                    if  ;; label = @9
                      local.get 8
                      i32.const 0
                      i32.store
                    end
                    local.get 26
                    i32x4.extract_lane 1
                    i32.const 1
                    i32.and
                    if  ;; label = @9
                      local.get 25
                      i32.const 0
                      i32.store
                    end
                    local.get 26
                    i32x4.extract_lane 2
                    i32.const 1
                    i32.and
                    if  ;; label = @9
                      local.get 23
                      i32.const 0
                      i32.store
                    end
                    local.get 26
                    i32x4.extract_lane 3
                    i32.const 1
                    i32.and
                    if  ;; label = @9
                      local.get 22
                      i32.const 0
                      i32.store
                    end
                    local.get 4
                    i32.const 4
                    i32.add
                    local.tee 4
                    local.get 11
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 11
                  local.get 21
                  i32.eq
                  br_if 1 (;@6;)
                end
                loop  ;; label = @7
                  local.get 2
                  i32.const 8
                  i32.sub
                  local.tee 2
                  i32.load
                  if  ;; label = @8
                    local.get 2
                    i32.const 0
                    i32.store
                  end
                  local.get 2
                  local.get 6
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 12
              call $free
            end
            local.get 9
            i32.const 32
            i32.add
            global.set 0
            local.get 5
            i32.const 4
            i32.add
            local.tee 5
            local.get 10
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 1
          i32.load offset=20
          local.set 2
        end
        local.get 2
        i32.load offset=8
        i32.load offset=12
        if (result i32)  ;; label = @3
          i32.const 0
        else
          global.get 0
          i32.const 32
          i32.sub
          local.tee 5
          global.set 0
          local.get 3
          i32.load offset=8
          local.set 2
          local.get 5
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16 align=4
          local.get 5
          i64.const 0
          i64.store offset=8 align=4
          local.get 5
          local.get 2
          i32.store offset=4
          local.get 5
          i32.const 935764
          i32.store
          block  ;; label = @4
            local.get 3
            i32.load offset=28
            local.tee 2
            local.get 3
            i32.load offset=32
            local.tee 4
            i32.eq
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 2
              i32.load
              local.tee 9
              i32.load offset=8
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 5
                local.get 9
                call $fn_5339
                drop
              end
              local.get 2
              i32.const 4
              i32.add
              local.tee 2
              local.get 4
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 5
            i32.const 935764
            i32.store
            local.get 5
            i32.load offset=20
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            local.get 2
            i32.store offset=24
            local.get 5
            i32.load offset=28
            drop
            local.get 2
            call $free
          end
          local.get 5
          i32.load offset=16
          local.set 9
          local.get 5
          i32.const 0
          i32.store offset=16
          local.get 9
          if  ;; label = @4
            block  ;; label = @5
              local.get 9
              i32.const 4
              i32.sub
              local.tee 11
              i32.load
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 9
              local.get 2
              i32.const 12
              i32.mul
              local.tee 4
              i32.add
              local.set 2
              local.get 4
              i32.const 12
              i32.sub
              local.tee 4
              i32.const 12
              i32.div_u
              local.set 6
              local.get 4
              i32.const 36
              i32.ge_u
              if  ;; label = @6
                local.get 2
                i32.const 48
                i32.sub
                local.set 10
                local.get 2
                i32.const 36
                i32.sub
                local.set 12
                local.get 2
                i32.const 24
                i32.sub
                local.set 13
                local.get 2
                i32.const 12
                i32.sub
                local.set 15
                local.get 2
                local.get 6
                i32.const 1
                i32.add
                local.tee 19
                i32.const 1073741820
                i32.and
                local.tee 8
                i32.const -12
                i32.mul
                i32.add
                local.set 2
                i32.const 0
                local.set 4
                loop  ;; label = @7
                  local.get 10
                  local.get 4
                  i32.const -12
                  i32.mul
                  local.tee 6
                  i32.add
                  local.tee 16
                  local.get 6
                  local.get 12
                  i32.add
                  local.tee 21
                  local.get 6
                  local.get 13
                  i32.add
                  local.tee 22
                  local.get 6
                  local.get 15
                  i32.add
                  local.tee 6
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
                  if  ;; label = @8
                    local.get 6
                    i32.const 0
                    i32.store
                  end
                  local.get 26
                  i32x4.extract_lane 1
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    local.get 22
                    i32.const 0
                    i32.store
                  end
                  local.get 26
                  i32x4.extract_lane 2
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    local.get 21
                    i32.const 0
                    i32.store
                  end
                  local.get 26
                  i32x4.extract_lane 3
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    local.get 16
                    i32.const 0
                    i32.store
                  end
                  local.get 4
                  i32.const 4
                  i32.add
                  local.tee 4
                  local.get 8
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 8
                local.get 19
                i32.eq
                br_if 1 (;@5;)
              end
              loop  ;; label = @6
                local.get 2
                i32.const 12
                i32.sub
                local.tee 2
                i32.load
                if  ;; label = @7
                  local.get 2
                  i32.const 0
                  i32.store
                end
                local.get 2
                local.get 9
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 11
            call $free
          end
          local.get 5
          i32.const 32
          i32.add
          global.set 0
          local.get 1
          i32.load offset=20
          i32.load offset=8
          i32.load offset=12
          i32.eqz
        end
        if  ;; label = @3
          local.get 1
          local.set 9
          global.get 0
          i32.const 16
          i32.sub
          local.tee 11
          global.set 0
          block (result i32)  ;; label = @4
            i32.const 1
            local.get 3
            i32.load offset=4
            i32.load8_u offset=28
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            drop
            i32.const 0
            local.get 1
            i32.load offset=20
            local.tee 1
            i32.load offset=8
            i32.load offset=12
            br_if 0 (;@4;)
            drop
            local.get 11
            i64.const 0
            i64.store offset=8 align=4
            local.get 11
            local.get 1
            i32.store offset=4
            local.get 3
            i32.load offset=16
            local.set 2
            local.get 1
            local.get 3
            i32.load offset=20
            local.tee 1
            i32.store offset=16
            local.get 11
            i32.const 4
            i32.add
            local.get 3
            i32.const 28
            i32.add
            local.get 1
            local.get 2
            call $fn_5352
            drop
            local.get 9
            i32.load offset=20
            i32.const 0
            i32.store offset=16
            global.get 0
            i32.const 96
            i32.sub
            local.tee 1
            global.set 0
            local.get 3
            i32.load offset=32
            local.tee 4
            local.get 3
            i32.load offset=28
            local.tee 2
            i32.ne
            if  ;; label = @5
              local.get 3
              i32.load offset=16
              local.set 5
              local.get 1
              i32.const 52
              i32.add
              local.set 7
              local.get 1
              i32.const 8
              i32.add
              local.set 6
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.load
                  local.tee 8
                  i32.load offset=8
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 1
                  local.get 7
                  i32.store offset=84
                  local.get 1
                  local.get 6
                  i32.store offset=40
                  local.get 1
                  local.get 5
                  i32.store offset=4
                  local.get 1
                  i64.const 274877906945
                  i64.store offset=88 align=4
                  local.get 1
                  i32.const 0
                  i32.store8 offset=52
                  local.get 1
                  i64.const 274877906945
                  i64.store offset=44 align=4
                  local.get 1
                  i32.const 0
                  i32.store8 offset=8
                  local.get 1
                  i32.const 935800
                  i32.store
                  local.get 1
                  local.get 8
                  i32.const 16
                  i32.add
                  call $fn_5337
                  drop
                  local.get 1
                  i32.const 935800
                  i32.store
                  local.get 1
                  i32.load8_u offset=92
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    local.get 1
                    i32.load offset=84
                    call $free_if_nonzero_208
                  end
                  local.get 1
                  i32.load8_u offset=48
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load offset=40
                  call $free_if_nonzero_208
                end
                local.get 2
                i32.const 4
                i32.add
                local.tee 2
                local.get 4
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 1
            i32.const 96
            i32.add
            global.set 0
            loop  ;; label = @5
              local.get 3
              i32.load offset=28
              local.set 5
              local.get 3
              i32.load offset=32
              local.set 8
              local.get 3
              i32.load offset=40
              local.tee 12
              local.set 2
              local.get 3
              i32.load offset=44
              local.tee 13
              local.set 1
              block  ;; label = @6
                local.get 3
                i32.load offset=4
                i32.load8_u offset=29
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 3
                i32.load offset=16
                local.set 6
                block  ;; label = @7
                  local.get 8
                  local.get 5
                  local.tee 1
                  i32.eq
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 1
                      i32.load
                      local.tee 2
                      i32.load offset=8
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 2
                      i32.load offset=12
                      local.tee 4
                      i32.load8_u offset=54
                      br_if 0 (;@9;)
                      local.get 6
                      local.get 4
                      call $fn_1760
                      i32.const 0
                      i32.gt_s
                      br_if 0 (;@9;)
                      local.get 6
                      local.get 2
                      call $fn_2549
                      br 2 (;@7;)
                    end
                    local.get 1
                    i32.const 4
                    i32.add
                    local.tee 1
                    local.get 8
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                block  ;; label = @7
                  local.get 1
                  local.get 8
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const 4
                  i32.add
                  local.tee 2
                  local.get 8
                  i32.eq
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 2
                          i32.load
                          local.tee 4
                          i32.load offset=8
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 4
                          i32.load offset=12
                          local.tee 7
                          i32.load8_u offset=54
                          br_if 0 (;@11;)
                          local.get 6
                          local.get 7
                          call $fn_1760
                          i32.const 0
                          i32.le_s
                          br_if 1 (;@10;)
                          local.get 2
                          i32.load
                          local.set 4
                        end
                        local.get 2
                        i32.const 0
                        i32.store
                        local.get 1
                        i32.load
                        local.set 7
                        local.get 1
                        local.get 4
                        i32.store
                        local.get 7
                        if  ;; label = @11
                          local.get 7
                          local.get 7
                          i32.load
                          i32.load offset=4
                          call_indirect (type 0)
                        end
                        local.get 1
                        i32.const 4
                        i32.add
                        local.set 1
                        br 1 (;@9;)
                      end
                      local.get 6
                      local.get 4
                      call $fn_2549
                    end
                    local.get 2
                    i32.const 4
                    i32.add
                    local.tee 2
                    local.get 8
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 3
                i32.load offset=32
                local.tee 4
                local.get 1
                i32.ne
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    local.get 1
                    local.get 4
                    local.get 1
                    i32.sub
                    i32.add
                    local.tee 7
                    i32.eq
                    if  ;; label = @9
                      local.get 1
                      local.set 2
                      br 1 (;@8;)
                    end
                    local.get 1
                    local.set 2
                    loop  ;; label = @9
                      local.get 7
                      i32.load
                      local.set 15
                      local.get 7
                      i32.const 0
                      i32.store
                      local.get 2
                      i32.load
                      local.set 10
                      local.get 2
                      local.get 15
                      i32.store
                      local.get 10
                      if  ;; label = @10
                        local.get 10
                        local.get 10
                        i32.load
                        i32.load offset=4
                        call_indirect (type 0)
                      end
                      local.get 7
                      i32.load offset=4
                      local.set 15
                      local.get 7
                      i32.const 0
                      i32.store offset=4
                      local.get 2
                      i32.load offset=4
                      local.set 10
                      local.get 2
                      local.get 15
                      i32.store offset=4
                      local.get 10
                      if  ;; label = @10
                        local.get 10
                        local.get 10
                        i32.load
                        i32.load offset=4
                        call_indirect (type 0)
                      end
                      local.get 2
                      i32.const 8
                      i32.add
                      local.set 2
                      local.get 7
                      i32.const 8
                      i32.add
                      local.tee 7
                      local.get 4
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 3
                    i32.load offset=32
                    local.set 4
                  end
                  local.get 4
                  local.get 1
                  local.get 2
                  local.get 1
                  i32.sub
                  i32.add
                  local.tee 2
                  i32.ne
                  if  ;; label = @8
                    loop  ;; label = @9
                      local.get 4
                      i32.const 4
                      i32.sub
                      local.tee 4
                      i32.load
                      local.set 1
                      local.get 4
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
                      local.get 2
                      local.get 4
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 3
                  local.get 2
                  i32.store offset=32
                end
                block  ;; label = @7
                  local.get 3
                  i32.load offset=40
                  local.tee 1
                  local.get 3
                  i32.load offset=44
                  local.tee 4
                  i32.eq
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 1
                      i32.load
                      local.tee 2
                      i32.load offset=8
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 2
                      i32.load offset=12
                      local.tee 7
                      i32.load8_u offset=54
                      br_if 0 (;@9;)
                      local.get 6
                      local.get 7
                      call $fn_1760
                      i32.const 0
                      i32.gt_s
                      br_if 0 (;@9;)
                      local.get 6
                      local.get 2
                      call $fn_2549
                      br 2 (;@7;)
                    end
                    local.get 1
                    i32.const 4
                    i32.add
                    local.tee 1
                    local.get 4
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                block  ;; label = @7
                  local.get 1
                  local.get 4
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const 4
                  i32.add
                  local.tee 2
                  local.get 4
                  i32.eq
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 2
                          i32.load
                          local.tee 7
                          i32.load offset=8
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 7
                          i32.load offset=12
                          local.tee 10
                          i32.load8_u offset=54
                          br_if 0 (;@11;)
                          local.get 6
                          local.get 10
                          call $fn_1760
                          i32.const 0
                          i32.le_s
                          br_if 1 (;@10;)
                          local.get 2
                          i32.load
                          local.set 7
                        end
                        local.get 1
                        local.get 7
                        i32.store
                        local.get 1
                        i32.const 4
                        i32.add
                        local.set 1
                        br 1 (;@9;)
                      end
                      local.get 6
                      local.get 7
                      call $fn_2549
                    end
                    local.get 2
                    i32.const 4
                    i32.add
                    local.tee 2
                    local.get 4
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 3
                i32.load offset=40
                local.set 2
                local.get 1
                local.get 3
                i32.load offset=44
                local.tee 4
                i32.eq
                br_if 0 (;@6;)
                local.get 4
                local.get 1
                local.get 4
                local.get 1
                i32.sub
                i32.add
                local.tee 6
                i32.sub
                local.set 7
                local.get 4
                local.get 6
                i32.ne
                if  ;; label = @7
                  local.get 7
                  if  ;; label = @8
                    local.get 1
                    local.get 6
                    local.get 7
                    memory.copy
                  end
                  local.get 3
                  i32.load offset=40
                  local.set 2
                end
                local.get 3
                local.get 1
                local.get 7
                i32.add
                local.tee 1
                i32.store offset=44
              end
              local.get 3
              i32.load offset=32
              local.get 3
              i32.load offset=28
              i32.sub
              local.get 8
              local.get 5
              i32.sub
              i32.lt_u
              local.get 1
              local.get 2
              i32.sub
              local.get 13
              local.get 12
              i32.sub
              i32.lt_u
              i32.or
              br_if 0 (;@5;)
            end
            loop  ;; label = @5
              local.get 3
              i32.load offset=4
              i32.load8_u offset=30
              i32.const 1
              i32.eq
              if (result i32)  ;; label = @6
                local.get 3
                i32.load offset=8
                local.set 1
                local.get 3
                i32.load offset=28
                local.tee 2
                local.set 7
                local.get 3
                i32.load offset=32
                local.get 2
                i32.sub
                i32.const 2
                i32.shr_s
                local.set 8
                local.get 3
                i32.load offset=16
                local.set 6
                i32.const 0
                local.set 4
                global.get 0
                i32.const 32
                i32.sub
                local.tee 2
                global.set 0
                local.get 2
                i64.const 0
                i64.store offset=21 align=1
                local.get 2
                i64.const 0
                i64.store offset=16 align=4
                local.get 2
                local.get 6
                i32.store offset=12
                local.get 2
                local.get 1
                i32.store offset=8
                local.get 2
                i32.const 0
                i32.store8 offset=4
                local.get 2
                i32.const 935836
                i32.store
                block  ;; label = @7
                  local.get 6
                  i32.load offset=28
                  local.tee 5
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 6
                  i32.load offset=32
                  local.set 4
                  i32.const 0
                  local.set 1
                  block  ;; label = @8
                    loop  ;; label = @9
                      local.get 4
                      local.get 1
                      i32.const 20
                      i32.mul
                      i32.add
                      i32.load
                      br_if 1 (;@8;)
                      local.get 1
                      i32.const 1
                      i32.add
                      local.tee 1
                      local.get 5
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    i32.const 0
                    local.set 4
                    br 1 (;@7;)
                  end
                  i32.const 0
                  local.set 4
                  local.get 1
                  local.get 5
                  i32.ge_s
                  br_if 0 (;@7;)
                  local.get 6
                  i32.load offset=32
                  local.set 6
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 6
                      local.get 1
                      i32.const 20
                      i32.mul
                      i32.add
                      local.tee 10
                      i32.load offset=8
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 10
                      i32.load offset=12
                      br_if 0 (;@9;)
                      local.get 10
                      i32.load offset=4
                      i32.load8_u offset=36
                      i32.const 2
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 8
                      i32.eqz
                      br_if 2 (;@7;)
                      local.get 7
                      local.get 8
                      i32.const 2
                      i32.shl
                      i32.add
                      local.set 1
                      loop  ;; label = @10
                        local.get 7
                        i32.load
                        local.tee 4
                        i32.load offset=8
                        i32.const 1
                        i32.eq
                        if  ;; label = @11
                          local.get 2
                          local.get 4
                          call $fn_786
                          drop
                        end
                        local.get 7
                        i32.const 4
                        i32.add
                        local.tee 7
                        local.get 1
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 2
                      i32.load offset=24
                      local.set 5
                      local.get 2
                      i32.const 0
                      i32.store offset=24
                      local.get 2
                      i32.const 935836
                      i32.store
                      local.get 2
                      i32.load8_u offset=4
                      local.set 4
                      local.get 5
                      i32.eqz
                      br_if 2 (;@7;)
                      block  ;; label = @10
                        local.get 5
                        i32.const 4
                        i32.sub
                        local.tee 10
                        i32.load
                        local.tee 7
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 5
                        local.get 7
                        i32.const 3
                        i32.shl
                        i32.add
                        local.set 1
                        local.get 7
                        i32.const 1
                        i32.sub
                        i32.const 536870911
                        i32.and
                        local.tee 7
                        i32.const 3
                        i32.ge_u
                        if  ;; label = @11
                          local.get 1
                          i32.const 32
                          i32.sub
                          local.set 12
                          local.get 1
                          i32.const 24
                          i32.sub
                          local.set 13
                          local.get 1
                          i32.const 16
                          i32.sub
                          local.set 15
                          local.get 1
                          i32.const 8
                          i32.sub
                          local.set 19
                          local.get 1
                          local.get 7
                          i32.const 1
                          i32.add
                          local.tee 16
                          i32.const 1073741820
                          i32.and
                          local.tee 8
                          i32.const 3
                          i32.shl
                          i32.sub
                          local.set 1
                          i32.const 0
                          local.set 7
                          loop  ;; label = @12
                            local.get 12
                            local.get 7
                            i32.const 3
                            i32.shl
                            local.tee 6
                            i32.sub
                            local.tee 21
                            local.get 13
                            local.get 6
                            i32.sub
                            local.tee 22
                            local.get 15
                            local.get 6
                            i32.sub
                            local.tee 23
                            local.get 19
                            local.get 6
                            i32.sub
                            local.tee 6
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
                            if  ;; label = @13
                              local.get 6
                              i32.const 0
                              i32.store
                            end
                            local.get 26
                            i32x4.extract_lane 1
                            i32.const 1
                            i32.and
                            if  ;; label = @13
                              local.get 23
                              i32.const 0
                              i32.store
                            end
                            local.get 26
                            i32x4.extract_lane 2
                            i32.const 1
                            i32.and
                            if  ;; label = @13
                              local.get 22
                              i32.const 0
                              i32.store
                            end
                            local.get 26
                            i32x4.extract_lane 3
                            i32.const 1
                            i32.and
                            if  ;; label = @13
                              local.get 21
                              i32.const 0
                              i32.store
                            end
                            local.get 7
                            i32.const 4
                            i32.add
                            local.tee 7
                            local.get 8
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          local.get 8
                          local.get 16
                          i32.eq
                          br_if 1 (;@10;)
                        end
                        loop  ;; label = @11
                          local.get 1
                          i32.const 8
                          i32.sub
                          local.tee 1
                          i32.load
                          if  ;; label = @12
                            local.get 1
                            i32.const 0
                            i32.store
                          end
                          local.get 1
                          local.get 5
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 10
                      call $free
                      br 2 (;@7;)
                    end
                    local.get 5
                    local.get 1
                    i32.const 1
                    i32.add
                    local.tee 10
                    local.get 5
                    local.get 10
                    i32.gt_s
                    select
                    i32.const 1
                    i32.sub
                    local.set 10
                    loop  ;; label = @9
                      local.get 1
                      local.get 10
                      i32.eq
                      br_if 2 (;@7;)
                      local.get 6
                      local.get 1
                      i32.const 1
                      i32.add
                      local.tee 1
                      i32.const 20
                      i32.mul
                      i32.add
                      i32.load
                      i32.eqz
                      br_if 0 (;@9;)
                    end
                    local.get 1
                    local.get 5
                    local.get 1
                    local.get 5
                    i32.lt_s
                    local.tee 10
                    select
                    local.set 1
                    local.get 10
                    br_if 0 (;@8;)
                  end
                end
                local.get 2
                i32.const 32
                i32.add
                global.set 0
                local.get 4
                i32.const 1
                i32.and
              else
                i32.const 0
              end
              br_if 0 (;@5;)
            end
            loop  ;; label = @5
              local.get 3
              i32.load offset=28
              local.set 5
              local.get 3
              i32.load offset=32
              local.set 6
              local.get 3
              i32.load offset=40
              local.tee 10
              local.set 2
              local.get 3
              i32.load offset=44
              local.tee 12
              local.set 1
              block  ;; label = @6
                local.get 3
                i32.load offset=4
                i32.load8_u offset=30
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 6
                  local.get 5
                  local.tee 1
                  i32.eq
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 1
                      i32.load
                      local.tee 2
                      i32.load offset=8
                      i32.const 3
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 3
                      i32.load offset=16
                      local.tee 4
                      local.get 2
                      i32.load offset=12
                      local.tee 2
                      i32.load offset=12
                      call $fn_2550
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 4
                      local.get 2
                      call $fn_1522
                      br 2 (;@7;)
                    end
                    local.get 1
                    i32.const 4
                    i32.add
                    local.tee 1
                    local.get 6
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                block  ;; label = @7
                  local.get 1
                  local.get 6
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const 4
                  i32.add
                  local.tee 2
                  local.get 6
                  i32.eq
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        i32.load
                        local.tee 7
                        i32.load offset=8
                        i32.const 3
                        i32.eq
                        if  ;; label = @11
                          local.get 3
                          i32.load offset=16
                          local.tee 4
                          local.get 7
                          i32.load offset=12
                          local.tee 7
                          i32.load offset=12
                          call $fn_2550
                          br_if 1 (;@10;)
                          local.get 2
                          i32.load
                          local.set 7
                        end
                        local.get 2
                        i32.const 0
                        i32.store
                        local.get 1
                        i32.load
                        local.set 4
                        local.get 1
                        local.get 7
                        i32.store
                        local.get 4
                        if  ;; label = @11
                          local.get 4
                          local.get 4
                          i32.load
                          i32.load offset=4
                          call_indirect (type 0)
                        end
                        local.get 1
                        i32.const 4
                        i32.add
                        local.set 1
                        br 1 (;@9;)
                      end
                      local.get 4
                      local.get 7
                      call $fn_1522
                    end
                    local.get 2
                    i32.const 4
                    i32.add
                    local.tee 2
                    local.get 6
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 3
                i32.load offset=32
                local.tee 4
                local.get 1
                i32.ne
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    local.get 1
                    local.get 4
                    local.get 1
                    i32.sub
                    i32.add
                    local.tee 7
                    i32.eq
                    if  ;; label = @9
                      local.get 1
                      local.set 2
                      br 1 (;@8;)
                    end
                    local.get 1
                    local.set 2
                    loop  ;; label = @9
                      local.get 7
                      i32.load
                      local.set 13
                      local.get 7
                      i32.const 0
                      i32.store
                      local.get 2
                      i32.load
                      local.set 8
                      local.get 2
                      local.get 13
                      i32.store
                      local.get 8
                      if  ;; label = @10
                        local.get 8
                        local.get 8
                        i32.load
                        i32.load offset=4
                        call_indirect (type 0)
                      end
                      local.get 7
                      i32.load offset=4
                      local.set 13
                      local.get 7
                      i32.const 0
                      i32.store offset=4
                      local.get 2
                      i32.load offset=4
                      local.set 8
                      local.get 2
                      local.get 13
                      i32.store offset=4
                      local.get 8
                      if  ;; label = @10
                        local.get 8
                        local.get 8
                        i32.load
                        i32.load offset=4
                        call_indirect (type 0)
                      end
                      local.get 2
                      i32.const 8
                      i32.add
                      local.set 2
                      local.get 7
                      i32.const 8
                      i32.add
                      local.tee 7
                      local.get 4
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 3
                    i32.load offset=32
                    local.set 4
                  end
                  local.get 4
                  local.get 1
                  local.get 2
                  local.get 1
                  i32.sub
                  i32.add
                  local.tee 2
                  i32.ne
                  if  ;; label = @8
                    loop  ;; label = @9
                      local.get 4
                      i32.const 4
                      i32.sub
                      local.tee 4
                      i32.load
                      local.set 1
                      local.get 4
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
                      local.get 2
                      local.get 4
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 3
                  local.get 2
                  i32.store offset=32
                end
                block  ;; label = @7
                  local.get 3
                  i32.load offset=40
                  local.tee 1
                  local.get 3
                  i32.load offset=44
                  local.tee 4
                  i32.eq
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 1
                      i32.load
                      local.tee 2
                      i32.load offset=8
                      i32.const 3
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 3
                      i32.load offset=16
                      local.tee 7
                      local.get 2
                      i32.load offset=12
                      local.tee 2
                      i32.load offset=12
                      call $fn_2550
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 7
                      local.get 2
                      call $fn_1522
                      br 2 (;@7;)
                    end
                    local.get 1
                    i32.const 4
                    i32.add
                    local.tee 1
                    local.get 4
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                block  ;; label = @7
                  local.get 1
                  local.get 4
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const 4
                  i32.add
                  local.tee 2
                  local.get 4
                  i32.eq
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        local.get 2
                        i32.load
                        local.tee 7
                        i32.load offset=8
                        i32.const 3
                        i32.eq
                        if (result i32)  ;; label = @11
                          local.get 3
                          i32.load offset=16
                          local.tee 8
                          local.get 7
                          i32.load offset=12
                          local.tee 7
                          i32.load offset=12
                          call $fn_2550
                          br_if 1 (;@10;)
                          local.get 2
                          i32.load
                        else
                          local.get 7
                        end
                        i32.store
                        local.get 1
                        i32.const 4
                        i32.add
                        local.set 1
                        br 1 (;@9;)
                      end
                      local.get 8
                      local.get 7
                      call $fn_1522
                    end
                    local.get 2
                    i32.const 4
                    i32.add
                    local.tee 2
                    local.get 4
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 3
                i32.load offset=40
                local.set 2
                local.get 1
                local.get 3
                i32.load offset=44
                local.tee 4
                i32.eq
                br_if 0 (;@6;)
                local.get 4
                local.get 1
                local.get 4
                local.get 1
                i32.sub
                i32.add
                local.tee 8
                i32.sub
                local.set 7
                local.get 4
                local.get 8
                i32.ne
                if  ;; label = @7
                  local.get 7
                  if  ;; label = @8
                    local.get 1
                    local.get 8
                    local.get 7
                    memory.copy
                  end
                  local.get 3
                  i32.load offset=40
                  local.set 2
                end
                local.get 3
                local.get 1
                local.get 7
                i32.add
                local.tee 1
                i32.store offset=44
              end
              local.get 3
              i32.load offset=32
              local.get 3
              i32.load offset=28
              i32.sub
              local.get 6
              local.get 5
              i32.sub
              i32.lt_u
              local.get 1
              local.get 2
              i32.sub
              local.get 12
              local.get 10
              i32.sub
              i32.lt_u
              i32.or
              br_if 0 (;@5;)
            end
            local.get 9
            i32.load offset=20
            i32.load offset=8
            i32.load offset=12
            i32.eqz
          end
          local.set 7
          local.get 11
          i32.const 16
          i32.add
          global.set 0
        end
        local.get 20
        if  ;; label = @3
          i32.const 1024
          i32.const 0
          i32.store
        end
        local.get 7
        i32.eqz
        if  ;; label = @3
          local.get 3
          call $fn_1221
          call $free
          i32.const 0
          local.set 3
        end
        local.get 14
        i32.const 32
        i32.add
        global.set 0
        local.get 3
        local.set 1
        local.get 17
        i32.load offset=4
        local.tee 3
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        local.tee 2
        local.get 17
        i32.load offset=8
        local.tee 5
        i32.ne
        if  ;; label = @3
          loop  ;; label = @4
            local.get 5
            i32.const 4
            i32.sub
            local.tee 5
            i32.load
            local.set 2
            local.get 5
            i32.const 0
            i32.store
            local.get 2
            if  ;; label = @5
              local.get 2
              local.get 2
              i32.load
              i32.load offset=4
              call_indirect (type 0)
            end
            local.get 3
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 17
          i32.load offset=4
          local.set 2
        end
        local.get 17
        local.get 3
        i32.store offset=8
        local.get 17
        i32.load offset=12
        drop
        local.get 2
        call $free
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=60
      local.tee 3
      local.get 1
      i32.load offset=64
      local.tee 5
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 5
          i32.const 4
          i32.sub
          local.tee 5
          i32.load
          local.set 2
          local.get 5
          i32.const 0
          i32.store
          local.get 2
          if  ;; label = @4
            local.get 2
            local.get 2
            i32.load
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 3
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 1
      local.get 3
      i32.store offset=64
      i32.const 0
      local.set 1
    end
    local.get 17
    i32.const 16
    i32.add
    global.set 0
    local.get 24
    call $fn_5379
    local.get 0
    call $fn_5335
    local.get 18
    i32.const 160
    i32.add
    global.set 0
    local.get 1)
  ;; Function 2049
  ;; Public source: SkSL::Compiler::Compiler() | src/sksl/SkSLCompiler.cpp | match: likely
  (func $fn_2049 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=20 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=36 align=4
    local.get 0
    i32.const 935872
    i32.store
    local.get 0
    local.get 0
    i32.store offset=16
    call $fn_3401
    local.set 1
    i32.const 32
    call $allocate_or_abort_207
    local.tee 2
    i32.const 935892
    i32.store
    local.get 2
    i64.const 0
    i64.store offset=4 align=4
    local.get 2
    i32.const 12
    i32.add
    local.tee 3
    i64.const 0
    i64.store offset=12 align=4
    local.get 3
    local.get 0
    i32.store offset=8
    local.get 3
    i32.const 0
    i32.store offset=4
    local.get 3
    local.get 1
    i32.store
    local.get 0
    local.get 3
    i32.store offset=20
    local.get 0
    i32.load offset=24
    local.set 1
    local.get 0
    local.get 2
    i32.store offset=24
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
      block  ;; label = @2
        local.get 1
        i32.load offset=8
        local.tee 2
        if  ;; label = @3
          local.get 1
          local.get 2
          i32.const 1
          i32.sub
          i32.store offset=8
          local.get 2
          br_if 1 (;@2;)
        end
        local.get 1
        local.get 1
        i32.load
        i32.load offset=16
        call_indirect (type 0)
      end
    end
    local.get 0)
  ;; Function 2050
  ;; Public source: SkSL::Parser::parseArrayDimensions(SkSL::Position, SkSL::Type const**) | src/sksl/SkSLParser.cpp | match: exact
  (func $fn_2050 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    local.get 0
    i32.const 88
    i32.add
    local.set 7
    local.get 1
    i32.load
    local.tee 8
    i32.const 16777215
    i32.and
    local.set 1
    local.get 8
    i32.const 8
    i32.shl
    i32.const 8
    i32.shr_s
    local.set 8
    loop  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 7
          i32.load
          local.tee 4
          i32.const 93
          i32.ne
          local.get 4
          i32.const 48
          i32.ne
          i32.and
          i32.eqz
          if  ;; label = @4
            loop  ;; label = @5
              local.get 3
              i32.const 40
              i32.add
              local.get 0
              call $fn_279
              local.get 3
              i32.load offset=40
              local.tee 4
              i32.const 89
              i32.sub
              i32.const 3
              i32.lt_u
              br_if 0 (;@5;)
            end
            local.get 4
            i32.const 48
            i32.eq
            br_if 1 (;@3;)
            local.get 7
            local.get 3
            i64.load offset=40
            i64.store align=4
            local.get 7
            local.get 3
            i32.load offset=48
            i32.store offset=8
          end
          i32.const 1
          local.set 0
          br 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 7
            i32.load
            local.tee 4
            i32.const 93
            i32.ne
            local.get 4
            i32.const 49
            i32.ne
            i32.and
            i32.eqz
            if  ;; label = @5
              loop  ;; label = @6
                local.get 3
                i32.const 40
                i32.add
                local.get 0
                call $fn_279
                local.get 3
                i32.load offset=40
                local.tee 4
                i32.const 89
                i32.sub
                i32.const 3
                i32.lt_u
                br_if 0 (;@6;)
              end
              local.get 4
              i32.const 49
              i32.eq
              br_if 1 (;@4;)
              local.get 7
              local.get 3
              i64.load offset=40
              i64.store align=4
              local.get 7
              local.get 3
              i32.load offset=48
              i32.store offset=8
            end
            local.get 0
            local.get 3
            i32.const 40
            i32.add
            call $fn_2051
            if  ;; label = @5
              local.get 0
              i32.const 49
              i32.const 112272
              i32.const 0
              call $fn_328
              br_if 2 (;@3;)
            end
            i32.const 0
            local.set 0
            br 2 (;@2;)
          end
          local.get 0
          i32.load8_u offset=53
          i32.const 4
          i32.le_u
          if  ;; label = @4
            local.get 2
            i32.load
            local.set 4
            local.get 0
            i32.load
            i32.load offset=20
            local.set 5
            local.get 3
            i32.const 255
            local.get 0
            i32.const 80
            i32.const 92
            local.get 0
            i32.load offset=88
            i32.const 93
            i32.eq
            select
            i32.add
            i32.load
            local.get 8
            i32.sub
            local.tee 6
            local.get 6
            i32.const 255
            i32.ge_s
            select
            i32.const 24
            i32.shl
            local.get 1
            i32.or
            local.tee 6
            i32.store offset=20
            local.get 3
            local.get 6
            i32.store offset=40
            local.get 4
            local.get 5
            local.get 3
            i32.const 20
            i32.add
            call $fn_2554
            i32.eqz
            if  ;; label = @5
              local.get 2
              local.get 5
              i32.load
              i32.load offset=116
              i32.store
              br 4 (;@1;)
            end
            local.get 2
            local.get 0
            i32.load
            i32.load offset=20
            local.tee 5
            i32.load offset=16
            local.get 5
            local.get 4
            i32.const -1
            call $fn_1038
            i32.store
            br 3 (;@1;)
          end
          local.get 0
          i32.const 80
          i32.const 92
          local.get 0
          i32.load offset=88
          i32.const 93
          i32.eq
          select
          i32.add
          i32.load
          local.set 4
          local.get 0
          i32.load
          i32.load offset=20
          i32.load offset=8
          local.get 3
          i32.const 37
          i32.store offset=44
          local.get 3
          i32.const 59510
          i32.store offset=40
          local.get 3
          i32.const 255
          local.get 4
          local.get 8
          i32.sub
          local.tee 4
          local.get 4
          i32.const 255
          i32.ge_s
          select
          i32.const 24
          i32.shl
          local.get 1
          i32.or
          local.tee 4
          i32.store offset=60
          local.get 3
          local.get 4
          i32.store offset=36
          local.get 3
          local.get 3
          i64.load offset=40 align=4
          i64.store offset=24
          local.get 3
          i32.const 36
          i32.add
          local.get 3
          i32.const 24
          i32.add
          call $fn_233
          br 2 (;@1;)
        end
        local.get 2
        i32.load
        local.set 5
        local.get 3
        i64.load32_s offset=40
        local.set 9
        local.get 0
        i32.load
        i32.load offset=20
        local.set 6
        local.get 3
        i32.const 255
        local.get 0
        i32.const 80
        i32.const 92
        local.get 0
        i32.load offset=88
        i32.const 93
        i32.eq
        select
        i32.add
        i32.load
        local.get 8
        i32.sub
        local.tee 4
        local.get 4
        i32.const 255
        i32.ge_s
        select
        i32.const 24
        i32.shl
        local.get 1
        i32.or
        local.tee 4
        i32.store offset=56
        local.get 3
        local.get 4
        i32.store offset=60
        local.get 3
        local.get 4
        i32.store offset=16
        local.get 3
        local.get 4
        i32.store offset=12
        local.get 5
        local.get 6
        local.get 3
        i32.const 16
        i32.add
        local.get 3
        i32.const 12
        i32.add
        local.get 9
        call $fn_1764
        i32.wrap_i64
        local.tee 4
        if  ;; label = @3
          local.get 2
          local.get 0
          i32.load
          i32.load offset=20
          local.tee 6
          i32.load offset=16
          local.get 6
          local.get 5
          local.get 4
          call $fn_1038
          i32.store
          br 2 (;@1;)
        else
          local.get 2
          local.get 6
          i32.load
          i32.load offset=116
          i32.store
          br 2 (;@1;)
        end
        unreachable
      end
    end
    local.get 3
    i32.const -64
    i32.sub
    global.set 0
    local.get 0)
  ;; Function 2051
  ;; Public source: SkSL::Parser::arraySize(long long*) | src/sksl/SkSLParser.cpp | match: exact
  (func $fn_2051 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i64.const 1
    i64.store
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=88
        local.tee 3
        i32.const 93
        i32.eq
        if (result i32)  ;; label = @3
          local.get 0
          i32.const 88
          i32.add
          local.set 3
          loop  ;; label = @4
            local.get 2
            i32.const 80
            i32.add
            local.get 0
            call $fn_279
            local.get 2
            i32.load offset=80
            i32.const 89
            i32.sub
            i32.const 3
            i32.lt_u
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 2
          i64.load offset=80 align=4
          i64.store align=4
          local.get 3
          local.get 2
          i32.load offset=88
          i32.store offset=8
          local.get 3
          i32.load
        else
          local.get 3
        end
        i32.const 49
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.load offset=92
          local.tee 1
          i32.const 0
          i32.lt_s
          if (result i32)  ;; label = @4
            i32.const 16777215
          else
            local.get 1
            i32.const 16777215
            i32.and
            i32.const 255
            local.get 0
            i32.load offset=96
            local.tee 1
            local.get 1
            i32.const 255
            i32.ge_s
            select
            i32.const 24
            i32.shl
            i32.or
          end
          local.set 3
          local.get 0
          i32.load
          i32.load offset=20
          i32.load offset=8
          local.get 2
          i32.const 37
          i32.store offset=84
          local.get 2
          i32.const 59510
          i32.store offset=80
          local.get 2
          local.get 3
          i32.store offset=72
          local.get 2
          local.get 3
          i32.store offset=20
          local.get 2
          local.get 2
          i64.load offset=80 align=4
          i64.store offset=8
          local.get 2
          i32.const 20
          i32.add
          local.get 2
          i32.const 8
          i32.add
          call $fn_233
          br 1 (;@2;)
        end
        i32.const 0
        local.get 0
        call $fn_864
        local.tee 3
        i32.eqz
        br_if 1 (;@1;)
        drop
        block  ;; label = @3
          local.get 3
          i32.load offset=8
          i32.const 43
          i32.eq
          br_if 0 (;@3;)
          local.get 3
          local.get 2
          i32.const 72
          i32.add
          call $fn_1767
          i32.eqz
          if  ;; label = @4
            local.get 3
            i32.load offset=4
            local.set 1
            local.get 0
            i32.load
            i32.load offset=20
            i32.load offset=8
            local.get 2
            i32.const 29
            i32.store offset=84
            local.get 2
            i32.const 41401
            i32.store offset=80
            local.get 2
            local.get 1
            i32.store offset=92
            local.get 2
            local.get 1
            i32.store offset=68
            local.get 2
            local.get 2
            i64.load offset=80 align=4
            i64.store offset=56
            local.get 2
            i32.const 68
            i32.add
            local.get 2
            i32.const 56
            i32.add
            call $fn_233
            br 1 (;@3;)
          end
          local.get 2
          i64.load offset=72
          local.tee 4
          i64.const 2147483648
          i64.ge_s
          if  ;; label = @4
            local.get 3
            i32.load offset=4
            local.set 1
            local.get 0
            i32.load
            i32.load offset=20
            i32.load offset=8
            local.get 2
            i32.const 24
            i32.store offset=84
            local.get 2
            i32.const 37036
            i32.store offset=80
            local.get 2
            local.get 1
            i32.store offset=92
            local.get 2
            local.get 1
            i32.store offset=36
            local.get 2
            local.get 2
            i64.load offset=80 align=4
            i64.store offset=24
            local.get 2
            i32.const 36
            i32.add
            local.get 2
            i32.const 24
            i32.add
            call $fn_233
            br 1 (;@3;)
          end
          local.get 4
          i64.const 0
          i64.le_s
          if  ;; label = @4
            local.get 3
            i32.load offset=4
            local.set 1
            local.get 0
            i32.load
            i32.load offset=20
            i32.load offset=8
            local.get 2
            i32.const 27
            i32.store offset=84
            local.get 2
            i32.const 58399
            i32.store offset=80
            local.get 2
            local.get 1
            i32.store offset=92
            local.get 2
            local.get 1
            i32.store offset=52
            local.get 2
            local.get 2
            i64.load offset=80 align=4
            i64.store offset=40
            local.get 2
            i32.const 52
            i32.add
            local.get 2
            i32.const 40
            i32.add
            call $fn_233
            br 1 (;@3;)
          end
          local.get 1
          local.get 4
          i64.store
        end
        local.get 3
        local.get 3
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      i32.const 1
    end
    local.get 2
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 2052
  ;; Public source: SkWStream::writeScalar(float) | src/core/SkStream.cpp | match: exact
  ;; Direct call path from pencil_picture_serialize
  (func $via_picture_serialize_2052 (type 60) (param i32 f32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 1
    f32.store offset=12
    local.get 0
    local.get 2
    i32.const 12
    i32.add
    i32.const 4
    local.get 0
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2053
  ;; Public source: SkSL::Type::displayName() const | src/sksl/codegen/SkSLMetalCodeGenerator.cpp (shared by several files) | match: exact
  ;; Initial table slot: 2259
  (func $fn_2053 (type 2) (param i32 i32)
    (local i32 i32 i64 i64)
    local.get 1
    local.get 1
    i32.load
    i32.load offset=100
    call_indirect (type 1)
    i64.load offset=12 align=4
    local.tee 4
    i64.const 9223372002495037440
    i64.lt_u
    if  ;; label = @1
      local.get 4
      i64.const 32
      i64.shr_u
      local.tee 5
      i32.wrap_i64
      local.set 2
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          i64.const 47244640256
          i64.ge_u
          if  ;; label = @4
            local.get 2
            i32.const 7
            i32.or
            local.tee 3
            i32.const 1
            i32.add
            call $allocate_or_abort_207
            local.set 1
            local.get 0
            local.get 3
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
          local.get 5
          i64.store8 offset=11
          local.get 4
          i64.const 4294967296
          i64.lt_u
          br_if 1 (;@2;)
        end
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 4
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
  ;; Function 2054
  ;; Public source: SkSL::Type::checkForOutOfRangeLiteral(SkSL::Context const&, double, SkSL::Position) const | src/sksl/ir/SkSLType.cpp | match: exact
  (func $fn_2054 (type 113) (param i32 i32 f64 i32) (result i32)
    (local i32 i32 i64 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=32
        call_indirect (type 1)
        i32.const 2
        i32.gt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=56
        call_indirect (type 28)
        local.get 2
        f64.le
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=60
          call_indirect (type 28)
          local.get 2
          f64.ge
          br_if 1 (;@2;)
        end
        local.get 1
        i32.load offset=8
        local.get 4
        local.get 3
        i32.load
        i32.store offset=76
        local.get 0
        local.get 0
        i32.load
        i32.load offset=100
        call_indirect (type 1)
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
        local.set 0
        block  ;; label = @3
          block  ;; label = @4
            local.get 6
            i64.const 47244640256
            i64.ge_u
            if  ;; label = @5
              local.get 0
              i32.const 7
              i32.or
              local.tee 3
              i32.const 1
              i32.add
              call $allocate_or_abort_207
              local.set 5
              local.get 4
              local.get 3
              i32.const 2147483647
              i32.sub
              i32.store offset=52
              local.get 4
              local.get 5
              i32.store offset=44
              local.get 4
              local.get 0
              i32.store offset=48
              br 1 (;@4;)
            end
            local.get 4
            local.get 7
            i64.store8 offset=55
            local.get 4
            i32.const 44
            i32.add
            local.set 5
            local.get 6
            i64.const 4294967296
            i64.lt_u
            br_if 1 (;@3;)
          end
          local.get 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          local.get 6
          i32.wrap_i64
          local.get 0
          memory.copy
        end
        local.get 0
        local.get 5
        i32.add
        i32.const 0
        i32.store8
        local.get 4
        local.get 2
        f64.store offset=24
        local.get 4
        local.get 4
        i32.load offset=44
        local.get 4
        i32.const 44
        i32.add
        local.get 4
        i32.load8_s offset=55
        i32.const 0
        i32.lt_s
        select
        i32.store offset=16
        local.get 4
        i32.const 56
        i32.add
        local.tee 0
        i32.const 57964
        local.get 4
        i32.const 16
        i32.add
        call $fn_421
        local.get 4
        local.get 4
        i32.load offset=60
        local.get 4
        i32.load8_s offset=67
        local.tee 3
        local.get 3
        i32.const 0
        i32.lt_s
        local.tee 3
        select
        i32.store offset=72
        local.get 4
        local.get 4
        i32.load offset=56
        local.get 0
        local.get 3
        select
        i32.store offset=68
        local.get 4
        local.get 4
        i32.load offset=76
        i32.store offset=12
        local.get 4
        local.get 4
        i64.load offset=68 align=4
        i64.store
        local.get 4
        i32.const 12
        i32.add
        local.get 4
        call $fn_233
        local.get 4
        i32.load8_s offset=67
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 4
          i32.load offset=64
          drop
          local.get 4
          i32.load offset=56
          call $free
        end
        local.get 4
        i32.load8_s offset=55
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 4
          i32.load offset=52
          drop
          local.get 4
          i32.load offset=44
          call $free
        end
        i32.const 1
        local.set 5
      end
      local.get 4
      i32.const 80
      i32.add
      global.set 0
      local.get 5
      return
    end
    call $fn_225
    unreachable)
  ;; Function 2055
  ;; Public source: SkRegion::Iterator::Iterator(SkRegion const&) | src/core/SkRegion.cpp | match: exact
  (func $fn_2055 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=8 align=4
    local.get 0
    local.get 1
    i32.store
    local.get 1
    i32.load offset=16
    local.tee 2
    i32.const -1
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.store8 offset=24
      local.get 0
      return
    end
    local.get 0
    i32.const 0
    i32.store8 offset=24
    local.get 2
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 1
      v128.load align=4
      v128.store offset=8 align=4
      local.get 0
      i32.const 0
      i32.store offset=4
      local.get 0
      return
    end
    local.get 2
    i32.load offset=28
    local.set 1
    local.get 2
    i32.load offset=16
    local.set 3
    local.get 2
    i32.load offset=32
    local.set 4
    local.get 0
    local.get 2
    i32.load offset=20
    i32.store offset=20
    local.get 0
    local.get 4
    i32.store offset=16
    local.get 0
    local.get 3
    i32.store offset=12
    local.get 0
    local.get 1
    i32.store offset=8
    local.get 0
    local.get 2
    i32.const 36
    i32.add
    i32.store offset=4
    local.get 0)
  ;; Function 2056
  ;; Public source: SkSL::ConstantFolder::GetConstantValue(SkSL::Expression const&, double*) | src/sksl/SkSLConstantFolder.cpp | match: exact
  (func $fn_2056 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    local.set 2
    block  ;; label = @1
      loop  ;; label = @2
        local.get 2
        i32.load offset=8
        i32.const 50
        i32.eq
        if  ;; label = @3
          local.get 2
          i32.load8_u offset=20
          br_if 2 (;@1;)
          local.get 2
          i32.load offset=16
          local.tee 2
          i32.load8_u offset=28
          i32.const 4
          i32.and
          i32.eqz
          br_if 2 (;@1;)
          local.get 2
          call $fn_1040
          local.tee 2
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 2
      i32.const 0
      local.get 2
      call $fn_785
      select
      local.set 3
    end
    local.get 3
    local.get 0
    local.get 3
    select
    local.tee 0
    i32.load offset=8
    local.tee 2
    i32.const 41
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 0
      f64.load offset=16
      f64.store
    end
    local.get 2
    i32.const 41
    i32.eq)
  ;; Function 2057
  ;; Public source: SkSL::PrefixExpression::Make(SkSL::Context const&, SkSL::Position, SkSL::Operator, std::__2::unique_ptr<SkSL::Expression, std::__2::default_delete<SkSL::Expression>>) | src/sksl/ir/SkSLPrefixExpression.cpp | match: exact
  (func $fn_2057 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 f64)
    global.get 0
    i32.const 176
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
                  local.get 2
                  i32.const 255
                  i32.and
                  br_table 0 (;@7;) 1 (;@6;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 2 (;@5;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 3 (;@4;) 4 (;@3;)
                end
                local.get 3
                local.get 1
                i32.load
                i32.store offset=4
                local.get 3
                local.set 4
                br 5 (;@1;)
              end
              local.get 0
              local.get 1
              i32.load
              local.tee 0
              local.get 3
              call $fn_3421
              local.tee 4
              i32.eqz
              if  ;; label = @6
                i32.const 24
                call $fn_245
                local.tee 4
                local.get 3
                i32.load offset=12
                i32.store offset=12
                local.get 4
                i32.const 45
                i32.store offset=8
                local.get 4
                local.get 0
                i32.store offset=4
                local.get 4
                local.get 3
                i32.store offset=20
                local.get 4
                i32.const 1
                i32.store8 offset=16
                local.get 4
                i32.const 931544
                i32.store
                br 5 (;@1;)
              end
              local.get 3
              local.get 3
              i32.load
              i32.load offset=4
              call_indirect (type 0)
              br 4 (;@1;)
            end
            local.get 1
            i32.load
            local.set 1
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 3
                      call $fn_690
                      local.tee 2
                      i32.load offset=8
                      i32.const 25
                      i32.sub
                      br_table 1 (;@8;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 3 (;@6;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 0 (;@9;) 2 (;@7;)
                    end
                    local.get 3
                    i32.load8_u offset=16
                    i32.const 7
                    i32.ne
                    br_if 1 (;@7;)
                    local.get 3
                    i32.load offset=20
                    local.get 1
                    i32.store offset=4
                    local.get 3
                    i32.load offset=20
                    local.set 4
                    local.get 3
                    i32.const 0
                    i32.store offset=20
                    br 3 (;@5;)
                  end
                  local.get 3
                  i32.load8_u offset=20
                  i32.const 16
                  i32.sub
                  local.tee 2
                  i32.const 255
                  i32.and
                  i32.const 5
                  i32.gt_u
                  br_if 0 (;@7;)
                  local.get 5
                  local.get 1
                  i32.store offset=48
                  local.get 3
                  i32.load offset=16
                  local.set 1
                  local.get 3
                  i32.const 0
                  i32.store offset=16
                  local.get 3
                  i32.load offset=24
                  local.set 4
                  local.get 3
                  i32.const 0
                  i32.store offset=24
                  local.get 3
                  i32.load offset=12
                  local.set 6
                  local.get 5
                  local.get 5
                  i32.load offset=48
                  i32.store offset=12
                  local.get 0
                  local.get 5
                  i32.const 12
                  i32.add
                  local.get 1
                  i64.const 19873150603281
                  local.get 2
                  i32.const 3
                  i32.shl
                  i64.extend_i32_u
                  i64.const 248
                  i64.and
                  i64.shr_u
                  i32.wrap_i64
                  local.get 4
                  local.get 6
                  call $fn_5465
                  local.set 4
                  br 2 (;@5;)
                end
                i32.const 24
                call $fn_245
                local.tee 4
                local.get 3
                i32.load offset=12
                i32.store offset=12
                local.get 4
                i32.const 45
                i32.store offset=8
                local.get 4
                local.get 1
                i32.store offset=4
                local.get 4
                local.get 3
                i32.store offset=20
                local.get 4
                i32.const 7
                i32.store8 offset=16
                local.get 4
                i32.const 931544
                i32.store
                br 5 (;@1;)
              end
              local.get 2
              f64.load offset=16
              local.set 8
              local.get 3
              i32.load offset=12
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
              i32.const 929048
              i32.store
              local.get 4
              f64.const 0x1p+0 (;=1;)
              f64.const 0x0p+0 (;=0;)
              local.get 8
              f64.const 0x0p+0 (;=0;)
              f64.eq
              select
              f64.store offset=16
            end
            local.get 3
            local.get 3
            i32.load
            i32.load offset=4
            call_indirect (type 0)
            br 3 (;@1;)
          end
          local.get 3
          i32.load offset=12
          local.tee 2
          local.get 2
          i32.load
          i32.load offset=96
          call_indirect (type 1)
          if  ;; label = @4
            local.get 2
            local.get 2
            i32.load
            i32.load offset=100
            call_indirect (type 1)
            local.get 3
            local.get 0
            call $fn_688
            local.set 3
          end
          local.get 1
          i32.load
          local.set 1
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 3
                call $fn_690
                local.tee 2
                i32.load offset=8
                i32.const 29
                i32.sub
                br_table 0 (;@6;) 4 (;@2;) 4 (;@2;) 4 (;@2;) 4 (;@2;) 0 (;@6;) 4 (;@2;) 4 (;@2;) 4 (;@2;) 4 (;@2;) 4 (;@2;) 4 (;@2;) 0 (;@6;) 4 (;@2;) 4 (;@2;) 4 (;@2;) 1 (;@5;) 4 (;@2;)
              end
              local.get 2
              i32.load offset=12
              local.tee 4
              local.get 4
              i32.load
              i32.load offset=40
              call_indirect (type 1)
              local.set 7
              local.get 2
              i32.load offset=12
              local.tee 4
              local.get 4
              i32.load
              i32.load offset=64
              call_indirect (type 1)
              local.tee 6
              i32.const 16
              i32.gt_u
              br_if 3 (;@2;)
              local.get 6
              if  ;; label = @6
                i32.const 0
                local.set 4
                loop  ;; label = @7
                  local.get 5
                  i32.const 32
                  i32.add
                  local.get 2
                  local.get 4
                  local.get 2
                  i32.load
                  i32.load offset=20
                  call_indirect (type 4)
                  local.get 5
                  i32.load8_u offset=40
                  i32.const 1
                  i32.ne
                  br_if 5 (;@2;)
                  local.get 5
                  i32.const 48
                  i32.add
                  local.get 4
                  i32.const 3
                  i32.shl
                  i32.add
                  local.get 5
                  f64.load offset=32
                  i64.trunc_sat_f64_s
                  i64.const -1
                  i64.xor
                  f64.convert_i64_s
                  local.tee 8
                  f64.store
                  local.get 5
                  local.get 1
                  i32.store offset=28
                  local.get 5
                  local.get 1
                  i32.store offset=20
                  local.get 7
                  local.get 0
                  local.get 8
                  local.get 5
                  i32.const 20
                  i32.add
                  call $fn_2054
                  br_if 5 (;@2;)
                  local.get 4
                  i32.const 1
                  i32.add
                  local.tee 4
                  local.get 6
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 5
              local.get 1
              i32.store offset=24
              local.get 2
              i32.load offset=12
              local.set 2
              local.get 5
              local.get 1
              i32.store offset=16
              local.get 0
              local.get 5
              i32.const 16
              i32.add
              local.get 2
              local.get 5
              i32.const 48
              i32.add
              call $fn_523
              local.tee 4
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
            local.get 3
            i32.load8_u offset=16
            i32.const 11
            i32.ne
            br_if 2 (;@2;)
            local.get 3
            i32.load offset=20
            local.get 1
            i32.store offset=4
            local.get 3
            i32.load offset=20
            local.set 4
            local.get 3
            i32.const 0
            i32.store offset=20
          end
          local.get 3
          local.get 3
          i32.load
          i32.load offset=4
          call_indirect (type 0)
          br 2 (;@1;)
        end
        i32.const 24
        call $fn_245
        local.set 4
        local.get 1
        i32.load
        local.set 0
        local.get 4
        local.get 3
        i32.load offset=12
        i32.store offset=12
        local.get 4
        i32.const 45
        i32.store offset=8
        local.get 4
        local.get 0
        i32.store offset=4
        local.get 4
        local.get 3
        i32.store offset=20
        local.get 4
        local.get 2
        i32.store8 offset=16
        local.get 4
        i32.const 931544
        i32.store
        br 1 (;@1;)
      end
      i32.const 24
      call $fn_245
      local.tee 4
      local.get 3
      i32.load offset=12
      i32.store offset=12
      local.get 4
      i32.const 45
      i32.store offset=8
      local.get 4
      local.get 1
      i32.store offset=4
      local.get 4
      local.get 3
      i32.store offset=20
      local.get 4
      i32.const 11
      i32.store8 offset=16
      local.get 4
      i32.const 931544
      i32.store
    end
    local.get 5
    i32.const 176
    i32.add
    global.set 0
    local.get 4)
  ;; Function 2058
  ;; Public source: std::__2::__unique_if<SkSL::ConstructorArray>::__unique_single std::__2::make_unique[abi:nn190106]<SkSL::ConstructorArray, SkSL::Position&, SkSL::Type const&, SkSL::ExpressionArray>(SkSL::Position&, SkSL::Type const&, SkSL::ExpressionArray&&) | src/sksl/ir/SkSLConstructorArray.cpp | match: likely
  (func $fn_2058 (type 5) (param i32 i32 i32) (result i32)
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
    i32.const 27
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
    i32.const 931496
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
  ;; Function 2059
  (func $fn_2059 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i64.load32_s offset=12
          local.tee 6
          i64.const 2147483647
          i64.eq
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=8
          local.tee 5
          i32.const 2147483647
          i32.eq
          br_if 0 (;@3;)
          local.get 5
          i64.extend_i32_s
          local.get 2
          i64.load32_s
          i64.sub
          local.tee 7
          i64.const 0
          i64.le_s
          br_if 0 (;@3;)
          local.get 6
          local.get 2
          i64.load32_s offset=4
          i64.sub
          local.tee 6
          i64.const 0
          i64.le_s
          br_if 0 (;@3;)
          local.get 6
          local.get 7
          i64.or
          i64.const 2147483648
          i64.lt_u
          br_if 1 (;@2;)
        end
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=8 align=8
        i32.const -1
        br 1 (;@1;)
      end
      local.get 4
      local.get 2
      v128.load align=4
      v128.store offset=8 align=8
      i32.const 0
    end
    i32.store offset=24
    local.get 1
    local.get 4
    i32.const 8
    i32.add
    local.get 3
    local.get 0
    call $fn_1368
    drop
    block  ;; label = @1
      local.get 4
      i32.load offset=24
      local.tee 0
      i32.const 1
      i32.add
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.atomic.rmw.sub
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=24
      call $free_if_nonzero_208
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 2060
  ;; Public source: skia_private::THashTable<SkSL::Variable const*, SkSL::Variable const*, skia_private::THashSet<SkSL::Variable const*, SkGoodHash>::Traits>::resize(int) | src/sksl/analysis/SkSLIsConstantExpression.cpp (shared by several files) | match: exact
  (func $fn_2060 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.const 0
    i32.store
    local.get 0
    i32.load offset=4
    local.set 11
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
    local.tee 8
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
      if  ;; label = @2
        local.get 3
        local.set 2
        local.get 1
        i32.const 7
        i32.and
        local.tee 5
        if  ;; label = @3
          loop  ;; label = @4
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
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 1
        i32.const 1
        i32.sub
        i32.const 536870911
        i32.and
        i32.const 7
        i32.ge_u
        if  ;; label = @3
          local.get 3
          local.get 8
          i32.add
          local.set 5
          loop  ;; label = @4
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
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        local.get 3
        i32.store offset=8
        local.get 11
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 1
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 1
        i32.const 1
        i32.sub
        local.set 8
        loop  ;; label = @3
          block  ;; label = @4
            local.get 7
            local.get 12
            i32.const 3
            i32.shl
            i32.add
            local.tee 2
            i32.load
            i32.eqz
            br_if 0 (;@4;)
            i32.const 1
            local.get 2
            i32.load offset=4
            local.tee 9
            i32.const 16
            i32.shr_u
            local.get 9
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
            local.tee 10
            local.get 8
            i32.and
            local.set 2
            i32.const 0
            local.set 4
            block  ;; label = @5
              loop  ;; label = @6
                local.get 3
                local.get 2
                i32.const 3
                i32.shl
                i32.add
                local.tee 6
                i32.load
                local.tee 5
                i32.eqz
                br_if 1 (;@5;)
                block  ;; label = @7
                  local.get 5
                  local.get 10
                  i32.eq
                  if  ;; label = @8
                    local.get 6
                    i32.load offset=4
                    local.get 9
                    i32.eq
                    br_if 1 (;@7;)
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
                  local.get 4
                  i32.const 1
                  i32.add
                  local.tee 4
                  local.get 1
                  i32.ne
                  br_if 1 (;@6;)
                  br 3 (;@4;)
                end
              end
              local.get 6
              local.get 10
              i32.store
              br 1 (;@4;)
            end
            local.get 6
            local.get 10
            i32.store
            local.get 6
            local.get 9
            i32.store offset=4
            local.get 0
            local.get 13
            i32.const 1
            i32.add
            local.tee 13
            i32.store
          end
          local.get 12
          i32.const 1
          i32.add
          local.tee 12
          local.get 11
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 0
      local.get 3
      i32.store offset=8
    end
    local.get 7
    if  ;; label = @1
      block  ;; label = @2
        local.get 7
        i32.const 4
        i32.sub
        local.tee 9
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
          local.set 10
          local.get 2
          i32.const 24
          i32.sub
          local.set 11
          local.get 2
          i32.const 16
          i32.sub
          local.set 12
          local.get 2
          i32.const 8
          i32.sub
          local.set 8
          local.get 2
          local.get 0
          i32.const 1
          i32.add
          local.tee 5
          i32.const 1073741820
          i32.and
          local.tee 6
          i32.const 3
          i32.shl
          i32.sub
          local.set 2
          i32.const 0
          local.set 4
          loop  ;; label = @4
            local.get 10
            local.get 4
            i32.const 3
            i32.shl
            local.tee 0
            i32.sub
            local.tee 13
            local.get 11
            local.get 0
            i32.sub
            local.tee 3
            local.get 12
            local.get 0
            i32.sub
            local.tee 1
            local.get 8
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
              local.get 1
              i32.const 0
              i32.store
            end
            local.get 14
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 3
              i32.const 0
              i32.store
            end
            local.get 14
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 13
              i32.const 0
              i32.store
            end
            local.get 4
            i32.const 4
            i32.add
            local.tee 4
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 6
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
      local.get 9
      call $free
    end)
  ;; Function 2061
  ;; Public source: SkSL::ExpressionArray::clone() const | src/sksl/ir/SkSLExpression.cpp | match: exact
  (func $fn_2061 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i64.const 17179869184
    i64.store offset=12 align=4
    local.get 0
    local.get 0
    i32.store offset=8
    local.get 0
    i32.const 8
    i32.add
    local.set 5
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      local.tee 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      i32.const 3
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      i32.const 1073741824
      i32.ge_u
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=12
        local.set 4
      end
      local.get 2
      i64.const 1073741823
      i64.store offset=24
      local.get 2
      i32.const 4
      i32.store offset=16
      local.get 2
      i32.const 8
      i32.add
      local.get 2
      i32.const 16
      i32.add
      local.get 3
      local.get 4
      i32.add
      f64.const 0x1p+0 (;=1;)
      call $fn_220
      local.get 2
      i32.load offset=12
      local.set 6
      local.get 2
      i32.load offset=8
      local.set 3
      block  ;; label = @2
        local.get 0
        i32.load offset=12
        i32.const 2
        i32.shl
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 5
        i32.load
        local.get 4
        memory.copy
      end
      local.get 0
      i32.load8_u offset=16
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 5
        i32.load
        call $free_if_nonzero_208
      end
      local.get 0
      local.get 3
      i32.store offset=8
      local.get 0
      local.get 6
      i32.const 1
      i32.shr_u
      i32.const 1
      i32.or
      i32.store offset=16
      local.get 1
      i32.load offset=12
      local.set 3
    end
    local.get 3
    if  ;; label = @1
      local.get 1
      i32.load offset=8
      local.tee 1
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      local.set 4
      loop  ;; label = @2
        i32.const 0
        local.set 3
        local.get 2
        local.get 1
        i32.load
        local.tee 0
        if (result i32)  ;; label = @3
          local.get 2
          local.get 0
          i32.load offset=4
          local.tee 3
          i32.store offset=16
          local.get 0
          i32.load
          i32.load offset=24
          local.set 6
          local.get 2
          local.get 3
          i32.store offset=4
          local.get 0
          local.get 2
          i32.const 4
          i32.add
          local.get 6
          call_indirect (type 3)
        else
          i32.const 0
        end
        i32.store offset=16
        local.get 5
        local.get 2
        i32.const 16
        i32.add
        call $fn_311
        drop
        local.get 2
        i32.load offset=16
        local.set 0
        local.get 2
        i32.const 0
        i32.store offset=16
        local.get 0
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 1
        i32.const 4
        i32.add
        local.tee 1
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 2062
  ;; Public source: SkSL::ModifierFlags::paddedDescription() const | src/sksl/ir/SkSLModifierFlags.cpp | match: close
  (func $fn_2062 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 0
    i64.const 0
    i64.store align=4
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 1
    i32.load
    local.tee 2
    i32.const 16384
    i32.and
    if  ;; label = @1
      local.get 0
      i32.const 114168
      i32.const 8
      call $fn_212
      drop
      local.get 1
      i32.load
      local.set 2
    end
    local.get 2
    i32.const 32768
    i32.and
    if  ;; label = @1
      local.get 0
      i32.const 115627
      i32.const 5
      call $fn_212
      drop
      local.get 1
      i32.load
      local.set 2
    end
    local.get 2
    i32.const 65536
    i32.and
    if  ;; label = @1
      local.get 0
      i32.const 114708
      i32.const 6
      call $fn_212
      drop
      local.get 1
      i32.load
      local.set 2
    end
    local.get 2
    i32.const 131072
    i32.and
    if  ;; label = @1
      local.get 0
      i32.const 114724
      i32.const 7
      call $fn_212
      drop
      local.get 1
      i32.load
      local.set 2
    end
    local.get 2
    i32.const 262144
    i32.and
    if  ;; label = @1
      local.get 0
      i32.const 114722
      i32.const 9
      call $fn_212
      drop
      local.get 1
      i32.load
      local.set 2
    end
    local.get 2
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.const 114214
      i32.const 5
      call $fn_212
      drop
      local.get 1
      i32.load
      local.set 2
    end
    local.get 2
    i32.const 2
    i32.and
    if  ;; label = @1
      local.get 0
      i32.const 114607
      i32.const 14
      call $fn_212
      drop
      local.get 1
      i32.load
      local.set 2
    end
    local.get 2
    i32.const 4
    i32.and
    if  ;; label = @1
      local.get 0
      i32.const 114161
      i32.const 6
      call $fn_212
      drop
      local.get 1
      i32.load
      local.set 2
    end
    local.get 2
    i32.const 8
    i32.and
    if  ;; label = @1
      local.get 0
      i32.const 114501
      i32.const 8
      call $fn_212
      drop
      local.get 1
      i32.load
      local.set 2
    end
    local.get 2
    i32.const 32
    i32.and
    local.set 3
    block  ;; label = @1
      local.get 2
      i32.const 16
      i32.and
      if  ;; label = @2
        local.get 3
        if  ;; label = @3
          local.get 0
          i32.const 114154
          i32.const 6
          call $fn_212
          drop
          br 2 (;@1;)
        end
        local.get 0
        i32.const 114497
        i32.const 3
        call $fn_212
        drop
        br 1 (;@1;)
      end
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 114156
      i32.const 4
      call $fn_212
      drop
    end
    local.get 1
    i32.load
    local.tee 2
    i32.const 64
    i32.and
    if  ;; label = @1
      local.get 0
      i32.const 114339
      i32.const 6
      call $fn_212
      drop
      local.get 1
      i32.load
      local.set 2
    end
    local.get 2
    i32.const 128
    i32.and
    if  ;; label = @1
      local.get 0
      i32.const 114330
      i32.const 8
      call $fn_212
      drop
      local.get 1
      i32.load
      local.set 2
    end
    local.get 2
    i32.const 256
    i32.and
    if  ;; label = @1
      local.get 0
      i32.const 114277
      i32.const 5
      call $fn_212
      drop
      local.get 1
      i32.load
      local.set 2
    end
    local.get 2
    i32.const 512
    i32.and
    if  ;; label = @1
      local.get 0
      i32.const 114109
      i32.const 9
      call $fn_212
      drop
      local.get 1
      i32.load
      local.set 2
    end
    local.get 2
    i32.const 1024
    i32.and
    if  ;; label = @1
      local.get 0
      i32.const 114098
      i32.const 10
      call $fn_212
      drop
      local.get 1
      i32.load
      local.set 2
    end
    local.get 2
    i32.const 2048
    i32.and
    if  ;; label = @1
      local.get 0
      i32.const 114269
      i32.const 7
      call $fn_212
      drop
      local.get 1
      i32.load
      local.set 2
    end
    local.get 2
    i32.const 4096
    i32.and
    if (result i32)  ;; label = @1
      local.get 0
      i32.const 114523
      i32.const 12
      call $fn_212
      drop
      local.get 1
      i32.load
    else
      local.get 2
    end
    i32.const 8192
    i32.and
    if  ;; label = @1
      local.get 0
      i32.const 114283
      i32.const 10
      call $fn_212
      drop
    end)
  ;; Function 2063
  ;; Public source: SkTextBlob::RunRecord::textSizePtr() const | src/core/SkTextBlob.cpp | match: exact
  (func $fn_2063 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    local.get 0
    i32.load offset=20
    local.tee 1
    i32.const 1
    i32.shl
    i32.const 3
    i32.add
    i32.const -4
    i32.and
    i32.add
    local.get 1
    local.get 0
    i32.load offset=32
    i32.const 3
    i32.and
    i32.const 316432
    i32.add
    i32.load8_u
    i32.mul
    i32.const 2
    i32.shl
    i32.add
    i32.const 36
    i32.add)
  ;; Function 2064
  (func $fn_2064 (type 2) (param i32 i32)
    (local f32 i32 i32)
    global.get 0
    i32.const 208
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 68
    i32.add
    local.tee 4
    local.get 0
    i32.const 0
    call $fn_2103
    local.get 3
    call $fn_979
    local.get 4
    call $fn_1238
    local.get 1
    local.get 3
    i32.const 4
    i32.add
    local.get 1
    select
    local.tee 0
    local.get 3
    i32.load
    local.tee 1
    v128.load offset=8 align=4
    v128.store align=4
    local.get 0
    local.get 1
    v128.load offset=56 align=4
    v128.store offset=48 align=4
    local.get 0
    local.get 1
    v128.load offset=40 align=4
    v128.store offset=32 align=4
    local.get 0
    local.get 1
    v128.load offset=24 align=4
    v128.store offset=16 align=4
    local.get 3
    f32.load offset=204
    local.tee 2
    f32.const 0x1p+0 (;=1;)
    f32.ne
    if  ;; label = @1
      local.get 0
      local.get 2
      local.get 0
      f32.load offset=4
      f32.mul
      f32.store offset=4
      local.get 0
      local.get 2
      local.get 0
      f32.load offset=8
      f32.mul
      f32.store offset=8
      local.get 0
      local.get 2
      local.get 0
      f32.load offset=12
      f32.mul
      f32.store offset=12
      local.get 0
      local.get 2
      local.get 0
      f32.load offset=16
      f32.mul
      f32.store offset=16
      local.get 0
      local.get 2
      local.get 0
      f32.load offset=20
      f32.mul
      f32.store offset=20
      local.get 0
      local.get 2
      local.get 0
      f32.load offset=24
      f32.mul
      f32.store offset=24
      local.get 0
      local.get 2
      local.get 0
      f32.load offset=28
      f32.mul
      f32.store offset=28
      local.get 0
      local.get 2
      local.get 0
      f32.load offset=32
      f32.mul
      f32.store offset=32
      local.get 0
      local.get 2
      local.get 0
      f32.load offset=36
      f32.mul
      f32.store offset=36
      local.get 0
      local.get 2
      local.get 0
      f32.load offset=40
      f32.mul
      f32.store offset=40
      local.get 0
      local.get 2
      local.get 0
      f32.load offset=44
      f32.mul
      f32.store offset=44
      local.get 0
      local.get 2
      local.get 0
      f32.load offset=48
      f32.mul
      f32.store offset=48
      local.get 0
      local.get 2
      local.get 0
      f32.load offset=52
      f32.mul
      f32.store offset=52
      local.get 0
      local.get 2
      local.get 0
      f32.load offset=56
      f32.mul
      f32.store offset=56
      local.get 0
      local.get 2
      local.get 0
      f32.load offset=60
      f32.mul
      f32.store offset=60
    end
    local.get 0
    f32.load offset=20
    drop
    local.get 0
    f32.load offset=8
    drop
    local.get 0
    f32.load offset=12
    drop
    local.get 1
    i32.const -1
    i32.atomic.rmw.add offset=4
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 3
    i32.const 68
    i32.add
    call $fn_422
    drop
    local.get 3
    i32.const 208
    i32.add
    global.set 0)
  ;; Function 2065
  ;; Public source: SkTypeface_FreeType::~SkTypeface_FreeType() | src/ports/SkFontHost_FreeType.cpp | match: likely
  ;; Initial table slot: 2080
  (func $fn_2065 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 927952
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=40
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        i32.const 1853540
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1853540
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        i32.const 12
        call $allocate_or_abort_207
        local.tee 1
        i32.const 0
        i32.store offset=8
        local.get 1
        i32.const 0
        i32.store8 offset=4
        local.get 1
        i32.const 1
        i32.store
        i32.const 1853536
        local.get 1
        i32.store
        i32.const 1853540
        i32.const 257
        i32.store16 align=1
      end
      i32.const 1853536
      i32.load
      local.tee 1
      i32.const 1
      i32.atomic.rmw.sub
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 1
        call $fn_253
      end
      local.get 0
      i32.load offset=40
      local.set 2
      local.get 0
      i32.const 0
      i32.store offset=40
      local.get 2
      if  ;; label = @2
        local.get 2
        call $fn_2576
        call $free
      end
      local.get 1
      i32.const 1
      i32.atomic.rmw.add
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 1
      i32.const 1
      call $fn_255
    end
    local.get 0
    i32.const 72
    i32.add
    local.tee 1
    i32.const 16
    i32.add
    call $fn_264
    drop
    local.get 1
    call $fn_264
    drop
    local.get 0
    i32.const 44
    i32.add
    local.tee 1
    i32.const 16
    i32.add
    call $fn_339
    drop
    local.get 1
    i32.const 4
    i32.add
    call $fn_339
    drop
    local.get 0
    i32.load offset=40
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=40
    local.get 1
    if  ;; label = @1
      local.get 1
      call $fn_2576
      call $free
    end
    local.get 0)
  ;; Function 2066
  (func $fn_2066 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=58
      i32.const 8
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=72
      local.tee 6
      i32.const 1651078259
      i32.ne
      if  ;; label = @2
        local.get 6
        i32.const 1869968492
        i32.ne
        br_if 1 (;@1;)
        local.get 2
        i32.const 108
        i32.add
        local.get 1
        i32.load offset=88
        i64.load32_s offset=20
        local.get 1
        i64.load16_u offset=68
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
        i32.const 24
        i32.div_s
        local.tee 0
        local.get 0
        call $fn_5703
        i32.eqz
        return
      end
      local.get 0
      i32.load offset=96
      i32.load offset=84
      i32.load offset=88
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 3
        local.get 0
        i32.load offset=180
        call $fn_1228
        drop
      end
      global.get 0
      i32.const 32
      i32.sub
      local.tee 5
      global.set 0
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=72
        i32.const 1651078259
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=156
        i32.load8_u offset=4
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 5
        i64.const 0
        i64.store offset=24
        local.get 5
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=8 align=8
        local.get 2
        i32.load
        local.set 3
        local.get 2
        i32.const 76
        i32.add
        local.set 6
        local.get 5
        i32.const 8
        i32.add
        local.set 1
        global.get 0
        i32.const 16
        i32.sub
        local.tee 7
        global.set 0
        local.get 7
        i32.const 0
        i32.store offset=12
        block  ;; label = @3
          local.get 3
          i32.eqz
          if  ;; label = @4
            i32.const 33
            local.set 0
            br 1 (;@3;)
          end
          i32.const 6
          local.set 0
          local.get 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 6
          i32.eq
          if  ;; label = @4
            i32.const 0
            local.set 0
            br 1 (;@3;)
          end
          block (result i32)  ;; label = @4
            local.get 6
            i32.load offset=8
            local.tee 0
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 1
              i32.load offset=8
              i32.const 0
              i32.gt_s
              br 1 (;@4;)
            end
            i32.const 0
            local.get 0
            i32.eqz
            br_if 0 (;@4;)
            drop
            local.get 1
            i32.load offset=8
            i32.const 31
            i32.shr_u
          end
          local.set 4
          local.get 3
          i32.load
          local.set 3
          local.get 1
          i32.load offset=12
          local.tee 0
          if  ;; label = @4
            local.get 3
            local.get 0
            local.get 3
            i32.load offset=8
            call_indirect (type 2)
          end
          i32.const 0
          local.set 0
          local.get 1
          i32.const 0
          i32.store offset=12
          local.get 1
          local.get 6
          i64.load offset=16 align=4
          i64.store offset=16 align=4
          local.get 1
          local.get 6
          v128.load align=4
          v128.store align=4
          local.get 4
          if  ;; label = @4
            local.get 1
            i32.const 0
            local.get 1
            i32.load offset=8
            i32.sub
            i32.store offset=8
          end
          local.get 6
          i32.load offset=12
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 3
          local.get 6
          i32.load offset=8
          local.tee 0
          local.get 0
          i32.const 31
          i32.shr_s
          local.tee 0
          i32.xor
          local.get 0
          i32.sub
          local.tee 3
          i32.const 0
          local.get 1
          i32.load
          i32.const 0
          local.get 7
          i32.const 12
          i32.add
          call $fn_276
          local.tee 0
          i32.store offset=12
          block  ;; label = @4
            local.get 7
            i32.load offset=12
            br_if 0 (;@4;)
            local.get 4
            if  ;; label = @5
              local.get 1
              i32.load
              local.tee 1
              i32.eqz
              br_if 1 (;@4;)
              i32.const 0
              local.get 3
              i32.sub
              local.set 8
              local.get 0
              local.get 1
              i32.const 1
              i32.sub
              local.get 3
              i32.mul
              i32.add
              local.set 4
              local.get 6
              i32.load offset=12
              local.set 6
              block  ;; label = @6
                local.get 1
                i32.const 3
                i32.and
                local.tee 9
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 1
                local.set 0
                loop  ;; label = @7
                  local.get 3
                  if  ;; label = @8
                    local.get 4
                    local.get 6
                    local.get 3
                    memory.copy
                  end
                  local.get 0
                  i32.const 1
                  i32.sub
                  local.set 0
                  local.get 4
                  local.get 8
                  i32.add
                  local.set 4
                  local.get 3
                  local.get 6
                  i32.add
                  local.set 6
                  local.get 11
                  i32.const 1
                  i32.add
                  local.tee 11
                  local.get 9
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 1
              i32.const 4
              i32.lt_u
              br_if 1 (;@4;)
              loop  ;; label = @6
                local.get 3
                i32.eqz
                local.tee 1
                i32.eqz
                if  ;; label = @7
                  local.get 4
                  local.get 6
                  local.get 3
                  memory.copy
                end
                local.get 3
                local.get 6
                i32.add
                local.set 6
                local.get 4
                local.get 8
                i32.add
                local.set 4
                local.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 4
                  local.get 6
                  local.get 3
                  memory.copy
                end
                local.get 3
                local.get 6
                i32.add
                local.set 6
                local.get 4
                local.get 8
                i32.add
                local.set 4
                local.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 4
                  local.get 6
                  local.get 3
                  memory.copy
                end
                local.get 3
                local.get 6
                i32.add
                local.set 6
                local.get 4
                local.get 8
                i32.add
                local.set 4
                local.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 4
                  local.get 6
                  local.get 3
                  memory.copy
                end
                local.get 4
                local.get 8
                i32.add
                local.set 4
                local.get 3
                local.get 6
                i32.add
                local.set 6
                local.get 0
                i32.const 4
                i32.sub
                local.tee 0
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            local.get 6
            i32.load
            local.get 3
            i32.mul
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            local.get 6
            i32.load offset=12
            local.get 1
            memory.copy
          end
          local.get 7
          i32.load offset=12
          local.set 0
        end
        local.get 7
        i32.const 16
        i32.add
        global.set 0
        local.get 0
        br_if 0 (;@2;)
        local.get 2
        local.get 5
        v128.load offset=8 align=8
        v128.store offset=76 align=4
        local.get 2
        local.get 5
        i64.load offset=24
        i64.store offset=92 align=4
        local.get 2
        i32.load offset=156
        local.tee 0
        local.get 0
        i32.load offset=4
        i32.const 1
        i32.or
        i32.store offset=4
      end
      local.get 5
      i32.const 32
      i32.add
      global.set 0
      local.get 2
      i32.load
      local.set 0
      local.get 2
      i32.const 76
      i32.add
      local.set 5
      global.get 0
      i32.const 32
      i32.sub
      local.tee 8
      global.set 0
      block  ;; label = @2
        local.get 0
        i32.eqz
        if  ;; label = @3
          i32.const 33
          local.set 9
          br 1 (;@2;)
        end
        i32.const 6
        local.set 9
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.load offset=12
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1
        local.set 11
        i32.const 0
        local.set 9
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 5
                            i32.load8_u offset=18
                            local.tee 7
                            i32.const 1
                            i32.sub
                            br_table 5 (;@7;) 1 (;@11;) 0 (;@12;) 0 (;@12;) 2 (;@10;) 3 (;@9;) 10 (;@2;) 1 (;@11;)
                          end
                          local.get 8
                          i64.const 0
                          i64.store offset=24
                          local.get 8
                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                          v128.store offset=8 align=8
                          local.get 0
                          local.get 5
                          local.get 8
                          i32.const 8
                          i32.add
                          call $fn_5610
                          local.tee 9
                          br_if 9 (;@2;)
                          local.get 0
                          i32.load
                          local.set 1
                          local.get 5
                          i32.load offset=12
                          local.tee 2
                          if  ;; label = @12
                            local.get 1
                            local.get 2
                            local.get 1
                            i32.load offset=8
                            call_indirect (type 2)
                          end
                          local.get 5
                          local.get 8
                          i64.load offset=24
                          i64.store offset=16 align=4
                          local.get 5
                          local.get 8
                          v128.load offset=8 align=8
                          v128.store align=4
                          local.get 5
                          i32.load8_u offset=18
                          local.set 7
                        end
                        local.get 0
                        i32.load
                        local.set 3
                        local.get 5
                        i32.load offset=8
                        local.tee 0
                        local.get 0
                        i32.const 31
                        i32.shr_s
                        local.tee 0
                        i32.xor
                        local.get 0
                        i32.sub
                        local.set 4
                        local.get 5
                        i32.const 8
                        i32.add
                        local.set 10
                        local.get 5
                        i32.load
                        local.set 2
                        local.get 5
                        i32.load offset=4
                        local.set 1
                        i32.const 18
                        local.set 9
                        local.get 7
                        i32.const 255
                        i32.and
                        i32.const 1
                        i32.sub
                        br_table 4 (;@6;) 2 (;@8;) 5 (;@5;) 6 (;@4;) 2 (;@8;) 2 (;@8;) 8 (;@2;)
                      end
                      i32.const 3
                      local.set 11
                    end
                    local.get 0
                    i32.load
                    local.set 3
                    local.get 5
                    i32.load offset=8
                    local.tee 0
                    local.get 0
                    i32.const 31
                    i32.shr_s
                    local.tee 0
                    i32.xor
                    local.get 0
                    i32.sub
                    local.set 4
                    local.get 5
                    i32.const 8
                    i32.add
                    local.set 10
                    local.get 5
                    i32.load
                    local.set 2
                    local.get 5
                    i32.load offset=4
                    local.set 1
                  end
                  i32.const 8
                  local.set 0
                  local.get 1
                  local.get 11
                  i32.add
                  br 4 (;@3;)
                end
                local.get 0
                i32.load
                local.set 3
                local.get 5
                i32.load offset=8
                local.tee 0
                local.get 0
                i32.const 31
                i32.shr_s
                local.tee 0
                i32.xor
                local.get 0
                i32.sub
                local.set 4
                local.get 5
                i32.const 8
                i32.add
                local.set 10
                local.get 5
                i32.load
                local.set 2
                local.get 5
                i32.load offset=4
                local.set 1
              end
              i32.const 1
              local.set 0
              local.get 1
              i32.const 8
              i32.add
              i32.const 3
              i32.shr_u
              br 2 (;@3;)
            end
            i32.const 2
            local.set 0
            local.get 1
            i32.const 4
            i32.add
            i32.const 2
            i32.shr_u
            br 1 (;@3;)
          end
          i32.const 4
          local.set 0
          local.get 1
          i32.const 2
          i32.add
          i32.const 1
          i32.shr_u
        end
        local.set 6
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            local.get 6
            i32.ge_u
            if  ;; label = @5
              local.get 0
              local.get 1
              local.get 11
              i32.add
              i32.mul
              local.tee 0
              local.get 4
              i32.const 3
              i32.shl
              i32.ge_u
              br_if 1 (;@4;)
              local.get 2
              i32.eqz
              br_if 1 (;@4;)
              local.get 5
              i32.load offset=12
              local.tee 1
              local.get 0
              i32.const 3
              i32.shr_u
              local.tee 3
              i32.add
              local.set 7
              local.get 1
              local.get 4
              i32.add
              local.set 1
              local.get 0
              i32.const 7
              i32.and
              local.tee 0
              if  ;; label = @6
                i32.const 65280
                local.get 0
                i32.shr_u
                local.set 3
                local.get 2
                i32.const 1
                i32.and
                if (result i32)  ;; label = @7
                  local.get 7
                  local.get 7
                  i32.load8_u
                  local.get 3
                  i32.and
                  i32.store8
                  block  ;; label = @8
                    local.get 7
                    i32.const 1
                    i32.add
                    local.tee 0
                    local.get 1
                    i32.ge_u
                    br_if 0 (;@8;)
                    local.get 1
                    local.get 0
                    i32.sub
                    local.tee 6
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const 0
                    local.get 6
                    memory.fill
                  end
                  local.get 1
                  local.get 4
                  i32.add
                  local.set 1
                  local.get 4
                  local.get 7
                  i32.add
                  local.set 7
                  local.get 2
                  i32.const 1
                  i32.sub
                else
                  local.get 2
                end
                local.set 0
                local.get 2
                i32.const 1
                i32.eq
                br_if 2 (;@4;)
                local.get 7
                i32.const -1
                i32.xor
                local.get 1
                i32.add
                local.set 2
                loop  ;; label = @7
                  local.get 7
                  local.get 7
                  i32.load8_u
                  local.get 3
                  i32.and
                  i32.store8
                  block  ;; label = @8
                    local.get 7
                    i32.const 1
                    i32.add
                    local.tee 6
                    local.get 1
                    i32.ge_u
                    br_if 0 (;@8;)
                    local.get 2
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 6
                    i32.const 0
                    local.get 2
                    memory.fill
                  end
                  local.get 4
                  local.get 7
                  i32.add
                  local.tee 6
                  local.get 6
                  i32.load8_u
                  local.get 3
                  i32.and
                  i32.store8
                  block  ;; label = @8
                    local.get 6
                    i32.const 1
                    i32.add
                    local.tee 7
                    local.get 1
                    local.get 4
                    i32.add
                    local.tee 1
                    i32.ge_u
                    br_if 0 (;@8;)
                    local.get 2
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 7
                    i32.const 0
                    local.get 2
                    memory.fill
                  end
                  local.get 1
                  local.get 4
                  i32.add
                  local.set 1
                  local.get 4
                  local.get 6
                  i32.add
                  local.set 7
                  local.get 0
                  i32.const 2
                  i32.sub
                  local.tee 0
                  br_if 0 (;@7;)
                end
                br 2 (;@4;)
              end
              local.get 2
              i32.const 1
              i32.and
              if (result i32)  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  local.get 4
                  i32.ge_u
                  br_if 0 (;@7;)
                  local.get 4
                  local.get 3
                  i32.sub
                  local.tee 0
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 7
                  i32.const 0
                  local.get 0
                  memory.fill
                end
                local.get 1
                local.get 4
                i32.add
                local.set 1
                local.get 4
                local.get 7
                i32.add
                local.set 7
                local.get 2
                i32.const 1
                i32.sub
              else
                local.get 2
              end
              local.set 0
              local.get 2
              i32.const 1
              i32.eq
              br_if 1 (;@4;)
              local.get 1
              local.get 7
              i32.sub
              local.set 2
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  local.get 7
                  i32.le_u
                  local.tee 6
                  br_if 0 (;@7;)
                  local.get 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 7
                  i32.const 0
                  local.get 2
                  memory.fill
                end
                local.get 4
                local.get 7
                i32.add
                local.set 3
                block  ;; label = @7
                  local.get 6
                  br_if 0 (;@7;)
                  local.get 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  i32.const 0
                  local.get 2
                  memory.fill
                end
                local.get 1
                local.get 4
                i32.add
                local.get 4
                i32.add
                local.set 1
                local.get 3
                local.get 4
                i32.add
                local.set 7
                local.get 0
                i32.const 2
                i32.sub
                local.tee 0
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            local.get 3
            local.get 6
            i32.const 0
            local.get 2
            i32.const 0
            local.get 8
            i32.const 8
            i32.add
            call $fn_276
            local.set 2
            local.get 8
            i32.load offset=8
            local.tee 9
            br_if 2 (;@2;)
            local.get 5
            i32.load offset=12
            local.tee 7
            local.get 5
            i32.load
            local.get 4
            i32.mul
            local.tee 10
            i32.add
            local.set 12
            local.get 6
            local.get 0
            local.get 1
            i32.mul
            i32.const 7
            i32.add
            i32.const 3
            i32.shr_u
            local.tee 1
            i32.sub
            local.set 9
            block  ;; label = @5
              local.get 5
              i32.load offset=8
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                local.get 10
                i32.eqz
                br_if 1 (;@5;)
                local.get 2
                local.set 0
                loop  ;; label = @7
                  local.get 1
                  if  ;; label = @8
                    local.get 0
                    local.get 7
                    local.get 1
                    memory.copy
                  end
                  local.get 9
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    i32.add
                    i32.const 0
                    local.get 9
                    memory.fill
                  end
                  local.get 0
                  local.get 6
                  i32.add
                  local.set 0
                  local.get 4
                  local.get 7
                  i32.add
                  local.tee 7
                  local.get 12
                  i32.lt_u
                  br_if 0 (;@7;)
                end
                br 1 (;@5;)
              end
              local.get 2
              local.set 0
              local.get 10
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 1
                  if  ;; label = @8
                    local.get 0
                    local.get 7
                    local.get 1
                    memory.copy
                  end
                  local.get 9
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    i32.add
                    i32.const 0
                    local.get 9
                    memory.fill
                  end
                  local.get 0
                  local.get 6
                  i32.add
                  local.set 0
                  local.get 4
                  local.get 7
                  i32.add
                  local.tee 7
                  local.get 12
                  i32.lt_u
                  br_if 0 (;@7;)
                end
              end
            end
            local.get 5
            i32.load offset=12
            local.tee 0
            if  ;; label = @5
              local.get 3
              local.get 0
              local.get 3
              i32.load offset=8
              call_indirect (type 2)
            end
            local.get 5
            local.get 2
            i32.store offset=12
            local.get 5
            i32.const 0
            local.get 6
            i32.sub
            local.get 6
            local.get 5
            i32.load offset=8
            i32.const 0
            i32.lt_s
            select
            local.tee 3
            i32.store offset=8
            br 1 (;@3;)
          end
          local.get 10
          i32.load
          local.set 3
        end
        block (result i32)  ;; label = @3
          local.get 3
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 5
            i32.load
            local.set 1
            local.get 5
            i32.load offset=12
            br 1 (;@3;)
          end
          local.get 5
          i32.load offset=12
          i32.const 0
          local.get 3
          i32.sub
          local.tee 3
          local.get 5
          i32.load
          local.tee 1
          i32.const 1
          i32.sub
          i32.mul
          i32.add
        end
        local.set 7
        i32.const 0
        local.set 9
        i32.const 0
        local.set 4
        local.get 1
        if  ;; label = @3
          local.get 3
          i32.const 0
          i32.le_s
          local.set 14
          loop  ;; label = @4
            local.get 14
            i32.const 1
            local.get 11
            select
            i32.eqz
            if  ;; label = @5
              local.get 7
              i32.const 2
              i32.sub
              local.set 15
              local.get 3
              local.set 0
              loop  ;; label = @6
                i32.const 1
                local.set 4
                local.get 7
                local.get 0
                local.tee 6
                i32.const 1
                i32.sub
                local.tee 0
                i32.add
                local.tee 10
                i32.load8_u
                local.set 2
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 6
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
                      local.get 2
                      local.set 1
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 5
                          i32.load8_u offset=18
                          i32.const 1
                          i32.ne
                          if  ;; label = @12
                            local.get 0
                            local.get 4
                            i32.sub
                            local.tee 12
                            i32.const 0
                            i32.lt_s
                            br_if 5 (;@7;)
                            local.get 7
                            local.get 12
                            i32.add
                            i32.load8_u
                            local.get 1
                            i32.const 255
                            i32.and
                            i32.add
                            local.tee 1
                            local.get 5
                            i32.load16_u offset=16
                            local.tee 12
                            i32.ge_u
                            br_if 4 (;@8;)
                            local.get 10
                            local.get 1
                            i32.store8
                            local.get 5
                            i32.load16_u offset=16
                            i32.const 1
                            i32.sub
                            local.get 1
                            i32.const 255
                            i32.and
                            i32.eq
                            br_if 5 (;@7;)
                            local.get 4
                            local.get 11
                            i32.lt_s
                            br_if 1 (;@11;)
                            br 5 (;@7;)
                          end
                          local.get 10
                          local.get 1
                          local.get 2
                          local.get 4
                          i32.shr_u
                          i32.or
                          local.tee 1
                          i32.store8
                          local.get 4
                          local.get 11
                          i32.ge_s
                          br_if 4 (;@7;)
                        end
                        local.get 4
                        i32.const 1
                        i32.add
                        local.set 4
                        br 0 (;@10;)
                      end
                      unreachable
                    end
                    local.get 6
                    local.get 15
                    i32.add
                    local.set 16
                    local.get 2
                    local.set 1
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 5
                        i32.load8_u offset=18
                        i32.const 1
                        i32.eq
                        if  ;; label = @11
                          local.get 10
                          local.get 1
                          local.get 16
                          i32.load8_u
                          i32.const 8
                          local.get 4
                          i32.sub
                          i32.shl
                          local.get 2
                          local.get 4
                          i32.shr_u
                          i32.or
                          i32.or
                          local.tee 1
                          i32.store8
                          br 1 (;@10;)
                        end
                        local.get 0
                        local.get 4
                        i32.sub
                        local.tee 12
                        i32.const 0
                        i32.lt_s
                        br_if 3 (;@7;)
                        local.get 7
                        local.get 12
                        i32.add
                        i32.load8_u
                        local.get 1
                        i32.const 255
                        i32.and
                        i32.add
                        local.tee 1
                        local.get 5
                        i32.load16_u offset=16
                        local.tee 12
                        i32.ge_u
                        br_if 2 (;@8;)
                        local.get 10
                        local.get 1
                        i32.store8
                        local.get 5
                        i32.load16_u offset=16
                        i32.const 1
                        i32.sub
                        local.get 1
                        i32.const 255
                        i32.and
                        i32.eq
                        br_if 3 (;@7;)
                      end
                      local.get 4
                      local.get 11
                      i32.ge_s
                      br_if 2 (;@7;)
                      local.get 4
                      i32.const 1
                      i32.add
                      local.set 4
                      br 0 (;@9;)
                    end
                    unreachable
                  end
                  local.get 10
                  local.get 12
                  i32.const 1
                  i32.sub
                  i32.store8
                end
                local.get 6
                i32.const 1
                i32.gt_s
                br_if 0 (;@6;)
              end
            end
            local.get 7
            local.get 5
            i32.load offset=8
            i32.add
            local.set 7
            local.get 13
            i32.const 1
            i32.add
            local.tee 13
            local.get 5
            i32.load
            local.tee 4
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 5
        local.get 4
        i32.store
        local.get 5
        local.get 5
        i32.load offset=4
        local.get 11
        i32.add
        i32.store offset=4
      end
      local.get 8
      i32.const 32
      i32.add
      global.set 0
      local.get 9
      i32.eqz
      local.set 5
    end
    local.get 5)
  ;; Function 2067
  ;; Public source: SkGradientBaseShader::flatten(SkWriteBuffer&) const | src/shaders/gradients/SkGradientBaseShader.cpp | match: likely
  ;; Initial table slot: 1998
  (func $fn_2067 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    i32.const -2147483648
    i32.const 0
    local.get 0
    i32.load offset=140
    select
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.load offset=144
      local.tee 4
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 0
        i32.store offset=44
        br 1 (;@1;)
      end
      local.get 2
      i32.const 44
      i32.add
      local.get 4
      call $fn_2024
      local.get 2
      i32.load offset=44
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 536870912
      i32.or
      local.set 3
    end
    local.get 1
    local.get 3
    local.get 0
    i32.load8_u offset=148
    i32.or
    local.get 0
    i32.load offset=48
    i32.const 8
    i32.shl
    i32.or
    local.get 0
    i32.load8_u offset=149
    i32.const 4
    i32.shl
    i32.or
    local.get 0
    i32.load8_u offset=150
    i32.const 1
    i32.shl
    i32.or
    local.get 1
    i32.load
    i32.load offset=36
    call_indirect (type 2)
    local.get 0
    i32.load offset=140
    local.set 3
    local.get 0
    i32.load offset=136
    local.set 5
    local.get 2
    local.get 0
    i32.load offset=152
    local.get 0
    i32.load8_u offset=156
    local.tee 4
    i32.sub
    local.get 0
    i32.load8_u offset=157
    i32.sub
    local.tee 6
    i32.store offset=40
    local.get 2
    local.get 5
    i32.const 16
    i32.const 0
    local.get 4
    select
    i32.add
    i32.store offset=36
    local.get 1
    i32.load
    i32.load offset=60
    local.set 0
    local.get 2
    local.get 2
    i64.load offset=36 align=4
    i64.store offset=16
    local.get 1
    local.get 2
    i32.const 16
    i32.add
    local.get 0
    call_indirect (type 2)
    local.get 2
    i32.load offset=44
    local.tee 0
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=12
      local.get 0
      i32.load offset=16
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 4)
    end
    local.get 3
    i32.const 4
    i32.add
    i32.const 0
    local.get 3
    select
    local.get 3
    local.get 4
    select
    local.tee 0
    if  ;; label = @1
      local.get 2
      local.get 6
      i32.store offset=32
      local.get 2
      local.get 0
      i32.store offset=28
      local.get 1
      i32.load
      i32.load offset=24
      local.set 0
      local.get 2
      local.get 2
      i64.load offset=28 align=4
      i64.store offset=8
      local.get 1
      local.get 2
      i32.const 8
      i32.add
      local.get 0
      call_indirect (type 2)
    end
    block  ;; label = @1
      local.get 2
      i32.load offset=44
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
      i32.load offset=4
      local.tee 1
      if  ;; label = @2
        local.get 0
        i32.load offset=12
        local.get 0
        i32.load offset=8
        local.get 1
        call_indirect (type 2)
      end
      local.get 0
      call $free
    end
    local.get 2
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 2068
  ;; Public source: Conic_To | third_party/externals/freetype/src/raster/raster.c | match: exact
  (func $fn_2068 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 528
    i32.sub
    local.tee 14
    global.set 0
    local.get 14
    local.get 0
    i32.load offset=44
    i32.store offset=16
    local.get 0
    i32.load offset=48
    local.set 5
    local.get 14
    local.get 2
    i32.store offset=12
    local.get 14
    local.get 1
    i32.store offset=8
    local.get 14
    local.get 5
    i32.store offset=20
    local.get 14
    local.get 4
    i32.store offset=4
    local.get 14
    local.get 3
    i32.store
    local.get 14
    local.set 1
    local.get 0
    i32.load offset=4
    local.tee 7
    local.set 10
    local.get 7
    local.set 9
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  i32.const 0
                  local.get 9
                  i32.sub
                  local.tee 6
                  local.get 5
                  local.get 4
                  local.get 4
                  local.get 5
                  i32.gt_s
                  local.tee 8
                  select
                  i32.and
                  local.get 2
                  i32.le_s
                  if  ;; label = @8
                    local.get 2
                    local.get 5
                    local.get 4
                    local.get 4
                    local.get 5
                    i32.lt_s
                    select
                    local.get 9
                    i32.add
                    i32.const 1
                    i32.sub
                    local.get 6
                    i32.and
                    i32.le_s
                    br_if 1 (;@7;)
                  end
                  local.get 1
                  i32.const 16
                  i32.add
                  local.set 6
                  local.get 1
                  local.get 5
                  i32.store offset=36
                  local.get 1
                  local.get 1
                  i32.load offset=16
                  local.tee 8
                  i32.store offset=32
                  local.get 1
                  local.get 2
                  local.get 5
                  i32.add
                  local.tee 5
                  i32.const 1
                  i32.shr_s
                  i32.store offset=28
                  local.get 1
                  local.get 2
                  local.get 4
                  i32.add
                  local.tee 2
                  i32.const 1
                  i32.shr_s
                  i32.store offset=12
                  local.get 1
                  local.get 3
                  local.get 1
                  i32.load offset=8
                  local.tee 3
                  i32.add
                  local.tee 4
                  i32.const 1
                  i32.shr_s
                  i32.store offset=8
                  local.get 1
                  local.get 3
                  local.get 8
                  i32.add
                  local.tee 3
                  i32.const 1
                  i32.shr_s
                  i32.store offset=24
                  local.get 1
                  local.get 2
                  local.get 5
                  i32.add
                  i32.const 2
                  i32.shr_s
                  i32.store offset=20
                  local.get 1
                  local.get 3
                  local.get 4
                  i32.add
                  i32.const 2
                  i32.shr_s
                  local.tee 3
                  i32.store offset=16
                  br 1 (;@6;)
                end
                block  ;; label = @7
                  local.get 4
                  local.get 5
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=80
                  local.tee 2
                  i32.const 1
                  i32.const 2
                  local.get 8
                  select
                  local.tee 8
                  i32.ne
                  if  ;; label = @8
                    local.get 2
                    if  ;; label = @9
                      local.get 0
                      call $fn_2586
                      br_if 7 (;@2;)
                    end
                    block  ;; label = @9
                      local.get 0
                      i32.load offset=68
                      local.tee 6
                      if  ;; label = @10
                        local.get 6
                        i32.load offset=12
                        i32.eqz
                        br_if 1 (;@9;)
                      end
                      local.get 0
                      local.get 0
                      i32.load offset=32
                      local.tee 6
                      i32.store offset=68
                      local.get 0
                      local.get 6
                      i32.const 28
                      i32.add
                      local.tee 2
                      i32.store offset=32
                      local.get 2
                      local.get 0
                      i32.load offset=28
                      i32.ge_u
                      br_if 4 (;@5;)
                      local.get 6
                      i32.const 0
                      i32.store offset=12
                    end
                    local.get 6
                    local.get 0
                    i32.load8_u offset=40
                    local.tee 10
                    i32.store16 offset=20
                    block  ;; label = @9
                      local.get 4
                      local.get 5
                      i32.gt_s
                      if  ;; label = @10
                        local.get 6
                        local.get 10
                        i32.const 8
                        i32.or
                        i32.store16 offset=20
                        local.get 0
                        i32.load offset=8
                        local.get 0
                        i32.load offset=48
                        local.tee 2
                        local.get 0
                        i32.load offset=4
                        local.tee 7
                        i32.add
                        i32.const 1
                        i32.sub
                        i32.const 0
                        local.get 7
                        i32.sub
                        i32.and
                        local.tee 9
                        local.get 2
                        i32.sub
                        i32.gt_s
                        br_if 1 (;@9;)
                        local.get 6
                        local.get 10
                        i32.const 40
                        i32.or
                        i32.store16 offset=20
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.load offset=8
                      local.get 0
                      i32.load offset=48
                      local.tee 2
                      local.get 0
                      i32.load offset=4
                      local.tee 7
                      i32.const 1
                      i32.sub
                      i32.and
                      i32.le_s
                      if  ;; label = @10
                        local.get 6
                        local.get 10
                        i32.const 16
                        i32.or
                        i32.store16 offset=20
                      end
                      local.get 2
                      i32.const 0
                      local.get 7
                      i32.sub
                      i32.and
                      local.set 9
                    end
                    local.get 6
                    local.get 9
                    local.get 0
                    i32.load offset=56
                    local.tee 10
                    local.get 9
                    local.get 10
                    i32.lt_s
                    select
                    local.tee 10
                    local.get 0
                    i32.load offset=52
                    local.tee 9
                    local.get 9
                    local.get 10
                    i32.lt_s
                    select
                    local.tee 10
                    local.get 0
                    i32.load
                    i32.shr_s
                    i32.store offset=16
                    local.get 2
                    local.get 10
                    i32.eq
                    if  ;; label = @9
                      local.get 0
                      local.get 0
                      i32.load offset=32
                      local.tee 2
                      i32.const 4
                      i32.add
                      i32.store offset=32
                      local.get 2
                      local.get 0
                      i32.load offset=44
                      i32.store
                    end
                    local.get 0
                    local.get 8
                    i32.store offset=80
                    local.get 7
                    local.tee 10
                    local.set 9
                  end
                  local.get 0
                  i32.load offset=56
                  local.set 8
                  local.get 0
                  i32.load offset=52
                  local.set 6
                  local.get 4
                  local.get 5
                  i32.gt_s
                  if  ;; label = @8
                    local.get 1
                    i32.load offset=4
                    local.tee 5
                    local.get 6
                    i32.lt_s
                    br_if 1 (;@7;)
                    local.get 1
                    i32.load offset=20
                    local.tee 2
                    local.get 8
                    i32.gt_s
                    br_if 1 (;@7;)
                    local.get 5
                    local.get 8
                    i32.le_s
                    if  ;; label = @9
                      local.get 5
                      i32.const 0
                      local.get 7
                      i32.sub
                      i32.and
                      local.set 8
                      local.get 7
                      local.tee 10
                      local.set 9
                    end
                    local.get 2
                    local.get 6
                    i32.ge_s
                    if  ;; label = @9
                      local.get 2
                      local.get 7
                      i32.add
                      i32.const 1
                      i32.sub
                      i32.const 0
                      local.get 7
                      i32.sub
                      i32.and
                      local.set 6
                      local.get 7
                      local.tee 10
                      local.set 9
                    end
                    local.get 2
                    local.get 6
                    i32.eq
                    if  ;; label = @9
                      local.get 2
                      local.get 7
                      i32.add
                      local.set 6
                      local.get 7
                      local.tee 10
                      local.set 9
                    end
                    local.get 6
                    local.get 8
                    i32.gt_s
                    br_if 1 (;@7;)
                    local.get 1
                    local.set 5
                    local.get 0
                    i32.load offset=28
                    local.get 0
                    i32.load offset=32
                    local.tee 2
                    local.get 8
                    local.get 6
                    i32.sub
                    local.get 0
                    i32.load
                    i32.shr_s
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.const 4
                    i32.add
                    i32.gt_u
                    if  ;; label = @9
                      loop  ;; label = @10
                        local.get 5
                        i32.load
                        local.set 11
                        block (result i32)  ;; label = @11
                          local.get 6
                          local.get 5
                          i32.load offset=4
                          local.tee 13
                          i32.lt_s
                          if  ;; label = @12
                            local.get 5
                            i32.load offset=16
                            local.set 12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 13
                                local.get 5
                                i32.load offset=20
                                local.tee 16
                                i32.sub
                                local.tee 18
                                local.get 0
                                i32.load offset=16
                                local.tee 15
                                i32.gt_s
                                br_if 0 (;@14;)
                                local.get 11
                                local.get 12
                                i32.sub
                                local.tee 17
                                local.get 15
                                i32.gt_s
                                br_if 0 (;@14;)
                                local.get 15
                                i32.const 0
                                local.get 17
                                i32.sub
                                i32.ge_s
                                br_if 1 (;@13;)
                              end
                              local.get 5
                              local.get 12
                              i32.store offset=32
                              local.get 5
                              local.get 16
                              i32.store offset=36
                              local.get 5
                              local.get 11
                              local.get 5
                              i32.load offset=8
                              local.tee 11
                              i32.add
                              local.tee 15
                              i32.const 1
                              i32.shr_s
                              i32.store offset=8
                              local.get 5
                              local.get 11
                              local.get 12
                              i32.add
                              local.tee 11
                              i32.const 1
                              i32.shr_s
                              i32.store offset=24
                              local.get 5
                              local.get 13
                              local.get 5
                              i32.load offset=12
                              local.tee 13
                              i32.add
                              local.tee 12
                              i32.const 1
                              i32.shr_s
                              i32.store offset=12
                              local.get 5
                              local.get 13
                              local.get 16
                              i32.add
                              local.tee 13
                              i32.const 1
                              i32.shr_s
                              i32.store offset=28
                              local.get 5
                              local.get 11
                              local.get 15
                              i32.add
                              i32.const 2
                              i32.shr_s
                              i32.store offset=16
                              local.get 5
                              local.get 12
                              local.get 13
                              i32.add
                              i32.const 2
                              i32.shr_s
                              i32.store offset=20
                              local.get 5
                              i32.const 16
                              i32.add
                              br 2 (;@11;)
                            end
                            local.get 2
                            local.get 11
                            local.get 17
                            local.get 13
                            local.get 6
                            i32.sub
                            i32.mul
                            local.get 18
                            i32.div_s
                            i32.sub
                            i32.store
                            local.get 6
                            local.get 7
                            i32.add
                            local.set 6
                            local.get 2
                            i32.const 4
                            i32.add
                            local.set 2
                            local.get 7
                            local.tee 10
                            local.set 9
                            local.get 5
                            i32.const 16
                            i32.sub
                            br 1 (;@11;)
                          end
                          local.get 6
                          local.get 13
                          i32.eq
                          if  ;; label = @12
                            local.get 2
                            local.get 11
                            i32.store
                            local.get 6
                            local.get 7
                            i32.add
                            local.set 6
                            local.get 7
                            local.tee 10
                            local.set 9
                            local.get 2
                            i32.const 4
                            i32.add
                            local.set 2
                          end
                          local.get 5
                          i32.const 16
                          i32.sub
                        end
                        local.set 5
                        local.get 6
                        local.get 8
                        i32.le_s
                        br_if 0 (;@10;)
                      end
                      local.get 0
                      local.get 2
                      i32.store offset=32
                      br 2 (;@7;)
                    end
                    local.get 0
                    i32.const 98
                    i32.store offset=36
                    br 6 (;@2;)
                  end
                  local.get 1
                  i32.const 0
                  local.get 1
                  i32.load offset=4
                  local.tee 11
                  i32.sub
                  local.tee 2
                  i32.store offset=4
                  local.get 1
                  i32.const 0
                  local.get 1
                  i32.load offset=12
                  i32.sub
                  i32.store offset=12
                  local.get 1
                  i32.const 0
                  local.get 1
                  i32.load offset=20
                  local.tee 5
                  i32.sub
                  local.tee 12
                  i32.store offset=20
                  block  ;; label = @8
                    local.get 8
                    local.get 11
                    i32.lt_s
                    br_if 0 (;@8;)
                    local.get 5
                    local.get 6
                    i32.lt_s
                    br_if 0 (;@8;)
                    i32.const 0
                    local.get 6
                    i32.sub
                    i32.const 0
                    local.get 10
                    i32.sub
                    local.get 2
                    i32.and
                    local.get 6
                    local.get 11
                    i32.gt_s
                    local.tee 16
                    select
                    local.set 13
                    block  ;; label = @9
                      local.get 12
                      i32.const 0
                      local.get 8
                      i32.sub
                      local.get 7
                      local.get 5
                      i32.const -1
                      i32.xor
                      i32.add
                      i32.const 0
                      local.get 7
                      i32.sub
                      i32.and
                      local.get 5
                      local.get 8
                      i32.gt_s
                      local.tee 8
                      select
                      local.tee 6
                      i32.ne
                      if  ;; label = @10
                        local.get 9
                        local.get 10
                        local.get 16
                        select
                        local.get 7
                        local.get 8
                        select
                        local.set 9
                        local.get 10
                        local.get 7
                        local.get 8
                        select
                        local.set 10
                        br 1 (;@9;)
                      end
                      local.get 7
                      local.get 5
                      i32.sub
                      local.set 6
                      local.get 7
                      local.tee 10
                      local.set 9
                    end
                    local.get 6
                    local.get 13
                    i32.gt_s
                    br_if 0 (;@8;)
                    local.get 1
                    local.set 5
                    local.get 0
                    i32.load offset=28
                    local.get 0
                    i32.load offset=32
                    local.tee 8
                    local.get 13
                    local.get 6
                    i32.sub
                    local.get 0
                    i32.load
                    i32.shr_s
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.const 4
                    i32.add
                    i32.le_u
                    br_if 5 (;@3;)
                    loop  ;; label = @9
                      local.get 5
                      i32.load
                      local.set 2
                      block (result i32)  ;; label = @10
                        local.get 6
                        local.get 5
                        i32.load offset=4
                        local.tee 11
                        i32.lt_s
                        if  ;; label = @11
                          local.get 5
                          i32.load offset=16
                          local.set 12
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 11
                              local.get 5
                              i32.load offset=20
                              local.tee 16
                              i32.sub
                              local.tee 18
                              local.get 0
                              i32.load offset=16
                              local.tee 15
                              i32.gt_s
                              br_if 0 (;@13;)
                              local.get 2
                              local.get 12
                              i32.sub
                              local.tee 17
                              local.get 15
                              i32.gt_s
                              br_if 0 (;@13;)
                              local.get 15
                              i32.const 0
                              local.get 17
                              i32.sub
                              i32.ge_s
                              br_if 1 (;@12;)
                            end
                            local.get 5
                            local.get 12
                            i32.store offset=32
                            local.get 5
                            local.get 16
                            i32.store offset=36
                            local.get 5
                            local.get 2
                            local.get 5
                            i32.load offset=8
                            local.tee 2
                            i32.add
                            local.tee 15
                            i32.const 1
                            i32.shr_s
                            i32.store offset=8
                            local.get 5
                            local.get 2
                            local.get 12
                            i32.add
                            local.tee 2
                            i32.const 1
                            i32.shr_s
                            i32.store offset=24
                            local.get 5
                            local.get 11
                            local.get 5
                            i32.load offset=12
                            local.tee 11
                            i32.add
                            local.tee 12
                            i32.const 1
                            i32.shr_s
                            i32.store offset=12
                            local.get 5
                            local.get 11
                            local.get 16
                            i32.add
                            local.tee 11
                            i32.const 1
                            i32.shr_s
                            i32.store offset=28
                            local.get 5
                            local.get 2
                            local.get 15
                            i32.add
                            i32.const 2
                            i32.shr_s
                            i32.store offset=16
                            local.get 5
                            local.get 11
                            local.get 12
                            i32.add
                            i32.const 2
                            i32.shr_s
                            i32.store offset=20
                            local.get 5
                            i32.const 16
                            i32.add
                            br 2 (;@10;)
                          end
                          local.get 8
                          local.get 2
                          local.get 17
                          local.get 11
                          local.get 6
                          i32.sub
                          i32.mul
                          local.get 18
                          i32.div_s
                          i32.sub
                          i32.store
                          local.get 6
                          local.get 7
                          i32.add
                          local.set 6
                          local.get 8
                          i32.const 4
                          i32.add
                          local.set 8
                          local.get 7
                          local.tee 10
                          local.set 9
                          local.get 5
                          i32.const 16
                          i32.sub
                          br 1 (;@10;)
                        end
                        local.get 6
                        local.get 11
                        i32.eq
                        if  ;; label = @11
                          local.get 8
                          local.get 2
                          i32.store
                          local.get 6
                          local.get 7
                          i32.add
                          local.set 6
                          local.get 8
                          i32.const 4
                          i32.add
                          local.set 8
                          local.get 7
                          local.tee 10
                          local.set 9
                        end
                        local.get 5
                        i32.const 16
                        i32.sub
                      end
                      local.set 5
                      local.get 6
                      local.get 13
                      i32.le_s
                      br_if 0 (;@9;)
                    end
                    local.get 0
                    local.get 8
                    i32.store offset=32
                    local.get 1
                    i32.load offset=4
                    local.set 2
                  end
                  local.get 1
                  i32.const 0
                  local.get 2
                  i32.sub
                  i32.store offset=4
                end
                local.get 0
                local.get 4
                i32.store offset=48
                local.get 0
                local.get 3
                i32.store offset=44
                i32.const 0
                local.get 1
                local.get 14
                i32.eq
                br_if 5 (;@1;)
                drop
                local.get 1
                i32.const 16
                i32.sub
                local.tee 6
                i32.load
                local.set 3
              end
              local.get 6
              i32.load offset=4
              local.set 4
              local.get 6
              i32.load offset=12
              local.set 2
              local.get 6
              i32.load offset=20
              local.set 5
              local.get 6
              local.set 1
              br 1 (;@4;)
            end
          end
          local.get 0
          i32.const 98
          i32.store offset=36
          br 1 (;@2;)
        end
        local.get 0
        i32.const 98
        i32.store offset=36
        local.get 1
        local.get 11
        i32.store offset=4
      end
      i32.const 1
    end
    local.get 14
    i32.const 528
    i32.add
    global.set 0)
  ;; Function 2069
  (func $fn_2069 (type 1) (param i32) (result i32)
    (local i32 i32 f32 f32 f32 f32)
    local.get 0
    i32.load offset=36
    local.tee 1
    i32.const 128
    i32.and
    if  ;; label = @1
      local.get 0
      local.get 0
      call $fn_252
      local.tee 1
      i32.store offset=36
    end
    local.get 1
    i32.const 14
    i32.and
    i32.eqz
    if  ;; label = @1
      i32.const 1
      return
    end
    block  ;; label = @1
      local.get 1
      i32.const 8
      i32.and
      br_if 0 (;@1;)
      local.get 0
      f32.load
      local.tee 3
      local.get 0
      f32.load offset=16
      local.tee 4
      f32.mul
      local.get 0
      f32.load offset=4
      local.tee 5
      local.get 0
      f32.load offset=12
      local.tee 6
      f32.mul
      f32.sub
      f32.abs
      f32.const 0x1p-24 (;=5.96046e-08;)
      f32.le
      br_if 0 (;@1;)
      local.get 3
      local.get 5
      f32.mul
      local.get 4
      local.get 6
      f32.mul
      f32.add
      f32.abs
      f32.const 0x1p-24 (;=5.96046e-08;)
      f32.le
      local.set 2
    end
    local.get 2)
  ;; Function 2070
  (func $fn_2070 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.const 33
    i32.store offset=824
    local.get 0
    local.get 1
    i32.const 8
    i32.add
    i32.const 8
    call $fn_452
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=8
        i32.const 24
        i32.shl
        local.tee 3
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 1
          i32.load8_u offset=11
          local.set 4
          local.get 1
          i32.load8_u offset=10
          local.set 5
          local.get 1
          i32.load8_u offset=9
          local.get 0
          local.get 1
          i32.load offset=12 align=1
          local.tee 2
          i32.const 24
          i32.shl
          local.get 2
          i32.const 65280
          i32.and
          i32.const 8
          i32.shl
          i32.or
          local.get 2
          i32.const 8
          i32.shr_u
          i32.const 65280
          i32.and
          local.get 2
          i32.const 24
          i32.shr_u
          i32.or
          i32.or
          local.tee 2
          i32.store offset=380
          local.get 0
          call $fn_831
          local.get 0
          local.get 1
          i32.const 12
          i32.add
          i32.const 4
          call $fn_317
          local.get 1
          i32.load8_s offset=8
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
          local.get 2
          i32.const -538968097
          i32.and
          local.tee 7
          i32.const 1094795585
          i32.sub
          local.get 2
          i32.const -1061101376
          i32.and
          i32.const 1077952576
          i32.xor
          i32.or
          i32.const 1515870810
          local.get 7
          i32.sub
          i32.or
          i32.const -522133280
          i32.and
          br_if 2 (;@1;)
          local.get 0
          i32.const 65
          i32.store offset=824
          local.get 1
          i32.const 16
          i32.add
          global.set 0
          i32.const 16
          i32.shl
          local.get 4
          i32.or
          local.get 5
          i32.const 8
          i32.shl
          i32.or
          local.get 3
          i32.or
          return
        end
        local.get 0
        i32.const 61547
        call $fn_284
        unreachable
      end
      local.get 0
      i32.const 109384
      call $fn_758
      unreachable
    end
    local.get 0
    i32.const 109465
    call $fn_758
    unreachable)
  ;; Function 2071
  ;; Public source: png_get_valid | third_party/externals/libpng/pngget.c | match: exact
  ;; Initial table slot: 1800
  (func $fn_2071 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 16
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.load16_u offset=424
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 1
      i32.load offset=8
      local.get 2
      i32.and
      local.set 3
    end
    local.get 3)
  ;; Function 2072
  ;; Public source: Cr_z_deflate | third_party/externals/zlib/deflate.c | match: close
  (func $fn_2072 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    i32.const -2
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=32
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=36
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=28
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.load
          local.get 0
          i32.ne
          br_if 0 (;@3;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.load offset=4
              local.tee 4
              i32.const 57
              i32.sub
              br_table 1 (;@4;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 1 (;@4;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 1 (;@4;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 1 (;@4;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 1 (;@4;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 1 (;@4;) 0 (;@5;)
            end
            local.get 4
            i32.const 666
            i32.eq
            br_if 0 (;@4;)
            local.get 4
            i32.const 42
            i32.ne
            br_if 1 (;@3;)
          end
          local.get 1
          i32.const 5
          i32.gt_u
          br_if 0 (;@3;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=12
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=4
              local.tee 5
              if  ;; label = @6
                local.get 0
                i32.load
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 1
              i32.const 4
              i32.eq
              br_if 1 (;@4;)
              local.get 4
              i32.const 666
              i32.ne
              br_if 1 (;@4;)
            end
            local.get 0
            i32.const 922800
            i32.load
            i32.store offset=24
            i32.const -2
            return
          end
          local.get 0
          i32.load offset=16
          i32.eqz
          br_if 1 (;@2;)
          local.get 2
          i32.load offset=40
          local.set 3
          local.get 2
          local.get 1
          i32.store offset=40
          block  ;; label = @4
            local.get 2
            i32.load offset=20
            if  ;; label = @5
              local.get 2
              call $fn_649
              block  ;; label = @6
                local.get 2
                i32.load offset=20
                local.tee 6
                local.get 0
                i32.load offset=16
                local.tee 4
                local.get 4
                local.get 6
                i32.gt_u
                select
                local.tee 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                if  ;; label = @7
                  local.get 0
                  i32.load offset=12
                  local.get 2
                  i32.load offset=16
                  local.get 3
                  memory.copy
                end
                local.get 0
                local.get 0
                i32.load offset=12
                local.get 3
                i32.add
                i32.store offset=12
                local.get 2
                local.get 2
                i32.load offset=16
                local.get 3
                i32.add
                i32.store offset=16
                local.get 0
                local.get 0
                i32.load offset=20
                local.get 3
                i32.add
                i32.store offset=20
                local.get 0
                local.get 0
                i32.load offset=16
                local.get 3
                i32.sub
                local.tee 4
                i32.store offset=16
                local.get 2
                local.get 2
                i32.load offset=20
                local.tee 5
                local.get 3
                i32.sub
                local.tee 6
                i32.store offset=20
                local.get 3
                local.get 5
                i32.ne
                br_if 0 (;@6;)
                local.get 2
                local.get 2
                i32.load offset=8
                i32.store offset=16
                i32.const 0
                local.set 6
              end
              local.get 4
              if  ;; label = @6
                local.get 2
                i32.load offset=4
                local.set 4
                br 2 (;@4;)
              end
              br 4 (;@1;)
            end
            local.get 5
            br_if 0 (;@4;)
            local.get 1
            i32.const 4
            i32.eq
            br_if 0 (;@4;)
            local.get 1
            i32.const 1
            i32.shl
            i32.const -9
            i32.const 0
            local.get 1
            i32.const 5
            i32.eq
            select
            i32.add
            local.get 3
            i32.const 1
            i32.shl
            i32.const -9
            i32.const 0
            local.get 3
            i32.const 4
            i32.gt_s
            select
            i32.add
            i32.gt_s
            br_if 0 (;@4;)
            br 2 (;@2;)
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    i32.const 42
                    i32.ne
                    if  ;; label = @9
                      local.get 4
                      i32.const 666
                      i32.ne
                      br_if 1 (;@8;)
                      local.get 0
                      i32.load offset=4
                      i32.eqz
                      br_if 3 (;@6;)
                      br 7 (;@2;)
                    end
                    local.get 2
                    i32.load offset=24
                    i32.eqz
                    if  ;; label = @9
                      local.get 2
                      i32.const 113
                      i32.store offset=4
                      br 2 (;@7;)
                    end
                    local.get 2
                    i32.load offset=128
                    i32.const 12
                    i32.shl
                    i32.const 30720
                    i32.sub
                    local.set 5
                    i32.const 0
                    local.set 3
                    block  ;; label = @9
                      local.get 2
                      i32.load offset=216
                      i32.const 1
                      i32.gt_s
                      br_if 0 (;@9;)
                      local.get 2
                      i32.load offset=212
                      local.tee 4
                      i32.const 2
                      i32.lt_s
                      br_if 0 (;@9;)
                      i32.const 64
                      local.set 3
                      local.get 4
                      i32.const 6
                      i32.lt_u
                      br_if 0 (;@9;)
                      i32.const 128
                      i32.const 192
                      local.get 4
                      i32.const 6
                      i32.eq
                      select
                      local.set 3
                    end
                    local.get 2
                    local.get 6
                    i32.const 1
                    i32.add
                    i32.store offset=20
                    local.get 2
                    i32.load offset=8
                    local.get 6
                    i32.add
                    local.get 3
                    local.get 5
                    i32.or
                    local.tee 3
                    i32.const 32
                    i32.or
                    local.get 3
                    local.get 2
                    i32.load offset=188
                    select
                    local.tee 3
                    i32.const 8
                    i32.shr_u
                    i32.store8
                    local.get 2
                    local.get 2
                    i32.load offset=20
                    local.tee 4
                    i32.const 1
                    i32.add
                    i32.store offset=20
                    local.get 4
                    local.get 2
                    i32.load offset=8
                    i32.add
                    local.get 3
                    i32.const 31
                    i32.rem_u
                    local.get 3
                    i32.or
                    i32.const 31
                    i32.xor
                    i32.store8
                    local.get 2
                    i32.load offset=188
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=48
                      local.set 3
                      local.get 2
                      local.get 2
                      i32.load offset=20
                      local.tee 4
                      i32.const 1
                      i32.add
                      i32.store offset=20
                      local.get 4
                      local.get 2
                      i32.load offset=8
                      i32.add
                      local.get 3
                      i32.const 24
                      i32.shr_u
                      i32.store8
                      local.get 2
                      local.get 2
                      i32.load offset=20
                      local.tee 4
                      i32.const 1
                      i32.add
                      i32.store offset=20
                      local.get 4
                      local.get 2
                      i32.load offset=8
                      i32.add
                      local.get 3
                      i32.const 16
                      i32.shr_u
                      i32.store8
                      local.get 0
                      i32.load offset=48
                      local.set 3
                      local.get 2
                      local.get 2
                      i32.load offset=20
                      local.tee 4
                      i32.const 1
                      i32.add
                      i32.store offset=20
                      local.get 4
                      local.get 2
                      i32.load offset=8
                      i32.add
                      local.get 3
                      i32.const 8
                      i32.shr_u
                      i32.store8
                      local.get 2
                      local.get 2
                      i32.load offset=20
                      local.tee 4
                      i32.const 1
                      i32.add
                      i32.store offset=20
                      local.get 4
                      local.get 2
                      i32.load offset=8
                      i32.add
                      local.get 3
                      i32.store8
                    end
                    local.get 0
                    i32.const 0
                    i32.const 0
                    i32.const 0
                    call $fn_1230
                    i32.store offset=48
                    local.get 2
                    i32.const 113
                    i32.store offset=4
                    local.get 0
                    call $fn_1781
                    local.get 2
                    i32.load offset=20
                    br_if 7 (;@1;)
                    local.get 2
                    i32.load offset=4
                    local.set 4
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 4
                          i32.const 57
                          i32.eq
                          if (result i32)  ;; label = @12
                            local.get 2
                            i32.load
                            i32.const 0
                            i32.store offset=48
                            local.get 2
                            local.get 2
                            i32.load offset=20
                            local.tee 3
                            i32.const 1
                            i32.add
                            i32.store offset=20
                            local.get 3
                            local.get 2
                            i32.load offset=8
                            i32.add
                            i32.const 31
                            i32.store8
                            local.get 2
                            local.get 2
                            i32.load offset=20
                            local.tee 3
                            i32.const 1
                            i32.add
                            i32.store offset=20
                            local.get 3
                            local.get 2
                            i32.load offset=8
                            i32.add
                            i32.const 139
                            i32.store8
                            local.get 2
                            local.get 2
                            i32.load offset=20
                            local.tee 3
                            i32.const 1
                            i32.add
                            i32.store offset=20
                            local.get 3
                            local.get 2
                            i32.load offset=8
                            i32.add
                            i32.const 8
                            i32.store8
                            block  ;; label = @13
                              local.get 2
                              i32.load offset=28
                              local.tee 3
                              i32.eqz
                              if  ;; label = @14
                                local.get 2
                                local.get 2
                                i32.load offset=20
                                local.tee 3
                                i32.const 1
                                i32.add
                                i32.store offset=20
                                local.get 3
                                local.get 2
                                i32.load offset=8
                                i32.add
                                i32.const 0
                                i32.store8
                                local.get 2
                                local.get 2
                                i32.load offset=20
                                local.tee 3
                                i32.const 1
                                i32.add
                                i32.store offset=20
                                local.get 3
                                local.get 2
                                i32.load offset=8
                                i32.add
                                i32.const 0
                                i32.store8
                                local.get 2
                                local.get 2
                                i32.load offset=20
                                local.tee 3
                                i32.const 1
                                i32.add
                                i32.store offset=20
                                local.get 3
                                local.get 2
                                i32.load offset=8
                                i32.add
                                i32.const 0
                                i32.store8
                                local.get 2
                                local.get 2
                                i32.load offset=20
                                local.tee 3
                                i32.const 1
                                i32.add
                                i32.store offset=20
                                local.get 3
                                local.get 2
                                i32.load offset=8
                                i32.add
                                i32.const 0
                                i32.store8
                                local.get 2
                                local.get 2
                                i32.load offset=20
                                local.tee 3
                                i32.const 1
                                i32.add
                                i32.store offset=20
                                local.get 3
                                local.get 2
                                i32.load offset=8
                                i32.add
                                i32.const 0
                                i32.store8
                                i32.const 2
                                local.set 3
                                local.get 2
                                i32.load offset=212
                                local.tee 4
                                i32.const 9
                                i32.ne
                                if  ;; label = @15
                                  i32.const 4
                                  i32.const 4
                                  i32.const 0
                                  local.get 2
                                  i32.load offset=216
                                  i32.const 1
                                  i32.gt_s
                                  select
                                  local.get 4
                                  i32.const 2
                                  i32.lt_s
                                  select
                                  local.set 3
                                end
                                local.get 2
                                local.get 2
                                i32.load offset=20
                                local.tee 4
                                i32.const 1
                                i32.add
                                i32.store offset=20
                                local.get 4
                                local.get 2
                                i32.load offset=8
                                i32.add
                                local.get 3
                                i32.store8
                                local.get 2
                                local.get 2
                                i32.load offset=20
                                local.tee 3
                                i32.const 1
                                i32.add
                                i32.store offset=20
                                local.get 3
                                local.get 2
                                i32.load offset=8
                                i32.add
                                i32.const 3
                                i32.store8
                                local.get 2
                                i32.const 113
                                i32.store offset=4
                                local.get 0
                                call $fn_1781
                                local.get 2
                                i32.load offset=20
                                i32.eqz
                                br_if 1 (;@13;)
                                br 13 (;@1;)
                              end
                              local.get 3
                              i32.load offset=36
                              local.set 4
                              local.get 3
                              i32.load offset=28
                              local.set 5
                              local.get 3
                              i32.load
                              local.set 6
                              local.get 3
                              i32.load offset=44
                              local.set 7
                              local.get 3
                              i32.load offset=16
                              local.set 8
                              local.get 2
                              local.get 2
                              i32.load offset=20
                              local.tee 9
                              i32.const 1
                              i32.add
                              i32.store offset=20
                              i32.const 2
                              local.set 3
                              local.get 9
                              local.get 2
                              i32.load offset=8
                              i32.add
                              local.get 6
                              i32.const 0
                              i32.ne
                              i32.const 2
                              i32.const 0
                              local.get 7
                              select
                              i32.or
                              i32.const 4
                              i32.const 0
                              local.get 8
                              select
                              i32.or
                              i32.const 8
                              i32.const 0
                              local.get 5
                              select
                              i32.or
                              i32.const 16
                              i32.const 0
                              local.get 4
                              select
                              i32.or
                              i32.store8
                              local.get 2
                              i32.load offset=28
                              i32.load offset=4
                              local.set 4
                              local.get 2
                              local.get 2
                              i32.load offset=20
                              local.tee 5
                              i32.const 1
                              i32.add
                              i32.store offset=20
                              local.get 5
                              local.get 2
                              i32.load offset=8
                              i32.add
                              local.get 4
                              i32.store8
                              local.get 2
                              i32.load offset=28
                              i32.load offset=4
                              local.set 4
                              local.get 2
                              local.get 2
                              i32.load offset=20
                              local.tee 5
                              i32.const 1
                              i32.add
                              i32.store offset=20
                              local.get 5
                              local.get 2
                              i32.load offset=8
                              i32.add
                              local.get 4
                              i32.const 8
                              i32.shr_u
                              i32.store8
                              local.get 2
                              i32.load offset=28
                              i32.load16_u offset=6
                              local.set 4
                              local.get 2
                              local.get 2
                              i32.load offset=20
                              local.tee 5
                              i32.const 1
                              i32.add
                              i32.store offset=20
                              local.get 5
                              local.get 2
                              i32.load offset=8
                              i32.add
                              local.get 4
                              i32.store8
                              local.get 2
                              i32.load offset=28
                              i32.load8_u offset=7
                              local.set 4
                              local.get 2
                              local.get 2
                              i32.load offset=20
                              local.tee 5
                              i32.const 1
                              i32.add
                              i32.store offset=20
                              local.get 5
                              local.get 2
                              i32.load offset=8
                              i32.add
                              local.get 4
                              i32.store8
                              local.get 2
                              i32.load offset=212
                              local.tee 4
                              i32.const 9
                              i32.ne
                              if  ;; label = @14
                                i32.const 4
                                i32.const 4
                                i32.const 0
                                local.get 2
                                i32.load offset=216
                                i32.const 1
                                i32.gt_s
                                select
                                local.get 4
                                i32.const 2
                                i32.lt_s
                                select
                                local.set 3
                              end
                              local.get 2
                              local.get 2
                              i32.load offset=20
                              local.tee 4
                              i32.const 1
                              i32.add
                              i32.store offset=20
                              local.get 4
                              local.get 2
                              i32.load offset=8
                              i32.add
                              local.get 3
                              i32.store8
                              local.get 2
                              i32.load offset=28
                              i32.load offset=12
                              local.set 3
                              local.get 2
                              local.get 2
                              i32.load offset=20
                              local.tee 4
                              i32.const 1
                              i32.add
                              i32.store offset=20
                              local.get 4
                              local.get 2
                              i32.load offset=8
                              i32.add
                              local.get 3
                              i32.store8
                              local.get 2
                              i32.load offset=28
                              local.tee 3
                              i32.load offset=16
                              if (result i32)  ;; label = @14
                                local.get 3
                                i32.load offset=20
                                local.set 3
                                local.get 2
                                local.get 2
                                i32.load offset=20
                                local.tee 4
                                i32.const 1
                                i32.add
                                i32.store offset=20
                                local.get 4
                                local.get 2
                                i32.load offset=8
                                i32.add
                                local.get 3
                                i32.store8
                                local.get 2
                                i32.load offset=28
                                i32.load offset=20
                                local.set 3
                                local.get 2
                                local.get 2
                                i32.load offset=20
                                local.tee 4
                                i32.const 1
                                i32.add
                                i32.store offset=20
                                local.get 4
                                local.get 2
                                i32.load offset=8
                                i32.add
                                local.get 3
                                i32.const 8
                                i32.shr_u
                                i32.store8
                                local.get 2
                                i32.load offset=28
                              else
                                local.get 3
                              end
                              i32.load offset=44
                              if  ;; label = @14
                                local.get 0
                                local.get 0
                                i32.load offset=48
                                local.get 2
                                i32.load offset=8
                                local.get 2
                                i32.load offset=20
                                call $fn_563
                                i32.store offset=48
                              end
                              local.get 2
                              i32.const 69
                              i32.store offset=4
                              local.get 2
                              i32.const 0
                              i32.store offset=32
                              br 2 (;@11;)
                            end
                            local.get 2
                            i32.load offset=4
                          else
                            local.get 4
                          end
                          i32.const 69
                          i32.sub
                          br_table 0 (;@11;) 4 (;@7;) 4 (;@7;) 4 (;@7;) 1 (;@10;) 4 (;@7;) 4 (;@7;) 4 (;@7;) 4 (;@7;) 4 (;@7;) 4 (;@7;) 4 (;@7;) 4 (;@7;) 4 (;@7;) 4 (;@7;) 4 (;@7;) 4 (;@7;) 4 (;@7;) 4 (;@7;) 4 (;@7;) 4 (;@7;) 4 (;@7;) 2 (;@9;) 4 (;@7;) 4 (;@7;) 4 (;@7;) 4 (;@7;) 4 (;@7;) 4 (;@7;) 4 (;@7;) 4 (;@7;) 4 (;@7;) 4 (;@7;) 4 (;@7;) 3 (;@8;) 4 (;@7;)
                        end
                        local.get 2
                        i32.load offset=28
                        local.tee 4
                        i32.load offset=16
                        local.tee 6
                        if  ;; label = @11
                          local.get 2
                          i32.load offset=12
                          local.tee 7
                          local.get 2
                          i32.load offset=20
                          local.tee 3
                          local.get 4
                          i32.load16_u offset=20
                          local.get 2
                          i32.load offset=32
                          local.tee 4
                          i32.sub
                          local.tee 5
                          i32.add
                          i32.lt_u
                          if  ;; label = @12
                            local.get 7
                            local.get 3
                            i32.sub
                            local.tee 7
                            if  ;; label = @13
                              local.get 2
                              i32.load offset=8
                              local.get 3
                              i32.add
                              local.get 4
                              local.get 6
                              i32.add
                              local.get 7
                              memory.copy
                            end
                            local.get 2
                            local.get 2
                            i32.load offset=12
                            local.tee 4
                            i32.store offset=20
                            block  ;; label = @13
                              local.get 2
                              i32.load offset=28
                              i32.load offset=44
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 3
                              local.get 4
                              i32.ge_u
                              br_if 0 (;@13;)
                              local.get 0
                              local.get 0
                              i32.load offset=48
                              local.get 2
                              i32.load offset=8
                              local.get 3
                              i32.add
                              local.get 4
                              local.get 3
                              i32.sub
                              call $fn_563
                              i32.store offset=48
                            end
                            local.get 2
                            local.get 2
                            i32.load offset=32
                            local.get 7
                            i32.add
                            i32.store offset=32
                            local.get 0
                            i32.load offset=28
                            local.tee 3
                            call $fn_649
                            block  ;; label = @13
                              local.get 3
                              i32.load offset=20
                              local.tee 4
                              local.get 0
                              i32.load offset=16
                              local.tee 6
                              local.get 4
                              local.get 6
                              i32.lt_u
                              select
                              local.tee 4
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 4
                              if  ;; label = @14
                                local.get 0
                                i32.load offset=12
                                local.get 3
                                i32.load offset=16
                                local.get 4
                                memory.copy
                              end
                              local.get 0
                              local.get 0
                              i32.load offset=12
                              local.get 4
                              i32.add
                              i32.store offset=12
                              local.get 3
                              local.get 3
                              i32.load offset=16
                              local.get 4
                              i32.add
                              i32.store offset=16
                              local.get 0
                              local.get 0
                              i32.load offset=20
                              local.get 4
                              i32.add
                              i32.store offset=20
                              local.get 0
                              local.get 0
                              i32.load offset=16
                              local.get 4
                              i32.sub
                              i32.store offset=16
                              local.get 3
                              local.get 3
                              i32.load offset=20
                              local.tee 6
                              local.get 4
                              i32.sub
                              i32.store offset=20
                              local.get 4
                              local.get 6
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 3
                              local.get 3
                              i32.load offset=8
                              i32.store offset=16
                            end
                            local.get 2
                            i32.load offset=20
                            br_if 11 (;@1;)
                            local.get 5
                            local.get 7
                            i32.sub
                            local.tee 5
                            local.get 2
                            i32.load offset=12
                            local.tee 6
                            i32.gt_u
                            if  ;; label = @13
                              loop  ;; label = @14
                                local.get 6
                                if  ;; label = @15
                                  local.get 2
                                  i32.load offset=8
                                  local.get 2
                                  i32.load offset=28
                                  i32.load offset=16
                                  local.get 2
                                  i32.load offset=32
                                  i32.add
                                  local.get 6
                                  memory.copy
                                end
                                local.get 2
                                local.get 2
                                i32.load offset=12
                                local.tee 3
                                i32.store offset=20
                                block  ;; label = @15
                                  local.get 2
                                  i32.load offset=28
                                  i32.load offset=44
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 3
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 0
                                  local.get 0
                                  i32.load offset=48
                                  local.get 2
                                  i32.load offset=8
                                  local.get 3
                                  call $fn_563
                                  i32.store offset=48
                                end
                                local.get 2
                                local.get 2
                                i32.load offset=32
                                local.get 6
                                i32.add
                                i32.store offset=32
                                local.get 0
                                i32.load offset=28
                                local.tee 3
                                call $fn_649
                                block  ;; label = @15
                                  local.get 3
                                  i32.load offset=20
                                  local.tee 4
                                  local.get 0
                                  i32.load offset=16
                                  local.tee 7
                                  local.get 4
                                  local.get 7
                                  i32.lt_u
                                  select
                                  local.tee 4
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 4
                                  if  ;; label = @16
                                    local.get 0
                                    i32.load offset=12
                                    local.get 3
                                    i32.load offset=16
                                    local.get 4
                                    memory.copy
                                  end
                                  local.get 0
                                  local.get 0
                                  i32.load offset=12
                                  local.get 4
                                  i32.add
                                  i32.store offset=12
                                  local.get 3
                                  local.get 3
                                  i32.load offset=16
                                  local.get 4
                                  i32.add
                                  i32.store offset=16
                                  local.get 0
                                  local.get 0
                                  i32.load offset=20
                                  local.get 4
                                  i32.add
                                  i32.store offset=20
                                  local.get 0
                                  local.get 0
                                  i32.load offset=16
                                  local.get 4
                                  i32.sub
                                  i32.store offset=16
                                  local.get 3
                                  local.get 3
                                  i32.load offset=20
                                  local.tee 7
                                  local.get 4
                                  i32.sub
                                  i32.store offset=20
                                  local.get 4
                                  local.get 7
                                  i32.ne
                                  br_if 0 (;@15;)
                                  local.get 3
                                  local.get 3
                                  i32.load offset=8
                                  i32.store offset=16
                                end
                                local.get 2
                                i32.load offset=20
                                br_if 13 (;@1;)
                                local.get 5
                                local.get 6
                                i32.sub
                                local.tee 5
                                local.get 2
                                i32.load offset=12
                                local.tee 6
                                i32.gt_u
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 2
                            i32.load offset=32
                            local.set 4
                            local.get 2
                            i32.load offset=28
                            i32.load offset=16
                            local.set 6
                            i32.const 0
                            local.set 3
                          end
                          local.get 5
                          if  ;; label = @12
                            local.get 2
                            i32.load offset=8
                            local.get 3
                            i32.add
                            local.get 4
                            local.get 6
                            i32.add
                            local.get 5
                            memory.copy
                          end
                          local.get 2
                          local.get 2
                          i32.load offset=20
                          local.get 5
                          i32.add
                          local.tee 4
                          i32.store offset=20
                          block  ;; label = @12
                            local.get 2
                            i32.load offset=28
                            i32.load offset=44
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 3
                            local.get 4
                            i32.ge_u
                            br_if 0 (;@12;)
                            local.get 0
                            local.get 0
                            i32.load offset=48
                            local.get 2
                            i32.load offset=8
                            local.get 3
                            i32.add
                            local.get 4
                            local.get 3
                            i32.sub
                            call $fn_563
                            i32.store offset=48
                          end
                          local.get 2
                          i32.const 0
                          i32.store offset=32
                        end
                        local.get 2
                        i32.const 73
                        i32.store offset=4
                      end
                      local.get 2
                      i32.load offset=28
                      i32.load offset=28
                      if  ;; label = @10
                        local.get 2
                        i32.load offset=20
                        local.set 5
                        loop  ;; label = @11
                          local.get 2
                          i32.load offset=28
                          local.set 4
                          local.get 2
                          i32.load offset=20
                          local.tee 3
                          local.get 2
                          i32.load offset=12
                          i32.eq
                          if  ;; label = @12
                            block  ;; label = @13
                              local.get 4
                              i32.load offset=44
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 3
                              local.get 5
                              i32.le_u
                              br_if 0 (;@13;)
                              local.get 0
                              local.get 0
                              i32.load offset=48
                              local.get 2
                              i32.load offset=8
                              local.get 5
                              i32.add
                              local.get 3
                              local.get 5
                              i32.sub
                              call $fn_563
                              i32.store offset=48
                            end
                            local.get 0
                            i32.load offset=28
                            local.tee 3
                            call $fn_649
                            block  ;; label = @13
                              local.get 3
                              i32.load offset=20
                              local.tee 4
                              local.get 0
                              i32.load offset=16
                              local.tee 5
                              local.get 4
                              local.get 5
                              i32.lt_u
                              select
                              local.tee 4
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 4
                              if  ;; label = @14
                                local.get 0
                                i32.load offset=12
                                local.get 3
                                i32.load offset=16
                                local.get 4
                                memory.copy
                              end
                              local.get 0
                              local.get 0
                              i32.load offset=12
                              local.get 4
                              i32.add
                              i32.store offset=12
                              local.get 3
                              local.get 3
                              i32.load offset=16
                              local.get 4
                              i32.add
                              i32.store offset=16
                              local.get 0
                              local.get 0
                              i32.load offset=20
                              local.get 4
                              i32.add
                              i32.store offset=20
                              local.get 0
                              local.get 0
                              i32.load offset=16
                              local.get 4
                              i32.sub
                              i32.store offset=16
                              local.get 3
                              local.get 3
                              i32.load offset=20
                              local.tee 5
                              local.get 4
                              i32.sub
                              i32.store offset=20
                              local.get 4
                              local.get 5
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 3
                              local.get 3
                              i32.load offset=8
                              i32.store offset=16
                            end
                            local.get 2
                            i32.load offset=20
                            br_if 11 (;@1;)
                            local.get 2
                            i32.load offset=28
                            local.set 4
                            i32.const 0
                            local.set 5
                            i32.const 0
                            local.set 3
                          end
                          local.get 4
                          i32.load offset=28
                          local.get 2
                          local.get 2
                          i32.load offset=32
                          local.tee 6
                          i32.const 1
                          i32.add
                          i32.store offset=32
                          local.get 6
                          i32.add
                          i32.load8_u
                          local.set 4
                          local.get 2
                          local.get 3
                          i32.const 1
                          i32.add
                          i32.store offset=20
                          local.get 2
                          i32.load offset=8
                          local.get 3
                          i32.add
                          local.get 4
                          i32.store8
                          local.get 4
                          br_if 0 (;@11;)
                        end
                        block  ;; label = @11
                          local.get 2
                          i32.load offset=28
                          i32.load offset=44
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 2
                          i32.load offset=20
                          local.tee 3
                          local.get 5
                          i32.le_u
                          br_if 0 (;@11;)
                          local.get 0
                          local.get 0
                          i32.load offset=48
                          local.get 2
                          i32.load offset=8
                          local.get 5
                          i32.add
                          local.get 3
                          local.get 5
                          i32.sub
                          call $fn_563
                          i32.store offset=48
                        end
                        local.get 2
                        i32.const 0
                        i32.store offset=32
                      end
                      local.get 2
                      i32.const 91
                      i32.store offset=4
                    end
                    block  ;; label = @9
                      local.get 2
                      i32.load offset=28
                      i32.load offset=36
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      i32.load offset=20
                      local.set 5
                      loop  ;; label = @10
                        local.get 2
                        i32.load offset=28
                        local.set 4
                        local.get 2
                        i32.load offset=20
                        local.tee 3
                        local.get 2
                        i32.load offset=12
                        i32.eq
                        if  ;; label = @11
                          block  ;; label = @12
                            local.get 4
                            i32.load offset=44
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 3
                            local.get 5
                            i32.le_u
                            br_if 0 (;@12;)
                            local.get 0
                            local.get 0
                            i32.load offset=48
                            local.get 2
                            i32.load offset=8
                            local.get 5
                            i32.add
                            local.get 3
                            local.get 5
                            i32.sub
                            call $fn_563
                            i32.store offset=48
                          end
                          local.get 0
                          i32.load offset=28
                          local.tee 3
                          call $fn_649
                          block  ;; label = @12
                            local.get 3
                            i32.load offset=20
                            local.tee 4
                            local.get 0
                            i32.load offset=16
                            local.tee 5
                            local.get 4
                            local.get 5
                            i32.lt_u
                            select
                            local.tee 4
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 4
                            if  ;; label = @13
                              local.get 0
                              i32.load offset=12
                              local.get 3
                              i32.load offset=16
                              local.get 4
                              memory.copy
                            end
                            local.get 0
                            local.get 0
                            i32.load offset=12
                            local.get 4
                            i32.add
                            i32.store offset=12
                            local.get 3
                            local.get 3
                            i32.load offset=16
                            local.get 4
                            i32.add
                            i32.store offset=16
                            local.get 0
                            local.get 0
                            i32.load offset=20
                            local.get 4
                            i32.add
                            i32.store offset=20
                            local.get 0
                            local.get 0
                            i32.load offset=16
                            local.get 4
                            i32.sub
                            i32.store offset=16
                            local.get 3
                            local.get 3
                            i32.load offset=20
                            local.tee 5
                            local.get 4
                            i32.sub
                            i32.store offset=20
                            local.get 4
                            local.get 5
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 3
                            local.get 3
                            i32.load offset=8
                            i32.store offset=16
                          end
                          local.get 2
                          i32.load offset=20
                          br_if 10 (;@1;)
                          local.get 2
                          i32.load offset=28
                          local.set 4
                          i32.const 0
                          local.set 5
                          i32.const 0
                          local.set 3
                        end
                        local.get 4
                        i32.load offset=36
                        local.get 2
                        local.get 2
                        i32.load offset=32
                        local.tee 6
                        i32.const 1
                        i32.add
                        i32.store offset=32
                        local.get 6
                        i32.add
                        i32.load8_u
                        local.set 4
                        local.get 2
                        local.get 3
                        i32.const 1
                        i32.add
                        i32.store offset=20
                        local.get 2
                        i32.load offset=8
                        local.get 3
                        i32.add
                        local.get 4
                        i32.store8
                        local.get 4
                        br_if 0 (;@10;)
                      end
                      local.get 2
                      i32.load offset=28
                      i32.load offset=44
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      i32.load offset=20
                      local.tee 3
                      local.get 5
                      i32.le_u
                      br_if 0 (;@9;)
                      local.get 0
                      local.get 0
                      i32.load offset=48
                      local.get 2
                      i32.load offset=8
                      local.get 5
                      i32.add
                      local.get 3
                      local.get 5
                      i32.sub
                      call $fn_563
                      i32.store offset=48
                    end
                    local.get 2
                    i32.const 103
                    i32.store offset=4
                  end
                  local.get 2
                  i32.load offset=28
                  i32.load offset=44
                  if  ;; label = @8
                    local.get 2
                    i32.load offset=12
                    local.get 2
                    i32.load offset=20
                    local.tee 3
                    i32.const 2
                    i32.add
                    i32.lt_u
                    if  ;; label = @9
                      local.get 0
                      call $fn_1781
                      local.get 2
                      i32.load offset=20
                      br_if 8 (;@1;)
                      i32.const 0
                      local.set 3
                    end
                    local.get 0
                    i32.load offset=48
                    local.set 4
                    local.get 2
                    local.get 3
                    i32.const 1
                    i32.add
                    i32.store offset=20
                    local.get 2
                    i32.load offset=8
                    local.get 3
                    i32.add
                    local.get 4
                    i32.store8
                    local.get 0
                    i32.load offset=48
                    local.set 3
                    local.get 2
                    local.get 2
                    i32.load offset=20
                    local.tee 4
                    i32.const 1
                    i32.add
                    i32.store offset=20
                    local.get 4
                    local.get 2
                    i32.load offset=8
                    i32.add
                    local.get 3
                    i32.const 8
                    i32.shr_u
                    i32.store8
                    local.get 0
                    i32.const 0
                    i32.const 0
                    i32.const 0
                    call $fn_563
                    i32.store offset=48
                  end
                  local.get 2
                  i32.const 113
                  i32.store offset=4
                  local.get 0
                  call $fn_1781
                  local.get 2
                  i32.load offset=20
                  i32.eqz
                  br_if 0 (;@7;)
                  br 6 (;@1;)
                end
                local.get 0
                i32.load offset=4
                br_if 1 (;@5;)
              end
              local.get 2
              i32.load offset=196
              br_if 0 (;@5;)
              local.get 1
              i32.eqz
              if  ;; label = @6
                i32.const 0
                return
              end
              local.get 2
              i32.load offset=4
              i32.const 666
              i32.eq
              br_if 1 (;@4;)
            end
            block (result i32)  ;; label = @5
              local.get 2
              i32.load offset=212
              local.tee 3
              i32.eqz
              if  ;; label = @6
                local.get 2
                local.get 1
                call $fn_5602
                br 1 (;@5;)
              end
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.load offset=216
                    i32.const 2
                    i32.sub
                    br_table 0 (;@8;) 1 (;@7;) 2 (;@6;)
                  end
                  block (result i32)  ;; label = @8
                    local.get 2
                    i32.const 228
                    i32.add
                    local.set 6
                    block  ;; label = @9
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 2
                          i32.load offset=196
                          br_if 0 (;@11;)
                          local.get 2
                          call $fn_2595
                          local.get 2
                          i32.load offset=196
                          br_if 0 (;@11;)
                          local.get 1
                          br_if 2 (;@9;)
                          i32.const 0
                          br 3 (;@8;)
                        end
                        local.get 2
                        i32.const 0
                        i32.store offset=176
                        local.get 2
                        i32.load offset=136
                        local.get 2
                        i32.load offset=188
                        i32.add
                        i32.load8_u
                        local.set 3
                        local.get 2
                        i32.load offset=5864
                        local.get 2
                        i32.load offset=5876
                        local.tee 4
                        i32.const 1
                        i32.shl
                        i32.add
                        i32.const 0
                        i32.store16
                        local.get 2
                        local.get 4
                        i32.const 1
                        i32.add
                        i32.store offset=5876
                        local.get 4
                        local.get 2
                        i32.load offset=5868
                        i32.add
                        local.get 3
                        i32.store8
                        local.get 6
                        local.get 3
                        i32.const 2
                        i32.shl
                        i32.add
                        local.tee 3
                        local.get 3
                        i32.load16_u
                        i32.const 1
                        i32.add
                        i32.store16
                        local.get 2
                        local.get 2
                        i32.load offset=196
                        i32.const 1
                        i32.sub
                        i32.store offset=196
                        local.get 2
                        local.get 2
                        i32.load offset=188
                        i32.const 1
                        i32.add
                        local.tee 4
                        i32.store offset=188
                        local.get 2
                        i32.load offset=5876
                        local.get 2
                        i32.load offset=5880
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 2
                        local.get 2
                        i32.load offset=172
                        local.tee 3
                        i32.const 0
                        i32.ge_s
                        if (result i32)  ;; label = @11
                          local.get 2
                          i32.load offset=136
                          local.get 3
                          i32.add
                        else
                          i32.const 0
                        end
                        local.get 4
                        local.get 3
                        i32.sub
                        i32.const 0
                        call $fn_929
                        local.get 2
                        local.get 2
                        i32.load offset=188
                        i32.store offset=172
                        local.get 2
                        i32.load
                        local.tee 3
                        i32.load offset=28
                        local.tee 4
                        call $fn_649
                        block  ;; label = @11
                          local.get 4
                          i32.load offset=20
                          local.tee 5
                          local.get 3
                          i32.load offset=16
                          local.tee 7
                          local.get 5
                          local.get 7
                          i32.lt_u
                          select
                          local.tee 5
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 5
                          if  ;; label = @12
                            local.get 3
                            i32.load offset=12
                            local.get 4
                            i32.load offset=16
                            local.get 5
                            memory.copy
                          end
                          local.get 3
                          local.get 3
                          i32.load offset=12
                          local.get 5
                          i32.add
                          i32.store offset=12
                          local.get 4
                          local.get 4
                          i32.load offset=16
                          local.get 5
                          i32.add
                          i32.store offset=16
                          local.get 3
                          local.get 3
                          i32.load offset=20
                          local.get 5
                          i32.add
                          i32.store offset=20
                          local.get 3
                          local.get 3
                          i32.load offset=16
                          local.get 5
                          i32.sub
                          i32.store offset=16
                          local.get 4
                          local.get 4
                          i32.load offset=20
                          local.tee 3
                          local.get 5
                          i32.sub
                          i32.store offset=20
                          local.get 3
                          local.get 5
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 4
                          local.get 4
                          i32.load offset=8
                          i32.store offset=16
                        end
                        local.get 2
                        i32.load
                        i32.load offset=16
                        br_if 0 (;@10;)
                      end
                      i32.const 0
                      br 1 (;@8;)
                    end
                    local.get 2
                    i32.const 0
                    i32.store offset=5896
                    local.get 1
                    i32.const 4
                    i32.eq
                    if  ;; label = @9
                      local.get 2
                      local.get 2
                      i32.load offset=172
                      local.tee 3
                      i32.const 0
                      i32.ge_s
                      if (result i32)  ;; label = @10
                        local.get 2
                        i32.load offset=136
                        local.get 3
                        i32.add
                      else
                        i32.const 0
                      end
                      local.get 2
                      i32.load offset=188
                      local.get 3
                      i32.sub
                      i32.const 1
                      call $fn_929
                      local.get 2
                      local.get 2
                      i32.load offset=188
                      i32.store offset=172
                      local.get 2
                      i32.load
                      local.tee 3
                      i32.load offset=28
                      local.tee 4
                      call $fn_649
                      block  ;; label = @10
                        local.get 4
                        i32.load offset=20
                        local.tee 5
                        local.get 3
                        i32.load offset=16
                        local.tee 6
                        local.get 5
                        local.get 6
                        i32.lt_u
                        select
                        local.tee 5
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 5
                        if  ;; label = @11
                          local.get 3
                          i32.load offset=12
                          local.get 4
                          i32.load offset=16
                          local.get 5
                          memory.copy
                        end
                        local.get 3
                        local.get 3
                        i32.load offset=12
                        local.get 5
                        i32.add
                        i32.store offset=12
                        local.get 4
                        local.get 4
                        i32.load offset=16
                        local.get 5
                        i32.add
                        i32.store offset=16
                        local.get 3
                        local.get 3
                        i32.load offset=20
                        local.get 5
                        i32.add
                        i32.store offset=20
                        local.get 3
                        local.get 3
                        i32.load offset=16
                        local.get 5
                        i32.sub
                        i32.store offset=16
                        local.get 4
                        local.get 4
                        i32.load offset=20
                        local.tee 3
                        local.get 5
                        i32.sub
                        i32.store offset=20
                        local.get 3
                        local.get 5
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 4
                        local.get 4
                        i32.load offset=8
                        i32.store offset=16
                      end
                      i32.const 3
                      i32.const 2
                      local.get 2
                      i32.load
                      i32.load offset=16
                      select
                      br 1 (;@8;)
                    end
                    block  ;; label = @9
                      local.get 2
                      i32.load offset=5876
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      local.get 2
                      i32.load offset=172
                      local.tee 3
                      i32.const 0
                      i32.ge_s
                      if (result i32)  ;; label = @10
                        local.get 2
                        i32.load offset=136
                        local.get 3
                        i32.add
                      else
                        i32.const 0
                      end
                      local.get 2
                      i32.load offset=188
                      local.get 3
                      i32.sub
                      i32.const 0
                      call $fn_929
                      local.get 2
                      local.get 2
                      i32.load offset=188
                      i32.store offset=172
                      local.get 2
                      i32.load
                      local.tee 3
                      i32.load offset=28
                      local.tee 4
                      call $fn_649
                      block  ;; label = @10
                        local.get 4
                        i32.load offset=20
                        local.tee 5
                        local.get 3
                        i32.load offset=16
                        local.tee 6
                        local.get 5
                        local.get 6
                        i32.lt_u
                        select
                        local.tee 5
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 5
                        if  ;; label = @11
                          local.get 3
                          i32.load offset=12
                          local.get 4
                          i32.load offset=16
                          local.get 5
                          memory.copy
                        end
                        local.get 3
                        local.get 3
                        i32.load offset=12
                        local.get 5
                        i32.add
                        i32.store offset=12
                        local.get 4
                        local.get 4
                        i32.load offset=16
                        local.get 5
                        i32.add
                        i32.store offset=16
                        local.get 3
                        local.get 3
                        i32.load offset=20
                        local.get 5
                        i32.add
                        i32.store offset=20
                        local.get 3
                        local.get 3
                        i32.load offset=16
                        local.get 5
                        i32.sub
                        i32.store offset=16
                        local.get 4
                        local.get 4
                        i32.load offset=20
                        local.tee 3
                        local.get 5
                        i32.sub
                        i32.store offset=20
                        local.get 3
                        local.get 5
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 4
                        local.get 4
                        i32.load offset=8
                        i32.store offset=16
                      end
                      local.get 2
                      i32.load
                      i32.load offset=16
                      br_if 0 (;@9;)
                      i32.const 0
                      br 1 (;@8;)
                    end
                    i32.const 1
                  end
                  br 2 (;@5;)
                end
                block (result i32)  ;; label = @7
                  local.get 2
                  i32.const 2520
                  i32.add
                  local.set 11
                  local.get 2
                  i32.const 228
                  i32.add
                  local.set 10
                  block  ;; label = @8
                    loop  ;; label = @9
                      block  ;; label = @10
                        block (result i32)  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 2
                              i32.load offset=196
                              local.tee 6
                              i32.const 259
                              i32.ge_u
                              if  ;; label = @14
                                local.get 2
                                i32.const 0
                                i32.store offset=176
                                local.get 2
                                i32.load offset=188
                                local.set 9
                                br 1 (;@13;)
                              end
                              local.get 2
                              call $fn_2595
                              local.get 2
                              i32.load offset=196
                              local.set 6
                              block  ;; label = @14
                                local.get 1
                                br_if 0 (;@14;)
                                local.get 6
                                i32.const 259
                                i32.ge_u
                                br_if 0 (;@14;)
                                i32.const 0
                                br 7 (;@7;)
                              end
                              local.get 6
                              i32.eqz
                              br_if 5 (;@8;)
                              local.get 2
                              i32.const 0
                              i32.store offset=176
                              local.get 2
                              i32.load offset=188
                              local.set 9
                              local.get 6
                              i32.const 3
                              i32.lt_u
                              br_if 1 (;@12;)
                            end
                            local.get 9
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 2
                            i32.load offset=136
                            local.get 9
                            i32.add
                            local.tee 8
                            i32.const 1
                            i32.sub
                            i32.load8_u
                            local.tee 5
                            local.get 8
                            i32.load8_u
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 5
                            local.get 8
                            i32.load8_u offset=1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 5
                            local.get 8
                            i32.load8_u offset=2
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 8
                            i32.const 258
                            i32.add
                            local.set 12
                            i32.const 2
                            local.set 3
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          loop  ;; label = @20
                                            local.get 5
                                            local.get 3
                                            local.get 8
                                            i32.add
                                            local.tee 4
                                            i32.load8_u offset=1
                                            i32.ne
                                            br_if 6 (;@14;)
                                            local.get 5
                                            local.get 4
                                            i32.load8_u offset=2
                                            i32.ne
                                            br_if 5 (;@15;)
                                            local.get 5
                                            local.get 4
                                            i32.load8_u offset=3
                                            i32.ne
                                            br_if 4 (;@16;)
                                            local.get 5
                                            local.get 4
                                            i32.load8_u offset=4
                                            i32.ne
                                            br_if 3 (;@17;)
                                            local.get 5
                                            local.get 4
                                            i32.load8_u offset=5
                                            i32.ne
                                            br_if 2 (;@18;)
                                            local.get 5
                                            local.get 4
                                            i32.load8_u offset=6
                                            i32.ne
                                            br_if 1 (;@19;)
                                            local.get 4
                                            i32.load8_u offset=7
                                            local.get 5
                                            i32.eq
                                            if  ;; label = @21
                                              local.get 5
                                              local.get 8
                                              local.get 3
                                              i32.const 8
                                              i32.add
                                              local.tee 4
                                              i32.add
                                              local.tee 7
                                              i32.load8_u
                                              i32.ne
                                              br_if 8 (;@13;)
                                              local.get 3
                                              i32.const 250
                                              i32.lt_u
                                              local.get 4
                                              local.set 3
                                              br_if 1 (;@20;)
                                              br 8 (;@13;)
                                            end
                                          end
                                          local.get 4
                                          i32.const 7
                                          i32.add
                                          local.set 7
                                          br 6 (;@13;)
                                        end
                                        local.get 4
                                        i32.const 6
                                        i32.add
                                        local.set 7
                                        br 5 (;@13;)
                                      end
                                      local.get 4
                                      i32.const 5
                                      i32.add
                                      local.set 7
                                      br 4 (;@13;)
                                    end
                                    local.get 4
                                    i32.const 4
                                    i32.add
                                    local.set 7
                                    br 3 (;@13;)
                                  end
                                  local.get 4
                                  i32.const 3
                                  i32.add
                                  local.set 7
                                  br 2 (;@13;)
                                end
                                local.get 4
                                i32.const 2
                                i32.add
                                local.set 7
                                br 1 (;@13;)
                              end
                              local.get 4
                              i32.const 1
                              i32.add
                              local.set 7
                            end
                            local.get 2
                            local.get 7
                            local.get 12
                            i32.sub
                            i32.const 258
                            i32.add
                            local.tee 3
                            local.get 6
                            local.get 3
                            local.get 6
                            i32.lt_u
                            select
                            local.tee 4
                            i32.store offset=176
                            local.get 2
                            i32.load offset=5876
                            local.tee 3
                            local.get 4
                            i32.const 3
                            i32.lt_u
                            br_if 1 (;@11;)
                            drop
                            local.get 2
                            i32.load offset=5864
                            local.get 3
                            i32.const 1
                            i32.shl
                            i32.add
                            i32.const 1
                            i32.store16
                            local.get 2
                            local.get 3
                            i32.const 1
                            i32.add
                            i32.store offset=5876
                            local.get 2
                            i32.load offset=5868
                            local.get 3
                            i32.add
                            local.get 4
                            i32.const 3
                            i32.sub
                            local.tee 3
                            i32.store8
                            local.get 3
                            i32.const 255
                            i32.and
                            i32.const 308464
                            i32.add
                            i32.load8_u
                            i32.const 2
                            i32.shl
                            local.get 10
                            i32.add
                            i32.const 1028
                            i32.add
                            local.tee 3
                            local.get 3
                            i32.load16_u
                            i32.const 1
                            i32.add
                            i32.store16
                            local.get 11
                            i32.const 307952
                            i32.load8_u
                            i32.const 2
                            i32.shl
                            i32.add
                            local.tee 3
                            local.get 3
                            i32.load16_u
                            i32.const 1
                            i32.add
                            i32.store16
                            local.get 2
                            i32.load offset=176
                            local.set 3
                            local.get 2
                            i32.const 0
                            i32.store offset=176
                            local.get 2
                            local.get 2
                            i32.load offset=196
                            local.get 3
                            i32.sub
                            i32.store offset=196
                            local.get 2
                            local.get 3
                            local.get 2
                            i32.load offset=188
                            i32.add
                            local.tee 6
                            i32.store offset=188
                            br 2 (;@10;)
                          end
                          local.get 2
                          i32.load offset=5876
                        end
                        local.set 3
                        local.get 2
                        i32.load offset=136
                        local.get 9
                        i32.add
                        i32.load8_u
                        local.set 4
                        local.get 2
                        i32.load offset=5864
                        local.get 3
                        i32.const 1
                        i32.shl
                        i32.add
                        i32.const 0
                        i32.store16
                        local.get 2
                        local.get 3
                        i32.const 1
                        i32.add
                        i32.store offset=5876
                        local.get 2
                        i32.load offset=5868
                        local.get 3
                        i32.add
                        local.get 4
                        i32.store8
                        local.get 10
                        local.get 4
                        i32.const 2
                        i32.shl
                        i32.add
                        local.tee 3
                        local.get 3
                        i32.load16_u
                        i32.const 1
                        i32.add
                        i32.store16
                        local.get 2
                        local.get 2
                        i32.load offset=196
                        i32.const 1
                        i32.sub
                        i32.store offset=196
                        local.get 2
                        local.get 2
                        i32.load offset=188
                        i32.const 1
                        i32.add
                        local.tee 6
                        i32.store offset=188
                      end
                      local.get 2
                      i32.load offset=5876
                      local.get 2
                      i32.load offset=5880
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 2
                      local.get 2
                      i32.load offset=172
                      local.tee 3
                      i32.const 0
                      i32.ge_s
                      if (result i32)  ;; label = @10
                        local.get 2
                        i32.load offset=136
                        local.get 3
                        i32.add
                      else
                        i32.const 0
                      end
                      local.get 6
                      local.get 3
                      i32.sub
                      i32.const 0
                      call $fn_929
                      local.get 2
                      local.get 2
                      i32.load offset=188
                      i32.store offset=172
                      local.get 2
                      i32.load
                      local.tee 3
                      i32.load offset=28
                      local.tee 4
                      call $fn_649
                      block  ;; label = @10
                        local.get 4
                        i32.load offset=20
                        local.tee 5
                        local.get 3
                        i32.load offset=16
                        local.tee 6
                        local.get 5
                        local.get 6
                        i32.lt_u
                        select
                        local.tee 5
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 5
                        if  ;; label = @11
                          local.get 3
                          i32.load offset=12
                          local.get 4
                          i32.load offset=16
                          local.get 5
                          memory.copy
                        end
                        local.get 3
                        local.get 3
                        i32.load offset=12
                        local.get 5
                        i32.add
                        i32.store offset=12
                        local.get 4
                        local.get 4
                        i32.load offset=16
                        local.get 5
                        i32.add
                        i32.store offset=16
                        local.get 3
                        local.get 3
                        i32.load offset=20
                        local.get 5
                        i32.add
                        i32.store offset=20
                        local.get 3
                        local.get 3
                        i32.load offset=16
                        local.get 5
                        i32.sub
                        i32.store offset=16
                        local.get 4
                        local.get 4
                        i32.load offset=20
                        local.tee 3
                        local.get 5
                        i32.sub
                        i32.store offset=20
                        local.get 3
                        local.get 5
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 4
                        local.get 4
                        i32.load offset=8
                        i32.store offset=16
                      end
                      local.get 2
                      i32.load
                      i32.load offset=16
                      br_if 0 (;@9;)
                    end
                    i32.const 0
                    br 1 (;@7;)
                  end
                  local.get 2
                  i32.const 0
                  i32.store offset=5896
                  local.get 1
                  i32.const 4
                  i32.eq
                  if  ;; label = @8
                    local.get 2
                    local.get 2
                    i32.load offset=172
                    local.tee 3
                    i32.const 0
                    i32.ge_s
                    if (result i32)  ;; label = @9
                      local.get 2
                      i32.load offset=136
                      local.get 3
                      i32.add
                    else
                      i32.const 0
                    end
                    local.get 2
                    i32.load offset=188
                    local.get 3
                    i32.sub
                    i32.const 1
                    call $fn_929
                    local.get 2
                    local.get 2
                    i32.load offset=188
                    i32.store offset=172
                    local.get 2
                    i32.load
                    local.tee 3
                    i32.load offset=28
                    local.tee 4
                    call $fn_649
                    block  ;; label = @9
                      local.get 4
                      i32.load offset=20
                      local.tee 5
                      local.get 3
                      i32.load offset=16
                      local.tee 6
                      local.get 5
                      local.get 6
                      i32.lt_u
                      select
                      local.tee 5
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 5
                      if  ;; label = @10
                        local.get 3
                        i32.load offset=12
                        local.get 4
                        i32.load offset=16
                        local.get 5
                        memory.copy
                      end
                      local.get 3
                      local.get 3
                      i32.load offset=12
                      local.get 5
                      i32.add
                      i32.store offset=12
                      local.get 4
                      local.get 4
                      i32.load offset=16
                      local.get 5
                      i32.add
                      i32.store offset=16
                      local.get 3
                      local.get 3
                      i32.load offset=20
                      local.get 5
                      i32.add
                      i32.store offset=20
                      local.get 3
                      local.get 3
                      i32.load offset=16
                      local.get 5
                      i32.sub
                      i32.store offset=16
                      local.get 4
                      local.get 4
                      i32.load offset=20
                      local.tee 3
                      local.get 5
                      i32.sub
                      i32.store offset=20
                      local.get 3
                      local.get 5
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 4
                      local.get 4
                      i32.load offset=8
                      i32.store offset=16
                    end
                    i32.const 3
                    i32.const 2
                    local.get 2
                    i32.load
                    i32.load offset=16
                    select
                    br 1 (;@7;)
                  end
                  block  ;; label = @8
                    local.get 2
                    i32.load offset=5876
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 2
                    i32.load offset=172
                    local.tee 3
                    i32.const 0
                    i32.ge_s
                    if (result i32)  ;; label = @9
                      local.get 2
                      i32.load offset=136
                      local.get 3
                      i32.add
                    else
                      i32.const 0
                    end
                    local.get 2
                    i32.load offset=188
                    local.get 3
                    i32.sub
                    i32.const 0
                    call $fn_929
                    local.get 2
                    local.get 2
                    i32.load offset=188
                    i32.store offset=172
                    local.get 2
                    i32.load
                    local.tee 3
                    i32.load offset=28
                    local.tee 4
                    call $fn_649
                    block  ;; label = @9
                      local.get 4
                      i32.load offset=20
                      local.tee 5
                      local.get 3
                      i32.load offset=16
                      local.tee 6
                      local.get 5
                      local.get 6
                      i32.lt_u
                      select
                      local.tee 5
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 5
                      if  ;; label = @10
                        local.get 3
                        i32.load offset=12
                        local.get 4
                        i32.load offset=16
                        local.get 5
                        memory.copy
                      end
                      local.get 3
                      local.get 3
                      i32.load offset=12
                      local.get 5
                      i32.add
                      i32.store offset=12
                      local.get 4
                      local.get 4
                      i32.load offset=16
                      local.get 5
                      i32.add
                      i32.store offset=16
                      local.get 3
                      local.get 3
                      i32.load offset=20
                      local.get 5
                      i32.add
                      i32.store offset=20
                      local.get 3
                      local.get 3
                      i32.load offset=16
                      local.get 5
                      i32.sub
                      i32.store offset=16
                      local.get 4
                      local.get 4
                      i32.load offset=20
                      local.tee 3
                      local.get 5
                      i32.sub
                      i32.store offset=20
                      local.get 3
                      local.get 5
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 4
                      local.get 4
                      i32.load offset=8
                      i32.store offset=16
                    end
                    local.get 2
                    i32.load
                    i32.load offset=16
                    br_if 0 (;@8;)
                    i32.const 0
                    br 1 (;@7;)
                  end
                  i32.const 1
                end
                br 1 (;@5;)
              end
              local.get 2
              local.get 1
              local.get 3
              i32.const 12
              i32.mul
              i32.const 922896
              i32.add
              i32.load offset=8
              call_indirect (type 3)
            end
            local.tee 3
            i32.const -2
            i32.and
            i32.const 2
            i32.eq
            if  ;; label = @5
              local.get 2
              i32.const 666
              i32.store offset=4
            end
            local.get 3
            i32.const -3
            i32.and
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 3
              local.get 0
              i32.load offset=16
              br_if 2 (;@3;)
              br 4 (;@1;)
            end
            local.get 3
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i32.const 1
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 2 (;@5;) 1 (;@6;)
                end
                local.get 2
                local.get 2
                i32.load16_u offset=5900
                i32.const 2
                local.get 2
                i32.load offset=5904
                local.tee 4
                i32.shl
                i32.or
                local.tee 3
                i32.store16 offset=5900
                local.get 2
                block (result i32)  ;; label = @7
                  local.get 4
                  i32.const 14
                  i32.ge_s
                  if  ;; label = @8
                    local.get 2
                    local.get 2
                    i32.load offset=20
                    local.tee 4
                    i32.const 1
                    i32.add
                    i32.store offset=20
                    local.get 4
                    local.get 2
                    i32.load offset=8
                    i32.add
                    local.get 3
                    i32.store8
                    local.get 2
                    local.get 2
                    i32.load offset=20
                    local.tee 3
                    i32.const 1
                    i32.add
                    i32.store offset=20
                    local.get 3
                    local.get 2
                    i32.load offset=8
                    i32.add
                    local.get 2
                    i32.load8_u offset=5901
                    i32.store8
                    local.get 2
                    i32.const 2
                    i32.const 16
                    local.get 2
                    i32.load offset=5904
                    local.tee 4
                    i32.sub
                    i32.shr_u
                    local.tee 3
                    i32.store16 offset=5900
                    local.get 4
                    i32.const 13
                    i32.sub
                    br 1 (;@7;)
                  end
                  local.get 4
                  i32.const 3
                  i32.add
                end
                local.tee 4
                i32.store offset=5904
                local.get 2
                block (result i32)  ;; label = @7
                  local.get 4
                  i32.const 10
                  i32.ge_s
                  if  ;; label = @8
                    local.get 2
                    local.get 2
                    i32.load offset=20
                    local.tee 4
                    i32.const 1
                    i32.add
                    i32.store offset=20
                    local.get 4
                    local.get 2
                    i32.load offset=8
                    i32.add
                    local.get 3
                    i32.store8
                    local.get 2
                    local.get 2
                    i32.load offset=20
                    local.tee 3
                    i32.const 1
                    i32.add
                    i32.store offset=20
                    local.get 3
                    local.get 2
                    i32.load offset=8
                    i32.add
                    local.get 2
                    i32.load8_u offset=5901
                    i32.store8
                    i32.const 0
                    local.set 3
                    local.get 2
                    i32.const 0
                    i32.store16 offset=5900
                    local.get 2
                    i32.load offset=5904
                    i32.const 9
                    i32.sub
                    br 1 (;@7;)
                  end
                  local.get 4
                  i32.const 7
                  i32.add
                end
                local.tee 4
                i32.store offset=5904
                block  ;; label = @7
                  local.get 2
                  block (result i32)  ;; label = @8
                    local.get 4
                    i32.const 16
                    i32.eq
                    if  ;; label = @9
                      local.get 2
                      local.get 2
                      i32.load offset=20
                      local.tee 4
                      i32.const 1
                      i32.add
                      i32.store offset=20
                      local.get 4
                      local.get 2
                      i32.load offset=8
                      i32.add
                      local.get 3
                      i32.store8
                      local.get 2
                      local.get 2
                      i32.load offset=20
                      local.tee 3
                      i32.const 1
                      i32.add
                      i32.store offset=20
                      local.get 3
                      local.get 2
                      i32.load offset=8
                      i32.add
                      local.get 2
                      i32.load8_u offset=5901
                      i32.store8
                      local.get 2
                      i32.const 0
                      i32.store16 offset=5900
                      i32.const 0
                      br 1 (;@8;)
                    end
                    local.get 4
                    i32.const 8
                    i32.lt_s
                    br_if 1 (;@7;)
                    local.get 2
                    local.get 2
                    i32.load offset=20
                    local.tee 4
                    i32.const 1
                    i32.add
                    i32.store offset=20
                    local.get 4
                    local.get 2
                    i32.load offset=8
                    i32.add
                    local.get 3
                    i32.store8
                    local.get 2
                    local.get 2
                    i32.load8_u offset=5901
                    i32.store16 offset=5900
                    local.get 2
                    i32.load offset=5904
                    i32.const 8
                    i32.sub
                  end
                  i32.store offset=5904
                end
                br 1 (;@5;)
              end
              local.get 2
              i32.const 0
              i32.const 0
              i32.const 0
              call $fn_2596
              local.get 1
              i32.const 3
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=156
              i32.const 1
              i32.shl
              i32.const 2
              i32.sub
              local.tee 3
              local.get 2
              i32.load offset=148
              local.tee 4
              i32.add
              i32.const 0
              i32.store16
              local.get 3
              if  ;; label = @6
                local.get 4
                i32.const 0
                local.get 3
                memory.fill
              end
              local.get 2
              i32.load offset=196
              br_if 0 (;@5;)
              local.get 2
              i32.const 0
              i32.store offset=5896
              local.get 2
              i32.const 0
              i32.store offset=172
              local.get 2
              i32.const 0
              i32.store offset=188
            end
            local.get 0
            call $fn_1781
            local.get 0
            i32.load offset=16
            br_if 0 (;@4;)
            br 3 (;@1;)
          end
          local.get 1
          i32.const 4
          i32.ne
          if  ;; label = @4
            i32.const 0
            return
          end
          i32.const 1
          local.set 3
          local.get 2
          i32.load offset=24
          local.tee 1
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 1
            i32.const 2
            i32.eq
            if  ;; label = @5
              local.get 0
              i32.load offset=48
              local.set 1
              local.get 2
              local.get 2
              i32.load offset=20
              local.tee 3
              i32.const 1
              i32.add
              i32.store offset=20
              local.get 3
              local.get 2
              i32.load offset=8
              i32.add
              local.get 1
              i32.store8
              local.get 0
              i32.load offset=48
              local.set 1
              local.get 2
              local.get 2
              i32.load offset=20
              local.tee 3
              i32.const 1
              i32.add
              i32.store offset=20
              local.get 3
              local.get 2
              i32.load offset=8
              i32.add
              local.get 1
              i32.const 8
              i32.shr_u
              i32.store8
              local.get 0
              i32.load16_u offset=50
              local.set 1
              local.get 2
              local.get 2
              i32.load offset=20
              local.tee 3
              i32.const 1
              i32.add
              i32.store offset=20
              local.get 3
              local.get 2
              i32.load offset=8
              i32.add
              local.get 1
              i32.store8
              local.get 0
              i32.load8_u offset=51
              local.set 1
              local.get 2
              local.get 2
              i32.load offset=20
              local.tee 3
              i32.const 1
              i32.add
              i32.store offset=20
              local.get 3
              local.get 2
              i32.load offset=8
              i32.add
              local.get 1
              i32.store8
              local.get 0
              i32.load offset=8
              local.set 1
              local.get 2
              local.get 2
              i32.load offset=20
              local.tee 3
              i32.const 1
              i32.add
              i32.store offset=20
              local.get 3
              local.get 2
              i32.load offset=8
              i32.add
              local.get 1
              i32.store8
              local.get 0
              i32.load offset=8
              local.set 1
              local.get 2
              local.get 2
              i32.load offset=20
              local.tee 3
              i32.const 1
              i32.add
              i32.store offset=20
              local.get 3
              local.get 2
              i32.load offset=8
              i32.add
              local.get 1
              i32.const 8
              i32.shr_u
              i32.store8
              local.get 0
              i32.load16_u offset=10
              local.set 1
              local.get 2
              local.get 2
              i32.load offset=20
              local.tee 3
              i32.const 1
              i32.add
              i32.store offset=20
              local.get 3
              local.get 2
              i32.load offset=8
              i32.add
              local.get 1
              i32.store8
              local.get 0
              i32.load8_u offset=11
              local.set 3
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=48
            local.set 1
            local.get 2
            local.get 2
            i32.load offset=20
            local.tee 3
            i32.const 1
            i32.add
            i32.store offset=20
            local.get 3
            local.get 2
            i32.load offset=8
            i32.add
            local.get 1
            i32.const 24
            i32.shr_u
            i32.store8
            local.get 2
            local.get 2
            i32.load offset=20
            local.tee 3
            i32.const 1
            i32.add
            i32.store offset=20
            local.get 3
            local.get 2
            i32.load offset=8
            i32.add
            local.get 1
            i32.const 16
            i32.shr_u
            i32.store8
            local.get 0
            i32.load offset=48
            local.set 3
            local.get 2
            local.get 2
            i32.load offset=20
            local.tee 1
            i32.const 1
            i32.add
            i32.store offset=20
            local.get 1
            local.get 2
            i32.load offset=8
            i32.add
            local.get 3
            i32.const 8
            i32.shr_u
            i32.store8
          end
          local.get 2
          local.get 2
          i32.load offset=20
          local.tee 1
          i32.const 1
          i32.add
          i32.store offset=20
          local.get 1
          local.get 2
          i32.load offset=8
          i32.add
          local.get 3
          i32.store8
          local.get 0
          call $fn_1781
          local.get 2
          i32.load offset=24
          local.tee 0
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 2
            i32.const 0
            local.get 0
            i32.sub
            i32.store offset=24
          end
          local.get 2
          i32.load offset=20
          i32.eqz
          local.set 3
        end
        local.get 3
        return
      end
      local.get 0
      i32.const 922812
      i32.load
      i32.store offset=24
      i32.const -5
      return
    end
    local.get 2
    i32.const -1
    i32.store offset=40
    i32.const 0)
  ;; Function 2073
  ;; Public source: Cr_z_deflateEnd | third_party/externals/zlib/deflate.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_2073 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    i32.const -2
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=32
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=36
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=28
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load
      local.get 0
      i32.ne
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=4
          local.tee 4
          i32.const 57
          i32.sub
          br_table 1 (;@2;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 1 (;@2;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 1 (;@2;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 1 (;@2;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 1 (;@2;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 1 (;@2;) 0 (;@3;)
        end
        local.get 4
        i32.const 666
        i32.eq
        br_if 0 (;@2;)
        local.get 4
        i32.const 42
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 1
      i32.load offset=8
      local.tee 2
      if  ;; label = @2
        local.get 0
        i32.load offset=40
        local.get 2
        local.get 3
        call_indirect (type 2)
        local.get 0
        i32.load offset=36
        local.set 3
        local.get 0
        i32.load offset=28
        local.set 1
      end
      local.get 1
      i32.load offset=148
      local.tee 2
      if  ;; label = @2
        local.get 0
        i32.load offset=40
        local.get 2
        local.get 3
        call_indirect (type 2)
        local.get 0
        i32.load offset=36
        local.set 3
        local.get 0
        i32.load offset=28
        local.set 1
      end
      local.get 1
      i32.load offset=144
      local.tee 2
      if  ;; label = @2
        local.get 0
        i32.load offset=40
        local.get 2
        local.get 3
        call_indirect (type 2)
        local.get 0
        i32.load offset=36
        local.set 3
        local.get 0
        i32.load offset=28
        local.set 1
      end
      local.get 1
      i32.load offset=136
      local.tee 2
      if  ;; label = @2
        local.get 0
        i32.load offset=40
        local.get 2
        local.get 3
        call_indirect (type 2)
        local.get 0
        i32.load offset=36
        local.set 3
        local.get 0
        i32.load offset=28
        local.set 1
      end
      local.get 0
      i32.load offset=40
      local.get 1
      local.get 3
      call_indirect (type 2)
      local.get 0
      i32.const 0
      i32.store offset=28
      i32.const -3
      i32.const 0
      local.get 4
      i32.const 113
      i32.eq
      select
      local.set 2
    end
    local.get 2)
  ;; Function 2074
  ;; Direct callers in the API: pencil_path_builder_add_arc, pencil_path_builder_add_oval
  (func $fn_2074 (type 6) (param i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=304
              br_table 2 (;@3;) 0 (;@5;) 1 (;@4;)
            end
            local.get 0
            i32.load offset=300
            i32.load8_u
            local.get 0
            local.get 4
            i32.const 4
            i32.add
            local.get 1
            local.get 2
            local.get 3
            call $fn_2701
            i32.const 1
            call $fn_977
            drop
            i32.eqz
            br_if 2 (;@2;)
            br 3 (;@1;)
          end
          local.get 0
          local.get 4
          i32.const 4
          i32.add
          local.get 1
          local.get 2
          local.get 3
          call $fn_2701
          i32.const 1
          call $fn_977
          drop
          br 2 (;@1;)
        end
        local.get 0
        local.get 4
        i32.const 4
        i32.add
        local.get 1
        local.get 2
        local.get 3
        call $fn_2701
        i32.const 1
        call $fn_977
        drop
      end
      local.get 0
      local.get 2
      i32.store8 offset=406
      local.get 0
      i32.const 1
      i32.store8 offset=404
      local.get 0
      local.get 3
      i32.const 3
      i32.and
      i32.store8 offset=405
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            br_table 2 (;@2;) 1 (;@3;) 0 (;@4;)
          end
          unreachable
        end
        i32.const 1
        local.set 2
      end
      local.get 0
      local.get 2
      i32.store offset=392
    end
    local.get 4
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 2075
  ;; Public source: SkPathBuilder::getLastPt() const | src/core/SkPathBuilder.cpp | match: exact
  (func $fn_2075 (type 2) (param i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      i32.load offset=260
      local.tee 2
      if  ;; label = @2
        local.get 2
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        i32.load offset=256
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        i32.const 8
        i32.sub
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
      i32.store8 offset=8
      return
    end
    unreachable)
  ;; Function 2076
  ;; Public source: png_chunk_warning | third_party/externals/libpng/pngerror.c | match: exact
  (func $fn_2076 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 224
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.eqz
      if  ;; label = @2
        local.get 1
        call $via_image_encode_to_bytes_869
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=380
      local.get 2
      local.get 1
      call $fn_2077
      local.get 0
      i32.load offset=172
      local.tee 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        call $via_image_encode_to_bytes_869
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      local.get 1
      call_indirect (type 2)
    end
    local.get 2
    i32.const 224
    i32.add
    global.set 0)
  ;; Function 2077
  ;; Public source: png_format_buffer | third_party/externals/libpng/pngerror.c | match: close
  (func $fn_2077 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    block (result i32)  ;; label = @1
      local.get 0
      i32.const 24
      i32.shr_u
      local.tee 4
      i32.const 123
      i32.sub
      i32.const -58
      i32.ge_u
      local.get 4
      i32.const 91
      i32.sub
      i32.const 5
      i32.gt_u
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 93
        i32.store8 offset=3
        local.get 1
        local.get 4
        i32.const 15
        i32.and
        i32.const 302816
        i32.add
        i32.load8_u
        i32.store8 offset=2
        local.get 1
        local.get 0
        i32.const 28
        i32.shr_u
        i32.const 302816
        i32.add
        i32.load8_u
        i32.store8 offset=1
        i32.const 91
        local.set 4
        i32.const 4
        br 1 (;@1;)
      end
      i32.const 1
    end
    local.set 3
    local.get 1
    local.get 4
    i32.store8
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 16
        i32.shr_u
        local.tee 5
        i32.const 255
        i32.and
        local.tee 4
        i32.const 123
        i32.sub
        i32.const -58
        i32.lt_u
        br_if 0 (;@2;)
        local.get 4
        i32.const 91
        i32.sub
        i32.const 6
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        local.get 3
        i32.add
        local.get 5
        i32.store8
        local.get 3
        i32.const 1
        i32.add
        br 1 (;@1;)
      end
      local.get 1
      local.get 3
      i32.add
      local.tee 4
      i32.const 91
      i32.store8
      local.get 4
      i32.const 93
      i32.store8 offset=3
      local.get 4
      local.get 5
      i32.const 15
      i32.and
      i32.const 302816
      i32.add
      i32.load8_u
      i32.store8 offset=2
      local.get 4
      local.get 0
      i32.const 20
      i32.shr_u
      i32.const 15
      i32.and
      i32.const 302816
      i32.add
      i32.load8_u
      i32.store8 offset=1
      local.get 3
      i32.const 4
      i32.add
    end
    local.set 4
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 8
        i32.shr_u
        local.tee 5
        i32.const 255
        i32.and
        local.tee 3
        i32.const 123
        i32.sub
        i32.const -58
        i32.lt_u
        br_if 0 (;@2;)
        local.get 3
        i32.const 91
        i32.sub
        i32.const 6
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        local.get 4
        i32.add
        local.get 5
        i32.store8
        local.get 4
        i32.const 1
        i32.add
        br 1 (;@1;)
      end
      local.get 1
      local.get 4
      i32.add
      local.tee 3
      i32.const 91
      i32.store8
      local.get 3
      i32.const 93
      i32.store8 offset=3
      local.get 3
      local.get 5
      i32.const 15
      i32.and
      i32.const 302816
      i32.add
      i32.load8_u
      i32.store8 offset=2
      local.get 3
      local.get 0
      i32.const 12
      i32.shr_u
      i32.const 15
      i32.and
      i32.const 302816
      i32.add
      i32.load8_u
      i32.store8 offset=1
      local.get 4
      i32.const 4
      i32.add
    end
    local.set 4
    local.get 1
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 255
        i32.and
        local.tee 3
        i32.const 123
        i32.sub
        i32.const -58
        i32.lt_u
        br_if 0 (;@2;)
        local.get 3
        i32.const 91
        i32.sub
        i32.const 6
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        local.get 4
        i32.add
        local.get 0
        i32.store8
        local.get 4
        i32.const 1
        i32.add
        br 1 (;@1;)
      end
      local.get 1
      local.get 4
      i32.add
      local.tee 3
      i32.const 91
      i32.store8
      local.get 3
      i32.const 93
      i32.store8 offset=3
      local.get 3
      local.get 0
      i32.const 15
      i32.and
      i32.const 302816
      i32.add
      i32.load8_u
      i32.store8 offset=2
      local.get 3
      local.get 0
      i32.const 4
      i32.shr_u
      i32.const 15
      i32.and
      i32.const 302816
      i32.add
      i32.load8_u
      i32.store8 offset=1
      local.get 4
      i32.const 4
      i32.add
    end
    local.tee 0
    i32.add
    local.set 3
    local.get 2
    i32.eqz
    if  ;; label = @1
      local.get 3
      i32.const 0
      i32.store8
      return
    end
    local.get 3
    i32.const 8250
    i32.store16 align=1
    local.get 2
    i32.const 2
    i32.add
    local.set 5
    local.get 2
    i32.const 1
    i32.add
    local.set 7
    local.get 0
    i32.const 2
    i32.add
    local.set 0
    i32.const 0
    local.set 4
    loop  ;; label = @1
      block  ;; label = @2
        local.get 2
        local.get 4
        i32.add
        i32.load8_u
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.add
        local.get 3
        i32.store8
        local.get 0
        i32.const 1
        i32.add
        local.set 3
        local.get 4
        local.get 7
        i32.add
        i32.load8_u
        local.tee 6
        i32.eqz
        if  ;; label = @3
          local.get 3
          local.set 0
          br 1 (;@2;)
        end
        local.get 1
        local.get 3
        i32.add
        local.get 6
        i32.store8
        local.get 0
        i32.const 2
        i32.add
        local.set 3
        local.get 4
        local.get 5
        i32.add
        i32.load8_u
        local.tee 6
        i32.eqz
        if  ;; label = @3
          local.get 3
          local.set 0
          br 1 (;@2;)
        end
        local.get 1
        local.get 3
        i32.add
        local.get 6
        i32.store8
        local.get 0
        i32.const 3
        i32.add
        local.set 0
        local.get 4
        i32.const 3
        i32.add
        local.tee 4
        i32.const 195
        i32.ne
        br_if 1 (;@1;)
      end
    end
    local.get 0
    local.get 1
    i32.add
    i32.const 0
    i32.store8)
  ;; Function 2078
  ;; Public source: crc32 | third_party/externals/freetype/src/gzip/ftgzip.c | match: exact
  (func $fn_2078 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 1
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    i32.const -1
    i32.xor
    local.set 3
    local.get 2
    i32.const 7
    i32.gt_u
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.load8_u
        local.get 3
        i32.xor
        i32.const 255
        i32.and
        i32.const 2
        i32.shl
        i32.const 167552
        i32.add
        i32.load
        local.get 3
        i32.const 8
        i32.shr_u
        i32.xor
        local.tee 0
        i32.const 8
        i32.shr_u
        local.get 1
        i32.load8_u offset=1
        local.get 0
        i32.xor
        i32.const 255
        i32.and
        i32.const 2
        i32.shl
        i32.const 167552
        i32.add
        i32.load
        i32.xor
        local.tee 0
        i32.const 8
        i32.shr_u
        local.get 1
        i32.load8_u offset=2
        local.get 0
        i32.xor
        i32.const 255
        i32.and
        i32.const 2
        i32.shl
        i32.const 167552
        i32.add
        i32.load
        i32.xor
        local.tee 0
        i32.const 8
        i32.shr_u
        local.get 1
        i32.load8_u offset=3
        local.get 0
        i32.xor
        i32.const 255
        i32.and
        i32.const 2
        i32.shl
        i32.const 167552
        i32.add
        i32.load
        i32.xor
        local.tee 0
        i32.const 8
        i32.shr_u
        local.get 1
        i32.load8_u offset=4
        local.get 0
        i32.xor
        i32.const 255
        i32.and
        i32.const 2
        i32.shl
        i32.const 167552
        i32.add
        i32.load
        i32.xor
        local.tee 0
        i32.const 8
        i32.shr_u
        local.get 1
        i32.load8_u offset=5
        local.get 0
        i32.xor
        i32.const 255
        i32.and
        i32.const 2
        i32.shl
        i32.const 167552
        i32.add
        i32.load
        i32.xor
        local.tee 0
        i32.const 8
        i32.shr_u
        local.get 1
        i32.load8_u offset=6
        local.get 0
        i32.xor
        i32.const 255
        i32.and
        i32.const 2
        i32.shl
        i32.const 167552
        i32.add
        i32.load
        i32.xor
        local.tee 0
        i32.const 8
        i32.shr_u
        local.get 1
        i32.load8_u offset=7
        local.get 0
        i32.xor
        i32.const 255
        i32.and
        i32.const 2
        i32.shl
        i32.const 167552
        i32.add
        i32.load
        i32.xor
        local.set 3
        local.get 1
        i32.const 8
        i32.add
        local.set 1
        local.get 2
        i32.const 8
        i32.sub
        local.tee 2
        i32.const 7
        i32.gt_u
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.and
      if (result i32)  ;; label = @2
        local.get 1
        i32.load8_u
        local.get 3
        i32.xor
        i32.const 255
        i32.and
        i32.const 2
        i32.shl
        i32.const 167552
        i32.add
        i32.load
        local.get 3
        i32.const 8
        i32.shr_u
        i32.xor
        local.set 3
        local.get 1
        i32.const 1
        i32.add
        local.set 1
        local.get 2
        i32.const 1
        i32.sub
      else
        local.get 2
      end
      local.set 0
      local.get 2
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 1
        i32.load8_u
        local.get 3
        i32.xor
        i32.const 255
        i32.and
        i32.const 2
        i32.shl
        i32.const 167552
        i32.add
        i32.load
        local.get 3
        i32.const 8
        i32.shr_u
        i32.xor
        local.tee 2
        local.get 1
        i32.load8_u offset=1
        i32.xor
        i32.const 255
        i32.and
        i32.const 2
        i32.shl
        i32.const 167552
        i32.add
        i32.load
        local.get 2
        i32.const 8
        i32.shr_u
        i32.xor
        local.set 3
        local.get 1
        i32.const 2
        i32.add
        local.set 1
        local.get 0
        i32.const 2
        i32.sub
        local.tee 0
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.const -1
    i32.xor)
  ;; Function 2079
  ;; Public source: ps_dimension_add_t1stem | third_party/externals/freetype/src/pshinter/pshinter.c | match: exact
  (func $fn_2079 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 1
    i32.const 21
    i32.sub
    local.get 1
    local.get 2
    i32.const -21
    i32.eq
    local.tee 12
    select
    local.set 9
    local.get 2
    i32.const 0
    local.get 2
    i32.const 0
    i32.gt_s
    select
    local.set 10
    local.get 0
    i32.load offset=8
    local.set 8
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load
        local.tee 5
        if  ;; label = @3
          local.get 8
          local.set 1
          loop  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load
              local.get 9
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=4
              local.get 10
              i32.ne
              br_if 0 (;@5;)
              local.get 7
              local.set 5
              br 3 (;@2;)
            end
            local.get 1
            i32.const 12
            i32.add
            local.set 1
            local.get 7
            i32.const 1
            i32.add
            local.tee 7
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 5
        i32.const 1
        i32.add
        local.tee 11
        local.get 0
        i32.load offset=4
        local.tee 1
        i32.gt_u
        if  ;; label = @3
          local.get 0
          local.get 3
          i32.const 12
          local.get 1
          local.get 5
          i32.const -8
          i32.and
          i32.const 8
          i32.add
          local.tee 1
          local.get 8
          local.get 6
          i32.const 4
          i32.add
          call $fn_276
          local.tee 8
          i32.store offset=8
          local.get 6
          i32.load offset=4
          local.tee 7
          br_if 2 (;@1;)
          local.get 0
          local.get 1
          i32.store offset=4
        end
        local.get 0
        local.get 11
        i32.store
        local.get 8
        local.get 11
        i32.const 12
        i32.mul
        i32.add
        local.tee 1
        i32.const 4
        i32.sub
        local.get 2
        i32.const 31
        i32.shr_s
        i32.const 3
        i32.const 1
        local.get 12
        select
        i32.and
        i32.store
        local.get 1
        i32.const 8
        i32.sub
        local.get 10
        i32.store
        local.get 1
        i32.const 12
        i32.sub
        local.get 9
        i32.store
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=12
        local.tee 1
        i32.eqz
        if  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=16
            if  ;; label = @5
              local.get 0
              i32.load offset=20
              local.set 1
              br 1 (;@4;)
            end
            local.get 6
            i32.const 0
            i32.store offset=8
            local.get 0
            local.get 3
            i32.const 16
            i32.const 0
            i32.const 8
            local.get 0
            i32.load offset=20
            local.get 6
            i32.const 8
            i32.add
            call $fn_365
            local.tee 1
            i32.store offset=20
            local.get 6
            i32.load offset=8
            local.tee 7
            br_if 3 (;@1;)
            local.get 0
            i32.const 8
            i32.store offset=16
          end
          local.get 1
          i32.const 0
          i32.store offset=12
          local.get 1
          i32.const 0
          i32.store
          block  ;; label = @4
            local.get 1
            i32.load offset=4
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const 3
            i32.shr_u
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=8
            i32.const 0
            local.get 2
            memory.fill
          end
          local.get 0
          i32.const 1
          i32.store offset=12
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=20
        local.get 1
        i32.const 4
        i32.shl
        i32.add
        i32.const 16
        i32.sub
        local.set 1
      end
      local.get 1
      i32.load
      local.get 5
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.load offset=4
        local.set 0
        local.get 6
        i32.const 0
        i32.store offset=12
        local.get 5
        i32.const 8
        i32.add
        i32.const 3
        i32.shr_u
        local.tee 2
        local.get 0
        i32.const 3
        i32.shr_u
        local.tee 0
        i32.gt_u
        if  ;; label = @3
          local.get 1
          local.get 3
          i32.const 1
          local.get 0
          local.get 2
          i32.const 7
          i32.add
          i32.const 1073741816
          i32.and
          local.tee 0
          local.get 1
          i32.load offset=8
          local.get 6
          i32.const 12
          i32.add
          call $fn_365
          i32.store offset=8
          local.get 6
          i32.load offset=12
          local.tee 7
          br_if 2 (;@1;)
          local.get 1
          local.get 0
          i32.const 3
          i32.shl
          i32.store offset=4
        end
        local.get 1
        local.get 5
        i32.const 1
        i32.add
        i32.store
      end
      local.get 1
      i32.load offset=8
      local.get 5
      i32.const 3
      i32.shr_u
      i32.add
      local.tee 0
      local.get 0
      i32.load8_u
      i32.const 128
      local.get 5
      i32.const 7
      i32.and
      i32.shr_u
      i32.or
      i32.store8
      i32.const 0
      local.set 7
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      local.get 5
      i32.store
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 7)
  ;; Function 2080
  ;; Public source: cf2_hintmap_insertHint | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  (func $fn_2080 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    i32.const 1
    local.set 8
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load
        i32.eqz
        if  ;; label = @3
          local.get 2
          local.set 1
          br 1 (;@2;)
        end
        local.get 2
        i32.load
        i32.eqz
        br_if 0 (;@2;)
        i32.const 0
        local.set 8
        local.get 2
        i32.load offset=8
        local.get 1
        i32.load offset=8
        i32.lt_s
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=20
        local.tee 3
        i32.eqz
        if  ;; label = @3
          br 1 (;@2;)
        end
        local.get 0
        i32.const 36
        i32.add
        local.set 7
        local.get 1
        i32.load offset=8
        local.set 4
        block  ;; label = @3
          loop  ;; label = @4
            local.get 7
            local.get 5
            i32.const 20
            i32.mul
            i32.add
            i32.load
            local.tee 6
            local.get 4
            i32.ge_s
            br_if 1 (;@3;)
            local.get 5
            i32.const 1
            i32.add
            local.tee 5
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.set 5
          br 1 (;@2;)
        end
        local.get 4
        local.get 6
        i32.eq
        br_if 1 (;@1;)
        local.get 8
        i32.eqz
        if  ;; label = @3
          local.get 6
          local.get 2
          i32.load offset=8
          i32.le_s
          br_if 2 (;@1;)
        end
        local.get 0
        local.get 5
        i32.const 20
        i32.mul
        i32.add
        i32.load8_u offset=28
        i32.const 8
        i32.and
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 4
        i32.load8_u offset=12
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load8_u
        i32.const 16
        i32.and
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=8
        local.set 3
        block (result i32)  ;; label = @3
          local.get 8
          i32.eqz
          if  ;; label = @4
            local.get 1
            local.get 4
            local.get 2
            i32.load offset=8
            local.get 3
            i32.sub
            i32.const 2
            i32.div_s
            local.get 3
            i32.add
            call $fn_1231
            local.tee 3
            local.get 0
            i64.load32_s offset=16
            local.get 2
            i32.load offset=8
            local.get 1
            i32.load offset=8
            i32.sub
            i32.const 2
            i32.div_s
            i64.extend_i32_s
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
            local.tee 4
            i32.sub
            i32.store offset=12
            local.get 3
            local.get 4
            i32.add
            local.set 6
            local.get 2
            br 1 (;@3;)
          end
          local.get 4
          local.get 3
          call $fn_1231
          local.set 6
          local.get 1
        end
        local.get 6
        i32.store offset=12
      end
      local.get 0
      i32.const 20
      i32.add
      local.set 10
      local.get 5
      if  ;; label = @2
        local.get 1
        i32.load offset=12
        local.get 10
        local.get 5
        i32.const 20
        i32.mul
        i32.add
        i32.load
        i32.lt_s
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        local.get 10
        i32.load
        local.tee 4
        local.get 5
        i32.le_u
        br_if 0 (;@2;)
        local.get 0
        local.get 5
        i32.const 20
        i32.mul
        i32.add
        i32.load offset=40
        local.set 3
        local.get 8
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.load offset=12
          local.get 3
          i32.le_s
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 1
        i32.load offset=12
        local.get 3
        i32.gt_s
        br_if 1 (;@1;)
      end
      local.get 4
      local.get 4
      i32.const 1
      i32.add
      local.tee 13
      local.get 8
      select
      local.tee 6
      i32.const 191
      i32.gt_u
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 4
        local.get 5
        i32.sub
        local.tee 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const 1
        i32.add
        local.set 9
        local.get 0
        i32.const 28
        i32.add
        local.set 11
        block  ;; label = @3
          local.get 7
          i32.const 1
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 4
            local.set 3
            br 1 (;@3;)
          end
          local.get 11
          local.get 6
          i32.const 20
          i32.mul
          i32.add
          local.tee 12
          local.get 11
          local.get 4
          i32.const 1
          i32.sub
          local.tee 3
          i32.const 20
          i32.mul
          i32.add
          local.tee 14
          v128.load align=4
          v128.store align=4
          local.get 12
          local.get 14
          i32.load offset=16
          i32.store offset=16
          local.get 6
          i32.const 1
          i32.sub
          local.set 6
          local.get 7
          i32.const 1
          i32.sub
          local.set 7
        end
        local.get 4
        local.get 9
        i32.eq
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 11
          local.get 6
          i32.const 20
          i32.mul
          i32.add
          local.tee 4
          local.get 3
          i32.const 20
          i32.mul
          local.get 11
          i32.add
          local.tee 9
          i32.const 20
          i32.sub
          local.tee 12
          v128.load align=4
          v128.store align=4
          local.get 4
          local.get 12
          i32.load offset=16
          i32.store offset=16
          local.get 4
          i32.const 20
          i32.sub
          local.tee 4
          local.get 9
          i32.const 40
          i32.sub
          local.tee 9
          i32.load offset=16
          i32.store offset=16
          local.get 4
          local.get 9
          v128.load align=4
          v128.store align=4
          local.get 6
          i32.const 2
          i32.sub
          local.set 6
          local.get 3
          i32.const 2
          i32.sub
          local.set 3
          local.get 7
          i32.const 2
          i32.sub
          local.tee 7
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.const 28
      i32.add
      local.get 5
      i32.const 20
      i32.mul
      i32.add
      local.tee 3
      local.get 1
      v128.load align=4
      v128.store align=4
      local.get 3
      local.get 1
      i32.load offset=16
      i32.store offset=16
      local.get 0
      local.get 13
      i32.store offset=20
      local.get 8
      br_if 0 (;@1;)
      local.get 3
      local.get 2
      i32.load offset=16
      i32.store offset=36
      local.get 3
      local.get 2
      v128.load align=4
      v128.store offset=20 align=4
      local.get 10
      local.get 10
      i32.load
      i32.const 1
      i32.add
      i32.store
    end)
  ;; Function 2081
  ;; Public source: cf2_hintmap_build | third_party/externals/freetype/src/psaux/psaux.c | match: close
  (func $fn_2081 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    i32.load
    local.set 13
    block  ;; label = @1
      local.get 5
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.tee 7
      i32.load8_u offset=12
      br_if 0 (;@1;)
      local.get 3
      i32.load
      local.set 11
      local.get 6
      i64.const 0
      i64.store offset=68 align=4
      local.get 6
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=52 align=4
      local.get 6
      local.get 11
      i32.store offset=48
      local.get 7
      local.get 1
      local.get 2
      local.get 6
      i32.const 48
      i32.add
      local.get 4
      i32.const 1
      call $fn_2081
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.load8_u offset=4
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=16
        local.get 1
        i32.load offset=16
        i32.add
        local.tee 2
        i32.const 97
        i32.ge_u
        if  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.load
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load
            br_if 0 (;@4;)
            local.get 1
            i32.const 18
            i32.store
          end
          local.get 13
          i32.load8_u offset=8
          i32.eqz
          br_if 2 (;@1;)
          local.get 3
          i32.load
          i32.const 0
          i32.store
          local.get 0
          i32.const 0
          i32.store8 offset=13
          br 2 (;@1;)
        end
        local.get 3
        local.get 2
        i32.store offset=8
        local.get 3
        i32.const 257
        i32.store16 offset=4
        local.get 3
        local.get 2
        i32.const 7
        i32.add
        i32.const 3
        i32.shr_u
        local.tee 7
        i32.store offset=12
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const 16
        i32.add
        local.set 11
        local.get 7
        if  ;; label = @3
          local.get 11
          i32.const 255
          local.get 7
          memory.fill
        end
        local.get 7
        local.get 11
        i32.add
        i32.const 1
        i32.sub
        local.tee 7
        local.get 7
        i32.load8_u
        i32.const -1
        i32.const 0
        local.get 2
        i32.sub
        i32.const 7
        i32.and
        i32.shl
        i32.and
        i32.store8
      end
      local.get 0
      i64.const 0
      i64.store offset=20 align=4
      local.get 6
      local.get 3
      i32.load offset=24
      i32.store offset=72
      local.get 6
      i32.const -64
      i32.sub
      local.tee 18
      local.get 3
      i64.load offset=16 align=4
      i64.store
      local.get 6
      local.get 3
      v128.load align=4
      v128.store offset=48 align=8
      local.get 1
      i32.load offset=16
      local.tee 20
      local.get 3
      i32.load offset=8
      i32.gt_u
      br_if 0 (;@1;)
      local.get 13
      i32.load8_u offset=249
      if  ;; label = @2
        local.get 6
        i32.const 0
        i32.store offset=40
        local.get 6
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=24 align=8
        local.get 0
        local.get 13
        i32.const 288
        i32.add
        local.get 6
        i32.const 24
        i32.add
        local.tee 2
        call $fn_2080
        local.get 0
        local.get 2
        local.get 13
        i32.const 268
        i32.add
        call $fn_2080
      end
      local.get 0
      i32.const 20
      i32.add
      local.set 21
      block  ;; label = @2
        block  ;; label = @3
          local.get 20
          if  ;; label = @4
            local.get 13
            i32.const 308
            i32.add
            local.set 22
            local.get 18
            local.set 11
            i32.const 128
            local.set 16
            i32.const 0
            local.set 7
            loop  ;; label = @5
              block  ;; label = @6
                local.get 16
                local.get 11
                i32.load8_u
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=16
                local.set 9
                local.get 6
                i32.const 0
                i32.store offset=40
                local.get 6
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=24 align=8
                block  ;; label = @7
                  local.get 7
                  local.tee 2
                  local.get 1
                  i32.load offset=16
                  i32.lt_u
                  local.tee 14
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 2
                  local.get 1
                  i32.load offset=4
                  local.tee 8
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 8
                  i32.load
                  br_if 0 (;@7;)
                  local.get 8
                  i32.const 130
                  i32.store
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=24
                    local.tee 15
                    local.get 1
                    i32.load offset=8
                    local.tee 17
                    local.get 2
                    i32.mul
                    i32.add
                    local.tee 2
                    i32.load offset=8
                    local.tee 10
                    local.get 2
                    i32.load offset=4
                    local.tee 12
                    i32.sub
                    local.tee 8
                    i32.const -1376256
                    i32.eq
                    if (result i32)  ;; label = @9
                      i32.const 1
                    else
                      local.get 8
                      i32.const -1310720
                      i32.eq
                      if  ;; label = @10
                        local.get 6
                        local.get 9
                        i32.store offset=40
                        local.get 6
                        local.get 4
                        i32.store offset=32
                        i32.const 0
                        local.set 12
                        local.get 6
                        i32.const 0
                        i32.store offset=24
                        local.get 6
                        local.get 7
                        i32.store offset=28
                        local.get 4
                        local.set 8
                        br 2 (;@8;)
                      end
                      local.get 10
                      local.get 12
                      local.get 8
                      i32.const 0
                      i32.lt_s
                      select
                      local.set 10
                      i32.const 4
                    end
                    local.set 12
                    local.get 6
                    local.get 9
                    i32.store offset=40
                    local.get 6
                    local.get 12
                    i32.store offset=24
                    local.get 6
                    local.get 7
                    i32.store offset=28
                    local.get 6
                    local.get 4
                    local.get 10
                    i32.add
                    local.tee 8
                    i32.store offset=32
                    local.get 2
                    i32.load8_u
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    i32.load offset=12
                    local.set 19
                    local.get 6
                    local.get 12
                    i32.const 16
                    i32.or
                    local.tee 12
                    i32.store offset=24
                    br 1 (;@7;)
                  end
                  local.get 8
                  i64.extend_i32_s
                  local.get 9
                  i64.extend_i32_s
                  i64.mul
                  local.tee 26
                  local.get 26
                  i64.const 63
                  i64.shr_s
                  i64.add
                  i64.const 32768
                  i64.add
                  i64.const 16
                  i64.shr_u
                  i32.wrap_i64
                  local.set 19
                end
                local.get 6
                local.get 19
                i32.store offset=36
                local.get 0
                i32.load offset=16
                local.set 9
                local.get 6
                i32.const 0
                i32.store offset=16
                local.get 6
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store align=8
                local.get 7
                local.set 2
                block  ;; label = @7
                  local.get 14
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 2
                  local.get 1
                  i32.load offset=4
                  local.tee 10
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 10
                  i32.load
                  br_if 0 (;@7;)
                  local.get 10
                  i32.const 130
                  i32.store
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 6
                    local.get 15
                    local.get 2
                    local.get 17
                    i32.mul
                    i32.add
                    local.tee 2
                    i32.load offset=8
                    local.tee 15
                    local.get 2
                    i32.load offset=4
                    local.tee 10
                    i32.sub
                    local.tee 14
                    i32.const -1310720
                    i32.eq
                    if (result i32)  ;; label = @9
                      i32.const 2
                    else
                      local.get 14
                      i32.const -1376256
                      i32.eq
                      if  ;; label = @10
                        local.get 6
                        local.get 9
                        i32.store offset=16
                        local.get 6
                        local.get 4
                        i32.store offset=8
                        i32.const 0
                        local.set 14
                        local.get 6
                        i32.const 0
                        i32.store
                        local.get 6
                        local.get 7
                        i32.store offset=4
                        local.get 4
                        local.set 10
                        br 2 (;@8;)
                      end
                      local.get 10
                      local.get 15
                      local.get 14
                      i32.const 0
                      i32.lt_s
                      select
                      local.set 10
                      i32.const 8
                    end
                    local.tee 14
                    i32.store
                    local.get 13
                    i32.load offset=232
                    local.set 15
                    local.get 6
                    local.get 9
                    i32.store offset=16
                    local.get 6
                    local.get 7
                    i32.store offset=4
                    local.get 6
                    local.get 4
                    local.get 10
                    i32.add
                    local.get 15
                    i32.const 1
                    i32.shl
                    i32.add
                    local.tee 10
                    i32.store offset=8
                    local.get 2
                    i32.load8_u
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    i32.load offset=16
                    local.set 15
                    local.get 6
                    local.get 14
                    i32.const 16
                    i32.or
                    local.tee 14
                    i32.store
                    br 1 (;@7;)
                  end
                  local.get 10
                  i64.extend_i32_s
                  local.get 9
                  i64.extend_i32_s
                  i64.mul
                  local.tee 26
                  local.get 26
                  i64.const 63
                  i64.shr_s
                  i64.add
                  i64.const 32768
                  i64.add
                  i64.const 16
                  i64.shr_u
                  i32.wrap_i64
                  local.set 15
                end
                local.get 6
                local.get 15
                i32.store offset=12
                block  ;; label = @7
                  local.get 12
                  local.get 14
                  i32.or
                  i32.const 16
                  i32.and
                  br_if 0 (;@7;)
                  local.get 13
                  i32.load offset=244
                  local.tee 23
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 13
                  i32.load offset=260
                  local.set 17
                  local.get 14
                  i32.const 10
                  i32.and
                  local.set 9
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 12
                        i32.const 5
                        i32.and
                        i32.eqz
                        if  ;; label = @11
                          i32.const 0
                          local.set 2
                          local.get 9
                          i32.eqz
                          br_if 5 (;@6;)
                          loop  ;; label = @12
                            block  ;; label = @13
                              local.get 22
                              local.get 2
                              i32.const 20
                              i32.mul
                              i32.add
                              local.tee 9
                              i32.load8_u offset=16
                              br_if 0 (;@13;)
                              local.get 9
                              i32.load
                              local.tee 24
                              local.get 17
                              i32.sub
                              local.get 10
                              i32.gt_s
                              br_if 0 (;@13;)
                              local.get 10
                              local.get 9
                              i32.load offset=4
                              local.get 17
                              i32.add
                              i32.le_s
                              br_if 3 (;@10;)
                            end
                            local.get 2
                            i32.const 1
                            i32.add
                            local.tee 2
                            local.get 23
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          br 5 (;@6;)
                        end
                        i32.const 0
                        local.set 2
                        local.get 9
                        i32.eqz
                        if  ;; label = @11
                          loop  ;; label = @12
                            block  ;; label = @13
                              local.get 22
                              local.get 2
                              i32.const 20
                              i32.mul
                              i32.add
                              local.tee 9
                              i32.load8_u offset=16
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 9
                              i32.load
                              local.get 17
                              i32.sub
                              local.get 8
                              i32.gt_s
                              br_if 0 (;@13;)
                              local.get 8
                              local.get 9
                              i32.load offset=4
                              local.tee 24
                              local.get 17
                              i32.add
                              i32.le_s
                              br_if 4 (;@9;)
                            end
                            local.get 2
                            i32.const 1
                            i32.add
                            local.tee 2
                            local.get 23
                            i32.ne
                            br_if 0 (;@12;)
                            br 6 (;@6;)
                          end
                          unreachable
                        end
                        loop  ;; label = @11
                          local.get 22
                          local.get 2
                          i32.const 20
                          i32.mul
                          i32.add
                          local.tee 9
                          i32.load
                          local.tee 24
                          local.get 17
                          i32.sub
                          local.set 25
                          block  ;; label = @12
                            local.get 9
                            i32.load8_u offset=16
                            if  ;; label = @13
                              local.get 8
                              local.get 25
                              i32.lt_s
                              br_if 1 (;@12;)
                              local.get 8
                              local.get 9
                              i32.load offset=4
                              local.tee 24
                              local.get 17
                              i32.add
                              i32.gt_s
                              br_if 1 (;@12;)
                              br 4 (;@9;)
                            end
                            local.get 10
                            local.get 25
                            i32.lt_s
                            br_if 0 (;@12;)
                            local.get 10
                            local.get 9
                            i32.load offset=4
                            local.get 17
                            i32.add
                            i32.le_s
                            br_if 2 (;@10;)
                          end
                          local.get 23
                          local.get 2
                          i32.const 1
                          i32.add
                          local.tee 2
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        br 4 (;@6;)
                      end
                      block (result i32)  ;; label = @10
                        local.get 13
                        i32.load8_u offset=248
                        if  ;; label = @11
                          local.get 9
                          i32.load offset=12
                          br 1 (;@10;)
                        end
                        local.get 15
                        i32.const 32768
                        i32.add
                        i32.const -65536
                        i32.and
                        local.tee 2
                        local.get 13
                        i32.load offset=256
                        local.get 10
                        local.get 24
                        i32.sub
                        i32.gt_s
                        br_if 0 (;@10;)
                        drop
                        local.get 2
                        local.get 9
                        i32.load offset=12
                        i32.const 65536
                        i32.add
                        local.tee 8
                        local.get 2
                        local.get 8
                        i32.gt_s
                        select
                      end
                      local.get 15
                      i32.sub
                      local.set 2
                      local.get 12
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 6
                      local.get 12
                      i32.const 16
                      i32.or
                      i32.store offset=24
                      local.get 6
                      local.get 2
                      local.get 19
                      i32.add
                      i32.store offset=36
                      br 1 (;@8;)
                    end
                    block (result i32)  ;; label = @9
                      local.get 13
                      i32.load8_u offset=248
                      if  ;; label = @10
                        local.get 9
                        i32.load offset=12
                        br 1 (;@9;)
                      end
                      local.get 19
                      i32.const 32768
                      i32.add
                      i32.const -65536
                      i32.and
                      local.tee 2
                      local.get 13
                      i32.load offset=256
                      local.get 24
                      local.get 8
                      i32.sub
                      i32.gt_s
                      br_if 0 (;@9;)
                      drop
                      local.get 2
                      local.get 9
                      i32.load offset=12
                      i32.const 65536
                      i32.sub
                      local.tee 8
                      local.get 2
                      local.get 8
                      i32.lt_s
                      select
                    end
                    local.set 2
                    local.get 6
                    local.get 12
                    i32.const 16
                    i32.or
                    i32.store offset=24
                    local.get 6
                    local.get 2
                    i32.store offset=36
                    local.get 14
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 2
                    local.get 19
                    i32.sub
                    local.set 2
                  end
                  local.get 6
                  local.get 14
                  i32.const 16
                  i32.or
                  i32.store
                  local.get 6
                  local.get 2
                  local.get 15
                  i32.add
                  i32.store offset=12
                end
                local.get 0
                local.get 6
                i32.const 24
                i32.add
                local.get 6
                call $fn_2080
                local.get 11
                local.get 11
                i32.load8_u
                local.get 16
                i32.const -1
                i32.xor
                i32.and
                i32.store8
              end
              i32.const 128
              local.get 16
              i32.const 1
              i32.shr_u
              i32.const 127
              i32.and
              local.get 7
              i32.const 7
              i32.and
              i32.const 7
              i32.eq
              local.tee 2
              select
              local.set 16
              local.get 2
              local.get 11
              i32.add
              local.set 11
              local.get 7
              i32.const 1
              i32.add
              local.tee 7
              local.get 20
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 5
            br_if 1 (;@3;)
            i32.const 128
            local.set 9
            i32.const 0
            local.set 2
            loop  ;; label = @5
              local.get 9
              local.get 18
              i32.load8_u
              i32.and
              if  ;; label = @6
                local.get 0
                i32.load offset=16
                local.set 11
                local.get 6
                i32.const 0
                i32.store offset=40
                local.get 6
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=24 align=8
                local.get 2
                local.set 7
                block  ;; label = @7
                  local.get 2
                  local.get 1
                  i32.load offset=16
                  i32.lt_u
                  local.tee 12
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 7
                  local.get 1
                  i32.load offset=4
                  local.tee 8
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 8
                  i32.load
                  br_if 0 (;@7;)
                  local.get 8
                  i32.const 130
                  i32.store
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=24
                    local.tee 14
                    local.get 1
                    i32.load offset=8
                    local.tee 15
                    local.get 7
                    i32.mul
                    i32.add
                    local.tee 8
                    i32.load offset=8
                    local.tee 7
                    local.get 8
                    i32.load offset=4
                    local.tee 16
                    i32.sub
                    local.tee 10
                    i32.const -1376256
                    i32.eq
                    if (result i32)  ;; label = @9
                      i32.const 1
                    else
                      local.get 10
                      i32.const -1310720
                      i32.eq
                      if  ;; label = @10
                        local.get 6
                        local.get 11
                        i32.store offset=40
                        local.get 6
                        local.get 4
                        i32.store offset=32
                        local.get 6
                        i32.const 0
                        i32.store offset=24
                        local.get 6
                        local.get 2
                        i32.store offset=28
                        local.get 4
                        local.set 7
                        br 2 (;@8;)
                      end
                      local.get 7
                      local.get 16
                      local.get 10
                      i32.const 0
                      i32.lt_s
                      select
                      local.set 7
                      i32.const 4
                    end
                    local.set 16
                    local.get 6
                    local.get 11
                    i32.store offset=40
                    local.get 6
                    local.get 16
                    i32.store offset=24
                    local.get 6
                    local.get 2
                    i32.store offset=28
                    local.get 6
                    local.get 4
                    local.get 7
                    i32.add
                    local.tee 7
                    i32.store offset=32
                    local.get 8
                    i32.load8_u
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 8
                    i32.load offset=12
                    local.set 7
                    local.get 6
                    local.get 16
                    i32.const 16
                    i32.or
                    i32.store offset=24
                    local.get 6
                    local.get 7
                    i32.store offset=36
                    br 1 (;@7;)
                  end
                  local.get 6
                  local.get 7
                  i64.extend_i32_s
                  local.get 11
                  i64.extend_i32_s
                  i64.mul
                  local.tee 26
                  local.get 26
                  i64.const 63
                  i64.shr_s
                  i64.add
                  i64.const 32768
                  i64.add
                  i64.const 16
                  i64.shr_u
                  i64.store32 offset=36
                end
                local.get 0
                i32.load offset=16
                local.set 11
                local.get 6
                i32.const 0
                i32.store offset=16
                local.get 6
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store align=8
                local.get 2
                local.set 7
                block  ;; label = @7
                  local.get 12
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 7
                  local.get 1
                  i32.load offset=4
                  local.tee 8
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 8
                  i32.load
                  br_if 0 (;@7;)
                  local.get 8
                  i32.const 130
                  i32.store
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 6
                    local.get 14
                    local.get 7
                    local.get 15
                    i32.mul
                    i32.add
                    local.tee 10
                    i32.load offset=8
                    local.tee 12
                    local.get 10
                    i32.load offset=4
                    local.tee 7
                    i32.sub
                    local.tee 8
                    i32.const -1310720
                    i32.eq
                    if (result i32)  ;; label = @9
                      i32.const 2
                    else
                      local.get 8
                      i32.const -1376256
                      i32.eq
                      if  ;; label = @10
                        local.get 6
                        local.get 11
                        i32.store offset=16
                        local.get 6
                        local.get 4
                        i32.store offset=8
                        local.get 6
                        i32.const 0
                        i32.store
                        local.get 6
                        local.get 2
                        i32.store offset=4
                        local.get 4
                        local.set 7
                        br 2 (;@8;)
                      end
                      local.get 7
                      local.get 12
                      local.get 8
                      i32.const 0
                      i32.lt_s
                      select
                      local.set 7
                      i32.const 8
                    end
                    local.tee 8
                    i32.store
                    local.get 13
                    i32.load offset=232
                    local.set 12
                    local.get 6
                    local.get 11
                    i32.store offset=16
                    local.get 6
                    local.get 2
                    i32.store offset=4
                    local.get 6
                    local.get 4
                    local.get 7
                    i32.add
                    local.get 12
                    i32.const 1
                    i32.shl
                    i32.add
                    local.tee 7
                    i32.store offset=8
                    local.get 10
                    i32.load8_u
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 10
                    i32.load offset=16
                    local.set 7
                    local.get 6
                    local.get 8
                    i32.const 16
                    i32.or
                    i32.store
                    local.get 6
                    local.get 7
                    i32.store offset=12
                    br 1 (;@7;)
                  end
                  local.get 6
                  local.get 7
                  i64.extend_i32_s
                  local.get 11
                  i64.extend_i32_s
                  i64.mul
                  local.tee 26
                  local.get 26
                  i64.const 63
                  i64.shr_s
                  i64.add
                  i64.const 32768
                  i64.add
                  i64.const 16
                  i64.shr_u
                  i64.store32 offset=12
                end
                local.get 0
                local.get 6
                i32.const 24
                i32.add
                local.get 6
                call $fn_2080
              end
              i32.const 128
              local.get 9
              i32.const 1
              i32.shr_u
              i32.const 127
              i32.and
              local.get 2
              i32.const 7
              i32.and
              i32.const 7
              i32.eq
              local.tee 7
              select
              local.set 9
              local.get 7
              local.get 18
              i32.add
              local.set 18
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              local.get 20
              i32.ne
              br_if 0 (;@5;)
            end
            br 2 (;@2;)
          end
          local.get 5
          i32.eqz
          br_if 1 (;@2;)
        end
        block  ;; label = @3
          local.get 21
          i32.load
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=36
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          i32.const 20
          i32.mul
          i32.add
          i32.load offset=16
          i32.const 0
          i32.ge_s
          br_if 1 (;@2;)
        end
        local.get 6
        i32.const 0
        i32.store offset=36
        local.get 6
        i64.const 0
        i64.store offset=28 align=4
        local.get 6
        i32.const 49
        i32.store offset=24
        local.get 0
        i32.load offset=16
        local.set 2
        local.get 6
        i32.const 0
        i32.store offset=16
        local.get 6
        local.get 2
        i32.store offset=40
        local.get 6
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=8
        local.get 0
        local.get 6
        i32.const 24
        i32.add
        local.get 6
        call $fn_2080
      end
      local.get 0
      i32.load offset=8
      i32.const 0
      i32.store offset=16
      block  ;; label = @2
        local.get 0
        i32.load offset=20
        local.tee 8
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 8
        i32.add
        local.set 15
        local.get 0
        i32.const 60
        i32.add
        local.set 20
        local.get 0
        i32.const 28
        i32.add
        local.set 13
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 13
          local.get 2
          i32.const 1
          i32.add
          local.tee 7
          local.get 2
          local.get 13
          local.get 2
          i32.const 20
          i32.mul
          local.tee 14
          i32.add
          local.tee 10
          i32.load
          local.tee 4
          i32.const 12
          i32.and
          local.tee 16
          select
          local.tee 17
          i32.const 20
          i32.mul
          local.tee 22
          i32.add
          local.set 18
          block  ;; label = @4
            local.get 4
            i32.const 16
            i32.and
            br_if 0 (;@4;)
            i32.const 65536
            local.get 10
            i32.load offset=12
            local.tee 12
            i32.const 65535
            i32.and
            local.tee 11
            i32.sub
            local.tee 4
            i32.const 65536
            local.get 18
            i32.load offset=12
            local.tee 19
            i32.const 65535
            i32.and
            local.tee 9
            i32.sub
            local.tee 23
            local.get 4
            local.get 23
            i32.lt_u
            select
            i32.const 0
            local.get 9
            select
            i32.const 0
            local.get 11
            select
            local.set 4
            i32.const 0
            local.get 11
            local.get 9
            local.get 9
            local.get 11
            i32.gt_u
            select
            local.tee 9
            i32.sub
            local.set 11
            block  ;; label = @5
              block  ;; label = @6
                local.get 8
                i32.const 1
                i32.sub
                local.get 17
                i32.gt_u
                if  ;; label = @7
                  local.get 20
                  local.get 22
                  i32.add
                  i32.load
                  local.get 4
                  local.get 19
                  i32.add
                  i32.const 32768
                  i32.add
                  i32.lt_s
                  br_if 1 (;@6;)
                end
                block  ;; label = @7
                  local.get 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 14
                  local.get 21
                  i32.add
                  i32.load
                  local.get 12
                  local.get 9
                  i32.sub
                  i32.const 32768
                  i32.sub
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 4
                  local.set 11
                  br 2 (;@5;)
                end
                local.get 11
                local.get 4
                local.get 4
                local.get 9
                i32.gt_u
                select
                local.set 11
                br 1 (;@5;)
              end
              block  ;; label = @6
                local.get 2
                if  ;; label = @7
                  i32.const 0
                  local.set 8
                  local.get 14
                  local.get 21
                  i32.add
                  i32.load
                  local.get 12
                  local.get 9
                  i32.sub
                  i32.const 32768
                  i32.sub
                  i32.gt_s
                  br_if 1 (;@6;)
                end
                local.get 11
                local.set 8
                local.get 4
                local.get 9
                i32.ge_u
                br_if 1 (;@5;)
              end
              local.get 18
              i32.load8_u offset=20
              i32.const 16
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 6
                local.get 17
                i32.store offset=24
                local.get 6
                local.get 4
                local.get 8
                i32.sub
                i32.store offset=28
                local.get 15
                i32.load
                local.get 6
                i32.const 24
                i32.add
                call $fn_5633
              end
              local.get 8
              local.set 11
            end
            local.get 10
            local.get 11
            local.get 12
            i32.add
            i32.store offset=12
            local.get 16
            i32.eqz
            br_if 0 (;@4;)
            local.get 18
            local.get 11
            local.get 19
            i32.add
            i32.store offset=12
          end
          block  ;; label = @4
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 10
            i32.load offset=8
            local.tee 11
            local.get 10
            i32.const 20
            i32.sub
            local.tee 4
            i32.load offset=8
            local.tee 8
            i32.eq
            br_if 0 (;@4;)
            local.get 4
            local.get 10
            i32.load offset=12
            local.get 4
            i32.load offset=12
            i32.sub
            local.get 11
            local.get 8
            i32.sub
            call $fn_295
            i32.store offset=16
          end
          local.get 16
          if (result i32)  ;; label = @4
            local.get 18
            i32.load offset=8
            local.tee 2
            local.get 10
            i32.load offset=8
            local.tee 4
            i32.ne
            if  ;; label = @5
              local.get 10
              local.get 18
              i32.load offset=12
              local.get 10
              i32.load offset=12
              i32.sub
              local.get 2
              local.get 4
              i32.sub
              call $fn_295
              i32.store offset=16
            end
            local.get 7
          else
            local.get 2
          end
          i32.const 1
          i32.add
          local.tee 2
          local.get 21
          i32.load
          local.tee 8
          i32.lt_u
          br_if 0 (;@3;)
        end
        local.get 15
        i32.load
        local.tee 2
        i32.load offset=16
        local.tee 9
        if  ;; label = @3
          local.get 2
          i32.load offset=8
          local.set 4
          local.get 2
          i32.load offset=24
          local.set 7
          loop  ;; label = @4
            block  ;; label = @5
              local.get 13
              local.get 7
              local.get 9
              i32.const 1
              i32.sub
              local.tee 9
              local.get 4
              i32.mul
              i32.add
              local.tee 11
              i32.load
              i32.const 20
              i32.mul
              i32.add
              local.tee 2
              i32.load offset=32
              local.get 11
              i32.load offset=4
              local.tee 11
              local.get 2
              i32.load offset=12
              i32.add
              local.tee 10
              i32.const 32768
              i32.add
              i32.lt_s
              br_if 0 (;@5;)
              local.get 2
              local.get 10
              i32.store offset=12
              local.get 2
              i32.load8_u
              i32.const 12
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.const 8
              i32.sub
              local.tee 2
              local.get 2
              i32.load
              local.get 11
              i32.add
              i32.store
            end
            local.get 9
            br_if 0 (;@4;)
          end
        end
        local.get 5
        br_if 0 (;@2;)
        local.get 8
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 28
        i32.add
        local.set 11
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 11
          local.get 2
          i32.const 20
          i32.mul
          i32.add
          local.tee 4
          i32.load
          local.tee 7
          i32.const 32
          i32.and
          i32.eqz
          if  ;; label = @4
            block  ;; label = @5
              local.get 4
              i32.load offset=4
              local.tee 10
              local.get 1
              i32.load offset=16
              i32.lt_u
              br_if 0 (;@5;)
              i32.const 0
              local.set 10
              local.get 1
              i32.load offset=4
              local.tee 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              i32.load
              br_if 0 (;@5;)
              local.get 5
              i32.const 130
              i32.store
              local.get 4
              i32.load
              local.set 7
            end
            local.get 1
            i32.load offset=24
            local.get 1
            i32.load offset=8
            local.get 10
            i32.mul
            i32.add
            local.tee 5
            i32.const 16
            i32.const 12
            local.get 7
            i32.const 10
            i32.and
            select
            i32.add
            local.get 4
            i32.load offset=12
            i32.store
            local.get 5
            i32.const 1
            i32.store8
            local.get 21
            i32.load
            local.set 8
          end
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 8
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.const 1
      i32.store8 offset=12
      local.get 3
      i32.const 0
      i32.store8 offset=5
    end
    local.get 6
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 2082
  ;; Public source: cf2_glyphpath_pushPrevElem | third_party/externals/freetype/src/psaux/psaux.c | match: close
  (func $fn_2082 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i64 i64 i64 i64 i64 i64 i64 i64 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 14
    global.set 0
    local.get 0
    i32.const 11756
    i32.add
    local.get 0
    i32.const 11772
    i32.add
    local.get 0
    i32.load offset=11744
    i32.const 2
    i32.eq
    local.tee 15
    select
    local.tee 21
    i32.load offset=4
    local.set 18
    local.get 2
    i32.load offset=4
    local.set 17
    i32.const 1
    local.set 22
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 11756
        i32.const 11772
        local.get 15
        select
        i32.add
        local.tee 23
        i32.load
        local.tee 19
        local.get 2
        i32.load
        local.tee 20
        i32.ne
        br_if 0 (;@2;)
        local.get 17
        local.get 18
        i32.ne
        br_if 0 (;@2;)
        i32.const 0
        local.set 15
        br 1 (;@1;)
      end
      local.get 4
      local.get 17
      i32.sub
      i32.const 16
      i32.add
      i32.const 5
      i32.shr_s
      i64.extend_i32_s
      local.tee 6
      local.get 19
      local.get 0
      i32.const 11748
      i32.const 11764
      local.get 15
      select
      i32.add
      local.tee 19
      i32.load
      local.tee 24
      i32.sub
      i32.const 16
      i32.add
      i32.const 5
      i32.shr_s
      i64.extend_i32_s
      i64.mul
      local.tee 7
      local.get 7
      i64.const 63
      i64.shr_s
      i64.add
      i64.const 32768
      i64.add
      i64.const 16
      i64.shr_u
      i32.wrap_i64
      local.tee 25
      local.get 3
      local.get 20
      i32.sub
      i32.const 16
      i32.add
      i32.const 5
      i32.shr_s
      i64.extend_i32_s
      local.tee 7
      local.get 18
      local.get 0
      i32.const 11748
      i32.add
      local.get 0
      i32.const 11764
      i32.add
      local.get 15
      select
      local.tee 15
      i32.load offset=4
      local.tee 18
      i32.sub
      i32.const 16
      i32.add
      i32.const 5
      i32.shr_s
      i64.extend_i32_s
      i64.mul
      local.tee 8
      local.get 8
      i64.const 63
      i64.shr_s
      i64.add
      i64.const 32768
      i64.add
      i64.const 16
      i64.shr_u
      i32.wrap_i64
      local.tee 26
      i32.eq
      if  ;; label = @2
        i32.const 0
        local.set 15
        br 1 (;@1;)
      end
      local.get 6
      local.get 20
      local.get 24
      i32.sub
      i32.const 16
      i32.add
      i32.const 5
      i32.shr_s
      i64.extend_i32_s
      i64.mul
      local.tee 6
      local.get 6
      i64.const 63
      i64.shr_s
      i64.add
      i64.const 32768
      i64.add
      i64.const 16
      i64.shr_u
      i32.wrap_i64
      local.get 17
      local.get 18
      i32.sub
      i32.const 16
      i32.add
      i32.const 5
      i32.shr_s
      i64.extend_i32_s
      local.get 7
      i64.mul
      local.tee 6
      local.get 6
      i64.const 63
      i64.shr_s
      i64.add
      i64.const 32768
      i64.add
      i64.const 16
      i64.shr_u
      i32.wrap_i64
      i32.sub
      local.get 25
      local.get 26
      i32.sub
      call $fn_295
      i64.extend_i32_s
      local.tee 6
      local.get 21
      i32.load offset=4
      local.tee 20
      local.get 15
      i32.load offset=4
      local.tee 17
      i32.sub
      i64.extend_i32_s
      i64.mul
      local.tee 7
      local.get 7
      i64.const 63
      i64.shr_s
      i64.add
      i64.const 32768
      i64.add
      i64.const 16
      i64.shr_u
      i32.wrap_i64
      local.set 18
      local.get 19
      i32.load
      local.tee 16
      local.get 23
      i32.load
      local.tee 21
      local.get 16
      i32.sub
      i64.extend_i32_s
      local.get 6
      i64.mul
      local.tee 6
      local.get 6
      i64.const 63
      i64.shr_s
      i64.add
      i64.const 32768
      i64.add
      i64.const 16
      i64.shr_u
      i32.wrap_i64
      local.tee 19
      i32.add
      local.set 15
      local.get 16
      local.get 21
      i32.eq
      if  ;; label = @2
        local.get 16
        local.get 15
        local.get 0
        i32.load offset=11696
        local.get 19
        local.get 19
        i32.const 31
        i32.shr_s
        local.tee 15
        i32.xor
        local.get 15
        i32.sub
        i32.gt_s
        select
        local.set 15
      end
      local.get 17
      local.get 18
      i32.add
      local.set 16
      local.get 17
      local.get 20
      i32.eq
      if  ;; label = @2
        local.get 17
        local.get 16
        local.get 0
        i32.load offset=11696
        local.get 18
        local.get 18
        i32.const 31
        i32.shr_s
        local.tee 16
        i32.xor
        local.get 16
        i32.sub
        i32.gt_s
        select
        local.set 16
      end
      local.get 3
      local.get 2
      i32.load
      local.tee 17
      i32.eq
      if  ;; label = @2
        local.get 3
        local.get 15
        local.get 0
        i32.load offset=11696
        local.get 15
        local.get 3
        i32.sub
        local.tee 3
        local.get 3
        i32.const 31
        i32.shr_s
        local.tee 3
        i32.xor
        local.get 3
        i32.sub
        i32.gt_s
        select
        local.set 15
      end
      local.get 4
      local.get 2
      i32.load offset=4
      local.tee 3
      i32.eq
      if  ;; label = @2
        local.get 4
        local.get 16
        local.get 0
        i32.load offset=11696
        local.get 16
        local.get 4
        i32.sub
        local.tee 4
        local.get 4
        i32.const 31
        i32.shr_s
        local.tee 4
        i32.xor
        local.get 4
        i32.sub
        i32.gt_s
        select
        local.set 16
      end
      local.get 0
      i32.load offset=11692
      local.tee 4
      local.get 15
      local.get 17
      local.get 21
      i32.add
      i32.const -2
      i32.div_s
      i32.add
      local.tee 17
      local.get 17
      i32.const 31
      i32.shr_s
      local.tee 17
      i32.xor
      local.get 17
      i32.sub
      i32.lt_s
      br_if 0 (;@1;)
      local.get 16
      local.get 3
      local.get 20
      i32.add
      i32.const -2
      i32.div_s
      i32.add
      local.tee 3
      local.get 3
      i32.const 31
      i32.shr_s
      local.tee 3
      i32.xor
      local.get 3
      i32.sub
      local.get 4
      i32.gt_s
      br_if 0 (;@1;)
      local.get 23
      local.get 15
      i64.extend_i32_u
      local.get 16
      i64.extend_i32_u
      i64.const 32
      i64.shl
      i64.or
      i64.store align=4
      i32.const 0
      local.set 22
    end
    local.get 14
    local.get 0
    i64.load offset=11724 align=4
    local.tee 6
    i64.store offset=8
    block  ;; label = @1
      local.get 0
      block (result i64)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=11744
            i32.const 2
            i32.sub
            br_table 0 (;@4;) 3 (;@1;) 1 (;@3;) 3 (;@1;)
          end
          local.get 14
          i32.const 2
          i32.store offset=40
          local.get 0
          i64.load32_s offset=11756
          local.set 7
          local.get 0
          i64.load32_s offset=11640
          local.set 8
          local.get 0
          i64.load32_s offset=11644
          local.set 9
          local.get 0
          i32.const 3876
          i32.add
          local.get 1
          local.get 5
          select
          local.get 0
          i32.load offset=11760
          local.tee 4
          call $fn_1231
          local.set 17
          local.get 0
          i32.load offset=11652
          local.set 18
          local.get 0
          i32.load
          local.tee 3
          i64.load32_s offset=72
          local.set 10
          local.get 3
          i64.load32_s offset=64
          local.set 11
          local.get 14
          local.get 17
          i64.extend_i32_s
          local.tee 12
          local.get 3
          i64.load32_s offset=76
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
          local.get 0
          i32.load offset=11656
          local.get 9
          local.get 4
          i64.extend_i32_s
          i64.mul
          local.tee 9
          local.get 9
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          local.get 7
          local.get 8
          i64.mul
          local.tee 7
          local.get 7
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i64.add
          i64.extend32_s
          local.tee 7
          local.get 3
          i64.load32_s offset=68
          i64.mul
          local.tee 8
          local.get 8
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i32.wrap_i64
          i32.add
          i32.add
          local.tee 3
          i32.store offset=20
          local.get 14
          local.get 7
          local.get 11
          i64.mul
          local.tee 7
          local.get 7
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i32.wrap_i64
          local.get 18
          local.get 10
          local.get 12
          i64.mul
          local.tee 7
          local.get 7
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i32.wrap_i64
          i32.add
          i32.add
          local.tee 4
          i32.store offset=16
          local.get 6
          i32.wrap_i64
          local.get 4
          i32.eq
          local.get 3
          local.get 6
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          i32.eq
          i32.and
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=4
          local.tee 3
          local.get 14
          i32.const 8
          i32.add
          local.get 3
          i32.load offset=4
          call_indirect (type 2)
          local.get 14
          i64.load offset=16
          br 1 (;@2;)
        end
        local.get 14
        i32.const 4
        i32.store offset=40
        local.get 0
        i64.load32_s offset=11756
        local.set 6
        local.get 0
        i64.load32_s offset=11640
        local.set 7
        local.get 0
        i64.load32_s offset=11644
        local.set 8
        local.get 1
        local.get 0
        i32.load offset=11760
        local.tee 4
        call $fn_1231
        local.set 3
        local.get 14
        local.get 0
        i32.load offset=11652
        local.get 3
        i64.extend_i32_s
        local.tee 9
        local.get 0
        i32.load
        local.tee 3
        i64.load32_s offset=72
        i64.mul
        local.tee 10
        local.get 10
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        i32.add
        local.get 8
        local.get 4
        i64.extend_i32_s
        i64.mul
        local.tee 8
        local.get 8
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        local.get 6
        local.get 7
        i64.mul
        local.tee 6
        local.get 6
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i64.add
        i64.extend32_s
        local.tee 6
        local.get 3
        i64.load32_s offset=64
        i64.mul
        local.tee 7
        local.get 7
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        i32.add
        i32.store offset=16
        local.get 14
        local.get 3
        i64.load32_s offset=76
        local.get 9
        i64.mul
        local.tee 7
        local.get 7
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        local.get 0
        i32.load offset=11656
        local.get 6
        local.get 3
        i64.load32_s offset=68
        i64.mul
        local.tee 6
        local.get 6
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        i32.add
        i32.add
        i32.store offset=20
        local.get 0
        i64.load32_s offset=11764
        local.set 6
        local.get 0
        i64.load32_s offset=11640
        local.set 7
        local.get 0
        i64.load32_s offset=11644
        local.set 8
        local.get 1
        local.get 0
        i32.load offset=11768
        local.tee 4
        call $fn_1231
        local.set 3
        local.get 14
        local.get 0
        i32.load offset=11652
        local.get 3
        i64.extend_i32_s
        local.tee 9
        local.get 0
        i32.load
        local.tee 3
        i64.load32_s offset=72
        i64.mul
        local.tee 10
        local.get 10
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        i32.add
        local.get 8
        local.get 4
        i64.extend_i32_s
        i64.mul
        local.tee 8
        local.get 8
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        local.get 6
        local.get 7
        i64.mul
        local.tee 6
        local.get 6
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i64.add
        i64.extend32_s
        local.tee 6
        local.get 3
        i64.load32_s offset=64
        i64.mul
        local.tee 7
        local.get 7
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        i32.add
        i32.store offset=24
        local.get 14
        local.get 3
        i64.load32_s offset=76
        local.get 9
        i64.mul
        local.tee 7
        local.get 7
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        local.get 0
        i32.load offset=11656
        local.get 6
        local.get 3
        i64.load32_s offset=68
        i64.mul
        local.tee 6
        local.get 6
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        i32.add
        i32.add
        i32.store offset=28
        local.get 0
        i64.load32_s offset=11772
        local.set 6
        local.get 0
        i64.load32_s offset=11640
        local.set 7
        local.get 0
        i64.load32_s offset=11644
        local.set 8
        local.get 1
        local.get 0
        i32.load offset=11776
        local.tee 4
        call $fn_1231
        local.set 3
        local.get 14
        local.get 0
        i32.load offset=11652
        local.get 3
        i64.extend_i32_s
        local.tee 9
        local.get 0
        i32.load
        local.tee 3
        i64.load32_s offset=72
        i64.mul
        local.tee 10
        local.get 10
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        i32.add
        local.get 8
        local.get 4
        i64.extend_i32_s
        i64.mul
        local.tee 8
        local.get 8
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        local.get 6
        local.get 7
        i64.mul
        local.tee 6
        local.get 6
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i64.add
        i64.extend32_s
        local.tee 6
        local.get 3
        i64.load32_s offset=64
        i64.mul
        local.tee 7
        local.get 7
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        i32.add
        i32.store offset=32
        local.get 14
        local.get 3
        i64.load32_s offset=76
        local.get 9
        i64.mul
        local.tee 7
        local.get 7
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        local.get 0
        i32.load offset=11656
        local.get 6
        local.get 3
        i64.load32_s offset=68
        i64.mul
        local.tee 6
        local.get 6
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        i32.add
        i32.add
        i32.store offset=36
        local.get 0
        i32.load offset=4
        local.tee 3
        local.get 14
        i32.const 8
        i32.add
        local.get 3
        i32.load offset=12
        call_indirect (type 2)
        local.get 14
        i64.load offset=32
      end
      i64.store offset=11724 align=4
    end
    block  ;; label = @1
      local.get 5
      local.get 22
      i32.or
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i64.load32_s
      local.set 6
      local.get 0
      i64.load32_s offset=11640
      local.set 7
      local.get 0
      i64.load32_s offset=11644
      local.set 8
      local.get 0
      i32.const 3876
      i32.add
      local.get 1
      local.get 5
      select
      local.get 2
      i32.load offset=4
      local.tee 3
      call $fn_1231
      local.set 4
      local.get 0
      i32.load offset=11652
      local.set 5
      local.get 0
      i32.load
      local.tee 1
      i64.load32_s offset=72
      local.set 9
      local.get 1
      i64.load32_s offset=64
      local.set 10
      local.get 14
      local.get 4
      i64.extend_i32_s
      local.tee 11
      local.get 1
      i64.load32_s offset=76
      i64.mul
      local.tee 12
      local.get 12
      i64.const 63
      i64.shr_s
      i64.add
      i64.const 32768
      i64.add
      i64.const 16
      i64.shr_u
      i32.wrap_i64
      local.get 0
      i32.load offset=11656
      local.get 8
      local.get 3
      i64.extend_i32_s
      i64.mul
      local.tee 8
      local.get 8
      i64.const 63
      i64.shr_s
      i64.add
      i64.const 32768
      i64.add
      i64.const 16
      i64.shr_u
      local.get 6
      local.get 7
      i64.mul
      local.tee 6
      local.get 6
      i64.const 63
      i64.shr_s
      i64.add
      i64.const 32768
      i64.add
      i64.const 16
      i64.shr_u
      i64.add
      i64.extend32_s
      local.tee 6
      local.get 1
      i64.load32_s offset=68
      i64.mul
      local.tee 7
      local.get 7
      i64.const 63
      i64.shr_s
      i64.add
      i64.const 32768
      i64.add
      i64.const 16
      i64.shr_u
      i32.wrap_i64
      i32.add
      i32.add
      local.tee 1
      i32.store offset=20
      local.get 14
      local.get 6
      local.get 10
      i64.mul
      local.tee 6
      local.get 6
      i64.const 63
      i64.shr_s
      i64.add
      i64.const 32768
      i64.add
      i64.const 16
      i64.shr_u
      i32.wrap_i64
      local.get 5
      local.get 9
      local.get 11
      i64.mul
      local.tee 6
      local.get 6
      i64.const 63
      i64.shr_s
      i64.add
      i64.const 32768
      i64.add
      i64.const 16
      i64.shr_u
      i32.wrap_i64
      i32.add
      i32.add
      local.tee 3
      i32.store offset=16
      local.get 0
      i32.load offset=11724
      local.get 3
      i32.eq
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.load offset=11728
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 14
      i32.const 2
      i32.store offset=40
      local.get 14
      local.get 0
      i64.load offset=11724 align=4
      i64.store offset=8
      local.get 0
      i32.load offset=4
      local.tee 1
      local.get 14
      i32.const 8
      i32.add
      local.get 1
      i32.load offset=4
      call_indirect (type 2)
      local.get 0
      local.get 14
      i64.load offset=16
      i64.store offset=11724 align=4
    end
    local.get 22
    i32.eqz
    if  ;; label = @1
      local.get 2
      local.get 15
      i64.extend_i32_u
      local.get 16
      i64.extend_i32_u
      i64.const 32
      i64.shl
      i64.or
      i64.store align=4
    end
    local.get 14
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 2083
  ;; Public source: afm_stream_read_one | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  (func $fn_2083 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    call $fn_1233
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 3
      i32.const 1
      i32.sub
      local.set 2
      local.get 0
      i32.load offset=8
      local.set 5
      block  ;; label = @2
        block  ;; label = @3
          loop  ;; label = @4
            i32.const 3
            local.set 1
            local.get 3
            local.tee 4
            local.get 5
            i32.ge_u
            br_if 2 (;@2;)
            local.get 0
            local.get 4
            i32.const 1
            i32.add
            local.tee 3
            i32.store
            block  ;; label = @5
              local.get 4
              i32.load8_u
              i32.const 9
              i32.sub
              br_table 4 (;@1;) 0 (;@5;) 1 (;@4;) 1 (;@4;) 0 (;@5;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 3 (;@2;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 4 (;@1;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 2 (;@3;) 1 (;@4;)
            end
          end
          i32.const 2
          local.set 1
          br 1 (;@2;)
        end
        i32.const 1
        local.set 1
      end
      local.get 0
      local.get 1
      i32.store offset=12
    end
    local.get 2)
  ;; Function 2084
  ;; Public source: skia_private::TArray<float, true>::operator=(skia_private::TArray<float, true>&&) | src/core/SkPathBuilder.cpp (shared by several files) | match: exact
  (func $fn_2084 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    local.get 1
    i32.ne
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=4
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=8
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load8_u offset=8
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 0
            i32.load
            call $free_if_nonzero_208
          end
          local.get 1
          i32.load
          local.set 2
          local.get 1
          i32.const 0
          i32.store
          local.get 0
          local.get 2
          i32.store
          local.get 0
          local.get 0
          i32.load offset=8
          i32.const 1
          i32.and
          local.get 1
          i32.load offset=8
          i32.const -2
          i32.and
          i32.or
          i32.store offset=8
          local.get 1
          local.get 1
          i32.load offset=8
          i32.const 1
          i32.and
          i32.store offset=8
          local.get 0
          local.get 0
          i32.load offset=8
          i32.const 1
          i32.or
          i32.store offset=8
          local.get 0
          local.get 1
          i32.load offset=4
          i32.store offset=4
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.load offset=4
        local.tee 2
        local.get 0
        i32.load offset=8
        i32.const 1
        i32.shr_u
        i32.gt_s
        if (result i32)  ;; label = @3
          local.get 2
          i32.const 1073741824
          i32.ge_u
          if  ;; label = @4
            call $fn_230
            local.get 0
            i32.load offset=4
            local.set 4
          end
          local.get 3
          i64.const 1073741823
          i64.store offset=24
          local.get 3
          i32.const 4
          i32.store offset=16
          local.get 3
          i32.const 8
          i32.add
          local.get 3
          i32.const 16
          i32.add
          local.get 2
          local.get 4
          i32.add
          f64.const 0x1p+0 (;=1;)
          call $fn_220
          local.get 3
          i32.load offset=12
          local.set 5
          local.get 3
          i32.load offset=8
          local.set 2
          block  ;; label = @4
            local.get 0
            i32.load offset=4
            i32.const 2
            i32.shl
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            local.get 0
            i32.load
            local.get 4
            memory.copy
          end
          local.get 0
          i32.load8_u offset=8
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 0
            i32.load
            call $free_if_nonzero_208
          end
          local.get 0
          local.get 2
          i32.store
          local.get 0
          local.get 5
          i32.const 1
          i32.shr_u
          i32.const 1
          i32.or
          i32.store offset=8
          local.get 1
          i32.load offset=4
        else
          local.get 2
        end
        i32.store offset=4
        local.get 1
        i32.load offset=4
        i32.const 2
        i32.shl
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.get 1
        i32.load
        local.get 2
        memory.copy
      end
      local.get 1
      i32.const 0
      i32.store offset=4
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 2085
  ;; Public source: tt_var_done_item_variation_store | third_party/externals/freetype/src/truetype/truetype.c | match: exact
  ;; Initial table slot: 1561
  (func $fn_2085 (type 2) (param i32 i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=100
    local.set 0
    local.get 1
    i32.load offset=4
    local.tee 2
    if  ;; label = @1
      local.get 1
      i32.load
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          local.get 3
          i32.const 20
          i32.mul
          local.tee 4
          i32.add
          i32.load offset=8
          local.tee 2
          if  ;; label = @4
            local.get 0
            local.get 2
            local.get 0
            i32.load offset=8
            call_indirect (type 2)
          end
          local.get 1
          i32.load offset=4
          local.get 4
          i32.add
          local.tee 2
          i32.const 0
          i32.store offset=8
          local.get 2
          i32.load offset=12
          local.tee 2
          if  ;; label = @4
            local.get 0
            local.get 2
            local.get 0
            i32.load offset=8
            call_indirect (type 2)
          end
          local.get 1
          i32.load offset=4
          local.tee 2
          local.get 4
          i32.add
          i32.const 0
          i32.store offset=12
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 1
          i32.load
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 2
      if  ;; label = @2
        local.get 0
        local.get 2
        local.get 0
        i32.load offset=8
        call_indirect (type 2)
      end
      local.get 1
      i32.const 0
      i32.store offset=4
    end
    local.get 1
    i32.load offset=16
    local.tee 2
    if  ;; label = @1
      local.get 1
      i32.load offset=12
      if  ;; label = @2
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 2
          local.get 3
          i32.const 2
          i32.shl
          local.tee 4
          i32.add
          i32.load
          local.tee 2
          if  ;; label = @4
            local.get 0
            local.get 2
            local.get 0
            i32.load offset=8
            call_indirect (type 2)
          end
          local.get 1
          i32.load offset=16
          local.tee 2
          local.get 4
          i32.add
          i32.const 0
          i32.store
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 1
          i32.load offset=12
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 2
      if  ;; label = @2
        local.get 0
        local.get 2
        local.get 0
        i32.load offset=8
        call_indirect (type 2)
      end
      local.get 1
      i32.const 0
      i32.store offset=16
    end
    local.get 1
    i32.load offset=20
    local.tee 2
    if  ;; label = @1
      local.get 0
      local.get 2
      local.get 0
      i32.load offset=8
      call_indirect (type 2)
    end
    local.get 1
    i32.const 0
    i32.store offset=20
    local.get 1
    i32.load offset=24
    local.tee 2
    if  ;; label = @1
      local.get 0
      local.get 2
      local.get 0
      i32.load offset=8
      call_indirect (type 2)
    end
    local.get 1
    i32.const 0
    i32.store offset=24)
  ;; Function 2086
  ;; Public source: tt_var_get_item_delta | third_party/externals/freetype/src/truetype/truetype.c | match: close
  ;; Initial table slot: 1560
  (func $fn_2086 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 13
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=776
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=8
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 65535
      i32.eq
      local.get 3
      i32.const 65535
      i32.eq
      i32.and
      br_if 0 (;@1;)
      local.get 2
      local.get 1
      i32.load
      i32.ge_u
      br_if 0 (;@1;)
      local.get 3
      local.get 1
      i32.load offset=4
      local.get 2
      i32.const 20
      i32.mul
      i32.add
      local.tee 11
      i32.load
      i32.ge_u
      br_if 0 (;@1;)
      local.get 11
      i32.load offset=4
      local.tee 17
      i32.eqz
      br_if 0 (;@1;)
      local.get 11
      i32.load8_u offset=18
      local.set 14
      local.get 11
      i32.load16_u offset=16
      local.set 18
      local.get 11
      i32.load offset=12
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=20
            local.tee 10
            if  ;; label = @5
              local.get 1
              i32.load16_u offset=8
              local.tee 2
              i32.eqz
              br_if 3 (;@2;)
              local.get 1
              i32.load offset=24
              local.set 5
              loop  ;; label = @6
                local.get 5
                local.get 4
                i32.const 2
                i32.shl
                local.tee 6
                i32.add
                i32.load
                local.get 6
                local.get 7
                i32.add
                i32.load
                i32.eq
                if  ;; label = @7
                  local.get 2
                  local.get 4
                  i32.const 1
                  i32.add
                  local.tee 4
                  i32.ne
                  br_if 1 (;@6;)
                  br 5 (;@2;)
                end
              end
              local.get 13
              i32.const 0
              i32.store offset=12
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=100
            local.set 2
            local.get 13
            i32.const 0
            i32.store offset=12
            local.get 1
            local.get 2
            i32.const 4
            i32.const 0
            local.get 1
            i32.load offset=12
            i32.const 0
            local.get 13
            i32.const 12
            i32.add
            local.tee 5
            call $fn_276
            local.tee 10
            i32.store offset=20
            local.get 13
            i32.load offset=12
            i32.eqz
            if  ;; label = @5
              local.get 1
              local.get 2
              i32.const 4
              i32.const 0
              local.get 1
              i32.load16_u offset=8
              i32.const 0
              local.get 5
              call $fn_276
              i32.store offset=24
              local.get 1
              i32.load offset=20
              local.set 10
              local.get 13
              i32.load offset=12
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 10
            if  ;; label = @5
              local.get 2
              local.get 10
              local.get 2
              i32.load offset=8
              call_indirect (type 2)
            end
            i32.const 0
            local.set 10
            local.get 1
            i32.const 0
            i32.store offset=20
            local.get 1
            i32.load offset=24
            local.tee 5
            if  ;; label = @5
              local.get 2
              local.get 5
              local.get 2
              i32.load offset=8
              call_indirect (type 2)
            end
            local.get 1
            i32.const 0
            i32.store offset=24
            br 1 (;@3;)
          end
          local.get 10
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 10
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 1
            i32.load offset=12
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load16_u offset=8
            local.tee 2
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 2
              local.get 4
              i32.const 4
              i32.ge_u
              if  ;; label = @6
                local.get 4
                i32.const -4
                i32.and
                local.set 2
                i32.const 0
                local.set 5
                loop  ;; label = @7
                  local.get 10
                  local.get 5
                  i32.const 2
                  i32.shl
                  i32.add
                  v128.const i32x4 0x00010000 0x00010000 0x00010000 0x00010000
                  v128.store align=4
                  local.get 5
                  i32.const 4
                  i32.add
                  local.tee 5
                  local.get 2
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 2
                local.get 4
                i32.eq
                br_if 2 (;@4;)
              end
              loop  ;; label = @6
                local.get 10
                local.get 2
                i32.const 2
                i32.shl
                i32.add
                i32.const 65536
                i32.store
                local.get 2
                i32.const 1
                i32.add
                local.tee 2
                local.get 4
                i32.ne
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            loop  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.const 65535
                i32.and
                local.tee 20
                i32.eqz
                if  ;; label = @7
                  i32.const 65536
                  local.set 5
                  br 1 (;@6;)
                end
                local.get 1
                i32.load offset=16
                local.get 8
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.set 4
                i32.const 65536
                local.set 5
                i32.const 0
                local.set 2
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 5
                    local.set 6
                    block  ;; label = @9
                      local.get 4
                      i32.load offset=4
                      local.tee 12
                      local.get 7
                      local.get 2
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.tee 9
                      i32.eq
                      br_if 0 (;@9;)
                      local.get 12
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 0
                      local.set 5
                      local.get 9
                      local.get 4
                      i32.load
                      local.tee 15
                      i32.le_s
                      br_if 1 (;@8;)
                      local.get 4
                      i32.load offset=8
                      local.tee 16
                      local.get 9
                      i32.le_s
                      br_if 1 (;@8;)
                      local.get 9
                      local.get 12
                      i32.lt_s
                      if  ;; label = @10
                        local.get 6
                        local.get 9
                        local.get 15
                        i32.sub
                        local.get 12
                        local.get 15
                        i32.sub
                        call $fn_400
                        local.set 5
                        br 1 (;@9;)
                      end
                      local.get 6
                      local.get 16
                      local.get 9
                      i32.sub
                      local.get 16
                      local.get 12
                      i32.sub
                      call $fn_400
                      local.set 5
                    end
                    local.get 4
                    i32.const 12
                    i32.add
                    local.set 4
                    local.get 2
                    i32.const 1
                    i32.add
                    local.tee 2
                    local.get 20
                    i32.ne
                    br_if 1 (;@7;)
                  end
                end
                local.get 1
                i32.load offset=12
                local.set 4
              end
              local.get 10
              local.get 8
              i32.const 2
              i32.shl
              i32.add
              local.get 5
              i32.store
              local.get 8
              i32.const 1
              i32.add
              local.tee 8
              local.get 4
              i32.ge_u
              br_if 1 (;@4;)
              local.get 1
              i32.load16_u offset=8
              local.set 2
              br 0 (;@5;)
            end
            unreachable
          end
          local.get 1
          i32.load16_u offset=8
          local.tee 8
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=24
          local.set 2
          i32.const 0
          local.set 6
          i32.const 0
          local.set 5
          block  ;; label = @4
            local.get 8
            i32.const 4
            i32.lt_u
            br_if 0 (;@4;)
            local.get 2
            local.get 7
            i32.sub
            i32.const 16
            i32.lt_u
            br_if 0 (;@4;)
            local.get 8
            i32.const 65532
            i32.and
            local.set 5
            i32.const 0
            local.set 4
            loop  ;; label = @5
              local.get 2
              local.get 4
              i32.const 2
              i32.shl
              local.tee 9
              i32.add
              local.get 7
              local.get 9
              i32.add
              v128.load align=4
              v128.store align=4
              local.get 4
              i32.const 4
              i32.add
              local.tee 4
              local.get 5
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 5
            local.get 8
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 5
          local.set 4
          local.get 8
          i32.const 3
          i32.and
          local.tee 9
          if  ;; label = @4
            loop  ;; label = @5
              local.get 2
              local.get 4
              i32.const 2
              i32.shl
              local.tee 12
              i32.add
              local.get 7
              local.get 12
              i32.add
              i32.load
              i32.store
              local.get 4
              i32.const 1
              i32.add
              local.set 4
              local.get 6
              i32.const 1
              i32.add
              local.tee 6
              local.get 9
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 5
          local.get 8
          i32.sub
          i32.const -4
          i32.gt_u
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 2
            local.get 4
            i32.const 2
            i32.shl
            local.tee 5
            i32.add
            local.get 5
            local.get 7
            i32.add
            i32.load
            i32.store
            local.get 2
            local.get 5
            i32.const 4
            i32.add
            local.tee 6
            i32.add
            local.get 6
            local.get 7
            i32.add
            i32.load
            i32.store
            local.get 2
            local.get 5
            i32.const 8
            i32.add
            local.tee 6
            i32.add
            local.get 6
            local.get 7
            i32.add
            i32.load
            i32.store
            local.get 2
            local.get 5
            i32.const 12
            i32.add
            local.tee 5
            i32.add
            local.get 5
            local.get 7
            i32.add
            i32.load
            i32.store
            local.get 4
            i32.const 4
            i32.add
            local.tee 4
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 11
        i32.load offset=4
        br_if 0 (;@2;)
        i32.const 0
        local.set 4
        br 1 (;@1;)
      end
      i32.const 2
      i32.const 1
      local.get 14
      select
      local.set 15
      local.get 17
      local.get 18
      i32.add
      local.get 14
      i32.const 0
      i32.ne
      i32.shl
      local.get 3
      i32.mul
      i32.add
      local.set 3
      i32.const 0
      local.set 5
      i32.const 0
      local.set 8
      loop  ;; label = @2
        local.get 11
        i32.load offset=8
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.set 2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 10
                if  ;; label = @7
                  local.get 10
                  local.get 2
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.set 6
                  br 1 (;@6;)
                end
                local.get 1
                i32.load16_u offset=8
                local.tee 16
                i32.eqz
                if  ;; label = @7
                  i32.const 65536
                  local.set 6
                  br 2 (;@5;)
                end
                local.get 0
                i32.load offset=776
                i32.load offset=8
                local.set 17
                local.get 1
                i32.load offset=16
                local.get 2
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.set 4
                i32.const 65536
                local.set 6
                i32.const 0
                local.set 2
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    i32.load offset=4
                    local.tee 9
                    local.get 17
                    local.get 2
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.tee 7
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 9
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 7
                    local.get 4
                    i32.load
                    local.tee 12
                    i32.le_s
                    br_if 4 (;@4;)
                    local.get 4
                    i32.load offset=8
                    local.tee 14
                    local.get 7
                    i32.le_s
                    br_if 4 (;@4;)
                    local.get 7
                    local.get 9
                    i32.lt_s
                    if  ;; label = @9
                      local.get 6
                      local.get 7
                      local.get 12
                      i32.sub
                      local.get 9
                      local.get 12
                      i32.sub
                      call $fn_400
                      local.set 6
                      br 1 (;@8;)
                    end
                    local.get 6
                    local.get 14
                    local.get 7
                    i32.sub
                    local.get 14
                    local.get 9
                    i32.sub
                    call $fn_400
                    local.set 6
                  end
                  local.get 4
                  i32.const 12
                  i32.add
                  local.set 4
                  local.get 2
                  i32.const 1
                  i32.add
                  local.tee 2
                  local.get 16
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 6
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 11
            i32.load16_u offset=16
            local.set 4
            local.get 3
            i32.load8_u
            local.set 2
            block (result i32)  ;; label = @5
              local.get 11
              i32.load8_u offset=18
              if  ;; label = @6
                local.get 3
                i32.load8_u offset=1
                local.set 7
                local.get 4
                local.get 5
                i32.gt_u
                if  ;; label = @7
                  local.get 3
                  i32.load8_u offset=3
                  local.get 7
                  i32.const 16
                  i32.shl
                  local.get 2
                  i32.const 24
                  i32.shl
                  i32.or
                  local.get 3
                  i32.load8_u offset=2
                  i32.const 8
                  i32.shl
                  i32.or
                  i32.or
                  local.set 4
                  local.get 3
                  i32.const 4
                  i32.add
                  br 2 (;@5;)
                end
                local.get 2
                i32.const 8
                i32.shl
                local.get 7
                i32.or
                i32.extend16_s
                local.set 4
                local.get 3
                i32.const 2
                i32.add
                br 1 (;@5;)
              end
              local.get 4
              local.get 5
              i32.gt_u
              if  ;; label = @6
                local.get 3
                i32.load8_u offset=1
                local.get 2
                i32.const 8
                i32.shl
                i32.or
                i32.extend16_s
                local.set 4
                local.get 3
                i32.const 2
                i32.add
                br 1 (;@5;)
              end
              local.get 2
              i32.extend8_s
              local.set 4
              local.get 3
              i32.const 1
              i32.add
            end
            local.set 3
            local.get 4
            local.get 6
            i32.mul
            local.get 8
            i32.add
            local.set 8
            br 1 (;@3;)
          end
          local.get 3
          local.get 15
          local.get 5
          local.get 11
          i32.load16_u offset=16
          i32.lt_u
          i32.shl
          i32.add
          local.set 3
        end
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 11
        i32.load offset=4
        i32.lt_u
        br_if 0 (;@2;)
      end
      local.get 8
      i32.const 32768
      i32.add
      i32.const 16
      i32.shr_s
      local.set 4
    end
    local.get 13
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 2087
  ;; Public source: af_latin_compute_stem_width | third_party/externals/freetype/src/autofit/autofit.c | match: exact
  (func $fn_2087 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.const 4
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.const 516
      i32.mul
      i32.add
      i32.const 48
      i32.add
      local.tee 8
      i32.load8_u offset=212
      br_if 0 (;@1;)
      local.get 3
      local.get 3
      i32.const 31
      i32.shr_s
      local.tee 7
      i32.xor
      local.get 7
      i32.sub
      local.set 7
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            if  ;; label = @5
              local.get 0
              i32.const 2
              i32.and
              br_if 1 (;@4;)
              local.get 6
              i32.const 2
              i32.and
              i32.eqz
              br_if 2 (;@3;)
              local.get 7
              i32.const 192
              i32.ge_u
              br_if 2 (;@3;)
              local.get 7
              local.set 5
              br 3 (;@2;)
            end
            local.get 0
            i32.const 1
            i32.and
            i32.eqz
            br_if 1 (;@3;)
          end
          block (result i32)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    local.get 8
                    i32.load offset=8
                    local.tee 1
                    if  ;; label = @9
                      local.get 1
                      i32.const 1
                      i32.and
                      local.set 12
                      local.get 8
                      i32.const 16
                      i32.add
                      local.set 8
                      local.get 1
                      i32.const 1
                      i32.ne
                      br_if 1 (;@8;)
                      i32.const 98
                      local.set 1
                      local.get 7
                      local.set 6
                      i32.const 0
                      br 2 (;@7;)
                    end
                    local.get 7
                    i32.const 32
                    i32.add
                    i32.const 2147483584
                    i32.and
                    local.set 1
                    local.get 7
                    local.set 6
                    br 2 (;@6;)
                  end
                  local.get 8
                  i32.const 12
                  i32.add
                  local.set 13
                  local.get 1
                  i32.const -2
                  i32.and
                  local.set 14
                  i32.const 98
                  local.set 1
                  i32.const 0
                  local.set 5
                  local.get 7
                  local.set 6
                  i32.const 0
                  local.set 4
                  loop  ;; label = @8
                    local.get 7
                    local.get 13
                    local.get 5
                    i32.const 12
                    i32.mul
                    local.tee 11
                    i32.add
                    i32.load
                    local.tee 15
                    i32.sub
                    local.tee 9
                    local.get 9
                    i32.const 31
                    i32.shr_s
                    local.tee 9
                    i32.xor
                    local.get 9
                    i32.sub
                    local.tee 9
                    local.get 7
                    local.get 8
                    local.get 11
                    i32.add
                    i32.load
                    local.tee 11
                    i32.sub
                    local.tee 10
                    local.get 10
                    i32.const 31
                    i32.shr_s
                    local.tee 10
                    i32.xor
                    local.get 10
                    i32.sub
                    local.tee 10
                    local.get 1
                    local.get 1
                    local.get 10
                    i32.gt_u
                    local.tee 10
                    select
                    local.tee 1
                    local.get 1
                    local.get 9
                    i32.gt_u
                    local.tee 9
                    select
                    local.set 1
                    local.get 15
                    local.get 11
                    local.get 6
                    local.get 10
                    select
                    local.get 9
                    select
                    local.set 6
                    local.get 5
                    i32.const 2
                    i32.add
                    local.set 5
                    local.get 4
                    i32.const 2
                    i32.add
                    local.tee 4
                    local.get 14
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 5
                  i32.const 12
                  i32.mul
                end
                local.set 5
                local.get 12
                if  ;; label = @7
                  local.get 5
                  local.get 8
                  i32.add
                  i32.load
                  local.tee 4
                  local.get 6
                  local.get 1
                  local.get 7
                  local.get 4
                  i32.sub
                  local.tee 1
                  local.get 1
                  i32.const 31
                  i32.shr_s
                  local.tee 1
                  i32.xor
                  local.get 1
                  i32.sub
                  i32.gt_u
                  select
                  local.set 6
                end
                local.get 6
                i32.const 32
                i32.add
                i32.const -64
                i32.and
                local.set 1
                local.get 6
                local.get 7
                i32.gt_s
                br_if 1 (;@5;)
              end
              local.get 6
              local.get 7
              local.get 7
              local.get 1
              i32.const 48
              i32.or
              i32.lt_s
              select
              br 1 (;@4;)
            end
            local.get 6
            local.get 7
            local.get 7
            local.get 1
            i32.const 48
            i32.sub
            i32.gt_s
            select
          end
          local.set 1
          local.get 2
          if  ;; label = @4
            i32.const 64
            local.set 5
            local.get 1
            i32.const 64
            i32.lt_s
            br_if 2 (;@2;)
            local.get 1
            i32.const 16
            i32.add
            i32.const 2147483584
            i32.and
            local.set 5
            br 2 (;@2;)
          end
          local.get 0
          i32.const 8
          i32.and
          if  ;; label = @4
            i32.const 64
            local.set 5
            local.get 1
            i32.const 64
            i32.lt_s
            br_if 2 (;@2;)
            local.get 1
            i32.const 32
            i32.add
            i32.const 2147483584
            i32.and
            local.set 5
            br 2 (;@2;)
          end
          local.get 1
          i32.const 47
          i32.le_s
          if  ;; label = @4
            local.get 1
            i32.const -64
            i32.sub
            i32.const 1
            i32.shr_s
            local.set 5
            br 2 (;@2;)
          end
          local.get 1
          i32.const 127
          i32.le_u
          if  ;; label = @4
            local.get 1
            i32.const 22
            i32.add
            i32.const 192
            i32.and
            local.tee 5
            local.get 7
            i32.sub
            local.tee 0
            local.get 0
            i32.const 31
            i32.shr_s
            local.tee 0
            i32.xor
            local.get 0
            i32.sub
            i32.const 16
            i32.lt_u
            br_if 2 (;@2;)
            local.get 7
            i32.const 47
            i32.gt_u
            if  ;; label = @5
              local.get 7
              local.set 5
              br 3 (;@2;)
            end
            local.get 7
            i32.const 1
            i32.shr_u
            i32.const 32
            i32.or
            local.set 5
            br 2 (;@2;)
          end
          local.get 1
          i32.const 32
          i32.add
          i32.const 2147483584
          i32.and
          local.set 5
          br 1 (;@2;)
        end
        i32.const 64
        local.get 7
        local.get 7
        i32.const 80
        i32.lt_u
        select
        i32.const 56
        local.get 7
        local.get 7
        i32.const 56
        i32.le_u
        select
        local.get 5
        i32.const 1
        i32.and
        select
        local.set 5
        local.get 8
        i32.load offset=8
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        local.get 8
        i32.load offset=16
        local.tee 0
        i32.sub
        local.tee 2
        local.get 2
        i32.const 31
        i32.shr_s
        local.tee 2
        i32.xor
        local.get 2
        i32.sub
        i32.const 39
        i32.le_u
        if  ;; label = @3
          i32.const 48
          local.get 0
          local.get 0
          i32.const 48
          i32.le_s
          select
          local.set 5
          br 1 (;@2;)
        end
        local.get 5
        i32.const 191
        i32.le_u
        if  ;; label = @3
          local.get 5
          i32.const 63
          i32.and
          local.tee 0
          i32.const 10
          i32.lt_u
          br_if 1 (;@2;)
          local.get 5
          i32.const 192
          i32.and
          local.set 1
          local.get 0
          i32.const 31
          i32.le_u
          if  ;; label = @4
            local.get 1
            i32.const 10
            i32.or
            local.set 5
            br 2 (;@2;)
          end
          local.get 1
          i32.const 54
          i32.or
          local.get 5
          local.get 0
          i32.const 54
          i32.lt_u
          select
          local.set 5
          br 1 (;@2;)
        end
        i32.const 0
        local.set 0
        block  ;; label = @3
          local.get 3
          i32.const 0
          i32.gt_s
          local.get 4
          i32.const 0
          i32.gt_s
          i32.and
          i32.eqz
          local.get 3
          local.get 4
          i32.and
          i32.const 0
          i32.ge_s
          i32.and
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=4
          i32.load offset=88
          i32.load16_u offset=12
          local.tee 1
          i32.const 10
          i32.ge_u
          if  ;; label = @4
            local.get 1
            i32.const 29
            i32.gt_u
            br_if 1 (;@3;)
            local.get 4
            i32.const 30
            local.get 1
            i32.sub
            i32.const 65535
            i32.and
            i32.mul
            i32.const 20
            i32.div_s
            local.set 4
          end
          local.get 4
          local.get 4
          i32.const 31
          i32.shr_s
          local.tee 0
          i32.xor
          local.get 0
          i32.sub
          local.set 0
        end
        local.get 5
        local.get 0
        i32.sub
        i32.const 32
        i32.add
        i32.const -64
        i32.and
        local.set 5
      end
      i32.const 0
      local.get 5
      i32.sub
      local.get 5
      local.get 3
      i32.const 0
      i32.lt_s
      select
      local.set 3
    end
    local.get 3)
  ;; Function 2088
  ;; Public source: af_latin_hints_link_segments | third_party/externals/freetype/src/autofit/autofit.c | match: close
  (func $fn_2088 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 3
    i32.const 1348
    i32.mul
    i32.add
    local.tee 4
    local.set 7
    i32.const 0
    local.set 3
    local.get 4
    i32.load offset=60
    local.tee 4
    if  ;; label = @1
      local.get 4
      local.get 7
      i32.load offset=52
      i32.const 44
      i32.mul
      i32.add
      local.set 3
    end
    local.get 1
    if  ;; label = @1
      local.get 2
      local.get 1
      i32.const 12
      i32.mul
      i32.add
      i32.const 12
      i32.sub
      i32.load
      local.set 8
    end
    local.get 0
    i32.load offset=2756
    i32.load offset=44
    local.tee 0
    i32.const 256
    i32.div_s
    local.set 1
    local.get 3
    local.get 4
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 6000
      i32.mul
      i32.const 2048
      i32.div_s
      local.set 10
      i32.const 1
      local.get 1
      local.get 0
      i32.const 255
      i32.add
      i32.const 511
      i32.lt_u
      select
      local.set 11
      local.get 7
      i32.load offset=76
      local.set 7
      block  ;; label = @2
        local.get 8
        i32.eqz
        if  ;; label = @3
          local.get 4
          local.set 1
          loop  ;; label = @4
            local.get 1
            i32.load8_s offset=1
            local.get 7
            i32.eq
            if  ;; label = @5
              local.get 1
              i32.load16_s offset=2
              local.set 8
              local.get 4
              local.set 0
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 7
                  i32.const 0
                  local.get 0
                  i32.load8_s offset=1
                  i32.sub
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load16_s offset=2
                  local.tee 2
                  local.get 8
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load16_s offset=8
                  local.tee 6
                  local.get 0
                  i32.load16_s offset=8
                  local.tee 5
                  local.get 5
                  local.get 6
                  i32.gt_s
                  select
                  local.get 1
                  i32.load16_s offset=6
                  local.tee 6
                  local.get 0
                  i32.load16_s offset=6
                  local.tee 5
                  local.get 5
                  local.get 6
                  i32.lt_s
                  select
                  i32.sub
                  local.tee 6
                  local.get 11
                  i32.lt_s
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 8
                  i32.sub
                  local.get 10
                  local.get 6
                  i32.div_s
                  i32.add
                  local.tee 2
                  local.get 1
                  i32.load offset=28
                  i32.lt_s
                  if  ;; label = @8
                    local.get 1
                    local.get 0
                    i32.store offset=20
                    local.get 1
                    local.get 2
                    i32.store offset=28
                  end
                  local.get 2
                  local.get 0
                  i32.load offset=28
                  i32.ge_s
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 1
                  i32.store offset=20
                  local.get 0
                  local.get 2
                  i32.store offset=28
                end
                local.get 0
                i32.const 44
                i32.add
                local.tee 0
                local.get 3
                i32.lt_u
                br_if 0 (;@6;)
              end
            end
            local.get 1
            i32.const 44
            i32.add
            local.tee 1
            local.get 3
            i32.lt_u
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 4
        local.set 1
        loop  ;; label = @3
          local.get 1
          i32.load8_s offset=1
          local.get 7
          i32.eq
          if  ;; label = @4
            local.get 1
            i32.load16_s offset=2
            local.set 6
            local.get 4
            local.set 0
            loop  ;; label = @5
              block  ;; label = @6
                local.get 7
                i32.const 0
                local.get 0
                i32.load8_s offset=1
                i32.sub
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                i32.load16_s offset=2
                local.tee 2
                local.get 6
                i32.le_s
                br_if 0 (;@6;)
                local.get 1
                i32.load16_s offset=8
                local.tee 5
                local.get 0
                i32.load16_s offset=8
                local.tee 9
                local.get 5
                local.get 9
                i32.lt_s
                select
                local.get 1
                i32.load16_s offset=6
                local.tee 5
                local.get 0
                i32.load16_s offset=6
                local.tee 9
                local.get 5
                local.get 9
                i32.gt_s
                select
                i32.sub
                local.tee 5
                local.get 11
                i32.lt_s
                br_if 0 (;@6;)
                block (result i32)  ;; label = @7
                  i32.const 32000
                  local.get 2
                  local.get 6
                  i32.sub
                  i32.const 10
                  i32.shl
                  local.get 8
                  i32.div_s
                  local.tee 2
                  i32.const 11024
                  i32.gt_s
                  br_if 0 (;@7;)
                  drop
                  i32.const 0
                  local.get 2
                  i32.const 1025
                  i32.lt_s
                  br_if 0 (;@7;)
                  drop
                  local.get 2
                  i32.const 1024
                  i32.sub
                  local.tee 2
                  local.get 2
                  i32.mul
                  i32.const 3000
                  i32.div_u
                end
                local.get 10
                local.get 5
                i32.div_s
                i32.add
                local.tee 2
                local.get 1
                i32.load offset=28
                i32.lt_s
                if  ;; label = @7
                  local.get 1
                  local.get 0
                  i32.store offset=20
                  local.get 1
                  local.get 2
                  i32.store offset=28
                end
                local.get 2
                local.get 0
                i32.load offset=28
                i32.ge_s
                br_if 0 (;@6;)
                local.get 0
                local.get 1
                i32.store offset=20
                local.get 0
                local.get 2
                i32.store offset=28
              end
              local.get 0
              i32.const 44
              i32.add
              local.tee 0
              local.get 3
              i32.lt_u
              br_if 0 (;@5;)
            end
          end
          local.get 1
          i32.const 44
          i32.add
          local.tee 1
          local.get 3
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      loop  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.load offset=20
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=20
          local.get 4
          i32.eq
          br_if 0 (;@3;)
          local.get 4
          i32.const 0
          i32.store offset=20
          local.get 4
          local.get 0
          i32.load offset=20
          i32.store offset=24
        end
        local.get 4
        i32.const 44
        i32.add
        local.tee 4
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 2089
  ;; Public source: af_glyph_hints_reload | third_party/externals/freetype/src/autofit/autofit.c | match: close
  (func $fn_2089 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 i64 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 12
    global.set 0
    local.get 12
    i32.const 0
    i32.store offset=12
    local.get 0
    i32.const 0
    i32.store offset=1412
    local.get 0
    i32.const 0
    i32.store offset=1400
    local.get 0
    i32.const 0
    i32.store offset=64
    local.get 0
    i32.const 0
    i32.store offset=52
    local.get 0
    i32.const 0
    i32.store offset=36
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 0
    i32.load
    local.set 3
    local.get 0
    v128.load offset=4 align=4
    local.set 20
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load16_u
          local.tee 2
          i32.const 8
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.load offset=40
            br_if 2 (;@2;)
            local.get 0
            local.get 0
            i32.const 2824
            i32.add
            i32.store offset=48
            local.get 0
            local.get 0
            i32.const 2792
            i32.add
            i32.store offset=44
            local.get 0
            local.get 0
            i32.const 2760
            i32.add
            i32.store offset=40
            i32.const 8
            local.set 2
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=32
          local.tee 5
          local.get 2
          i32.ge_s
          br_if 1 (;@2;)
          local.get 0
          local.get 3
          i32.const 4
          local.get 5
          local.get 2
          i32.const 3
          i32.add
          i32.const 131068
          i32.and
          local.tee 2
          local.get 0
          i32.load offset=40
          local.tee 4
          local.get 0
          i32.const 2760
          i32.add
          i32.eq
          if (result i32)  ;; label = @4
            local.get 0
            i32.const 0
            i32.store offset=48
            local.get 0
            i64.const 0
            i64.store offset=40 align=4
            i32.const 0
          else
            local.get 4
          end
          local.get 12
          i32.const 12
          i32.add
          local.tee 4
          call $fn_365
          i32.store offset=40
          local.get 12
          i32.load offset=12
          br_if 2 (;@1;)
          local.get 0
          local.get 3
          i32.const 4
          local.get 5
          local.get 2
          local.get 0
          i32.load offset=44
          local.get 4
          call $fn_365
          i32.store offset=44
          local.get 12
          i32.load offset=12
          br_if 2 (;@1;)
          local.get 0
          local.get 3
          i32.const 4
          local.get 5
          local.get 2
          local.get 0
          i32.load offset=48
          local.get 4
          call $fn_365
          i32.store offset=48
          local.get 12
          i32.load offset=12
          br_if 2 (;@1;)
        end
        local.get 0
        local.get 2
        i32.store offset=32
      end
      block  ;; label = @2
        local.get 1
        i32.load16_u offset=2
        local.tee 2
        i32.const 94
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.load offset=28
          br_if 1 (;@2;)
          local.get 0
          i32.const 96
          i32.store offset=20
          local.get 0
          local.get 0
          i32.const 2856
          i32.add
          i32.store offset=28
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=20
        local.tee 5
        local.get 2
        i32.const 2
        i32.add
        i32.ge_s
        br_if 0 (;@2;)
        local.get 0
        local.get 3
        i32.const 40
        local.get 5
        local.get 2
        i32.const 11
        i32.add
        i32.const 131064
        i32.and
        local.tee 2
        local.get 0
        i32.load offset=28
        local.tee 3
        local.get 0
        i32.const 2856
        i32.add
        i32.eq
        if (result i32)  ;; label = @3
          local.get 0
          i32.const 0
          i32.store offset=28
          i32.const 0
        else
          local.get 3
        end
        local.get 12
        i32.const 12
        i32.add
        call $fn_365
        i32.store offset=28
        local.get 12
        i32.load offset=12
        br_if 1 (;@1;)
        local.get 0
        local.get 2
        i32.store offset=20
        local.get 1
        i32.load16_u offset=2
        local.set 2
      end
      local.get 0
      local.get 2
      i32.store offset=24
      local.get 1
      i32.load16_u
      local.set 2
      local.get 0
      i32.const -1
      i32.store offset=1424
      local.get 0
      i32.const 2
      i32.store offset=76
      local.get 0
      local.get 2
      i32.store offset=36
      block (result i32)  ;; label = @2
        i32.const 0
        local.set 2
        block  ;; label = @3
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load16_u offset=2
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 1
            i32.load16_u
            local.tee 11
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=4
            local.set 7
            local.get 1
            i32.load offset=12
            local.set 15
            i32.const -1
            local.set 4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 4
                local.tee 2
                local.get 15
                local.get 10
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u
                local.tee 4
                i32.ge_s
                br_if 0 (;@6;)
                local.get 7
                local.get 4
                i32.const 3
                i32.shl
                i32.add
                local.tee 3
                i32.load
                local.set 8
                local.get 3
                i32.load offset=4
                local.set 5
                block  ;; label = @7
                  local.get 4
                  local.get 2
                  i32.sub
                  i32.const 1
                  i32.and
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    local.set 3
                    local.get 8
                    local.set 5
                    local.get 2
                    local.set 6
                    br 1 (;@7;)
                  end
                  local.get 7
                  local.get 2
                  i32.const 1
                  i32.add
                  local.tee 6
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 14
                  i32.load offset=4
                  local.tee 3
                  i64.extend_i32_s
                  local.get 5
                  i64.extend_i32_s
                  i64.sub
                  local.get 14
                  i32.load
                  local.tee 5
                  i64.extend_i32_s
                  local.get 8
                  i64.extend_i32_s
                  i64.add
                  i64.mul
                  local.get 22
                  i64.add
                  local.set 22
                end
                local.get 2
                local.get 4
                i32.const 1
                i32.sub
                i32.eq
                br_if 0 (;@6;)
                loop  ;; label = @7
                  local.get 6
                  i32.const 3
                  i32.shl
                  local.set 8
                  local.get 7
                  local.get 6
                  i32.const 2
                  i32.add
                  local.tee 6
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 14
                  i32.load offset=4
                  local.tee 2
                  i64.extend_i32_s
                  local.get 7
                  local.get 8
                  i32.add
                  local.tee 8
                  i64.load32_s offset=12
                  local.tee 24
                  i64.sub
                  local.get 8
                  i64.load32_s offset=8
                  local.tee 23
                  local.get 14
                  i32.load
                  local.tee 8
                  i64.extend_i32_s
                  i64.add
                  i64.mul
                  local.get 23
                  local.get 5
                  i64.extend_i32_s
                  i64.add
                  local.get 24
                  local.get 3
                  i64.extend_i32_s
                  i64.sub
                  i64.mul
                  local.get 22
                  i64.add
                  i64.add
                  local.set 22
                  local.get 2
                  local.set 3
                  local.get 8
                  local.set 5
                  local.get 4
                  local.get 6
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 10
              i32.const 1
              i32.add
              local.tee 10
              local.get 11
              i32.ne
              br_if 0 (;@5;)
            end
            i32.const 1
            local.get 22
            i64.const 0
            i64.gt_s
            br_if 2 (;@2;)
            drop
            local.get 22
            i64.eqz
            br_if 0 (;@4;)
            i32.const 0
            br 2 (;@2;)
          end
          i32.const 2
          local.set 2
        end
        local.get 2
      end
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 1
        i32.store offset=1424
        local.get 0
        i32.const -2
        i32.store offset=76
      end
      local.get 0
      local.get 20
      v128.store offset=4 align=4
      local.get 0
      i32.load offset=24
      local.tee 15
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=28
      local.tee 5
      local.get 15
      i32.const 40
      i32.mul
      i32.add
      local.set 14
      local.get 0
      i32.load offset=2756
      i32.load offset=4
      i32.load16_u offset=68
      i32.const 20
      i32.mul
      i32.const 11
      i32.shr_u
      local.set 18
      local.get 1
      i32.load offset=12
      local.set 6
      local.get 15
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 20
        i32x4.extract_lane 3
        local.set 11
        local.get 20
        i32x4.extract_lane 1
        local.set 16
        local.get 1
        i32.load offset=8
        local.set 10
        local.get 20
        i32x4.extract_lane 2
        i64.extend_i32_s
        local.set 22
        local.get 20
        i32x4.extract_lane 0
        i64.extend_i32_s
        local.set 24
        local.get 1
        i32.load offset=4
        local.tee 17
        local.set 4
        local.get 5
        local.tee 2
        local.get 6
        i32.load16_u
        local.tee 8
        i32.const 40
        i32.mul
        i32.add
        local.tee 7
        local.set 3
        loop  ;; label = @3
          local.get 2
          i32.const 1028
          i32.store16 offset=2
          local.get 2
          local.get 4
          i32.load
          local.tee 9
          i32.store16 offset=12
          local.get 2
          local.get 4
          i32.load offset=4
          local.tee 19
          i32.store16 offset=14
          local.get 2
          local.get 16
          local.get 9
          i64.extend_i32_s
          local.get 24
          i64.mul
          local.tee 23
          local.get 23
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i32.wrap_i64
          i32.add
          local.tee 9
          i32.store offset=16
          local.get 2
          local.get 9
          i32.store offset=4
          local.get 2
          local.get 11
          local.get 19
          i64.extend_i32_s
          local.get 22
          i64.mul
          local.tee 23
          local.get 23
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i32.wrap_i64
          i32.add
          local.tee 9
          i32.store offset=20
          local.get 2
          local.get 9
          i32.store offset=8
          local.get 7
          local.get 17
          local.get 8
          i32.const 3
          i32.shl
          i32.add
          local.tee 9
          i32.load
          i32.store16 offset=12
          local.get 7
          local.get 9
          i32.load offset=4
          i32.store16 offset=14
          local.get 2
          i32.const 2
          i32.const 0
          i32.const 1
          local.get 10
          i32.load8_u
          local.tee 9
          i32.const 2
          i32.and
          local.get 9
          i32.const 1
          i32.and
          select
          local.tee 9
          i32.const 2
          i32.eq
          select
          i32.const 1
          local.get 9
          select
          i32.store16
          local.get 18
          local.get 2
          v128.load32_zero offset=12
          local.tee 20
          local.get 3
          v128.load32_zero offset=12
          local.tee 21
          i16x8.max_s
          local.get 20
          local.get 21
          i16x8.min_s
          i16x8.sub
          i32x4.extend_low_i16x8_u
          local.tee 20
          i32x4.extract_lane 1
          local.get 20
          i32x4.extract_lane 0
          i32.add
          i32.gt_u
          if  ;; label = @4
            local.get 3
            local.get 3
            i32.load16_u
            i32.const 32
            i32.or
            i32.store16
          end
          local.get 2
          local.get 3
          i32.store offset=36
          local.get 3
          local.get 2
          i32.store offset=32
          block  ;; label = @4
            local.get 2
            local.get 7
            i32.ne
            if  ;; label = @5
              local.get 2
              local.set 3
              br 1 (;@4;)
            end
            local.get 13
            i32.const 1
            i32.add
            local.tee 13
            local.get 1
            i32.load16_u
            i32.ge_s
            if  ;; label = @5
              local.get 2
              local.tee 3
              local.set 7
              br 1 (;@4;)
            end
            local.get 5
            local.get 6
            local.get 13
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            local.tee 8
            i32.const 40
            i32.mul
            i32.add
            local.tee 3
            local.set 7
          end
          local.get 10
          i32.const 1
          i32.add
          local.set 10
          local.get 4
          i32.const 8
          i32.add
          local.set 4
          local.get 2
          i32.const 40
          i32.add
          local.tee 2
          local.get 14
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=36
      local.tee 1
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 0
        i32.load offset=40
        local.tee 13
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.set 17
        i32.const 0
        local.set 3
        local.get 13
        local.set 2
        loop  ;; label = @3
          local.get 2
          local.get 5
          local.get 3
          i32.const 40
          i32.mul
          i32.add
          i32.store
          local.get 6
          i32.load16_u
          i32.const 1
          i32.add
          local.set 3
          local.get 6
          i32.const 2
          i32.add
          local.set 6
          local.get 2
          i32.const 4
          i32.add
          local.tee 2
          local.get 17
          i32.lt_u
          br_if 0 (;@3;)
        end
        local.get 18
        i32.const 1
        i32.shl
        i32.const 1
        i32.sub
        local.set 9
        loop  ;; label = @3
          local.get 13
          i32.load
          local.tee 3
          local.set 2
          loop  ;; label = @4
            block  ;; label = @5
              local.get 2
              local.tee 1
              i32.load16_u offset=12
              local.set 10
              local.get 3
              local.get 2
              i32.load offset=36
              local.tee 2
              i32.eq
              if  ;; label = @6
                local.get 1
                i32.load16_u offset=14
                local.set 0
                br 1 (;@5;)
              end
              local.get 2
              i16x8.splat
              local.get 10
              i16x8.replace_lane 0
              local.get 1
              i32.load16_u offset=14
              local.tee 0
              i16x8.replace_lane 1
              local.tee 20
              local.get 2
              v128.load32_zero offset=12
              local.tee 21
              i16x8.max_s
              local.get 20
              local.get 21
              i16x8.min_s
              i16x8.sub
              i32x4.extend_low_i16x8_u
              local.tee 20
              i32x4.extract_lane 1
              local.get 20
              i32x4.extract_lane 0
              i32.add
              local.get 9
              i32.lt_s
              br_if 1 (;@4;)
            end
          end
          local.get 1
          i64.const 0
          i64.store offset=24 align=4
          i32.const 0
          local.set 3
          local.get 1
          local.tee 4
          local.set 2
          i32.const 0
          local.set 7
          loop  ;; label = @4
            local.get 10
            i32.extend16_s
            local.set 8
            local.get 0
            i32.extend16_s
            local.set 6
            block  ;; label = @5
              local.get 18
              local.get 4
              i32.load offset=32
              local.tee 4
              i32.load16_s offset=14
              local.tee 0
              local.get 6
              i32.sub
              local.get 7
              i32.add
              local.tee 7
              local.get 7
              i32.const 31
              i32.shr_s
              local.tee 6
              i32.xor
              local.get 6
              i32.sub
              local.tee 6
              local.get 4
              i32.load16_s offset=12
              local.tee 10
              local.get 8
              i32.sub
              local.get 3
              i32.add
              local.tee 3
              local.get 3
              i32.const 31
              i32.shr_s
              local.tee 8
              i32.xor
              local.get 8
              i32.sub
              local.tee 8
              i32.add
              i32.gt_u
              if  ;; label = @6
                local.get 4
                local.get 4
                i32.load16_u
                i32.const 16
                i32.or
                i32.store16
                br 1 (;@5;)
              end
              local.get 2
              local.get 4
              local.get 2
              i32.sub
              i32.const 40
              i32.div_s
              local.tee 11
              i32.store offset=24
              local.get 4
              i32.const 0
              local.get 11
              i32.sub
              i32.store offset=28
              i32.const 0
              local.get 3
              i32.sub
              local.set 11
              block  ;; label = @6
                local.get 3
                local.get 7
                i32.le_s
                if  ;; label = @7
                  local.get 7
                  local.get 3
                  local.get 7
                  local.get 11
                  i32.lt_s
                  local.tee 3
                  select
                  local.tee 6
                  local.get 6
                  i32.const 31
                  i32.shr_s
                  local.tee 6
                  i32.xor
                  local.get 6
                  i32.sub
                  local.set 6
                  i32.const -1
                  i32.const 2
                  local.get 3
                  select
                  local.set 16
                  local.get 7
                  local.get 11
                  local.get 7
                  local.get 11
                  i32.gt_s
                  select
                  local.set 3
                  br 1 (;@6;)
                end
                i32.const 1
                local.set 16
                local.get 7
                local.get 11
                i32.ge_s
                br_if 0 (;@6;)
                i32.const 0
                local.get 7
                i32.sub
                local.set 3
                i32.const 254
                local.set 16
                local.get 8
                local.set 6
              end
              local.get 2
              i32.const 4
              local.get 16
              local.get 3
              local.get 6
              i32.const 14
              i32.mul
              i32.le_s
              select
              local.tee 3
              i32.store8 offset=3
              local.get 4
              local.get 2
              i32.load offset=32
              local.tee 2
              i32.ne
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 2
                  local.get 3
                  i32.store8 offset=3
                  local.get 2
                  local.get 3
                  i32.store8 offset=2
                  local.get 2
                  i32.load offset=32
                  local.tee 2
                  local.get 4
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 4
              local.get 3
              i32.store8 offset=2
              local.get 2
              local.get 1
              local.get 2
              i32.sub
              i32.const 40
              i32.div_s
              local.tee 6
              i32.store offset=24
              i32.const 0
              local.set 3
              local.get 1
              i32.const 0
              local.get 6
              i32.sub
              i32.store offset=28
              i32.const 0
              local.set 7
            end
            local.get 1
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 13
          i32.const 4
          i32.add
          local.tee 13
          local.get 17
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 15
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 5
      local.set 2
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load16_u
          local.tee 3
          i32.const 16
          i32.and
          br_if 0 (;@3;)
          local.get 2
          i32.load8_u offset=2
          i32.const 4
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.load8_u offset=3
          i32.const 4
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load offset=24
          i32.const 40
          i32.mul
          local.tee 4
          i32.add
          local.tee 0
          i32.load16_s offset=12
          local.get 2
          i32.load16_s offset=12
          local.tee 1
          i32.sub
          local.get 1
          local.get 2
          local.get 2
          i32.load offset=28
          i32.const 40
          i32.mul
          local.tee 6
          i32.add
          local.tee 1
          i32.load16_s offset=12
          i32.sub
          i32.xor
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          local.get 2
          i32.load16_s offset=14
          local.tee 13
          local.get 1
          i32.load16_s offset=14
          i32.sub
          local.get 0
          i32.load16_s offset=14
          local.get 13
          i32.sub
          i32.xor
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          local.get 2
          local.get 3
          i32.const 16
          i32.or
          i32.store16
          local.get 1
          local.get 4
          local.get 6
          i32.sub
          i32.const 40
          i32.div_s
          local.tee 1
          i32.store offset=24
          local.get 0
          i32.const 0
          local.get 1
          i32.sub
          i32.store offset=28
        end
        local.get 2
        i32.const 40
        i32.add
        local.tee 2
        local.get 14
        i32.lt_u
        br_if 0 (;@2;)
      end
      loop  ;; label = @2
        block  ;; label = @3
          local.get 5
          i32.load16_u
          local.tee 2
          i32.const 16
          i32.and
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 2
            i32.const 3
            i32.and
            br_if 0 (;@4;)
            local.get 5
            i32.load8_u offset=3
            local.tee 0
            local.get 5
            i32.load8_u offset=2
            local.tee 1
            i32.eq
            if  ;; label = @5
              local.get 0
              i32.const 4
              i32.ne
              br_if 1 (;@4;)
              local.get 5
              i32.load16_s offset=12
              local.tee 2
              local.get 5
              local.get 5
              i32.load offset=28
              i32.const 40
              i32.mul
              local.tee 3
              i32.add
              local.tee 0
              i32.load16_s offset=12
              i32.sub
              local.get 5
              i32.load16_s offset=14
              local.tee 4
              local.get 0
              i32.load16_s offset=14
              i32.sub
              local.get 5
              local.get 5
              i32.load offset=24
              i32.const 40
              i32.mul
              local.tee 6
              i32.add
              local.tee 1
              i32.load16_s offset=12
              local.get 2
              i32.sub
              local.get 1
              i32.load16_s offset=14
              local.get 4
              i32.sub
              call $fn_5700
              i32.eqz
              br_if 2 (;@3;)
              local.get 0
              local.get 6
              local.get 3
              i32.sub
              i32.const 40
              i32.div_s
              local.tee 0
              i32.store offset=24
              local.get 1
              i32.const 0
              local.get 0
              i32.sub
              i32.store offset=28
              local.get 5
              i32.load16_u
              local.set 2
              br 1 (;@4;)
            end
            local.get 1
            i32.extend8_s
            i32.const 0
            local.get 0
            i32.extend8_s
            i32.sub
            i32.ne
            br_if 1 (;@3;)
          end
          local.get 5
          local.get 2
          i32.const 16
          i32.or
          i32.store16
        end
        local.get 5
        i32.const 40
        i32.add
        local.tee 5
        local.get 14
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 12
    i32.load offset=12
    local.get 12
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2090
  ;; Public source: af_shaper_get_cluster | third_party/externals/freetype/src/autofit/autofit.c | match: exact
  (func $fn_2090 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 1
    i32.load offset=36
    i32.load
    local.set 7
    loop  ;; label = @1
      local.get 0
      i32.load8_u
      local.set 5
      local.get 0
      i32.const 1
      i32.add
      local.tee 4
      local.set 0
      local.get 5
      i32.const 32
      i32.eq
      br_if 0 (;@1;)
    end
    local.get 2
    block (result i32)  ;; label = @1
      local.get 5
      i32.extend8_s
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        i32.const 1
        i32.const 2
        i32.const 3
        local.get 5
        i32.const 240
        i32.lt_u
        local.tee 0
        select
        local.get 5
        i32.const 224
        i32.lt_u
        local.tee 1
        select
        local.set 2
        i32.const 31
        i32.const 15
        i32.const 7
        local.get 0
        select
        local.get 1
        select
        local.get 5
        i32.and
        local.set 5
        i32.const 0
        local.set 1
        local.get 4
        local.set 0
        loop  ;; label = @3
          local.get 0
          i32.load8_u
          i32.const 63
          i32.and
          local.get 5
          i32.const 6
          i32.shl
          i32.or
          local.set 5
          local.get 0
          i32.const 1
          i32.add
          local.set 0
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 4
        i32.add
        local.set 4
      end
      local.get 4
      i32.load8_u
      local.tee 0
      i32.const 223
      i32.and
      if  ;; label = @2
        loop  ;; label = @3
          local.get 0
          i32.const 255
          i32.and
          local.set 1
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          local.get 0
          i32.extend8_s
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            i32.const 1
            i32.const 2
            i32.const 3
            local.get 1
            i32.const 240
            i32.lt_u
            local.tee 0
            select
            local.get 1
            i32.const 224
            i32.lt_u
            local.tee 2
            select
            local.set 6
            i32.const 31
            i32.const 15
            i32.const 7
            local.get 0
            select
            local.get 2
            select
            local.get 1
            i32.and
            local.set 1
            i32.const 0
            local.set 2
            local.get 4
            local.set 0
            loop  ;; label = @5
              local.get 0
              i32.load8_u
              i32.const 63
              i32.and
              local.get 1
              i32.const 6
              i32.shl
              i32.or
              local.set 1
              local.get 0
              i32.const 1
              i32.add
              local.set 0
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              local.get 6
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 4
            local.get 6
            i32.add
            local.set 4
          end
          local.get 4
          i32.load8_u
          local.tee 0
          i32.const 223
          i32.and
          br_if 0 (;@3;)
        end
        i32.const 0
        local.set 2
        i32.const 0
        local.get 1
        br_if 1 (;@1;)
        drop
      end
      i32.const 1
      local.set 2
      local.get 7
      local.get 5
      call $fn_696
    end
    i32.store
    local.get 3
    local.get 2
    i32.store
    local.get 4)
  ;; Function 2091
  ;; Public source: FT_Outline_Decompose | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_2091 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.eqz
        if  ;; label = @3
          i32.const 6
          local.set 5
          br 2 (;@1;)
        end
        local.get 0
        i32.load16_u
        i32.eqz
        if  ;; label = @3
          br 2 (;@1;)
        end
        local.get 1
        i32.load offset=20
        local.set 7
        local.get 1
        i32.load offset=16
        local.set 8
        i32.const -1
        local.set 6
        loop  ;; label = @3
          local.get 6
          local.get 0
          i32.load offset=12
          local.get 13
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          local.tee 14
          i32.ge_s
          br_if 1 (;@2;)
          local.get 3
          local.get 0
          i32.load offset=4
          local.tee 9
          local.get 6
          i32.const 1
          i32.add
          local.tee 10
          i32.const 3
          i32.shl
          i32.add
          local.tee 4
          i64.load align=4
          local.tee 19
          i32.wrap_i64
          local.get 8
          i32.shl
          local.get 7
          i32.sub
          i32.store offset=32
          local.get 3
          local.get 19
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          local.get 8
          i32.shl
          local.get 7
          i32.sub
          local.tee 15
          i32.store offset=36
          local.get 9
          local.get 14
          i32.const 3
          i32.shl
          i32.add
          local.tee 11
          i32.load
          local.set 5
          local.get 11
          i32.load offset=4
          local.set 12
          local.get 3
          local.get 3
          i64.load offset=32
          local.tee 19
          i64.store offset=40
          local.get 10
          local.get 0
          i32.load offset=8
          local.tee 10
          i32.add
          local.tee 9
          i32.load8_u
          local.tee 16
          i32.const 1
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 12
            local.get 8
            i32.shl
            local.get 7
            i32.sub
            local.set 9
            local.get 5
            local.get 8
            i32.shl
            local.get 7
            i32.sub
            local.set 5
            block  ;; label = @5
              local.get 10
              local.get 14
              i32.add
              i32.load8_u
              local.tee 12
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 3
                local.get 9
                i32.store offset=36
                local.get 3
                local.get 5
                i32.store offset=32
                local.get 11
                i32.const 8
                i32.sub
                local.set 11
                br 1 (;@5;)
              end
              local.get 12
              local.get 16
              i32.xor
              i32.const 2
              i32.and
              br_if 3 (;@2;)
              local.get 3
              local.get 9
              local.get 15
              i32.add
              i32.const 2
              i32.div_s
              i32.store offset=36
              local.get 3
              local.get 5
              local.get 19
              i32.wrap_i64
              i32.add
              i32.const 2
              i32.div_s
              i32.store offset=32
            end
            local.get 6
            local.get 10
            i32.add
            local.set 9
            local.get 4
            i32.const 8
            i32.sub
            local.set 4
          end
          local.get 3
          i32.const 32
          i32.add
          local.get 2
          local.get 1
          i32.load
          call_indirect (type 3)
          local.tee 5
          br_if 2 (;@1;)
          block  ;; label = @4
            local.get 4
            local.get 11
            i32.lt_u
            if  ;; label = @5
              loop  ;; label = @6
                local.get 9
                i32.const 1
                i32.add
                local.set 10
                local.get 4
                i32.const 8
                i32.add
                local.set 6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        i32.const 1
                        local.get 9
                        i32.load8_u offset=1
                        local.tee 5
                        i32.const 2
                        i32.and
                        local.get 5
                        i32.const 1
                        i32.and
                        select
                        br_table 1 (;@9;) 0 (;@10;) 2 (;@8;)
                      end
                      local.get 3
                      local.get 4
                      i32.load offset=8
                      local.get 8
                      i32.shl
                      local.get 7
                      i32.sub
                      i32.store offset=24
                      local.get 3
                      local.get 4
                      i32.load offset=12
                      local.get 8
                      i32.shl
                      local.get 7
                      i32.sub
                      i32.store offset=28
                      local.get 10
                      local.set 9
                      local.get 6
                      local.set 4
                      local.get 3
                      i32.const 24
                      i32.add
                      local.get 2
                      local.get 1
                      i32.load offset=4
                      call_indirect (type 3)
                      local.tee 5
                      br_if 8 (;@1;)
                      br 2 (;@7;)
                    end
                    local.get 3
                    local.get 4
                    i32.load offset=8
                    local.get 8
                    i32.shl
                    local.get 7
                    i32.sub
                    i32.store offset=40
                    local.get 3
                    local.get 4
                    i32.load offset=12
                    local.get 8
                    i32.shl
                    local.get 7
                    i32.sub
                    i32.store offset=44
                    local.get 6
                    local.get 11
                    i32.lt_u
                    if  ;; label = @9
                      loop  ;; label = @10
                        local.get 10
                        i32.load8_u offset=1
                        local.set 4
                        local.get 3
                        local.get 6
                        i32.load offset=8
                        local.get 8
                        i32.shl
                        local.get 7
                        i32.sub
                        local.tee 9
                        i32.store offset=24
                        local.get 3
                        local.get 6
                        i32.load offset=12
                        local.get 8
                        i32.shl
                        local.get 7
                        i32.sub
                        local.tee 5
                        i32.store offset=28
                        local.get 10
                        i32.const 1
                        i32.add
                        local.set 10
                        local.get 6
                        i32.const 8
                        i32.add
                        local.set 6
                        i32.const 1
                        local.get 4
                        i32.const 2
                        i32.and
                        local.get 4
                        i32.const 1
                        i32.and
                        select
                        local.tee 4
                        if  ;; label = @11
                          local.get 4
                          i32.const 1
                          i32.ne
                          br_if 9 (;@2;)
                          local.get 3
                          i32.const 40
                          i32.add
                          local.get 3
                          i32.const 24
                          i32.add
                          local.get 2
                          local.get 1
                          i32.load offset=8
                          call_indirect (type 5)
                          local.tee 5
                          br_if 10 (;@1;)
                          local.get 10
                          local.set 9
                          local.get 6
                          local.set 4
                          br 4 (;@7;)
                        end
                        local.get 3
                        local.get 3
                        i32.load offset=40
                        local.get 9
                        i32.add
                        i32.const 2
                        i32.div_s
                        i32.store offset=16
                        local.get 3
                        local.get 3
                        i32.load offset=44
                        local.get 5
                        i32.add
                        i32.const 2
                        i32.div_s
                        i32.store offset=20
                        local.get 3
                        i32.const 40
                        i32.add
                        local.get 3
                        i32.const 16
                        i32.add
                        local.get 2
                        local.get 1
                        i32.load offset=8
                        call_indirect (type 5)
                        local.tee 5
                        br_if 9 (;@1;)
                        local.get 3
                        local.get 3
                        i64.load offset=24
                        i64.store offset=40
                        local.get 6
                        local.get 11
                        i32.lt_u
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 3
                    i32.const 40
                    i32.add
                    local.get 3
                    i32.const 32
                    i32.add
                    local.get 2
                    local.get 1
                    i32.load offset=8
                    call_indirect (type 5)
                    local.tee 5
                    i32.eqz
                    br_if 4 (;@4;)
                    br 7 (;@1;)
                  end
                  local.get 4
                  i32.const 16
                  i32.add
                  local.tee 10
                  local.get 11
                  i32.gt_u
                  br_if 5 (;@2;)
                  local.get 9
                  i32.load8_u offset=2
                  i32.const 3
                  i32.and
                  i32.const 2
                  i32.ne
                  br_if 5 (;@2;)
                  local.get 3
                  local.get 4
                  i32.load offset=8
                  local.get 8
                  i32.shl
                  local.get 7
                  i32.sub
                  i32.store offset=24
                  local.get 3
                  local.get 4
                  i32.load offset=12
                  local.get 8
                  i32.shl
                  local.get 7
                  i32.sub
                  i32.store offset=28
                  local.get 3
                  local.get 4
                  i32.load offset=16
                  local.get 8
                  i32.shl
                  local.get 7
                  i32.sub
                  local.tee 5
                  i32.store offset=16
                  local.get 3
                  local.get 4
                  i32.load offset=20
                  local.get 8
                  i32.shl
                  local.get 7
                  i32.sub
                  local.tee 15
                  i32.store offset=20
                  local.get 11
                  local.get 4
                  i32.const 24
                  i32.add
                  local.tee 12
                  i32.ge_u
                  if  ;; label = @8
                    local.get 9
                    i32.const 3
                    i32.add
                    local.tee 16
                    i32.load8_u
                    local.set 6
                    local.get 3
                    local.get 4
                    i32.load offset=24
                    local.get 8
                    i32.shl
                    local.get 7
                    i32.sub
                    local.tee 17
                    i32.store offset=8
                    local.get 3
                    local.get 4
                    i32.load offset=28
                    local.get 8
                    i32.shl
                    local.get 7
                    i32.sub
                    local.tee 4
                    i32.store offset=12
                    block  ;; label = @9
                      local.get 6
                      i32.const 3
                      i32.and
                      local.tee 18
                      i32.const 2
                      i32.eq
                      if  ;; label = @10
                        local.get 3
                        local.get 4
                        local.get 15
                        i32.add
                        i32.const 2
                        i32.div_s
                        i32.store offset=12
                        local.get 3
                        local.get 5
                        local.get 17
                        i32.add
                        i32.const 2
                        i32.div_s
                        i32.store offset=8
                        br 1 (;@9;)
                      end
                      local.get 6
                      i32.const 1
                      i32.and
                      i32.eqz
                      br_if 7 (;@2;)
                    end
                    local.get 3
                    i32.const 24
                    i32.add
                    local.get 3
                    i32.const 16
                    i32.add
                    local.get 3
                    i32.const 8
                    i32.add
                    local.get 2
                    local.get 1
                    i32.load offset=12
                    call_indirect (type 8)
                    local.tee 5
                    br_if 7 (;@1;)
                    local.get 10
                    local.get 12
                    local.get 18
                    i32.const 2
                    i32.eq
                    local.tee 6
                    select
                    local.set 4
                    local.get 9
                    i32.const 2
                    i32.add
                    local.get 16
                    local.get 6
                    select
                    local.set 9
                    br 1 (;@7;)
                  end
                  local.get 3
                  i32.const 24
                  i32.add
                  local.get 3
                  i32.const 16
                  i32.add
                  local.get 3
                  i32.const 32
                  i32.add
                  local.get 2
                  local.get 1
                  i32.load offset=12
                  call_indirect (type 8)
                  local.tee 5
                  i32.eqz
                  br_if 3 (;@4;)
                  br 6 (;@1;)
                end
                local.get 4
                local.get 11
                i32.lt_u
                br_if 0 (;@6;)
              end
            end
            local.get 3
            i32.const 32
            i32.add
            local.get 2
            local.get 1
            i32.load offset=4
            call_indirect (type 3)
            local.tee 5
            br_if 3 (;@1;)
          end
          i32.const 0
          local.set 5
          local.get 14
          local.set 6
          local.get 13
          i32.const 1
          i32.add
          local.tee 13
          local.get 0
          i32.load16_u
          i32.lt_u
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      i32.const 20
      local.set 5
    end
    local.get 3
    i32.const 48
    i32.add
    global.set 0
    local.get 5)
  ;; Function 2092
  ;; Public source: FT_Get_Module_Interface | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_2092 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.const 20
      i32.add
      local.set 2
      local.get 0
      i32.const 20
      i32.add
      local.set 0
      loop  ;; label = @2
        local.get 0
        i32.load
        i32.load
        local.tee 4
        i32.load offset=8
        local.get 1
        call $fn_235
        if  ;; label = @3
          local.get 2
          local.get 0
          i32.const 4
          i32.add
          local.tee 0
          i32.gt_u
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 4
      i32.load offset=20
      local.set 3
    end
    local.get 3)
  ;; Function 2093
  ;; Public source: FT_Get_Next_Char | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_2093 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block (result i32)  ;; label = @1
      i32.const 0
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      drop
      i32.const 0
      local.get 0
      i32.load offset=92
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      drop
      i32.const 0
      local.get 0
      i32.load offset=16
      i32.eqz
      br_if 0 (;@1;)
      drop
      local.get 3
      local.get 1
      i32.store offset=12
      loop  ;; label = @2
        local.get 5
        local.get 3
        i32.const 12
        i32.add
        local.get 5
        i32.load offset=12
        i32.load offset=16
        call_indirect (type 3)
        local.tee 4
        local.get 0
        i32.load offset=16
        i32.ge_u
        br_if 0 (;@2;)
      end
      local.get 3
      i32.load offset=12
      i32.const 0
      local.get 4
      select
    end
    local.get 2
    if  ;; label = @1
      local.get 2
      local.get 4
      i32.store
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2094
  ;; Public source: FT_Select_Charmap | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_2094 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.eqz
    if  ;; label = @1
      i32.const 35
      return
    end
    block  ;; label = @1
      local.get 1
      i32.const 1970170211
      i32.ne
      if  ;; label = @2
        local.get 1
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=36
        br_if 1 (;@1;)
        i32.const 6
        return
      end
      local.get 0
      call $fn_3529
      return
    end
    local.get 0
    i32.load offset=40
    local.tee 2
    i32.eqz
    if  ;; label = @1
      i32.const 38
      return
    end
    i32.const 6
    local.set 4
    block  ;; label = @1
      local.get 0
      i32.load offset=36
      local.tee 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 1
        local.get 2
        i32.load
        local.tee 5
        i32.load offset=4
        i32.ne
        if  ;; label = @3
          local.get 3
          local.get 2
          i32.const 4
          i32.add
          local.tee 2
          i32.gt_u
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 0
      local.get 5
      i32.store offset=92
      i32.const 0
      local.set 4
    end
    local.get 4)
  ;; Function 2095
  ;; Public source: ft_open_face_internal | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_2095 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 240
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    i32.const 0
    i32.store offset=8
    block  ;; label = @1
      local.get 1
      i32.eqz
      if  ;; label = @2
        i32.const 6
        local.set 2
        br 1 (;@1;)
      end
      local.get 2
      i32.const 0
      i32.const 0
      local.get 2
      i32.sub
      i32.const 2147483647
      i32.and
      i32.sub
      local.get 2
      i32.const 0
      i32.gt_s
      select
      local.set 14
      local.get 1
      i32.load8_u
      i32.const 2
      i32.and
      if  ;; label = @2
        local.get 1
        i32.load offset=16
        i32.const 0
        i32.ne
        local.set 7
      end
      local.get 6
      local.get 7
      i32.store8 offset=7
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
                          block (result i32)  ;; label = @12
                            local.get 1
                            local.set 9
                            local.get 6
                            i32.const 0
                            i32.store offset=12
                            i32.const 33
                            local.get 0
                            i32.eqz
                            br_if 0 (;@12;)
                            drop
                            i32.const 6
                            local.set 10
                            block  ;; label = @13
                              local.get 1
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 0
                              i32.load
                              local.set 2
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            local.get 1
                                            i32.load
                                            local.tee 5
                                            i32.const 7
                                            i32.and
                                            i32.const 1
                                            i32.sub
                                            br_table 0 (;@20;) 2 (;@18;) 3 (;@17;) 1 (;@19;) 3 (;@17;)
                                          end
                                          local.get 2
                                          i32.const 40
                                          local.get 2
                                          i32.load offset=4
                                          call_indirect (type 3)
                                          local.tee 1
                                          br_if 3 (;@16;)
                                          i32.const 64
                                          br 7 (;@12;)
                                        end
                                        i32.const 64
                                        local.get 2
                                        i32.const 40
                                        local.get 2
                                        i32.load offset=4
                                        call_indirect (type 3)
                                        local.tee 1
                                        i32.eqz
                                        br_if 6 (;@12;)
                                        drop
                                        local.get 1
                                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                        v128.store offset=16 align=1
                                        local.get 1
                                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                        v128.store align=1
                                        local.get 1
                                        i64.const 0
                                        i64.store offset=32 align=1
                                        local.get 1
                                        local.get 2
                                        i32.store offset=28
                                        local.get 1
                                        local.get 9
                                        i32.load offset=12
                                        call $fn_2098
                                        local.tee 10
                                        i32.eqz
                                        br_if 4 (;@14;)
                                        local.get 2
                                        local.get 1
                                        local.get 2
                                        i32.load offset=8
                                        call_indirect (type 2)
                                        local.get 10
                                        br 6 (;@12;)
                                      end
                                      local.get 9
                                      i32.load offset=16
                                      local.tee 1
                                      br_if 2 (;@15;)
                                    end
                                    local.get 5
                                    i32.const 2
                                    i32.and
                                    i32.eqz
                                    br_if 3 (;@13;)
                                    local.get 9
                                    i32.load offset=16
                                    local.tee 1
                                    i32.eqz
                                    br_if 3 (;@13;)
                                    local.get 1
                                    i32.load offset=24
                                    local.tee 2
                                    i32.eqz
                                    br_if 3 (;@13;)
                                    local.get 1
                                    local.get 2
                                    call_indirect (type 0)
                                    i32.const 6
                                    br 4 (;@12;)
                                  end
                                  local.get 1
                                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                  v128.store align=1
                                  local.get 1
                                  i64.const 0
                                  i64.store offset=32 align=1
                                  local.get 1
                                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                  v128.store offset=16 align=1
                                  local.get 9
                                  i64.load offset=4 align=4
                                  local.set 18
                                  local.get 1
                                  i32.const 0
                                  i32.store offset=32
                                  local.get 1
                                  local.get 18
                                  i64.store align=4
                                  local.get 1
                                  i32.const 0
                                  i32.store offset=24
                                end
                                local.get 1
                                local.get 2
                                i32.store offset=28
                              end
                              local.get 6
                              local.get 1
                              i32.store offset=12
                              i32.const 0
                              local.set 10
                            end
                            local.get 10
                          end
                          local.tee 2
                          br_if 0 (;@11;)
                          block  ;; label = @12
                            local.get 3
                            br_if 0 (;@12;)
                            local.get 14
                            i32.const 0
                            i32.lt_s
                            br_if 0 (;@12;)
                            i32.const 6
                            local.set 2
                            br 8 (;@4;)
                          end
                          local.get 0
                          i32.load
                          local.set 15
                          block  ;; label = @12
                            local.get 9
                            i32.load
                            local.tee 2
                            i32.const 8
                            i32.and
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 9
                            i32.load offset=20
                            local.tee 1
                            i32.eqz
                            br_if 0 (;@12;)
                            block  ;; label = @13
                              local.get 1
                              i32.load
                              i32.load8_u
                              i32.const 1
                              i32.and
                              i32.eqz
                              if  ;; label = @14
                                i32.const 32
                                local.set 2
                                br 1 (;@13;)
                              end
                              i32.const 0
                              local.set 7
                              i32.const 0
                              local.set 4
                              local.get 2
                              i32.const 16
                              i32.and
                              if  ;; label = @14
                                local.get 9
                                i32.load offset=24
                                local.set 7
                                local.get 9
                                i32.load offset=28
                                local.set 4
                              end
                              local.get 1
                              local.get 6
                              i32.const 12
                              i32.add
                              local.get 6
                              i32.const 7
                              i32.add
                              local.get 14
                              local.get 7
                              local.get 4
                              local.get 6
                              i32.const 8
                              i32.add
                              call $fn_5716
                              local.tee 2
                              i32.eqz
                              br_if 10 (;@3;)
                              local.get 6
                              i32.load8_u offset=7
                              local.set 7
                            end
                            local.get 6
                            i32.load offset=12
                            local.tee 0
                            i32.eqz
                            br_if 10 (;@2;)
                            local.get 0
                            i32.load offset=28
                            local.set 3
                            local.get 0
                            i32.load offset=24
                            local.tee 4
                            if  ;; label = @13
                              local.get 0
                              local.get 4
                              call_indirect (type 0)
                            end
                            local.get 7
                            i32.const 255
                            i32.and
                            br_if 10 (;@2;)
                            local.get 3
                            local.get 0
                            local.get 3
                            i32.load offset=8
                            call_indirect (type 2)
                            br 10 (;@2;)
                          end
                          local.get 0
                          i32.load offset=16
                          local.tee 1
                          i32.eqz
                          if  ;; label = @12
                            i32.const 11
                            local.set 2
                            br 8 (;@4;)
                          end
                          local.get 0
                          local.get 1
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.const 20
                          i32.add
                          local.set 10
                          local.get 0
                          i32.const 20
                          i32.add
                          local.set 7
                          i32.const 11
                          local.set 2
                          i32.const 0
                          local.set 1
                          loop  ;; label = @12
                            local.get 7
                            i32.load
                            local.tee 13
                            i32.load
                            i32.load8_u
                            i32.const 1
                            i32.and
                            if  ;; label = @13
                              i32.const 0
                              local.set 1
                              local.get 13
                              local.get 6
                              i32.const 12
                              i32.add
                              local.get 6
                              i32.const 7
                              i32.add
                              local.get 14
                              local.get 9
                              i32.load8_u
                              i32.const 16
                              i32.and
                              if (result i32)  ;; label = @14
                                local.get 9
                                i32.load offset=28
                                local.set 1
                                local.get 9
                                i32.load offset=24
                              else
                                i32.const 0
                              end
                              local.get 1
                              local.get 6
                              i32.const 8
                              i32.add
                              call $fn_5716
                              local.tee 2
                              i32.eqz
                              if  ;; label = @14
                                local.get 13
                                local.set 1
                                br 11 (;@3;)
                              end
                              block  ;; label = @14
                                local.get 4
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 7
                                i32.load
                                i32.load
                                i32.load offset=8
                                i32.const 59556
                                call $fn_235
                                local.get 2
                                i32.const 255
                                i32.and
                                i32.const 142
                                i32.ne
                                br_if 0 (;@14;)
                                br_if 0 (;@14;)
                                local.get 6
                                i32.load offset=12
                                local.tee 1
                                i32.load offset=20
                                local.tee 2
                                if  ;; label = @15
                                  local.get 1
                                  i32.const 0
                                  i32.const 0
                                  i32.const 0
                                  local.get 2
                                  call_indirect (type 8)
                                  br_if 5 (;@10;)
                                end
                                local.get 1
                                i32.const 0
                                i32.store offset=8
                                local.get 0
                                local.get 1
                                local.get 14
                                local.get 3
                                call $fn_5715
                                local.tee 2
                                br_if 0 (;@14;)
                                local.get 1
                                i32.load offset=28
                                local.set 0
                                local.get 6
                                i32.load8_u offset=7
                                local.get 1
                                i32.load offset=24
                                local.tee 2
                                if  ;; label = @15
                                  local.get 1
                                  local.get 2
                                  call_indirect (type 0)
                                end
                                i32.const 0
                                local.set 2
                                br_if 13 (;@1;)
                                local.get 0
                                local.get 1
                                local.get 0
                                i32.load offset=8
                                call_indirect (type 2)
                                br 13 (;@1;)
                              end
                              local.get 13
                              local.set 1
                              local.get 2
                              i32.const 255
                              i32.and
                              i32.const 2
                              i32.ne
                              br_if 2 (;@11;)
                            end
                            local.get 7
                            i32.const 4
                            i32.add
                            local.tee 7
                            local.get 10
                            i32.lt_u
                            br_if 0 (;@12;)
                          end
                          local.get 1
                          local.set 13
                        end
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 2
                            i32.const 255
                            i32.and
                            local.tee 1
                            i32.const 81
                            i32.sub
                            br_table 1 (;@11;) 8 (;@4;) 8 (;@4;) 8 (;@4;) 1 (;@11;) 0 (;@12;)
                          end
                          local.get 1
                          i32.const 2
                          i32.ne
                          br_if 7 (;@4;)
                        end
                        local.get 4
                        i32.eqz
                        br_if 5 (;@5;)
                        local.get 6
                        i32.load offset=12
                        local.tee 1
                        br_if 0 (;@10;)
                        i32.const 0
                        local.set 1
                        i32.const 1
                        local.set 17
                        br 1 (;@9;)
                      end
                      local.get 1
                      i32.load offset=20
                      local.tee 2
                      if  ;; label = @10
                        local.get 1
                        i32.const 0
                        i32.const 0
                        i32.const 0
                        local.get 2
                        call_indirect (type 8)
                        br_if 1 (;@9;)
                      end
                      local.get 1
                      i32.const 0
                      i32.store offset=8
                      local.get 1
                      i32.load offset=4
                      local.tee 2
                      i32.eqz
                      br_if 0 (;@9;)
                      block  ;; label = @10
                        local.get 1
                        i32.load offset=20
                        local.tee 4
                        if  ;; label = @11
                          local.get 1
                          i32.const 0
                          local.get 6
                          i32.const 112
                          i32.add
                          i32.const 128
                          local.get 4
                          call_indirect (type 8)
                          local.set 2
                          br 1 (;@10;)
                        end
                        i32.const 128
                        local.get 2
                        local.get 2
                        i32.const 128
                        i32.ge_u
                        select
                        local.tee 2
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 6
                        i32.const 112
                        i32.add
                        local.get 1
                        i32.load
                        local.get 2
                        memory.copy
                      end
                      local.get 1
                      local.get 2
                      i32.store offset=8
                      local.get 2
                      i32.const 128
                      i32.lt_u
                      br_if 0 (;@9;)
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 6
                          i32.load8_u offset=112
                          br_if 0 (;@11;)
                          local.get 6
                          i32.load8_u offset=186
                          br_if 0 (;@11;)
                          local.get 6
                          i32.load8_u offset=194
                          br_if 0 (;@11;)
                          local.get 6
                          i32.load8_u offset=113
                          local.tee 2
                          i32.const 34
                          i32.sub
                          i32.const 255
                          i32.and
                          i32.const 223
                          i32.lt_u
                          br_if 0 (;@11;)
                          local.get 6
                          i32.load8_u offset=175
                          br_if 0 (;@11;)
                          local.get 6
                          i32.const 112
                          i32.add
                          local.get 2
                          i32.const 2
                          i32.add
                          i32.const 255
                          i32.and
                          i32.add
                          i32.load8_u
                          br_if 0 (;@11;)
                          local.get 6
                          i32.load8_s offset=195
                          local.tee 2
                          i32.const 0
                          i32.lt_s
                          br_if 0 (;@11;)
                          local.get 0
                          local.get 1
                          local.get 6
                          i32.load8_u offset=198
                          local.get 6
                          i32.load8_u offset=196
                          i32.const 16
                          i32.shl
                          local.get 2
                          i32.const 24
                          i32.shl
                          i32.or
                          local.get 6
                          i32.load8_u offset=197
                          i32.const 8
                          i32.shl
                          i32.or
                          i32.or
                          i32.const 127
                          i32.add
                          i32.const 2147483520
                          i32.and
                          i32.const 128
                          i32.add
                          local.get 14
                          local.get 3
                          call $fn_3528
                          local.tee 2
                          i32.const 255
                          i32.and
                          i32.const 2
                          i32.ne
                          br_if 1 (;@10;)
                        end
                        local.get 0
                        local.get 1
                        i32.const 0
                        local.get 14
                        local.get 3
                        call $fn_3528
                        local.set 2
                      end
                      local.get 2
                      i32.const 255
                      i32.and
                      local.tee 4
                      i32.const 85
                      i32.eq
                      br_if 1 (;@8;)
                      local.get 4
                      i32.const 2
                      i32.ne
                      br_if 2 (;@7;)
                      br 1 (;@8;)
                    end
                    i32.const 85
                    local.set 2
                  end
                  local.get 9
                  i32.load8_u
                  i32.const 4
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load
                  local.set 10
                  local.get 9
                  i32.load offset=12
                  local.set 7
                  local.get 6
                  i32.const -64
                  i32.sub
                  local.set 11
                  local.get 6
                  i32.const 16
                  i32.add
                  local.set 2
                  local.get 6
                  i32.const 112
                  i32.add
                  local.tee 4
                  i32.const 0
                  i32.store
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        if  ;; label = @11
                          local.get 2
                          block (result i32)  ;; label = @12
                            local.get 1
                            i32.load offset=20
                            local.tee 5
                            if  ;; label = @13
                              i32.const 85
                              local.get 1
                              i32.const 0
                              i32.const 0
                              i32.const 0
                              local.get 5
                              call_indirect (type 8)
                              br_if 1 (;@12;)
                              drop
                            end
                            local.get 1
                            i32.const 0
                            i32.store offset=8
                            local.get 2
                            i32.const 0
                            i32.store
                            local.get 4
                            i32.const 0
                            i32.store
                            local.get 1
                            i32.const 333319
                            local.get 11
                            call $fn_1551
                          end
                          i32.store
                          local.get 4
                          i32.const 0
                          i32.store offset=4
                          local.get 1
                          i32.load offset=20
                          local.tee 5
                          i32.eqz
                          br_if 1 (;@10;)
                          local.get 1
                          i32.const 0
                          i32.const 0
                          i32.const 0
                          local.get 5
                          call_indirect (type 8)
                          i32.eqz
                          br_if 1 (;@10;)
                          local.get 2
                          i32.const 85
                          i32.store offset=4
                          br 2 (;@9;)
                        end
                        local.get 2
                        i32.const 81
                        i32.store
                        local.get 4
                        i32.const 0
                        i32.store offset=4
                        local.get 2
                        i32.const 81
                        i32.store offset=4
                        local.get 4
                        i32.const 0
                        i32.store offset=8
                        local.get 2
                        i32.const 0
                        i32.store offset=8
                        local.get 2
                        local.get 0
                        local.get 2
                        local.get 7
                        local.get 4
                        i32.const 8
                        i32.add
                        local.get 11
                        i32.const 8
                        i32.add
                        call $fn_3522
                        i32.store offset=8
                        local.get 4
                        i32.const 0
                        i32.store offset=12
                        local.get 2
                        i32.const 0
                        i32.store offset=12
                        local.get 7
                        call $fn_218
                        local.tee 5
                        i32.const 18
                        i32.add
                        local.set 8
                        local.get 2
                        block (result i32)  ;; label = @11
                          block  ;; label = @12
                            local.get 5
                            i32.const -17
                            i32.ge_s
                            if  ;; label = @13
                              local.get 0
                              i32.load
                              local.tee 12
                              local.get 8
                              local.get 12
                              i32.load offset=4
                              call_indirect (type 3)
                              local.tee 8
                              br_if 1 (;@12;)
                              i32.const 64
                              br 2 (;@11;)
                            end
                            i32.const 6
                            local.get 8
                            br_if 1 (;@11;)
                            drop
                            i32.const 0
                            local.set 8
                          end
                          local.get 5
                          if  ;; label = @12
                            local.get 8
                            local.get 7
                            local.get 5
                            memory.copy
                          end
                          local.get 5
                          local.get 8
                          i32.add
                          local.tee 5
                          i32.const 68519
                          v128.load align=1
                          v128.store align=1
                          local.get 5
                          i32.const 68535
                          i32.load16_u align=1
                          i32.store16 offset=16 align=1
                          local.get 4
                          local.get 8
                          i32.store offset=12
                          local.get 11
                          i32.const 0
                          i32.store offset=12
                          i32.const 0
                        end
                        i32.store offset=12
                        i32.const 0
                        local.set 8
                        local.get 4
                        i32.const 0
                        i32.store offset=16
                        local.get 2
                        i32.const 0
                        i32.store offset=16
                        i32.const 6
                        local.set 5
                        local.get 7
                        call $fn_218
                        local.tee 12
                        i32.const 6
                        i32.add
                        local.set 16
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 12
                            i32.const -5
                            i32.ge_s
                            if  ;; label = @13
                              local.get 0
                              i32.load
                              local.tee 5
                              local.get 16
                              local.get 5
                              i32.load offset=4
                              call_indirect (type 3)
                              local.tee 8
                              br_if 1 (;@12;)
                              i32.const 64
                              local.set 5
                              br 2 (;@11;)
                            end
                            local.get 16
                            br_if 1 (;@11;)
                          end
                          local.get 12
                          if  ;; label = @12
                            local.get 8
                            local.get 7
                            local.get 12
                            memory.copy
                          end
                          local.get 8
                          local.get 12
                          i32.add
                          local.tee 5
                          i32.const 68531
                          i32.load align=1
                          i32.store align=1
                          local.get 5
                          i32.const 68535
                          i32.load16_u align=1
                          i32.store16 offset=4 align=1
                          local.get 4
                          local.get 8
                          i32.store offset=16
                          i32.const 0
                          local.set 5
                          local.get 11
                          i32.const 0
                          i32.store offset=16
                        end
                        local.get 2
                        local.get 5
                        i32.store offset=16
                        local.get 4
                        i32.const 0
                        i32.store offset=20
                        local.get 2
                        i32.const 0
                        i32.store offset=20
                        local.get 2
                        local.get 0
                        i32.load
                        local.get 7
                        i32.const 106866
                        call $fn_1234
                        local.tee 5
                        if (result i32)  ;; label = @11
                          local.get 4
                          local.get 5
                          i32.store offset=20
                          local.get 11
                          i32.const 0
                          i32.store offset=20
                          i32.const 0
                        else
                          i32.const 64
                        end
                        i32.store offset=20
                        local.get 4
                        i32.const 0
                        i32.store offset=24
                        local.get 2
                        i32.const 0
                        i32.store offset=24
                        local.get 2
                        local.get 0
                        i32.load
                        local.get 7
                        i32.const 106894
                        call $fn_1234
                        local.tee 5
                        if (result i32)  ;; label = @11
                          local.get 4
                          local.get 5
                          i32.store offset=24
                          local.get 11
                          i32.const 0
                          i32.store offset=24
                          i32.const 0
                        else
                          i32.const 64
                        end
                        i32.store offset=24
                        local.get 4
                        i32.const 0
                        i32.store offset=28
                        local.get 2
                        i32.const 0
                        i32.store offset=28
                        local.get 2
                        local.get 0
                        local.get 2
                        local.get 7
                        local.get 4
                        i32.const 28
                        i32.add
                        local.get 11
                        i32.const 28
                        i32.add
                        call $fn_3521
                        i32.store offset=28
                        local.get 4
                        i32.const 0
                        i32.store offset=32
                        local.get 2
                        i32.const 0
                        i32.store offset=32
                        local.get 2
                        local.get 0
                        local.get 2
                        local.get 7
                        local.get 4
                        i32.const 32
                        i32.add
                        local.get 11
                        i32.const 32
                        i32.add
                        call $fn_3520
                        i32.store offset=32
                        br 2 (;@8;)
                      end
                      local.get 1
                      i32.const 0
                      i32.store offset=8
                      local.get 2
                      i32.const 0
                      i32.store offset=4
                      local.get 4
                      i32.const 0
                      i32.store offset=4
                      local.get 2
                      local.get 1
                      i32.const 333312
                      local.get 11
                      i32.const 4
                      i32.add
                      call $fn_1551
                      i32.store offset=4
                    end
                    local.get 4
                    i32.const 0
                    i32.store offset=8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        i32.load offset=20
                        local.tee 5
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 1
                        i32.const 0
                        i32.const 0
                        i32.const 0
                        local.get 5
                        call_indirect (type 8)
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 2
                        i32.const 85
                        i32.store offset=8
                        br 1 (;@9;)
                      end
                      local.get 1
                      i32.const 0
                      i32.store offset=8
                      local.get 2
                      i32.const 0
                      i32.store offset=8
                      local.get 2
                      local.get 0
                      local.get 2
                      local.get 7
                      local.get 4
                      i32.const 8
                      i32.add
                      local.get 11
                      i32.const 8
                      i32.add
                      call $fn_3522
                      i32.store offset=8
                    end
                    local.get 4
                    i32.const 0
                    i32.store offset=12
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        i32.load offset=20
                        local.tee 5
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 1
                        i32.const 0
                        i32.const 0
                        i32.const 0
                        local.get 5
                        call_indirect (type 8)
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 2
                        i32.const 85
                        i32.store offset=12
                        br 1 (;@9;)
                      end
                      local.get 1
                      i32.const 0
                      i32.store offset=8
                      local.get 2
                      i32.const 0
                      i32.store offset=12
                      local.get 7
                      call $fn_218
                      local.tee 8
                      i32.const 18
                      i32.add
                      local.set 5
                      local.get 2
                      block (result i32)  ;; label = @10
                        block  ;; label = @11
                          local.get 8
                          i32.const -17
                          i32.ge_s
                          if  ;; label = @12
                            local.get 0
                            i32.load
                            local.tee 12
                            local.get 5
                            local.get 12
                            i32.load offset=4
                            call_indirect (type 3)
                            local.tee 5
                            br_if 1 (;@11;)
                            i32.const 64
                            br 2 (;@10;)
                          end
                          i32.const 6
                          local.get 5
                          br_if 1 (;@10;)
                          drop
                          i32.const 0
                          local.set 5
                        end
                        local.get 8
                        if  ;; label = @11
                          local.get 5
                          local.get 7
                          local.get 8
                          memory.copy
                        end
                        local.get 5
                        local.get 8
                        i32.add
                        local.tee 8
                        i32.const 68519
                        v128.load align=1
                        v128.store align=1
                        local.get 8
                        i32.const 68535
                        i32.load16_u align=1
                        i32.store16 offset=16 align=1
                        local.get 4
                        local.get 5
                        i32.store offset=12
                        local.get 11
                        i32.const 0
                        i32.store offset=12
                        i32.const 0
                      end
                      i32.store offset=12
                    end
                    local.get 4
                    i32.const 0
                    i32.store offset=16
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        i32.load offset=20
                        local.tee 5
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 1
                        i32.const 0
                        i32.const 0
                        i32.const 0
                        local.get 5
                        call_indirect (type 8)
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 2
                        i32.const 85
                        i32.store offset=16
                        br 1 (;@9;)
                      end
                      local.get 1
                      i32.const 0
                      i32.store offset=8
                      local.get 2
                      i32.const 0
                      i32.store offset=16
                      i32.const 6
                      local.set 5
                      local.get 7
                      call $fn_218
                      local.tee 8
                      i32.const 6
                      i32.add
                      local.set 12
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 8
                          i32.const -5
                          i32.ge_s
                          if  ;; label = @12
                            local.get 0
                            i32.load
                            local.tee 5
                            local.get 12
                            local.get 5
                            i32.load offset=4
                            call_indirect (type 3)
                            local.tee 5
                            br_if 1 (;@11;)
                            i32.const 64
                            local.set 5
                            br 2 (;@10;)
                          end
                          local.get 12
                          br_if 1 (;@10;)
                          i32.const 0
                          local.set 5
                        end
                        local.get 8
                        if  ;; label = @11
                          local.get 5
                          local.get 7
                          local.get 8
                          memory.copy
                        end
                        local.get 5
                        local.get 8
                        i32.add
                        local.tee 8
                        i32.const 68531
                        i32.load align=1
                        i32.store align=1
                        local.get 8
                        i32.const 68535
                        i32.load16_u align=1
                        i32.store16 offset=4 align=1
                        local.get 4
                        local.get 5
                        i32.store offset=16
                        i32.const 0
                        local.set 5
                        local.get 11
                        i32.const 0
                        i32.store offset=16
                      end
                      local.get 2
                      local.get 5
                      i32.store offset=16
                    end
                    local.get 4
                    i32.const 0
                    i32.store offset=20
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        i32.load offset=20
                        local.tee 5
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 1
                        i32.const 0
                        i32.const 0
                        i32.const 0
                        local.get 5
                        call_indirect (type 8)
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 2
                        i32.const 85
                        i32.store offset=20
                        br 1 (;@9;)
                      end
                      local.get 1
                      i32.const 0
                      i32.store offset=8
                      local.get 2
                      i32.const 0
                      i32.store offset=20
                      local.get 2
                      local.get 0
                      i32.load
                      local.get 7
                      i32.const 106866
                      call $fn_1234
                      local.tee 5
                      if (result i32)  ;; label = @10
                        local.get 4
                        local.get 5
                        i32.store offset=20
                        local.get 11
                        i32.const 0
                        i32.store offset=20
                        i32.const 0
                      else
                        i32.const 64
                      end
                      i32.store offset=20
                    end
                    local.get 4
                    i32.const 0
                    i32.store offset=24
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        i32.load offset=20
                        local.tee 5
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 1
                        i32.const 0
                        i32.const 0
                        i32.const 0
                        local.get 5
                        call_indirect (type 8)
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 2
                        i32.const 85
                        i32.store offset=24
                        br 1 (;@9;)
                      end
                      local.get 1
                      i32.const 0
                      i32.store offset=8
                      local.get 2
                      i32.const 0
                      i32.store offset=24
                      local.get 2
                      local.get 0
                      i32.load
                      local.get 7
                      i32.const 106894
                      call $fn_1234
                      local.tee 5
                      if (result i32)  ;; label = @10
                        local.get 4
                        local.get 5
                        i32.store offset=24
                        local.get 11
                        i32.const 0
                        i32.store offset=24
                        i32.const 0
                      else
                        i32.const 64
                      end
                      i32.store offset=24
                    end
                    local.get 4
                    i32.const 0
                    i32.store offset=28
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        i32.load offset=20
                        local.tee 5
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 1
                        i32.const 0
                        i32.const 0
                        i32.const 0
                        local.get 5
                        call_indirect (type 8)
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 2
                        i32.const 85
                        i32.store offset=28
                        br 1 (;@9;)
                      end
                      local.get 1
                      i32.const 0
                      i32.store offset=8
                      local.get 2
                      i32.const 0
                      i32.store offset=28
                      local.get 2
                      local.get 0
                      local.get 2
                      local.get 7
                      local.get 4
                      i32.const 28
                      i32.add
                      local.get 11
                      i32.const 28
                      i32.add
                      call $fn_3521
                      i32.store offset=28
                    end
                    local.get 4
                    i32.const 0
                    i32.store offset=32
                    block  ;; label = @9
                      local.get 1
                      i32.load offset=20
                      local.tee 5
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 1
                      i32.const 0
                      i32.const 0
                      i32.const 0
                      local.get 5
                      call_indirect (type 8)
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      i32.const 85
                      i32.store offset=32
                      br 1 (;@8;)
                    end
                    local.get 1
                    i32.const 0
                    i32.store offset=8
                    local.get 2
                    i32.const 0
                    i32.store offset=32
                    local.get 2
                    local.get 0
                    local.get 2
                    local.get 7
                    local.get 4
                    i32.const 32
                    i32.add
                    local.get 11
                    i32.const 32
                    i32.add
                    call $fn_3520
                    i32.store offset=32
                  end
                  i32.const 0
                  local.set 7
                  i32.const 2
                  local.set 5
                  i32.const 0
                  local.set 2
                  loop  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        i32.const 3
                        i32.shl
                        i32.const 916640
                        i32.add
                        i32.load offset=4
                        i32.const 3
                        i32.sub
                        local.tee 8
                        i32.const 1
                        i32.le_u
                        i32.const 0
                        local.get 7
                        i32.const 255
                        i32.and
                        select
                        br_if 0 (;@10;)
                        local.get 2
                        i32.const 2
                        i32.shl
                        local.tee 12
                        local.get 6
                        i32.const 16
                        i32.add
                        i32.add
                        i32.load
                        br_if 0 (;@10;)
                        local.get 6
                        i32.const 112
                        i32.add
                        local.get 12
                        i32.add
                        i32.load
                        local.tee 5
                        i32.eqz
                        if  ;; label = @11
                          local.get 9
                          i32.load offset=12
                          local.set 5
                        end
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 0
                            i32.load
                            local.tee 11
                            i32.const 40
                            local.get 11
                            i32.load offset=4
                            call_indirect (type 3)
                            local.tee 4
                            i32.eqz
                            if  ;; label = @13
                              i32.const 64
                              local.set 5
                              br 1 (;@12;)
                            end
                            local.get 4
                            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                            v128.store offset=16 align=1
                            local.get 4
                            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                            v128.store align=1
                            local.get 4
                            i64.const 0
                            i64.store offset=32 align=1
                            local.get 4
                            local.get 11
                            i32.store offset=28
                            local.get 4
                            local.get 5
                            call $fn_2098
                            local.tee 5
                            i32.eqz
                            br_if 1 (;@11;)
                            local.get 11
                            local.get 4
                            local.get 11
                            i32.load offset=8
                            call_indirect (type 2)
                          end
                          i32.const 1
                          local.get 7
                          local.get 5
                          i32.const 255
                          i32.and
                          i32.const 81
                          i32.eq
                          select
                          local.get 7
                          local.get 8
                          i32.const 2
                          i32.lt_u
                          select
                          local.set 7
                          br 1 (;@10;)
                        end
                        local.get 0
                        local.get 4
                        local.get 6
                        i32.const -64
                        i32.sub
                        local.get 12
                        i32.add
                        i32.load
                        local.get 14
                        local.get 3
                        call $fn_3528
                        local.set 5
                        local.get 4
                        i32.load offset=28
                        local.set 11
                        local.get 4
                        i32.load offset=24
                        local.tee 12
                        if  ;; label = @11
                          local.get 4
                          local.get 12
                          call_indirect (type 0)
                        end
                        local.get 11
                        local.get 4
                        local.get 11
                        i32.load offset=8
                        call_indirect (type 2)
                        local.get 5
                        i32.eqz
                        if  ;; label = @11
                          i32.const 0
                          local.set 5
                          br 2 (;@9;)
                        end
                        i32.const 1
                        local.get 7
                        local.get 8
                        i32.const 2
                        i32.lt_u
                        select
                        local.set 7
                      end
                      local.get 2
                      i32.const 1
                      i32.add
                      local.tee 2
                      i32.const 9
                      i32.ne
                      br_if 1 (;@8;)
                    end
                  end
                  local.get 6
                  i32.load offset=112
                  local.tee 0
                  if  ;; label = @8
                    local.get 10
                    local.get 0
                    local.get 10
                    i32.load offset=8
                    call_indirect (type 2)
                    local.get 6
                    i32.const 0
                    i32.store offset=112
                  end
                  local.get 6
                  i32.load offset=116
                  local.tee 0
                  if  ;; label = @8
                    local.get 10
                    local.get 0
                    local.get 10
                    i32.load offset=8
                    call_indirect (type 2)
                    local.get 6
                    i32.const 0
                    i32.store offset=116
                  end
                  local.get 6
                  i32.load offset=120
                  local.tee 0
                  if  ;; label = @8
                    local.get 10
                    local.get 0
                    local.get 10
                    i32.load offset=8
                    call_indirect (type 2)
                    local.get 6
                    i32.const 0
                    i32.store offset=120
                  end
                  local.get 6
                  i32.load offset=124
                  local.tee 0
                  if  ;; label = @8
                    local.get 10
                    local.get 0
                    local.get 10
                    i32.load offset=8
                    call_indirect (type 2)
                    local.get 6
                    i32.const 0
                    i32.store offset=124
                  end
                  local.get 6
                  i32.load offset=128
                  local.tee 0
                  if  ;; label = @8
                    local.get 10
                    local.get 0
                    local.get 10
                    i32.load offset=8
                    call_indirect (type 2)
                  end
                  local.get 6
                  i32.load offset=132
                  local.tee 0
                  if  ;; label = @8
                    local.get 10
                    local.get 0
                    local.get 10
                    i32.load offset=8
                    call_indirect (type 2)
                  end
                  local.get 6
                  i32.load offset=136
                  local.tee 0
                  if  ;; label = @8
                    local.get 10
                    local.get 0
                    local.get 10
                    i32.load offset=8
                    call_indirect (type 2)
                  end
                  local.get 6
                  i32.load offset=140
                  local.tee 0
                  if  ;; label = @8
                    local.get 10
                    local.get 0
                    local.get 10
                    i32.load offset=8
                    call_indirect (type 2)
                  end
                  local.get 6
                  i32.load offset=144
                  local.tee 0
                  if  ;; label = @8
                    local.get 10
                    local.get 0
                    local.get 10
                    i32.load offset=8
                    call_indirect (type 2)
                  end
                  local.get 5
                  i32.eqz
                  br_if 1 (;@6;)
                  i32.const 2
                  local.set 2
                  br 3 (;@4;)
                end
                local.get 2
                br_if 1 (;@5;)
              end
              i32.const 0
              local.set 2
              local.get 17
              br_if 4 (;@1;)
              local.get 6
              i32.load8_u offset=7
              local.get 1
              i32.load offset=28
              local.set 0
              local.get 1
              i32.load offset=24
              local.tee 4
              if  ;; label = @6
                local.get 1
                local.get 4
                call_indirect (type 0)
              end
              br_if 4 (;@1;)
              local.get 0
              local.get 1
              local.get 0
              i32.load offset=8
              call_indirect (type 2)
              br 4 (;@1;)
            end
            i32.const 2
            local.get 2
            local.get 2
            i32.const 255
            i32.and
            i32.const 2
            i32.eq
            select
            local.set 2
          end
          block  ;; label = @4
            local.get 6
            i32.load offset=12
            local.tee 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            i32.load8_u offset=7
            local.get 0
            i32.load offset=28
            local.set 1
            local.get 0
            i32.load offset=24
            local.tee 4
            if  ;; label = @5
              local.get 0
              local.get 4
              call_indirect (type 0)
            end
            br_if 0 (;@4;)
            local.get 1
            local.get 0
            local.get 1
            i32.load offset=8
            call_indirect (type 2)
          end
          local.get 13
          local.set 1
          br 1 (;@2;)
        end
        local.get 15
        i32.const 12
        local.get 15
        i32.load offset=4
        call_indirect (type 3)
        local.tee 2
        i32.eqz
        if  ;; label = @3
          i32.const 64
          local.set 2
          br 1 (;@2;)
        end
        local.get 2
        local.get 6
        i32.load offset=8
        local.tee 0
        i32.store offset=8
        local.get 2
        local.get 0
        i32.load offset=96
        local.tee 1
        i32.load offset=20
        local.tee 4
        i32.store
        local.get 2
        i32.const 0
        i32.store offset=4
        block  ;; label = @3
          local.get 4
          if  ;; label = @4
            local.get 4
            local.get 2
            i32.store offset=4
            br 1 (;@3;)
          end
          local.get 1
          local.get 2
          i32.store offset=16
        end
        local.get 1
        local.get 2
        i32.store offset=20
        block  ;; label = @3
          local.get 14
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 0
            call $fn_5718
            local.tee 2
            br_if 1 (;@3;)
            local.get 0
            local.get 6
            i32.const 112
            i32.add
            call $fn_2624
            local.tee 2
            br_if 1 (;@3;)
            local.get 0
            local.get 6
            i32.load offset=112
            i32.store offset=88
          end
          block  ;; label = @4
            local.get 0
            i32.load offset=8
            local.tee 2
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load16_s offset=74
            local.tee 1
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 0
              i32.const 0
              local.get 1
              i32.sub
              local.tee 1
              i32.store16 offset=74
            end
            local.get 2
            i32.const 32
            i32.and
            br_if 0 (;@4;)
            local.get 0
            local.get 1
            i32.store16 offset=78
          end
          block  ;; label = @4
            local.get 2
            i32.const 2
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=28
            local.tee 4
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=32
            local.set 13
            i32.const 0
            local.set 1
            loop  ;; label = @5
              i32.const 0
              local.set 7
              local.get 13
              local.get 1
              i32.const 4
              i32.shl
              i32.add
              local.tee 2
              i32.load16_s
              local.tee 9
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 2
                i32.const 0
                local.get 9
                i32.sub
                local.tee 9
                i32.store16
                local.get 9
                i32.extend16_s
                i32.const 0
                i32.lt_s
                local.set 7
              end
              local.get 2
              i32.load offset=8
              local.tee 9
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 2
                i32.const 0
                local.get 9
                i32.sub
                i32.store offset=8
              end
              local.get 2
              i32.load offset=12
              local.tee 9
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 2
                i32.const 0
                local.get 9
                i32.sub
                i32.store offset=12
              end
              local.get 7
              if  ;; label = @6
                local.get 2
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store align=4
              end
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              local.get 4
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 0
          i32.load offset=128
          local.tee 1
          i32.const 255
          i32.store8 offset=56
          local.get 1
          i64.const 0
          i64.store offset=16 align=4
          local.get 1
          v128.const i32x4 0x00010000 0x00000000 0x00000000 0x00010000
          v128.store align=4
          local.get 3
          if  ;; label = @4
            local.get 3
            local.get 0
            i32.store
            i32.const 0
            local.set 2
            br 3 (;@1;)
          end
          local.get 0
          call $fn_1553
          i32.const 0
          local.set 2
          br 2 (;@1;)
        end
        local.get 0
        i32.load offset=96
        local.tee 3
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=128
        local.tee 1
        i32.load offset=64
        local.tee 4
        if  ;; label = @3
          local.get 1
          local.get 4
          i32.const 1
          i32.sub
          i32.store offset=64
          br 2 (;@1;)
        end
        local.get 3
        i32.load offset=16
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        i32.load offset=8
        local.set 13
        loop  ;; label = @3
          local.get 0
          local.get 1
          i32.load offset=8
          i32.ne
          if  ;; label = @4
            local.get 1
            i32.load offset=4
            local.tee 1
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
        end
        local.get 1
        i32.load offset=4
        local.set 4
        block  ;; label = @3
          local.get 1
          i32.load
          local.tee 9
          if  ;; label = @4
            local.get 9
            local.get 4
            i32.store offset=4
            br 1 (;@3;)
          end
          local.get 3
          local.get 4
          i32.store offset=16
        end
        block  ;; label = @3
          local.get 4
          if  ;; label = @4
            local.get 4
            local.get 9
            i32.store
            br 1 (;@3;)
          end
          local.get 3
          local.get 9
          i32.store offset=20
        end
        local.get 13
        local.get 1
        local.get 13
        i32.load offset=8
        call_indirect (type 2)
        local.get 13
        local.get 0
        local.get 3
        call $fn_1794
        br 1 (;@1;)
      end
      local.get 6
      i32.load offset=8
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 15
      local.get 0
      local.get 1
      call $fn_1794
    end
    local.get 6
    i32.const 240
    i32.add
    global.set 0
    local.get 2)
  ;; Function 2096
  ;; Public source: ft_service_list_lookup | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_2096 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 2
        local.get 1
        call $fn_235
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=4
          return
        end
        local.get 0
        i32.load offset=8
        local.set 2
        local.get 0
        i32.const 8
        i32.add
        local.set 0
        local.get 2
        br_if 0 (;@2;)
      end
    end
    i32.const 0)
  ;; Function 2097
  ;; Public source: SkPath::isLine(SkPoint*) const | src/core/SkPath.cpp | match: exact
  (func $fn_2097 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load
        local.tee 0
        i32.load offset=56
        i32.const 2
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=52
        i32.load8_u offset=1
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        i32.const 1
        local.set 2
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=40
        local.tee 3
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        local.get 0
        i32.load offset=36
        local.tee 0
        i64.load align=4
        i64.store align=4
        local.get 3
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        local.get 1
        local.get 0
        i64.load offset=8 align=4
        i64.store offset=8 align=4
      end
      local.get 2
      return
    end
    unreachable)
  ;; Function 2098
  ;; Public source: FT_Stream_Open | third_party/externals/freetype/src/base/ftsystem.c | match: close
  (func $fn_2098 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.eqz
    if  ;; label = @1
      i32.const 40
      return
    end
    local.get 0
    local.get 1
    i32.store offset=16
    local.get 0
    i64.const 0
    i64.store offset=8 align=4
    local.get 0
    i64.const 0
    i64.store offset=20 align=4
    local.get 0
    i32.const 0
    i32.store
    local.get 1
    i32.const 69141
    call $fn_6017
    local.tee 1
    i32.eqz
    if  ;; label = @1
      i32.const 1
      return
    end
    local.get 1
    i32.const 0
    i32.const 2
    call $fn_2148
    local.get 0
    local.get 1
    call $fn_2711
    local.tee 2
    i32.store offset=4
    local.get 2
    i32.eqz
    if  ;; label = @1
      local.get 1
      call $fn_3662
      i32.const 81
      return
    end
    local.get 1
    i32.const 0
    i32.const 0
    call $fn_2148
    local.get 0
    i32.const 1462
    i32.store offset=24
    local.get 0
    i32.const 1463
    i32.store offset=20
    local.get 0
    local.get 1
    i32.store offset=12
    i32.const 0)
  ;; Function 2099
  ;; Initial table slot: 1432
  (func $fn_2099 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=276
    local.set 1
    local.get 0
    i32.const 1
    i32.atomic.rmw.add offset=236
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.const 236
      i32.add
      i32.const 1
      call $fn_255
    end
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=232
      local.tee 3
      i32.const 4
      i32.add
      local.set 2
      local.get 3
      i32.const 1
      i32.atomic.rmw.sub offset=4
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 2
        call $fn_253
      end
      local.get 0
      local.get 0
      i32.load offset=308
      local.get 1
      i32.add
      i32.store offset=308
      local.get 0
      i32.load8_u offset=312
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=232
        local.tee 0
        local.get 0
        i32.load offset=40
        local.get 1
        i32.add
        i32.store offset=40
      end
      local.get 2
      i32.const 1
      i32.atomic.rmw.add
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      call $fn_255
    end)
