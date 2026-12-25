  ;; Function 8700
  ;; Public source: icu::LSTMBreakEngine::name() const | third_party/externals/icu/source/common/lstmbe.cpp | match: exact
  ;; Initial table slot: 4119
  (func $fn_8700 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=156
    i32.load offset=8)
  ;; Function 8701
  ;; Public source: icu::LSTMBreakEngine::~LSTMBreakEngine() | match: exact
  ;; Initial table slot: 4117
  (func $fn_8701 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1821268
    i32.store
    local.get 0
    i32.load offset=156
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.load
      call $fn_367
      local.get 1
      i32.load offset=144
      call $fn_305
      local.get 1
      call $fn_222
    end
    local.get 0
    i32.load offset=160
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    call $fn_3187
    call $fn_222)
  ;; Function 8702
  ;; Public source: void (anonymous namespace)::downsample_2_3<(anonymous namespace)::ColorTypeFilter_16161616>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 171
  (func $fn_8702 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i64 i64 i64 i64 i64 i64)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.tee 8
      local.get 2
      i32.add
      local.set 9
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 4
          i32.lt_u
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          local.get 3
          i32.const 4
          i32.shl
          i32.add
          local.tee 4
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          i32.lt_u
          local.get 9
          local.get 0
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          local.tee 5
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          local.get 4
          i32.add
          i32.lt_u
          local.get 5
          local.get 8
          i32.gt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 4
          i32.lt_u
          local.get 1
          local.get 5
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 8
          local.get 3
          i32.const 2147483646
          i32.and
          local.tee 6
          i32.const 4
          i32.shl
          local.tee 2
          i32.add
          local.set 4
          local.get 2
          local.get 9
          i32.add
          local.set 5
          local.get 1
          local.get 2
          i32.add
          local.set 2
          loop  ;; label = @4
            local.get 0
            local.get 10
            i32.const 3
            i32.shl
            i32.add
            local.get 1
            local.get 10
            i32.const 4
            i32.shl
            local.tee 11
            i32.add
            local.tee 7
            v128.load align=8
            local.tee 12
            local.get 7
            v128.load offset=16 align=8
            local.tee 13
            i8x16.shuffle 8 9 10 11 12 13 14 15 24 25 26 27 28 29 30 31
            local.tee 18
            i32.const 32
            i64x2.shr_u
            v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
            v128.and
            local.get 12
            local.get 13
            i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
            local.tee 19
            i32.const 32
            i64x2.shr_u
            v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
            v128.and
            i64x2.add
            local.get 8
            local.get 11
            i32.add
            local.tee 7
            v128.load align=8
            local.tee 14
            local.get 7
            v128.load offset=16 align=8
            local.tee 15
            i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
            local.tee 20
            i32.const 31
            i64x2.shr_u
            v128.const i32x4 0x0001fffe 0x00000000 0x0001fffe 0x00000000
            v128.and
            i64x2.add
            local.get 14
            local.get 15
            i8x16.shuffle 8 9 10 11 12 13 14 15 24 25 26 27 28 29 30 31
            local.tee 21
            i32.const 31
            i64x2.shr_u
            v128.const i32x4 0x0001fffe 0x00000000 0x0001fffe 0x00000000
            v128.and
            i64x2.add
            local.get 9
            local.get 11
            i32.add
            local.tee 7
            v128.load align=8
            local.tee 16
            local.get 7
            v128.load offset=16 align=8
            local.tee 17
            i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
            local.tee 22
            i32.const 32
            i64x2.shr_u
            v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
            v128.and
            i64x2.add
            local.get 16
            local.get 17
            i8x16.shuffle 8 9 10 11 12 13 14 15 24 25 26 27 28 29 30 31
            local.tee 23
            i32.const 32
            i64x2.shr_u
            v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
            v128.and
            i64x2.add
            i32.const 3
            i64x2.shr_u
            local.get 18
            i32.const 48
            i64x2.shr_u
            local.get 19
            i32.const 48
            i64x2.shr_u
            i64x2.add
            local.get 20
            i32.const 47
            i64x2.shr_u
            v128.const i32x4 0x0001fffe 0x00000000 0x0001fffe 0x00000000
            v128.and
            i64x2.add
            local.get 22
            i32.const 48
            i64x2.shr_u
            i64x2.add
            local.get 21
            i32.const 47
            i64x2.shr_u
            v128.const i32x4 0x0001fffe 0x00000000 0x0001fffe 0x00000000
            v128.and
            i64x2.add
            local.get 23
            i32.const 48
            i64x2.shr_u
            i64x2.add
            i32.const 13
            i64x2.shl
            v128.const i32x4 0xffff0000 0x00000000 0xffff0000 0x00000000
            v128.and
            v128.or
            i32.const 32
            i64x2.shl
            local.get 12
            local.get 13
            i8x16.shuffle 8 9 10 11 24 25 26 27 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shr_u
            local.get 12
            local.get 13
            i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shr_u
            i32x4.add
            local.get 14
            local.get 15
            i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
            i32.const 15
            i32x4.shr_u
            v128.const i32x4 0x0001fffe 0x0001fffe 0x0001fffe 0x0001fffe
            v128.and
            i32x4.add
            local.get 16
            local.get 17
            i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shr_u
            i32x4.add
            local.get 14
            local.get 15
            i8x16.shuffle 8 9 10 11 24 25 26 27 0 1 2 3 0 1 2 3
            i32.const 15
            i32x4.shr_u
            v128.const i32x4 0x0001fffe 0x0001fffe 0x0001fffe 0x0001fffe
            v128.and
            i32x4.add
            local.get 16
            local.get 17
            i8x16.shuffle 8 9 10 11 24 25 26 27 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shr_u
            i32x4.add
            i32.const 13
            i32x4.shl
            v128.const i32x4 0xffff0000 0xffff0000 0xffff0000 0xffff0000
            v128.and
            local.get 18
            v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
            v128.and
            local.get 19
            v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
            v128.and
            i64x2.add
            local.get 20
            i32.const 1
            i64x2.shl
            v128.const i32x4 0x0001fffe 0x00000000 0x0001fffe 0x00000000
            v128.and
            i64x2.add
            local.get 22
            v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
            v128.and
            i64x2.add
            local.get 21
            i32.const 1
            i64x2.shl
            v128.const i32x4 0x0001fffe 0x00000000 0x0001fffe 0x00000000
            v128.and
            i64x2.add
            local.get 23
            v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
            v128.and
            i64x2.add
            v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i32.const 3
            i32x4.shr_u
            v128.or
            i64x2.extend_low_i32x4_u
            v128.or
            v128.store align=8
            local.get 10
            i32.const 2
            i32.add
            local.tee 10
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 6
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 1
        local.set 2
        local.get 9
        local.set 5
        local.get 8
        local.set 4
      end
      loop  ;; label = @2
        local.get 0
        local.get 6
        i32.const 3
        i32.shl
        i32.add
        local.get 2
        i64.load offset=8
        local.tee 24
        i64.const 32
        i64.shr_u
        i64.const 65535
        i64.and
        local.get 2
        i64.load
        local.tee 25
        i64.const 32
        i64.shr_u
        i64.const 65535
        i64.and
        i64.add
        local.get 4
        i64.load
        local.tee 26
        i64.const 31
        i64.shr_u
        i64.const 131070
        i64.and
        i64.add
        local.get 4
        i64.load offset=8
        local.tee 27
        i64.const 31
        i64.shr_u
        i64.const 131070
        i64.and
        i64.add
        local.get 5
        i64.load
        local.tee 28
        i64.const 32
        i64.shr_u
        i64.const 65535
        i64.and
        i64.add
        local.get 5
        i64.load offset=8
        local.tee 29
        i64.const 32
        i64.shr_u
        i64.const 65535
        i64.and
        i64.add
        i64.const 3
        i64.shr_u
        local.get 24
        i64.const 48
        i64.shr_u
        local.get 25
        i64.const 48
        i64.shr_u
        i64.add
        local.get 26
        i64.const 47
        i64.shr_u
        i64.const 131070
        i64.and
        i64.add
        local.get 28
        i64.const 48
        i64.shr_u
        i64.add
        local.get 27
        i64.const 47
        i64.shr_u
        i64.const 131070
        i64.and
        i64.add
        local.get 29
        i64.const 48
        i64.shr_u
        i64.add
        i64.const 13
        i64.shl
        i64.const 4294901760
        i64.and
        i64.or
        i64.const 32
        i64.shl
        local.get 24
        i32.wrap_i64
        i32.const 16
        i32.shr_u
        local.get 25
        i32.wrap_i64
        i32.const 16
        i32.shr_u
        i32.add
        local.get 26
        i32.wrap_i64
        i32.const 15
        i32.shr_u
        i32.const 131070
        i32.and
        i32.add
        local.get 28
        i32.wrap_i64
        i32.const 16
        i32.shr_u
        i32.add
        local.get 27
        i32.wrap_i64
        i32.const 15
        i32.shr_u
        i32.const 131070
        i32.and
        i32.add
        local.get 29
        i32.wrap_i64
        i32.const 16
        i32.shr_u
        i32.add
        i32.const 13
        i32.shl
        i32.const -65536
        i32.and
        local.get 24
        i64.const 65535
        i64.and
        local.get 25
        i64.const 65535
        i64.and
        i64.add
        local.get 26
        i64.const 1
        i64.shl
        i64.const 131070
        i64.and
        i64.add
        local.get 28
        i64.const 65535
        i64.and
        i64.add
        local.get 27
        i64.const 1
        i64.shl
        i64.const 131070
        i64.and
        i64.add
        local.get 29
        i64.const 65535
        i64.and
        i64.add
        i32.wrap_i64
        i32.const 3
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
        local.get 2
        i32.const 16
        i32.add
        local.set 2
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8703
  ;; Public source: icu::LSTMBreakEngine::~LSTMBreakEngine() | third_party/externals/icu/source/common/lstmbe.cpp | match: exact
  ;; Initial table slot: 4116
  (func $fn_8703 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1821268
    i32.store
    local.get 0
    i32.load offset=156
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.load
      call $fn_367
      local.get 1
      i32.load offset=144
      call $fn_305
      local.get 1
      call $fn_222
    end
    local.get 0
    i32.load offset=160
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    call $fn_3187)
  ;; Function 8704
  ;; Public source: icu::LSTMBreakEngine::divideUpDictionaryRange(UText*, int, int, icu::UVector32&, signed char, UErrorCode&) const | third_party/externals/icu/source/common/lstmbe.cpp | match: close
  ;; Initial table slot: 4118
  (func $fn_8704 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 i64)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 7
    global.set 0
    i32.const 0
    local.set 5
    block  ;; label = @1
      local.get 6
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=4
      local.set 17
      local.get 1
      local.get 2
      i64.extend_i32_s
      local.tee 33
      call $fn_297
      local.get 1
      call $fn_5059
      block (result i64)  ;; label = @2
        local.get 1
        i32.load offset=40
        local.tee 8
        local.get 1
        i32.load offset=28
        i32.le_s
        if  ;; label = @3
          local.get 1
          i64.load offset=32
          local.get 8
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
      local.get 3
      i64.extend_i32_s
      i64.ge_s
      br_if 0 (;@1;)
      local.get 1
      local.get 33
      call $fn_297
      local.get 7
      i32.const 140
      i32.add
      local.get 6
      call $fn_1326
      local.set 15
      local.get 7
      i32.const 120
      i32.add
      local.get 6
      call $fn_1326
      local.set 13
      block  ;; label = @2
        local.get 6
        i32.load
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=160
        local.tee 5
        local.get 1
        local.get 2
        local.get 3
        local.get 15
        local.get 13
        local.get 6
        local.get 5
        i32.load
        i32.load offset=8
        call_indirect (type 13)
        i32.const 0
        local.set 5
        local.get 6
        i32.load
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 13
        i32.load offset=4
        local.set 12
        local.get 13
        i32.load offset=16
        local.set 14
        local.get 15
        i32.load offset=16
        local.set 18
        local.get 0
        i32.load offset=156
        i32.load offset=52
        local.set 8
        local.get 7
        i32.const 1821244
        i32.store offset=104
        local.get 8
        i32.const 4
        i32.shl
        local.tee 3
        call $fn_228
        local.set 1
        local.get 7
        local.get 8
        i32.const 2
        i32.shl
        local.tee 2
        i32.store offset=116
        local.get 7
        local.get 1
        i32.store offset=112
        local.get 7
        local.get 1
        i32.store offset=108
        block  ;; label = @3
          local.get 6
          i32.load
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
          local.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            i32.const 7
            i32.store
            br 1 (;@3;)
          end
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const 0
          local.get 3
          memory.fill
        end
        local.get 7
        i32.const 1821244
        i32.store offset=88
        local.get 2
        call $fn_228
        local.set 1
        local.get 7
        local.get 8
        i32.store offset=100
        local.get 7
        local.get 1
        i32.store offset=96
        local.get 7
        local.get 1
        i32.store offset=92
        block  ;; label = @3
          local.get 6
          i32.load
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
          local.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            i32.const 7
            i32.store
            br 1 (;@3;)
          end
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const 0
          local.get 2
          memory.fill
        end
        local.get 7
        i32.const 1821244
        i32.store offset=72
        i32.const 16
        call $fn_228
        local.set 1
        local.get 7
        i32.const 4
        i32.store offset=84
        local.get 7
        local.get 1
        i32.store offset=80
        local.get 7
        local.get 1
        i32.store offset=76
        block  ;; label = @3
          local.get 6
          i32.load
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
          local.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            i32.const 7
            i32.store
            br 1 (;@3;)
          end
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
        end
        local.get 8
        local.get 12
        i32.mul
        i32.const 2
        i32.shl
        local.tee 1
        call $fn_228
        local.set 11
        block  ;; label = @3
          local.get 6
          i32.load
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
          local.get 11
          i32.eqz
          if  ;; label = @4
            local.get 6
            i32.const 7
            i32.store
            br 1 (;@3;)
          end
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 11
          i32.const 0
          local.get 1
          memory.fill
        end
        local.get 7
        i32.const 1821244
        i32.store offset=56
        local.get 8
        i32.const 3
        i32.shl
        local.tee 2
        call $fn_228
        local.set 1
        local.get 7
        local.get 8
        i32.const 1
        i32.shl
        i32.store offset=68
        local.get 7
        local.get 1
        i32.store offset=64
        local.get 7
        local.get 1
        i32.store offset=60
        block  ;; label = @3
          local.get 6
          i32.load
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
          local.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            i32.const 7
            i32.store
            i32.const 0
            local.set 1
            br 1 (;@3;)
          end
          local.get 2
          if  ;; label = @4
            local.get 1
            i32.const 0
            local.get 2
            memory.fill
          end
          local.get 12
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 12
            i32.const 1
            i32.sub
            local.set 2
            block  ;; label = @5
              local.get 8
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                local.get 2
                local.set 5
                loop  ;; label = @7
                  local.get 7
                  i32.const 0
                  i32.store offset=44
                  local.get 7
                  i32.const 1821244
                  i32.store offset=40
                  local.get 7
                  local.get 8
                  i32.store offset=52
                  local.get 7
                  local.get 11
                  local.get 5
                  local.get 8
                  i32.mul
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.store offset=48
                  local.get 2
                  local.get 5
                  i32.ne
                  if  ;; label = @8
                    i32.const 0
                    local.set 1
                    local.get 7
                    i32.const 0
                    i32.store offset=28
                    local.get 7
                    i32.const 1821244
                    i32.store offset=24
                    local.get 7
                    local.get 8
                    i32.store offset=36
                    local.get 7
                    local.get 11
                    local.get 5
                    i32.const 1
                    i32.add
                    local.get 8
                    i32.mul
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.store offset=32
                    loop  ;; label = @9
                      local.get 7
                      i32.const 24
                      i32.add
                      local.get 1
                      local.get 7
                      i32.load offset=24
                      i32.load offset=12
                      call_indirect (type 32)
                      local.set 28
                      local.get 7
                      i32.load offset=48
                      local.get 1
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 28
                      f32.store
                      local.get 7
                      i32.const 40
                      i32.add
                      local.get 7
                      i32.load offset=40
                      i32.load offset=8
                      call_indirect (type 1)
                      local.get 1
                      i32.const 1
                      i32.add
                      local.tee 1
                      i32.gt_s
                      br_if 0 (;@9;)
                    end
                    local.get 7
                    i32.const 1821244
                    i32.store offset=24
                    local.get 7
                    i32.load offset=28
                    call $fn_214
                  end
                  local.get 14
                  local.get 5
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.set 3
                  local.get 0
                  i32.load offset=156
                  local.tee 1
                  i32.load offset=16
                  local.set 10
                  local.get 7
                  local.get 1
                  i32.load offset=24
                  local.tee 9
                  i32.store offset=32
                  local.get 7
                  i32.const 1821324
                  i32.store offset=24
                  local.get 7
                  local.get 10
                  local.get 3
                  local.get 9
                  i32.mul
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.store offset=28
                  local.get 8
                  local.get 1
                  i32.const 72
                  i32.add
                  local.get 1
                  i32.const 88
                  i32.add
                  local.get 1
                  i32.const 104
                  i32.add
                  local.get 7
                  i32.const 24
                  i32.add
                  local.get 7
                  i32.const 40
                  i32.add
                  local.get 7
                  i32.const 88
                  i32.add
                  local.get 7
                  i32.const 104
                  i32.add
                  call $fn_2411
                  local.get 7
                  i32.const 1821244
                  i32.store offset=40
                  local.get 7
                  i32.load offset=44
                  call $fn_214
                  local.get 5
                  i32.const 0
                  i32.gt_s
                  local.get 5
                  i32.const 1
                  i32.sub
                  local.set 5
                  br_if 0 (;@7;)
                end
                br 1 (;@5;)
              end
              local.get 7
              local.get 8
              i32.store offset=52
              local.get 7
              i32.const 0
              i32.store offset=44
              local.get 7
              i32.const 1821244
              i32.store offset=40
              local.get 7
              local.get 11
              local.get 2
              local.get 8
              i32.mul
              i32.const 2
              i32.shl
              i32.add
              i32.store offset=48
              local.get 14
              local.get 2
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.set 2
              local.get 0
              i32.load offset=156
              local.tee 1
              i32.load offset=16
              local.set 3
              local.get 7
              local.get 1
              i32.load offset=24
              local.tee 5
              i32.store offset=32
              local.get 7
              i32.const 1821324
              i32.store offset=24
              local.get 7
              local.get 3
              local.get 2
              local.get 5
              i32.mul
              i32.const 2
              i32.shl
              i32.add
              i32.store offset=28
              local.get 8
              local.get 1
              i32.const 72
              i32.add
              local.get 1
              i32.const 88
              i32.add
              local.get 1
              i32.const 104
              i32.add
              local.get 7
              i32.const 24
              i32.add
              local.get 7
              i32.const 40
              i32.add
              local.get 7
              i32.const 88
              i32.add
              local.get 7
              i32.const 104
              i32.add
              call $fn_2411
              local.get 7
              i32.const 1821244
              i32.store offset=40
              local.get 7
              i32.load offset=44
              call $fn_214
              local.get 12
              i32.const 1
              i32.eq
              br_if 0 (;@5;)
              local.get 12
              i32.const 2
              i32.sub
              local.set 1
              loop  ;; label = @6
                local.get 7
                local.get 8
                i32.store offset=52
                local.get 7
                i32.const 0
                i32.store offset=44
                local.get 7
                i32.const 1821244
                i32.store offset=40
                local.get 7
                local.get 11
                local.get 1
                local.tee 2
                local.get 8
                i32.mul
                i32.const 2
                i32.shl
                i32.add
                i32.store offset=48
                i32.const 0
                call $fn_214
                local.get 14
                local.get 1
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.set 3
                local.get 0
                i32.load offset=156
                local.tee 1
                i32.load offset=16
                local.set 5
                local.get 7
                local.get 1
                i32.load offset=24
                local.tee 10
                i32.store offset=32
                local.get 7
                i32.const 1821324
                i32.store offset=24
                local.get 7
                local.get 5
                local.get 3
                local.get 10
                i32.mul
                i32.const 2
                i32.shl
                i32.add
                i32.store offset=28
                local.get 8
                local.get 1
                i32.const 72
                i32.add
                local.get 1
                i32.const 88
                i32.add
                local.get 1
                i32.const 104
                i32.add
                local.get 7
                i32.const 24
                i32.add
                local.get 7
                i32.const 40
                i32.add
                local.get 7
                i32.const 88
                i32.add
                local.get 7
                i32.const 104
                i32.add
                call $fn_2411
                local.get 7
                i32.const 1821244
                i32.store offset=40
                local.get 7
                i32.load offset=44
                call $fn_214
                local.get 2
                i32.const 1
                i32.sub
                local.set 1
                local.get 2
                br_if 0 (;@6;)
              end
            end
            local.get 7
            i32.load offset=64
            local.set 1
          end
          local.get 7
          local.get 8
          i32.store offset=52
          local.get 7
          i32.const 0
          i32.store offset=44
          local.get 7
          i32.const 1821244
          i32.store offset=40
          local.get 7
          local.get 1
          i32.store offset=48
          local.get 7
          local.get 8
          i32.store offset=36
          local.get 7
          local.get 1
          local.get 8
          i32.const 2
          i32.shl
          i32.add
          i32.store offset=32
          local.get 7
          i32.const 0
          i32.store offset=28
          local.get 7
          i32.const 1821244
          i32.store offset=24
          local.get 7
          i32.load offset=100
          i32.const 2
          i32.shl
          local.tee 1
          if  ;; label = @4
            local.get 7
            i32.load offset=96
            i32.const 0
            local.get 1
            memory.fill
          end
          block (result i32)  ;; label = @4
            local.get 12
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              i32.const 0
              local.set 10
              loop  ;; label = @6
                local.get 14
                local.get 10
                i32.const 2
                i32.shl
                local.tee 19
                i32.add
                i32.load
                local.set 2
                local.get 0
                i32.load offset=156
                local.tee 1
                i32.load offset=16
                local.set 3
                local.get 7
                local.get 1
                i32.load offset=24
                local.tee 5
                i32.store offset=16
                local.get 7
                i32.const 1821324
                i32.store offset=8
                local.get 7
                local.get 3
                local.get 2
                local.get 5
                i32.mul
                i32.const 2
                i32.shl
                i32.add
                i32.store offset=12
                local.get 8
                local.get 1
                i32.const 28
                i32.add
                local.get 1
                i32.const 44
                i32.add
                local.get 1
                i32.const 60
                i32.add
                local.get 7
                i32.const 8
                i32.add
                local.get 7
                i32.const 40
                i32.add
                local.get 7
                i32.const 88
                i32.add
                local.get 7
                i32.const 104
                i32.add
                call $fn_2411
                local.get 7
                local.get 8
                i32.store offset=20
                local.get 7
                local.get 11
                local.get 8
                local.get 10
                i32.mul
                i32.const 2
                i32.shl
                i32.add
                i32.store offset=16
                local.get 7
                i32.const 0
                i32.store offset=12
                local.get 7
                i32.const 1821244
                i32.store offset=8
                i32.const 0
                local.set 1
                local.get 7
                i32.const 24
                i32.add
                local.get 7
                i32.load offset=24
                i32.load offset=8
                call_indirect (type 1)
                i32.const 0
                i32.gt_s
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 7
                    i32.const 8
                    i32.add
                    local.get 1
                    local.get 7
                    i32.load offset=8
                    i32.load offset=12
                    call_indirect (type 32)
                    local.set 28
                    local.get 7
                    i32.load offset=32
                    local.get 1
                    i32.const 2
                    i32.shl
                    i32.add
                    local.get 28
                    f32.store
                    local.get 7
                    i32.const 24
                    i32.add
                    local.get 7
                    i32.load offset=24
                    i32.load offset=8
                    call_indirect (type 1)
                    local.get 1
                    i32.const 1
                    i32.add
                    local.tee 1
                    i32.gt_s
                    br_if 0 (;@8;)
                  end
                end
                local.get 7
                i32.const 1821244
                i32.store offset=8
                local.get 7
                i32.load offset=12
                call $fn_214
                local.get 0
                i32.load offset=156
                local.set 1
                local.get 7
                i32.const 72
                i32.add
                local.get 7
                i32.load offset=72
                i32.load offset=8
                call_indirect (type 1)
                i32.const 0
                i32.gt_s
                if  ;; label = @7
                  local.get 1
                  i32.const 132
                  i32.add
                  local.set 2
                  i32.const 0
                  local.set 1
                  loop  ;; label = @8
                    local.get 2
                    local.get 1
                    local.get 2
                    i32.load
                    i32.load offset=12
                    call_indirect (type 32)
                    local.set 28
                    local.get 7
                    i32.load offset=80
                    local.get 1
                    i32.const 2
                    i32.shl
                    i32.add
                    local.get 28
                    f32.store
                    local.get 7
                    i32.const 72
                    i32.add
                    local.get 7
                    i32.load offset=72
                    i32.load offset=8
                    call_indirect (type 1)
                    local.get 1
                    i32.const 1
                    i32.add
                    local.tee 1
                    i32.gt_s
                    br_if 0 (;@8;)
                  end
                end
                local.get 0
                i32.load offset=156
                local.set 1
                local.get 7
                i32.const 72
                i32.add
                local.get 7
                i32.load offset=72
                i32.load offset=8
                call_indirect (type 1)
                i32.const 0
                i32.gt_s
                if  ;; label = @7
                  local.get 1
                  i32.const 116
                  i32.add
                  local.set 2
                  i32.const 0
                  local.set 5
                  loop  ;; label = @8
                    i32.const 0
                    local.set 1
                    local.get 7
                    i32.const 56
                    i32.add
                    local.get 7
                    i32.load offset=56
                    i32.load offset=8
                    call_indirect (type 1)
                    i32.const 0
                    i32.gt_s
                    if  ;; label = @9
                      loop  ;; label = @10
                        local.get 7
                        i32.const 56
                        i32.add
                        local.tee 3
                        local.get 1
                        local.get 7
                        i32.load offset=56
                        i32.load offset=12
                        call_indirect (type 32)
                        local.set 28
                        local.get 2
                        local.get 1
                        local.get 5
                        local.get 2
                        i32.load
                        i32.load offset=16
                        call_indirect (type 49)
                        local.set 29
                        local.get 7
                        i32.load offset=80
                        local.get 5
                        i32.const 2
                        i32.shl
                        i32.add
                        local.tee 9
                        local.get 28
                        local.get 29
                        f32.mul
                        local.get 9
                        f32.load
                        f32.add
                        f32.store
                        local.get 3
                        local.get 7
                        i32.load offset=56
                        i32.load offset=8
                        call_indirect (type 1)
                        local.get 1
                        i32.const 1
                        i32.add
                        local.tee 1
                        i32.gt_s
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 7
                    i32.const 72
                    i32.add
                    local.get 7
                    i32.load offset=72
                    i32.load offset=8
                    call_indirect (type 1)
                    local.get 5
                    i32.const 1
                    i32.add
                    local.tee 5
                    i32.gt_s
                    br_if 0 (;@8;)
                  end
                end
                i32.const 0
                local.set 3
                block  ;; label = @7
                  local.get 7
                  i32.load offset=84
                  local.tee 9
                  i32.const 2
                  i32.lt_s
                  br_if 0 (;@7;)
                  local.get 9
                  i32.const 1
                  i32.sub
                  local.tee 3
                  i32.const 3
                  i32.and
                  local.set 16
                  local.get 7
                  i32.load offset=80
                  local.tee 5
                  f32.load
                  local.set 28
                  i32.const 0
                  local.set 2
                  i32.const 1
                  local.set 1
                  block  ;; label = @8
                    local.get 9
                    i32.const 2
                    i32.sub
                    i32.const 3
                    i32.lt_u
                    if  ;; label = @9
                      i32.const 0
                      local.set 3
                      br 1 (;@8;)
                    end
                    local.get 3
                    i32.const -4
                    i32.and
                    local.set 20
                    i32.const 0
                    local.set 3
                    i32.const 0
                    local.set 9
                    loop  ;; label = @9
                      local.get 5
                      local.get 1
                      i32.const 3
                      i32.add
                      local.tee 21
                      i32.const 2
                      i32.shl
                      i32.add
                      f32.load
                      local.tee 29
                      local.get 5
                      local.get 1
                      i32.const 2
                      i32.add
                      local.tee 22
                      i32.const 2
                      i32.shl
                      i32.add
                      f32.load
                      local.tee 30
                      local.get 5
                      local.get 1
                      i32.const 1
                      i32.add
                      local.tee 23
                      i32.const 2
                      i32.shl
                      i32.add
                      f32.load
                      local.tee 31
                      local.get 5
                      local.get 1
                      i32.const 2
                      i32.shl
                      i32.add
                      f32.load
                      local.tee 32
                      local.get 28
                      local.get 28
                      local.get 32
                      f32.lt
                      local.tee 24
                      select
                      local.tee 28
                      local.get 28
                      local.get 31
                      f32.lt
                      local.tee 25
                      select
                      local.tee 28
                      local.get 28
                      local.get 30
                      f32.lt
                      local.tee 26
                      select
                      local.tee 28
                      local.get 28
                      local.get 29
                      f32.lt
                      local.tee 27
                      select
                      local.set 28
                      local.get 21
                      local.get 22
                      local.get 23
                      local.get 1
                      local.get 3
                      local.get 24
                      select
                      local.get 25
                      select
                      local.get 26
                      select
                      local.get 27
                      select
                      local.set 3
                      local.get 1
                      i32.const 4
                      i32.add
                      local.set 1
                      local.get 9
                      i32.const 4
                      i32.add
                      local.tee 9
                      local.get 20
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 16
                  i32.eqz
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    local.get 5
                    local.get 1
                    i32.const 2
                    i32.shl
                    i32.add
                    f32.load
                    local.tee 29
                    local.get 28
                    local.get 28
                    local.get 29
                    f32.lt
                    local.tee 9
                    select
                    local.set 28
                    local.get 1
                    local.get 3
                    local.get 9
                    select
                    local.set 3
                    local.get 1
                    i32.const 1
                    i32.add
                    local.set 1
                    local.get 2
                    i32.const 1
                    i32.add
                    local.tee 2
                    local.get 16
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                block  ;; label = @7
                  local.get 10
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  i32.eqz
                  local.get 3
                  i32.const 3
                  i32.eq
                  i32.or
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 18
                  local.get 19
                  i32.add
                  i32.load
                  local.set 2
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 4
                      i32.load offset=4
                      local.tee 1
                      i32.const -1
                      i32.ge_s
                      if  ;; label = @10
                        local.get 4
                        i32.load offset=8
                        local.get 1
                        i32.gt_s
                        br_if 1 (;@9;)
                      end
                      local.get 4
                      local.get 1
                      i32.const 1
                      i32.add
                      local.get 6
                      call $fn_434
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 4
                      i32.load offset=4
                      local.set 1
                    end
                    local.get 4
                    i32.load offset=16
                    local.get 1
                    i32.const 2
                    i32.shl
                    i32.add
                    local.get 2
                    i32.store
                    local.get 4
                    local.get 4
                    i32.load offset=4
                    i32.const 1
                    i32.add
                    i32.store offset=4
                  end
                  i32.const 0
                  local.get 6
                  i32.load
                  i32.const 0
                  i32.gt_s
                  br_if 3 (;@4;)
                  drop
                end
                local.get 10
                i32.const 1
                i32.add
                local.tee 10
                local.get 12
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 4
            i32.load offset=4
            local.get 17
            i32.sub
          end
          local.set 5
          local.get 7
          i32.const 1821244
          i32.store offset=24
          local.get 7
          i32.load offset=28
          call $fn_214
          local.get 7
          i32.const 1821244
          i32.store offset=40
          local.get 7
          i32.load offset=44
          call $fn_214
          local.get 7
          i32.load offset=60
          local.set 1
        end
        local.get 7
        i32.const 1821244
        i32.store offset=56
        local.get 1
        call $fn_214
        local.get 11
        call $fn_214
        local.get 7
        i32.const 1821244
        i32.store offset=72
        local.get 7
        i32.load offset=76
        call $fn_214
        local.get 7
        i32.const 1821244
        i32.store offset=88
        local.get 7
        i32.load offset=92
        call $fn_214
        local.get 7
        i32.const 1821244
        i32.store offset=104
        local.get 7
        i32.load offset=108
        call $fn_214
      end
      local.get 13
      call $fn_1018
      drop
      local.get 15
      call $fn_1018
      drop
    end
    local.get 7
    i32.const 160
    i32.add
    global.set 0
    local.get 5)
  ;; Function 8705
  ;; Initial table slot: 4133
  (func $fn_8705 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 10
    global.set 0
    block  ;; label = @1
      local.get 6
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        local.get 2
        i32.sub
        local.tee 7
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 4
          i32.load offset=8
          local.get 7
          i32.ge_s
          br_if 1 (;@2;)
        end
        local.get 4
        local.get 7
        local.get 6
        call $fn_434
        i32.eqz
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 7
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 5
            i32.load offset=8
            local.get 7
            i32.ge_s
            br_if 1 (;@3;)
          end
          local.get 5
          local.get 7
          local.get 6
          call $fn_434
          i32.eqz
          br_if 2 (;@1;)
          local.get 6
          i32.load
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 6
        i32.load
        i32.const 0
        i32.gt_s
        br_if 1 (;@1;)
      end
      local.get 10
      call $fn_1194
      local.tee 7
      i32.const 0
      local.get 6
      call $fn_1700
      local.set 9
      local.get 7
      call $fn_539
      drop
      block  ;; label = @2
        local.get 6
        i32.load
        i32.const 0
        i32.le_s
        if  ;; label = @3
          local.get 9
          local.get 1
          local.get 6
          local.get 9
          i32.load
          i32.load offset=32
          call_indirect (type 4)
          local.get 6
          i32.load
          i32.const 0
          i32.gt_s
          br_if 1 (;@2;)
          local.get 2
          if  ;; label = @4
            local.get 9
            local.get 2
            local.get 9
            i32.load
            i32.load offset=64
            call_indirect (type 3)
            drop
          end
          block  ;; label = @4
            local.get 9
            local.get 9
            i32.load
            i32.load offset=52
            call_indirect (type 1)
            local.tee 8
            i32.const -1
            i32.eq
            if  ;; label = @5
              local.get 2
              local.set 7
              br 1 (;@4;)
            end
            local.get 3
            local.get 8
            i32.le_s
            if  ;; label = @5
              local.get 2
              local.set 7
              br 1 (;@4;)
            end
            local.get 2
            local.set 11
            loop  ;; label = @5
              local.get 2
              local.get 8
              local.tee 7
              i32.lt_s
              if  ;; label = @6
                local.get 1
                local.get 11
                i64.extend_i32_s
                local.get 7
                i64.extend_i32_s
                local.get 10
                i32.const 10
                local.get 6
                local.get 1
                i32.load offset=52
                i32.load offset=28
                call_indirect (type 71)
                drop
                local.get 6
                i32.load
                i32.const 0
                i32.gt_s
                br_if 4 (;@2;)
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    i32.load offset=4
                    local.tee 8
                    i32.const -1
                    i32.ge_s
                    if  ;; label = @9
                      local.get 4
                      i32.load offset=8
                      local.get 8
                      i32.gt_s
                      br_if 1 (;@8;)
                    end
                    local.get 4
                    local.get 8
                    i32.const 1
                    i32.add
                    local.get 6
                    call $fn_434
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 4
                    i32.load offset=4
                    local.set 8
                  end
                  local.get 4
                  i32.load offset=16
                  local.get 8
                  i32.const 2
                  i32.shl
                  i32.add
                  local.get 11
                  i32.store
                  local.get 4
                  local.get 4
                  i32.load offset=4
                  i32.const 1
                  i32.add
                  i32.store offset=4
                end
                local.get 10
                i32.const 0
                i32.store8 offset=47
                local.get 0
                i32.load offset=4
                local.get 10
                local.get 10
                i32.const 47
                i32.add
                call $fn_3247
                local.set 11
                local.get 10
                i32.load8_u offset=47
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  i32.load offset=4
                  i32.load offset=24
                  local.set 11
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 5
                    i32.load offset=4
                    local.tee 8
                    i32.const -1
                    i32.ge_s
                    if  ;; label = @9
                      local.get 5
                      i32.load offset=8
                      local.get 8
                      i32.gt_s
                      br_if 1 (;@8;)
                    end
                    local.get 5
                    local.get 8
                    i32.const 1
                    i32.add
                    local.get 6
                    call $fn_434
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 5
                    i32.load offset=4
                    local.set 8
                  end
                  local.get 5
                  i32.load offset=16
                  local.get 8
                  i32.const 2
                  i32.shl
                  i32.add
                  local.get 11
                  i32.store
                  local.get 5
                  local.get 5
                  i32.load offset=4
                  i32.const 1
                  i32.add
                  i32.store offset=4
                end
                local.get 6
                i32.load
                i32.const 0
                i32.gt_s
                br_if 4 (;@2;)
              end
              local.get 9
              local.get 9
              i32.load
              i32.load offset=52
              call_indirect (type 1)
              local.tee 8
              i32.const -1
              i32.eq
              br_if 1 (;@4;)
              local.get 7
              local.set 11
              local.get 3
              local.get 8
              i32.gt_s
              br_if 0 (;@5;)
            end
          end
          local.get 3
          local.get 7
          i32.le_s
          br_if 1 (;@2;)
          local.get 6
          i32.load
          i32.const 0
          i32.gt_s
          br_if 1 (;@2;)
          local.get 1
          local.get 7
          i64.extend_i32_s
          local.get 3
          i64.extend_i32_s
          local.get 10
          i32.const 10
          local.get 6
          local.get 1
          i32.load offset=52
          i32.load offset=28
          call_indirect (type 71)
          drop
          local.get 6
          i32.load
          i32.const 0
          i32.gt_s
          br_if 1 (;@2;)
          local.get 4
          local.get 7
          local.get 6
          call $fn_3186
          global.get 0
          i32.const 16
          i32.sub
          local.tee 1
          global.set 0
          local.get 1
          i32.const 0
          i32.store8 offset=15
          local.get 0
          i32.load offset=4
          local.get 10
          local.get 1
          i32.const 15
          i32.add
          call $fn_3247
          local.set 2
          local.get 1
          i32.load8_u offset=15
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=4
            i32.load offset=24
            local.set 2
          end
          local.get 1
          i32.const 16
          i32.add
          global.set 0
          local.get 5
          local.get 2
          local.get 6
          call $fn_3186
          br 1 (;@2;)
        end
        local.get 9
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 9
      local.get 9
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 10
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 8706
  ;; Public source: icu::CodePointsVectorizer::vectorize(UText*, int, int, icu::UVector32&, icu::UVector32&, UErrorCode&) const | third_party/externals/icu/source/common/lstmbe.cpp | match: exact
  ;; Initial table slot: 4131
  (func $fn_8706 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        local.get 2
        i32.sub
        local.tee 7
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 4
          i32.load offset=8
          local.get 7
          i32.ge_s
          br_if 1 (;@2;)
        end
        local.get 4
        local.get 7
        local.get 6
        call $fn_434
        i32.eqz
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 7
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 5
            i32.load offset=8
            local.get 7
            i32.ge_s
            br_if 1 (;@3;)
          end
          local.get 5
          local.get 7
          local.get 6
          call $fn_434
          i32.eqz
          br_if 2 (;@1;)
          local.get 6
          i32.load
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 6
        i32.load
        i32.const 0
        i32.gt_s
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 2
      i64.extend_i32_s
      call $fn_297
      local.get 8
      i32.const 0
      i32.store offset=8
      local.get 6
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      loop  ;; label = @2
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
        local.tee 2
        i32.le_s
        br_if 1 (;@1;)
        local.get 8
        local.get 1
        call $fn_401
        i32.store16 offset=8
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.load offset=4
            local.tee 7
            i32.const -1
            i32.ge_s
            if  ;; label = @5
              local.get 4
              i32.load offset=8
              local.get 7
              i32.gt_s
              br_if 1 (;@4;)
            end
            local.get 4
            local.get 7
            i32.const 1
            i32.add
            local.get 6
            call $fn_434
            i32.eqz
            br_if 1 (;@3;)
            local.get 4
            i32.load offset=4
            local.set 7
          end
          local.get 4
          i32.load offset=16
          local.get 7
          i32.const 2
          i32.shl
          i32.add
          local.get 2
          i32.store
          local.get 4
          local.get 4
          i32.load offset=4
          i32.const 1
          i32.add
          i32.store offset=4
        end
        local.get 8
        i32.const 0
        i32.store8 offset=15
        local.get 0
        i32.load offset=4
        local.get 8
        i32.const 8
        i32.add
        local.get 8
        i32.const 15
        i32.add
        call $fn_3247
        local.set 2
        local.get 8
        i32.load8_u offset=15
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=4
          i32.load offset=24
          local.set 2
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 5
            i32.load offset=4
            local.tee 7
            i32.const -1
            i32.ge_s
            if  ;; label = @5
              local.get 5
              i32.load offset=8
              local.get 7
              i32.gt_s
              br_if 1 (;@4;)
            end
            local.get 5
            local.get 7
            i32.const 1
            i32.add
            local.get 6
            call $fn_434
            i32.eqz
            br_if 1 (;@3;)
            local.get 5
            i32.load offset=4
            local.set 7
          end
          local.get 5
          i32.load offset=16
          local.get 7
          i32.const 2
          i32.shl
          i32.add
          local.get 2
          i32.store
          local.get 5
          local.get 5
          i32.load offset=4
          i32.const 1
          i32.add
          i32.store offset=4
        end
        local.get 6
        i32.load
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
      end
    end
    local.get 8
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 8707
  ;; Public source: icu::Array1D::~Array1D() | match: exact
  ;; Initial table slot: 4113
  (func $fn_8707 (type 0) (param i32)
    local.get 0
    i32.const 1821244
    i32.store
    local.get 0
    i32.load offset=4
    call $fn_214
    local.get 0
    call $free)
  ;; Function 8708
  ;; Public source: icu::Array1D::~Array1D() | third_party/externals/icu/source/common/lstmbe.cpp | match: exact
  ;; Initial table slot: 4112
  (func $fn_8708 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1821244
    i32.store
    local.get 0
    i32.load offset=4
    call $fn_214
    local.get 0)
  ;; Function 8709
  ;; Public source: icu::CjkBreakEngine::divideUpDictionaryRange(UText*, int, int, icu::UVector32&, signed char, UErrorCode&) const | third_party/externals/icu/source/common/dictbe.cpp | match: close
  ;; Initial table slot: 4111
  (func $fn_8709 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
    global.get 0
    i32.const 400
    i32.sub
    local.tee 9
    global.set 0
    block  ;; label = @1
      local.get 2
      local.get 3
      i32.ge_s
      br_if 0 (;@1;)
      local.get 6
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 9
      i32.const 2
      i32.store16 offset=340
      local.get 9
      i32.const 943520
      i32.store offset=336
      local.get 9
      i32.const 0
      i32.store offset=332
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load8_u offset=8
              i32.const 4
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 2
                i64.extend_i32_s
                local.set 32
                br 1 (;@5;)
              end
              local.get 1
              i64.load offset=32
              local.tee 31
              local.get 2
              i64.extend_i32_s
              local.tee 32
              i64.gt_s
              br_if 0 (;@5;)
              local.get 3
              i64.extend_i32_s
              local.tee 30
              local.get 1
              i64.load offset=16
              i64.gt_s
              br_if 0 (;@5;)
              local.get 1
              i64.load32_s offset=28
              local.get 30
              local.get 31
              i64.sub
              i64.lt_s
              br_if 0 (;@5;)
              local.get 9
              local.get 1
              i32.load offset=48
              local.get 2
              i32.const 1
              i32.shl
              i32.add
              local.get 31
              i32.wrap_i64
              i32.const 1
              i32.shl
              i32.sub
              i32.store offset=328
              local.get 9
              i32.const 336
              i32.add
              i32.const 0
              local.get 9
              i32.const 328
              i32.add
              local.get 3
              local.get 2
              i32.sub
              call $fn_1023
              local.get 9
              local.get 9
              i32.load offset=328
              i32.store
              br 1 (;@4;)
            end
            local.get 1
            local.get 32
            call $fn_297
            local.get 1
            local.get 1
            i32.load offset=52
            i32.load offset=20
            call_indirect (type 16)
            local.get 3
            local.tee 13
            i64.extend_i32_s
            i64.lt_s
            if  ;; label = @5
              local.get 1
              local.get 1
              i32.load offset=52
              i32.load offset=20
              call_indirect (type 16)
              i32.wrap_i64
              local.set 13
            end
            block  ;; label = @5
              block  ;; label = @6
                i32.const 20
                call $fn_228
                local.tee 8
                if  ;; label = @7
                  local.get 8
                  local.get 6
                  call $fn_1326
                  local.set 8
                  local.get 6
                  i32.load
                  i32.const 0
                  i32.gt_s
                  br_if 1 (;@6;)
                  local.get 9
                  local.get 8
                  i32.store offset=332
                  br 2 (;@5;)
                end
                local.get 6
                i32.load
                i32.const 0
                i32.gt_s
                br_if 3 (;@3;)
                local.get 6
                i32.const 7
                i32.store
                br 4 (;@2;)
              end
              local.get 8
              local.get 8
              i32.load
              i32.load offset=4
              call_indirect (type 0)
              local.get 6
              i32.load
              i32.const 0
              i32.gt_s
              br_if 2 (;@3;)
            end
            block (result i64)  ;; label = @5
              local.get 1
              i32.load offset=40
              local.tee 8
              local.get 1
              i32.load offset=28
              i32.le_s
              if  ;; label = @6
                local.get 1
                i64.load offset=32
                local.get 8
                i64.extend_i32_s
                i64.add
                br 1 (;@5;)
              end
              local.get 1
              local.get 1
              i32.load offset=52
              i32.load offset=40
              call_indirect (type 16)
            end
            local.get 13
            i64.extend_i32_s
            local.tee 31
            i64.lt_s
            if  ;; label = @5
              loop  ;; label = @6
                block (result i64)  ;; label = @7
                  local.get 1
                  i32.load offset=40
                  local.tee 8
                  local.get 1
                  i32.load offset=28
                  i32.le_s
                  if  ;; label = @8
                    local.get 1
                    i64.load offset=32
                    local.get 8
                    i64.extend_i32_s
                    i64.add
                    br 1 (;@7;)
                  end
                  local.get 1
                  local.get 1
                  i32.load offset=52
                  i32.load offset=40
                  call_indirect (type 16)
                end
                local.set 30
                local.get 9
                i32.const 336
                i32.add
                local.get 1
                call $fn_401
                call $fn_2007
                local.get 9
                i32.load offset=332
                local.tee 10
                i32.load offset=4
                local.tee 7
                local.get 9
                i32.load offset=344
                local.get 9
                i32.load16_s offset=340
                local.tee 8
                i32.const 5
                i32.shr_s
                local.get 8
                i32.const 0
                i32.lt_s
                select
                i32.lt_s
                if  ;; label = @7
                  local.get 10
                  i32.const 4
                  i32.add
                  local.set 8
                  local.get 30
                  i32.wrap_i64
                  local.set 12
                  loop  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 7
                        i32.const -1
                        i32.ge_s
                        if  ;; label = @11
                          local.get 10
                          i32.load offset=8
                          local.get 7
                          i32.gt_s
                          br_if 1 (;@10;)
                        end
                        local.get 10
                        local.get 7
                        i32.const 1
                        i32.add
                        local.get 6
                        call $fn_434
                        i32.eqz
                        br_if 1 (;@9;)
                        local.get 8
                        i32.load
                        local.set 7
                      end
                      local.get 10
                      i32.load offset=16
                      local.get 7
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 12
                      i32.store
                      local.get 8
                      local.get 8
                      i32.load
                      i32.const 1
                      i32.add
                      i32.store
                    end
                    local.get 9
                    i32.load offset=332
                    local.tee 10
                    i32.const 4
                    i32.add
                    local.set 8
                    local.get 10
                    i32.load offset=4
                    local.tee 7
                    local.get 9
                    i32.load offset=344
                    local.get 9
                    i32.load16_s offset=340
                    local.tee 11
                    i32.const 5
                    i32.shr_s
                    local.get 11
                    i32.const 0
                    i32.lt_s
                    select
                    i32.lt_s
                    br_if 0 (;@8;)
                  end
                end
                block (result i64)  ;; label = @7
                  local.get 1
                  i32.load offset=40
                  local.tee 8
                  local.get 1
                  i32.load offset=28
                  i32.le_s
                  if  ;; label = @8
                    local.get 1
                    i64.load offset=32
                    local.get 8
                    i64.extend_i32_s
                    i64.add
                    br 1 (;@7;)
                  end
                  local.get 1
                  local.get 1
                  i32.load offset=52
                  i32.load offset=40
                  call_indirect (type 16)
                end
                local.get 31
                i64.lt_s
                br_if 0 (;@6;)
              end
            end
            block  ;; label = @5
              local.get 9
              i32.load offset=332
              local.tee 8
              i32.load offset=4
              local.tee 10
              i32.const -1
              i32.ge_s
              if  ;; label = @6
                local.get 8
                i32.load offset=8
                local.get 10
                i32.gt_s
                br_if 1 (;@5;)
              end
              local.get 8
              local.get 10
              i32.const 1
              i32.add
              local.get 6
              call $fn_434
              i32.eqz
              br_if 1 (;@4;)
              local.get 8
              i32.load offset=4
              local.set 10
            end
            local.get 8
            i32.load offset=16
            local.get 10
            i32.const 2
            i32.shl
            i32.add
            local.get 13
            i32.store
            local.get 8
            local.get 8
            i32.load offset=4
            i32.const 1
            i32.add
            i32.store offset=4
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load offset=616
                local.tee 8
                local.get 9
                i32.const 336
                i32.add
                local.get 6
                local.get 8
                i32.load
                i32.load offset=44
                call_indirect (type 5)
                i32.eqz
                if  ;; label = @7
                  local.get 9
                  i32.const 2
                  i32.store16 offset=28
                  local.get 9
                  i32.const 943520
                  i32.store offset=24
                  i32.const 20
                  call $fn_228
                  local.tee 8
                  i32.eqz
                  if  ;; label = @8
                    local.get 6
                    i32.load
                    i32.const 0
                    i32.gt_s
                    br_if 3 (;@5;)
                    local.get 6
                    i32.const 7
                    i32.store
                    br 3 (;@5;)
                  end
                  local.get 8
                  local.get 6
                  call $fn_1326
                  local.set 15
                  local.get 6
                  i32.load
                  i32.const 0
                  i32.gt_s
                  br_if 1 (;@6;)
                  local.get 9
                  i32.const 2
                  i32.store16 offset=268
                  local.get 9
                  i32.const 943520
                  i32.store offset=264
                  local.get 9
                  i32.const 2
                  i32.store16 offset=204
                  local.get 9
                  i32.const 943520
                  i32.store offset=200
                  local.get 9
                  i32.load offset=344
                  local.get 9
                  i32.load16_s offset=340
                  local.tee 8
                  i32.const 5
                  i32.shr_s
                  local.get 8
                  i32.const 0
                  i32.lt_s
                  select
                  local.tee 10
                  i32.const 0
                  i32.gt_s
                  if  ;; label = @8
                    i32.const 0
                    local.set 8
                    loop  ;; label = @9
                      local.get 9
                      i32.const 2
                      local.get 9
                      i32.load16_u offset=268
                      local.tee 7
                      i32.const 30
                      i32.and
                      local.get 7
                      i32.const 1
                      i32.and
                      select
                      i32.store16 offset=268
                      local.get 9
                      i32.const 336
                      i32.add
                      local.get 8
                      local.tee 7
                      call $fn_713
                      local.set 10
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 9
                          i32.const 264
                          i32.add
                          local.get 10
                          call $fn_2007
                          local.get 9
                          i32.const 336
                          i32.add
                          local.tee 13
                          local.get 8
                          i32.const 1
                          call $fn_1335
                          local.tee 8
                          local.get 9
                          i32.load offset=344
                          local.get 9
                          i32.load16_s offset=340
                          local.tee 11
                          i32.const 5
                          i32.shr_s
                          local.get 11
                          i32.const 0
                          i32.lt_s
                          select
                          i32.eq
                          br_if 0 (;@11;)
                          local.get 13
                          local.get 8
                          call $fn_713
                          local.set 10
                          local.get 0
                          i32.load offset=616
                          local.tee 11
                          local.get 10
                          local.get 11
                          i32.load
                          i32.load offset=60
                          call_indirect (type 3)
                          i32.eqz
                          br_if 1 (;@10;)
                        end
                      end
                      local.get 0
                      i32.load offset=616
                      local.tee 13
                      local.get 9
                      i32.const 264
                      i32.add
                      local.get 9
                      i32.const 200
                      i32.add
                      local.tee 11
                      local.get 6
                      local.get 13
                      i32.load
                      i32.load offset=12
                      call_indirect (type 8)
                      drop
                      local.get 9
                      i32.const 24
                      i32.add
                      local.get 11
                      i32.const 0
                      local.get 9
                      i32.load offset=208
                      local.get 9
                      i32.load16_s offset=204
                      local.tee 11
                      i32.const 5
                      i32.shr_s
                      local.get 11
                      i32.const 0
                      i32.lt_s
                      select
                      call $fn_957
                      drop
                      block  ;; label = @10
                        local.get 9
                        i32.load offset=332
                        local.tee 11
                        if  ;; label = @11
                          i32.const 0
                          local.set 12
                          local.get 7
                          i32.const 0
                          i32.lt_s
                          br_if 1 (;@10;)
                          local.get 11
                          i32.load offset=4
                          local.get 7
                          i32.le_s
                          br_if 1 (;@10;)
                          local.get 11
                          i32.load offset=16
                          local.get 7
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          local.set 12
                          br 1 (;@10;)
                        end
                        local.get 2
                        local.get 7
                        i32.add
                        local.set 12
                      end
                      loop  ;; label = @10
                        local.get 15
                        i32.load offset=4
                        local.tee 10
                        local.get 9
                        i32.load offset=32
                        local.get 9
                        i32.load16_s offset=28
                        local.tee 7
                        i32.const 5
                        i32.shr_s
                        local.get 7
                        i32.const 0
                        i32.lt_s
                        select
                        i32.lt_s
                        if  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 10
                              i32.const -1
                              i32.ge_s
                              if  ;; label = @14
                                local.get 15
                                i32.load offset=8
                                local.get 10
                                i32.gt_s
                                br_if 1 (;@13;)
                              end
                              local.get 15
                              local.get 10
                              i32.const 1
                              i32.add
                              local.get 6
                              call $fn_434
                              i32.eqz
                              br_if 1 (;@12;)
                              local.get 15
                              i32.load offset=4
                              local.set 10
                            end
                            local.get 15
                            i32.load offset=16
                            local.get 10
                            i32.const 2
                            i32.shl
                            i32.add
                            local.get 12
                            i32.store
                            local.get 15
                            local.get 15
                            i32.load offset=4
                            i32.const 1
                            i32.add
                            i32.store offset=4
                          end
                          local.get 6
                          i32.load
                          i32.const 0
                          i32.le_s
                          br_if 1 (;@10;)
                        end
                      end
                      local.get 8
                      local.get 9
                      i32.load offset=344
                      local.get 9
                      i32.load16_s offset=340
                      local.tee 7
                      i32.const 5
                      i32.shr_s
                      local.get 7
                      i32.const 0
                      i32.lt_s
                      select
                      local.tee 10
                      i32.lt_s
                      br_if 0 (;@9;)
                    end
                  end
                  block  ;; label = @8
                    local.get 9
                    i32.load offset=332
                    local.tee 7
                    if  ;; label = @9
                      i32.const 0
                      local.set 8
                      local.get 10
                      i32.const 0
                      i32.lt_s
                      br_if 1 (;@8;)
                      local.get 7
                      i32.load offset=4
                      local.get 10
                      i32.le_s
                      br_if 1 (;@8;)
                      local.get 7
                      i32.load offset=16
                      local.get 10
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.set 8
                      br 1 (;@8;)
                    end
                    local.get 2
                    local.get 10
                    i32.add
                    local.set 8
                  end
                  local.get 15
                  local.get 8
                  local.get 6
                  call $fn_3186
                  local.get 9
                  i32.load offset=332
                  local.tee 8
                  if  ;; label = @8
                    local.get 8
                    local.get 8
                    i32.load
                    i32.load offset=4
                    call_indirect (type 0)
                  end
                  local.get 9
                  local.get 15
                  i32.store offset=332
                  local.get 9
                  i32.const 336
                  i32.add
                  local.get 9
                  i32.const 24
                  i32.add
                  local.tee 8
                  call $fn_2452
                  local.get 9
                  i32.const 200
                  i32.add
                  call $fn_268
                  drop
                  local.get 9
                  i32.const 264
                  i32.add
                  call $fn_268
                  drop
                  local.get 8
                  call $fn_268
                  drop
                end
                i32.const 0
                local.set 13
                local.get 9
                i32.const 336
                i32.add
                local.tee 7
                i32.const 6
                i32.add
                local.get 7
                i32.load offset=16
                local.get 7
                i32.load16_u offset=4
                local.tee 8
                i32.const 2
                i32.and
                select
                local.get 7
                i32.load offset=8
                local.get 8
                i32.extend16_s
                local.tee 8
                i32.const 5
                i32.shr_s
                local.get 8
                i32.const 0
                i32.lt_s
                select
                local.tee 11
                i32.const 0
                local.get 11
                i32.const 0
                i32.le_s
                select
                local.tee 8
                i32.const 1
                i32.shl
                i32.add
                local.set 7
                local.get 11
                local.get 8
                i32.sub
                local.set 12
                block  ;; label = @7
                  local.get 7
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 12
                  i32.const -1
                  i32.lt_s
                  br_if 0 (;@7;)
                  local.get 12
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 7
                    i32.load16_u
                    local.tee 12
                    i32.eqz
                    br_if 1 (;@7;)
                    loop  ;; label = @9
                      local.get 7
                      i32.const 2
                      i32.add
                      local.set 8
                      local.get 13
                      i32.const 1
                      i32.add
                      local.set 13
                      local.get 12
                      i32.const 64512
                      i32.and
                      i32.const 55296
                      i32.ne
                      if (result i32)  ;; label = @10
                        local.get 8
                      else
                        local.get 7
                        i32.const 4
                        i32.add
                        local.get 8
                        local.get 7
                        i32.load16_u offset=2
                        i32.const 64512
                        i32.and
                        i32.const 56320
                        i32.eq
                        select
                      end
                      local.tee 7
                      i32.load16_u
                      local.tee 12
                      br_if 0 (;@9;)
                    end
                    br 1 (;@7;)
                  end
                  local.get 12
                  i32.eqz
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    block (result i32)  ;; label = @9
                      block  ;; label = @10
                        local.get 12
                        i32.const 1
                        i32.eq
                        br_if 0 (;@10;)
                        local.get 7
                        i32.load16_u
                        i32.const -1024
                        i32.and
                        i32.const 55296
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 7
                        i32.load16_u offset=2
                        i32.const 64512
                        i32.and
                        i32.const 56320
                        i32.ne
                        br_if 0 (;@10;)
                        i32.const 4
                        local.set 11
                        i32.const -2
                        br 1 (;@9;)
                      end
                      i32.const 2
                      local.set 11
                      i32.const -1
                    end
                    local.get 13
                    i32.const 1
                    i32.add
                    local.set 13
                    local.get 7
                    local.get 11
                    i32.add
                    local.set 7
                    local.get 12
                    i32.add
                    local.tee 12
                    br_if 0 (;@8;)
                  end
                end
                block  ;; label = @7
                  local.get 13
                  local.tee 11
                  local.get 9
                  i32.load offset=344
                  local.get 9
                  i32.load16_s offset=340
                  local.tee 8
                  i32.const 5
                  i32.shr_s
                  local.get 8
                  i32.const 0
                  i32.lt_s
                  select
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 9
                  i32.load offset=332
                  local.tee 13
                  i32.eqz
                  if  ;; label = @8
                    i32.const 20
                    call $fn_228
                    local.tee 7
                    if  ;; label = @9
                      local.get 7
                      local.get 6
                      call $fn_1326
                      drop
                    end
                    block  ;; label = @9
                      local.get 6
                      i32.load
                      i32.const 0
                      i32.le_s
                      if  ;; label = @10
                        local.get 9
                        i32.load offset=332
                        local.tee 8
                        if  ;; label = @11
                          local.get 8
                          local.get 8
                          i32.load
                          i32.load offset=4
                          call_indirect (type 0)
                        end
                        local.get 9
                        local.get 7
                        i32.store offset=332
                        local.get 7
                        br_if 1 (;@9;)
                        local.get 6
                        i32.const 7
                        i32.store
                        br 1 (;@9;)
                      end
                      local.get 7
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 7
                      local.get 7
                      i32.load
                      i32.load offset=4
                      call_indirect (type 0)
                    end
                    local.get 6
                    i32.load
                    i32.const 0
                    i32.gt_s
                    br_if 5 (;@3;)
                  end
                  i32.const 0
                  local.set 7
                  loop  ;; label = @8
                    local.get 9
                    i32.load offset=332
                    local.tee 15
                    i32.load offset=4
                    local.set 8
                    block  ;; label = @9
                      local.get 13
                      if  ;; label = @10
                        i32.const 0
                        local.set 12
                        block  ;; label = @11
                          local.get 7
                          i32.const 0
                          i32.lt_s
                          br_if 0 (;@11;)
                          local.get 7
                          local.get 8
                          i32.ge_s
                          br_if 0 (;@11;)
                          local.get 15
                          i32.load offset=16
                          local.get 7
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          local.set 12
                        end
                        block  ;; label = @11
                          local.get 17
                          i32.const 0
                          i32.lt_s
                          br_if 0 (;@11;)
                          local.get 17
                          local.get 15
                          i32.load offset=4
                          i32.ge_s
                          br_if 0 (;@11;)
                          local.get 15
                          i32.load offset=16
                          local.get 17
                          i32.const 2
                          i32.shl
                          i32.add
                          local.get 12
                          i32.store
                        end
                        br 1 (;@9;)
                      end
                      block  ;; label = @10
                        local.get 8
                        i32.const -1
                        i32.ge_s
                        if  ;; label = @11
                          local.get 15
                          i32.load offset=8
                          local.get 8
                          i32.gt_s
                          br_if 1 (;@10;)
                        end
                        local.get 15
                        local.get 8
                        i32.const 1
                        i32.add
                        local.get 6
                        call $fn_434
                        i32.eqz
                        br_if 1 (;@9;)
                        local.get 15
                        i32.load offset=4
                        local.set 8
                      end
                      local.get 15
                      i32.load offset=16
                      local.get 8
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 2
                      local.get 7
                      i32.add
                      i32.store
                      local.get 15
                      local.get 15
                      i32.load offset=4
                      i32.const 1
                      i32.add
                      i32.store offset=4
                    end
                    local.get 7
                    local.get 9
                    i32.load offset=344
                    local.get 9
                    i32.load16_s offset=340
                    local.tee 8
                    i32.const 5
                    i32.shr_s
                    local.get 8
                    i32.const 0
                    i32.lt_s
                    select
                    i32.eq
                    br_if 1 (;@7;)
                    local.get 17
                    i32.const 1
                    i32.add
                    local.set 17
                    local.get 9
                    i32.const 336
                    i32.add
                    local.get 7
                    i32.const 1
                    call $fn_1335
                    local.set 7
                    br 0 (;@8;)
                  end
                  unreachable
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 9
                    i32.const 200
                    i32.add
                    local.get 11
                    i32.const 1
                    i32.add
                    local.tee 25
                    local.get 6
                    call $fn_1992
                    local.tee 16
                    i32.load offset=4
                    local.tee 7
                    i32.const -1
                    i32.ge_s
                    if  ;; label = @9
                      local.get 16
                      i32.load offset=8
                      local.get 7
                      i32.gt_s
                      br_if 1 (;@8;)
                    end
                    local.get 16
                    local.get 7
                    i32.const 1
                    i32.add
                    local.get 6
                    call $fn_434
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 16
                    i32.load offset=4
                    local.set 7
                  end
                  local.get 16
                  i32.load offset=16
                  local.get 7
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.const 0
                  i32.store
                  local.get 16
                  local.get 16
                  i32.load offset=4
                  i32.const 1
                  i32.add
                  i32.store offset=4
                end
                local.get 11
                i32.const 0
                i32.gt_s
                if  ;; label = @7
                  i32.const 1
                  local.set 10
                  loop  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 16
                        i32.load offset=4
                        local.tee 7
                        i32.const -1
                        i32.ge_s
                        if  ;; label = @11
                          local.get 16
                          i32.load offset=8
                          local.get 7
                          i32.gt_s
                          br_if 1 (;@10;)
                        end
                        local.get 16
                        local.get 7
                        i32.const 1
                        i32.add
                        local.get 6
                        call $fn_434
                        i32.eqz
                        br_if 1 (;@9;)
                        local.get 16
                        i32.load offset=4
                        local.set 7
                      end
                      local.get 16
                      i32.load offset=16
                      local.get 7
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.const -1
                      i32.store
                      local.get 16
                      local.get 16
                      i32.load offset=4
                      i32.const 1
                      i32.add
                      i32.store offset=4
                    end
                    local.get 10
                    local.get 11
                    i32.eq
                    local.get 10
                    i32.const 1
                    i32.add
                    local.set 10
                    i32.eqz
                    br_if 0 (;@8;)
                  end
                end
                i32.const 0
                local.set 10
                local.get 9
                i32.const 180
                i32.add
                local.get 25
                local.get 6
                call $fn_1992
                local.set 18
                local.get 11
                i32.const 0
                i32.ge_s
                if  ;; label = @7
                  loop  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 18
                        i32.load offset=4
                        local.tee 7
                        i32.const -1
                        i32.ge_s
                        if  ;; label = @11
                          local.get 18
                          i32.load offset=8
                          local.get 7
                          i32.gt_s
                          br_if 1 (;@10;)
                        end
                        local.get 18
                        local.get 7
                        i32.const 1
                        i32.add
                        local.get 6
                        call $fn_434
                        i32.eqz
                        br_if 1 (;@9;)
                        local.get 18
                        i32.load offset=4
                        local.set 7
                      end
                      local.get 18
                      i32.load offset=16
                      local.get 7
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.const -1
                      i32.store
                      local.get 18
                      local.get 18
                      i32.load offset=4
                      i32.const 1
                      i32.add
                      i32.store offset=4
                    end
                    local.get 10
                    local.get 11
                    i32.eq
                    local.get 10
                    i32.const 1
                    i32.add
                    local.set 10
                    i32.eqz
                    br_if 0 (;@8;)
                  end
                end
                local.get 9
                i32.const 160
                i32.add
                local.get 11
                local.get 6
                call $fn_1992
                local.tee 24
                local.get 11
                call $fn_1991
                local.get 9
                i32.const 140
                i32.add
                local.get 11
                local.get 6
                call $fn_1992
                local.tee 22
                local.get 11
                call $fn_1991
                local.get 9
                i32.const 24
                i32.add
                local.tee 8
                i32.const 0
                i32.const 112
                memory.fill
                local.get 9
                i32.const 112
                i32.store offset=36
                local.get 9
                i32.const 878368812
                i32.store offset=24
                local.get 8
                local.get 9
                i32.const 336
                i32.add
                local.get 6
                call $fn_5057
                local.set 8
                local.get 6
                i32.load
                i32.const 0
                i32.le_s
                if  ;; label = @7
                  local.get 8
                  local.get 8
                  i32.load offset=8
                  i32.const 8
                  i32.or
                  i32.store offset=8
                end
                local.get 11
                i32.const 0
                i32.le_s
                br_if 2 (;@4;)
                local.get 0
                i32.const 156
                i32.add
                local.set 23
                i32.const 0
                local.set 10
                i32.const 0
                local.set 8
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 10
                    local.get 16
                    i32.load offset=4
                    i32.lt_s
                    if  ;; label = @9
                      local.get 16
                      i32.load offset=16
                      local.get 10
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      i32.const -1
                      i32.eq
                      br_if 1 (;@8;)
                    end
                    local.get 9
                    i32.const 24
                    i32.add
                    local.tee 13
                    local.get 19
                    i64.extend_i32_s
                    call $fn_297
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 0
                        i32.load offset=612
                        local.tee 7
                        local.get 13
                        i32.const 20
                        local.get 11
                        i32.const 0
                        local.get 22
                        i32.load offset=16
                        local.get 24
                        i32.load offset=16
                        i32.const 0
                        local.get 7
                        i32.load
                        i32.load offset=8
                        call_indirect (type 15)
                        local.tee 17
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 22
                        i32.load offset=4
                        i32.const 0
                        i32.le_s
                        br_if 0 (;@10;)
                        local.get 22
                        i32.load offset=16
                        i32.load
                        i32.const 1
                        i32.eq
                        br_if 1 (;@9;)
                      end
                      local.get 23
                      local.get 9
                      i32.const 336
                      i32.add
                      local.get 19
                      call $fn_713
                      call $fn_405
                      br_if 0 (;@9;)
                      block  ;; label = @10
                        local.get 17
                        i32.const 0
                        i32.lt_s
                        br_if 0 (;@10;)
                        local.get 17
                        local.get 24
                        i32.load offset=4
                        i32.ge_s
                        br_if 0 (;@10;)
                        local.get 24
                        i32.load offset=16
                        local.get 17
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.const 255
                        i32.store
                      end
                      block  ;; label = @10
                        local.get 17
                        i32.const 0
                        i32.lt_s
                        br_if 0 (;@10;)
                        local.get 17
                        local.get 22
                        i32.load offset=4
                        i32.ge_s
                        br_if 0 (;@10;)
                        local.get 22
                        i32.load offset=16
                        local.get 17
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.const 1
                        i32.store
                      end
                      local.get 17
                      i32.const 1
                      i32.add
                      local.set 17
                    end
                    i32.const 0
                    local.set 7
                    local.get 17
                    i32.const 0
                    i32.gt_s
                    if  ;; label = @9
                      loop  ;; label = @10
                        i32.const 0
                        local.set 12
                        local.get 10
                        local.get 16
                        i32.load offset=4
                        local.tee 15
                        i32.lt_s
                        if  ;; label = @11
                          local.get 16
                          i32.load offset=16
                          local.get 10
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          local.set 12
                        end
                        i32.const 0
                        local.set 13
                        local.get 7
                        local.get 24
                        i32.load offset=4
                        i32.lt_s
                        if  ;; label = @11
                          local.get 24
                          i32.load offset=16
                          local.get 7
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          local.set 13
                        end
                        block  ;; label = @11
                          local.get 7
                          local.get 22
                          i32.load offset=4
                          i32.lt_s
                          if (result i32)  ;; label = @12
                            local.get 22
                            i32.load offset=16
                            local.get 7
                            i32.const 2
                            i32.shl
                            i32.add
                            i32.load
                          else
                            i32.const 0
                          end
                          local.get 10
                          i32.add
                          local.tee 20
                          i32.const 0
                          i32.lt_s
                          br_if 0 (;@11;)
                          local.get 15
                          local.get 20
                          i32.le_s
                          br_if 0 (;@11;)
                          local.get 12
                          local.get 13
                          i32.add
                          local.tee 12
                          local.get 16
                          i32.load offset=16
                          local.get 20
                          i32.const 2
                          i32.shl
                          i32.add
                          local.tee 13
                          i32.load
                          i32.ge_u
                          br_if 0 (;@11;)
                          block  ;; label = @12
                            local.get 20
                            i32.const 0
                            i32.lt_s
                            br_if 0 (;@12;)
                            local.get 20
                            local.get 16
                            i32.load offset=4
                            i32.ge_s
                            br_if 0 (;@12;)
                            local.get 13
                            local.get 12
                            i32.store
                          end
                          block  ;; label = @12
                            local.get 20
                            i32.const 0
                            i32.lt_s
                            br_if 0 (;@12;)
                            local.get 20
                            local.get 18
                            i32.load offset=4
                            i32.ge_s
                            br_if 0 (;@12;)
                            local.get 18
                            i32.load offset=16
                            local.get 20
                            i32.const 2
                            i32.shl
                            i32.add
                            local.get 10
                            i32.store
                          end
                        end
                        local.get 7
                        i32.const 1
                        i32.add
                        local.tee 7
                        local.get 17
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    block (result i32)  ;; label = @9
                      local.get 9
                      i32.const 336
                      i32.add
                      local.get 19
                      call $fn_713
                      local.tee 7
                      i32.const 12539
                      i32.ne
                      if  ;; label = @10
                        i32.const 1
                        local.get 7
                        i32.const 12449
                        i32.sub
                        i32.const 94
                        i32.lt_u
                        br_if 1 (;@9;)
                        drop
                      end
                      local.get 7
                      i32.const 65382
                      i32.sub
                      i32.const 58
                      i32.lt_u
                    end
                    local.tee 7
                    i32.eqz
                    if  ;; label = @9
                      local.get 7
                      local.set 8
                      br 1 (;@8;)
                    end
                    local.get 8
                    i32.const 1
                    i32.xor
                    local.get 7
                    local.set 8
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    i32.const 1
                    local.set 12
                    block  ;; label = @9
                      local.get 9
                      i32.const 336
                      i32.add
                      local.get 19
                      i32.const 1
                      call $fn_1335
                      local.tee 7
                      local.get 9
                      i32.load offset=344
                      local.get 9
                      i32.load16_s offset=340
                      local.tee 8
                      i32.const 5
                      i32.shr_s
                      local.get 8
                      i32.const 0
                      i32.lt_s
                      select
                      i32.ge_s
                      br_if 0 (;@9;)
                      loop  ;; label = @10
                        local.get 12
                        local.set 13
                        block  ;; label = @11
                          local.get 9
                          i32.const 336
                          i32.add
                          local.get 7
                          call $fn_713
                          local.tee 8
                          i32.const 65382
                          i32.sub
                          i32.const 58
                          i32.lt_u
                          br_if 0 (;@11;)
                          local.get 8
                          i32.const 12539
                          i32.ne
                          local.get 8
                          i32.const 12449
                          i32.sub
                          i32.const 94
                          i32.lt_u
                          i32.and
                          br_if 0 (;@11;)
                          br 2 (;@9;)
                        end
                        local.get 13
                        i32.const 1
                        i32.add
                        local.set 12
                        local.get 9
                        i32.const 336
                        i32.add
                        local.get 7
                        i32.const 1
                        call $fn_1335
                        local.tee 7
                        local.get 9
                        i32.load offset=344
                        local.get 9
                        i32.load16_s offset=340
                        local.tee 8
                        i32.const 5
                        i32.shr_s
                        local.get 8
                        i32.const 0
                        i32.lt_s
                        select
                        i32.lt_s
                        local.get 13
                        i32.const 19
                        i32.lt_u
                        i32.and
                        br_if 0 (;@10;)
                      end
                      i32.const 1
                      local.set 8
                      local.get 13
                      i32.const 18
                      i32.gt_u
                      br_if 1 (;@8;)
                    end
                    i32.const 0
                    local.set 7
                    local.get 10
                    local.get 16
                    i32.load offset=4
                    local.tee 15
                    i32.lt_s
                    if  ;; label = @9
                      local.get 16
                      i32.load offset=16
                      local.get 10
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.set 7
                    end
                    i32.const 8192
                    local.set 13
                    local.get 12
                    i32.const 8
                    i32.le_u
                    if  ;; label = @9
                      local.get 12
                      i32.const 2
                      i32.shl
                      i32.const 700960
                      i32.add
                      i32.load
                      local.set 13
                    end
                    i32.const 1
                    local.set 8
                    local.get 15
                    local.get 10
                    local.get 12
                    i32.add
                    local.tee 12
                    i32.le_s
                    br_if 0 (;@8;)
                    local.get 7
                    local.get 13
                    i32.add
                    local.tee 13
                    local.get 16
                    i32.load offset=16
                    local.get 12
                    i32.const 2
                    i32.shl
                    i32.add
                    local.tee 7
                    i32.load
                    i32.ge_u
                    br_if 0 (;@8;)
                    block  ;; label = @9
                      local.get 12
                      i32.const 0
                      i32.lt_s
                      br_if 0 (;@9;)
                      local.get 12
                      local.get 16
                      i32.load offset=4
                      i32.ge_s
                      br_if 0 (;@9;)
                      local.get 7
                      local.get 13
                      i32.store
                    end
                    block  ;; label = @9
                      local.get 12
                      i32.const 0
                      i32.lt_s
                      br_if 0 (;@9;)
                      local.get 12
                      local.get 18
                      i32.load offset=4
                      i32.ge_s
                      br_if 0 (;@9;)
                      local.get 18
                      i32.load offset=16
                      local.get 12
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 10
                      i32.store
                    end
                  end
                  local.get 9
                  i32.const 336
                  i32.add
                  local.get 19
                  i32.const 1
                  call $fn_1335
                  local.set 19
                  local.get 10
                  i32.const 1
                  i32.add
                  local.tee 10
                  local.get 11
                  i32.ne
                  br_if 0 (;@7;)
                end
                br 2 (;@4;)
              end
              local.get 15
              local.get 15
              i32.load
              i32.load offset=4
              call_indirect (type 0)
            end
            local.get 9
            i32.const 24
            i32.add
            call $fn_268
            drop
            br 1 (;@3;)
          end
          local.get 9
          i32.const 24
          i32.add
          call $fn_1198
          drop
          local.get 9
          i32.const 4
          i32.add
          local.get 25
          local.get 6
          call $fn_1992
          local.set 14
          block  ;; label = @4
            block  ;; label = @5
              local.get 11
              i32.const 0
              i32.lt_s
              br_if 0 (;@5;)
              local.get 16
              i32.load offset=4
              local.get 11
              i32.le_s
              br_if 0 (;@5;)
              local.get 16
              i32.load offset=16
              local.get 11
              i32.const 2
              i32.shl
              i32.add
              i32.load
              i32.const -1
              i32.ne
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get 14
                i32.load offset=4
                local.tee 7
                i32.const -1
                i32.ge_s
                if  ;; label = @7
                  local.get 14
                  i32.load offset=8
                  local.get 7
                  i32.gt_s
                  br_if 1 (;@6;)
                end
                i32.const 1
                local.set 8
                local.get 14
                local.get 7
                i32.const 1
                i32.add
                local.get 6
                call $fn_434
                i32.eqz
                br_if 2 (;@4;)
                local.get 14
                i32.load offset=4
                local.set 7
              end
              local.get 14
              i32.load offset=16
              local.get 7
              i32.const 2
              i32.shl
              i32.add
              local.get 11
              i32.store
              i32.const 1
              local.set 8
              local.get 14
              local.get 14
              i32.load offset=4
              i32.const 1
              i32.add
              i32.store offset=4
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 5
              i32.eqz
              if  ;; label = @6
                local.get 11
                i32.const 0
                i32.gt_s
                br_if 1 (;@5;)
                i32.const 0
                local.set 8
                br 2 (;@4;)
              end
              block  ;; label = @6
                block  ;; label = @7
                  local.get 14
                  i32.load offset=4
                  local.tee 7
                  i32.const -1
                  i32.ge_s
                  if  ;; label = @8
                    local.get 14
                    i32.load offset=8
                    local.get 7
                    i32.gt_s
                    br_if 1 (;@7;)
                  end
                  local.get 14
                  local.get 7
                  i32.const 1
                  i32.add
                  local.get 6
                  call $fn_434
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 14
                  i32.load offset=4
                  local.set 7
                end
                local.get 14
                i32.load offset=16
                local.get 7
                i32.const 2
                i32.shl
                i32.add
                local.get 11
                i32.store
                local.get 14
                local.get 14
                i32.load offset=4
                i32.const 1
                i32.add
                i32.store offset=4
              end
              i32.const 0
              local.set 8
              local.get 6
              i32.load
              i32.const 0
              i32.gt_s
              br_if 1 (;@4;)
              i32.const 1
              local.set 8
              local.get 11
              i32.const 0
              i32.lt_s
              br_if 1 (;@4;)
              local.get 18
              i32.load offset=4
              local.get 11
              i32.le_s
              br_if 1 (;@4;)
              local.get 18
              i32.load offset=16
              local.get 11
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.tee 7
              i32.const 0
              i32.le_s
              br_if 1 (;@4;)
              loop  ;; label = @6
                local.get 9
                i32.const 264
                i32.add
                local.tee 27
                local.get 9
                i32.const 336
                i32.add
                local.tee 28
                local.get 28
                i32.const 0
                local.get 7
                call $fn_1335
                local.tee 10
                local.get 28
                i32.const 0
                local.get 11
                call $fn_1335
                local.get 10
                i32.sub
                call $fn_1199
                block  ;; label = @7
                  block (result i32)  ;; label = @8
                    local.get 0
                    i32.load offset=628
                    local.set 26
                    i32.const 0
                    local.set 17
                    global.get 0
                    i32.const 32
                    i32.sub
                    local.tee 21
                    global.set 0
                    local.get 26
                    i32.load offset=4
                    local.set 11
                    local.get 21
                    local.get 27
                    i32.store offset=16
                    local.get 21
                    local.get 27
                    i32.store offset=20
                    local.get 21
                    i32.const 16
                    i32.add
                    local.get 11
                    call_indirect (type 1)
                    local.get 26
                    i32.load
                    local.set 25
                    i32.const 2147483647
                    i32.and
                    local.tee 23
                    i32.const 67108864
                    i32.xor
                    local.get 26
                    i32.load offset=28
                    local.tee 12
                    i32.rem_s
                    local.tee 13
                    local.set 29
                    i32.const -1
                    local.set 11
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          loop  ;; label = @12
                            block  ;; label = @13
                              local.get 23
                              local.get 25
                              local.get 29
                              i32.const 12
                              i32.mul
                              i32.add
                              local.tee 19
                              i32.load
                              local.tee 20
                              i32.eq
                              if  ;; label = @14
                                local.get 26
                                i32.load offset=8
                                local.set 15
                                local.get 21
                                local.get 27
                                i32.store offset=28
                                local.get 21
                                local.get 19
                                i32.load offset=8
                                local.tee 12
                                i32.store offset=24
                                local.get 21
                                local.get 27
                                i32.store offset=12
                                local.get 21
                                local.get 12
                                i32.store offset=8
                                local.get 21
                                i32.const 12
                                i32.add
                                local.get 21
                                i32.const 8
                                i32.add
                                local.get 15
                                call_indirect (type 3)
                                br_if 4 (;@10;)
                                local.get 26
                                i32.load offset=28
                                local.set 12
                                br 1 (;@13;)
                              end
                              local.get 20
                              i32.const 0
                              i32.ge_s
                              br_if 0 (;@13;)
                              local.get 29
                              local.get 11
                              local.get 11
                              i32.const 0
                              i32.lt_s
                              select
                              local.set 11
                              local.get 20
                              i32.const -2147483647
                              i32.eq
                              br_if 2 (;@11;)
                            end
                            local.get 17
                            i32.eqz
                            if  ;; label = @13
                              local.get 23
                              local.get 12
                              i32.const 1
                              i32.sub
                              i32.rem_s
                              i32.const 1
                              i32.add
                              local.set 17
                            end
                            local.get 17
                            local.get 29
                            i32.add
                            local.get 12
                            i32.rem_s
                            local.tee 29
                            local.get 13
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          local.get 11
                          i32.const 0
                          i32.ge_s
                          br_if 0 (;@11;)
                          local.get 13
                          local.set 11
                          local.get 20
                          i32.const -2147483647
                          i32.ne
                          br_if 2 (;@9;)
                        end
                        local.get 25
                        local.get 11
                        i32.const 12
                        i32.mul
                        i32.add
                        local.set 19
                      end
                      local.get 19
                      i32.load
                      local.get 21
                      i32.const 32
                      i32.add
                      global.set 0
                      i32.const -1
                      i32.xor
                      i32.const 31
                      i32.shr_u
                      br 1 (;@8;)
                    end
                    call $fn_225
                    unreachable
                  end
                  i32.eqz
                  if  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 28
                        local.get 28
                        local.get 10
                        i32.const -1
                        call $fn_1335
                        call $fn_713
                        local.tee 11
                        i32.const 65382
                        i32.sub
                        i32.const 58
                        i32.ge_u
                        if  ;; label = @11
                          local.get 11
                          i32.const 12539
                          i32.ne
                          local.get 11
                          i32.const 12449
                          i32.sub
                          i32.const 94
                          i32.lt_u
                          i32.and
                          i32.eqz
                          br_if 1 (;@10;)
                        end
                        block  ;; label = @11
                          local.get 9
                          i32.const 336
                          i32.add
                          local.get 10
                          call $fn_713
                          local.tee 11
                          i32.const 12539
                          i32.eq
                          br_if 0 (;@11;)
                          local.get 11
                          i32.const 12449
                          i32.sub
                          i32.const 93
                          i32.gt_u
                          br_if 0 (;@11;)
                          local.get 9
                          i32.const 264
                          i32.add
                          call $fn_268
                          drop
                          br 4 (;@7;)
                        end
                        local.get 9
                        i32.const 264
                        i32.add
                        call $fn_268
                        drop
                        local.get 11
                        i32.const 65382
                        i32.sub
                        i32.const 58
                        i32.ge_u
                        br_if 1 (;@9;)
                        br 3 (;@7;)
                      end
                      local.get 9
                      i32.const 264
                      i32.add
                      call $fn_268
                      drop
                    end
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 14
                        i32.load offset=4
                        local.tee 10
                        i32.const -1
                        i32.ge_s
                        if  ;; label = @11
                          local.get 14
                          i32.load offset=8
                          local.get 10
                          i32.gt_s
                          br_if 1 (;@10;)
                        end
                        local.get 14
                        local.get 10
                        i32.const 1
                        i32.add
                        local.get 6
                        call $fn_434
                        i32.eqz
                        br_if 1 (;@9;)
                        local.get 14
                        i32.load offset=4
                        local.set 10
                      end
                      local.get 14
                      i32.load offset=16
                      local.get 10
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 7
                      i32.store
                      local.get 14
                      local.get 14
                      i32.load offset=4
                      i32.const 1
                      i32.add
                      i32.store offset=4
                    end
                    local.get 8
                    i32.const 1
                    i32.add
                    local.set 8
                    br 1 (;@7;)
                  end
                  local.get 9
                  i32.const 264
                  i32.add
                  call $fn_268
                  drop
                end
                local.get 18
                i32.load offset=4
                local.get 7
                i32.le_s
                br_if 2 (;@4;)
                local.get 18
                i32.load offset=16
                local.get 7
                local.tee 11
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.tee 7
                i32.const 0
                i32.gt_s
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            i32.const 0
            local.set 8
            loop  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 14
                  i32.load offset=4
                  local.tee 7
                  i32.const -1
                  i32.ge_s
                  if  ;; label = @8
                    local.get 14
                    i32.load offset=8
                    local.get 7
                    i32.gt_s
                    br_if 1 (;@7;)
                  end
                  local.get 14
                  local.get 7
                  i32.const 1
                  i32.add
                  local.get 6
                  call $fn_434
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 14
                  i32.load offset=4
                  local.set 7
                end
                local.get 14
                i32.load offset=16
                local.get 7
                i32.const 2
                i32.shl
                i32.add
                local.get 11
                i32.store
                local.get 14
                local.get 14
                i32.load offset=4
                i32.const 1
                i32.add
                i32.store offset=4
              end
              local.get 8
              i32.const 1
              i32.add
              local.set 8
              local.get 18
              i32.load offset=4
              local.get 11
              i32.le_s
              br_if 1 (;@4;)
              local.get 18
              i32.load offset=16
              local.get 11
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.tee 11
              i32.const 0
              i32.gt_s
              br_if 0 (;@5;)
            end
          end
          block  ;; label = @4
            local.get 4
            i32.load offset=4
            local.tee 7
            if  ;; label = @5
              local.get 7
              i32.const 0
              i32.le_s
              if (result i32)  ;; label = @6
                i32.const 0
              else
                local.get 4
                i32.load offset=16
                local.get 7
                i32.const 2
                i32.shl
                i32.add
                i32.const 4
                i32.sub
                i32.load
              end
              local.get 2
              i32.ge_s
              br_if 1 (;@4;)
            end
            block  ;; label = @5
              block  ;; label = @6
                local.get 14
                i32.load offset=4
                local.tee 7
                i32.const -1
                i32.ge_s
                if  ;; label = @7
                  local.get 14
                  i32.load offset=8
                  local.get 7
                  i32.gt_s
                  br_if 1 (;@6;)
                end
                local.get 14
                local.get 7
                i32.const 1
                i32.add
                local.get 6
                call $fn_434
                i32.eqz
                br_if 1 (;@5;)
                local.get 14
                i32.load offset=4
                local.set 7
              end
              local.get 14
              i32.load offset=16
              local.get 7
              i32.const 2
              i32.shl
              i32.add
              i32.const 0
              i32.store
              local.get 14
              local.get 14
              i32.load offset=4
              i32.const 1
              i32.add
              i32.store offset=4
            end
            local.get 8
            i32.const 1
            i32.add
            local.set 8
          end
          i32.const 0
          local.set 19
          local.get 8
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 5
            i32.const 0
            i32.ne
            local.get 2
            i32.const 0
            i32.gt_s
            i32.and
            local.set 15
            local.get 0
            i32.const 460
            i32.add
            local.set 12
            local.get 2
            i32.const 1
            i32.sub
            i64.extend_i32_u
            local.set 30
            i32.const -1
            local.set 7
            loop  ;; label = @5
              local.get 8
              local.tee 13
              i32.const 1
              i32.sub
              local.set 8
              i32.const 0
              local.set 10
              local.get 13
              local.get 14
              i32.load offset=4
              i32.le_s
              if  ;; label = @6
                local.get 14
                i32.load offset=16
                local.get 8
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.set 10
              end
              local.get 7
              local.set 11
              block  ;; label = @6
                local.get 9
                i32.load offset=332
                local.tee 23
                if  ;; label = @7
                  i32.const 0
                  local.set 7
                  local.get 10
                  i32.const 0
                  i32.lt_s
                  br_if 1 (;@6;)
                  local.get 23
                  i32.load offset=4
                  local.get 10
                  i32.le_s
                  br_if 1 (;@6;)
                  local.get 23
                  i32.load offset=16
                  local.get 10
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.set 7
                  br 1 (;@6;)
                end
                local.get 2
                local.get 10
                i32.add
                local.set 7
              end
              block  ;; label = @6
                local.get 7
                local.get 11
                i32.le_s
                br_if 0 (;@6;)
                local.get 2
                local.get 7
                i32.eq
                if  ;; label = @7
                  local.get 15
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 12
                  local.get 1
                  local.get 30
                  call $fn_3259
                  call $fn_405
                  i32.eqz
                  br_if 1 (;@6;)
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    i32.load offset=4
                    local.tee 10
                    i32.const -1
                    i32.ge_s
                    if  ;; label = @9
                      local.get 4
                      i32.load offset=8
                      local.get 10
                      i32.gt_s
                      br_if 1 (;@8;)
                    end
                    local.get 4
                    local.get 10
                    i32.const 1
                    i32.add
                    local.get 6
                    call $fn_434
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 4
                    i32.load offset=4
                    local.set 10
                  end
                  local.get 4
                  i32.load offset=16
                  local.get 10
                  i32.const 2
                  i32.shl
                  i32.add
                  local.get 7
                  i32.store
                  local.get 4
                  local.get 4
                  i32.load offset=4
                  i32.const 1
                  i32.add
                  i32.store offset=4
                end
                local.get 19
                i32.const 1
                i32.add
                local.set 19
              end
              local.get 13
              i32.const 1
              i32.gt_u
              br_if 0 (;@5;)
            end
          end
          local.get 1
          local.get 3
          i64.extend_i32_s
          call $fn_3259
          local.set 1
          block  ;; label = @4
            local.get 4
            i32.load offset=4
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const 0
            i32.le_s
            if (result i32)  ;; label = @5
              i32.const 0
            else
              local.get 4
              i32.load offset=16
              local.get 2
              i32.const 2
              i32.shl
              i32.add
              i32.const 4
              i32.sub
              i32.load
            end
            local.get 3
            i32.ne
            br_if 0 (;@4;)
            local.get 5
            if  ;; label = @5
              local.get 0
              i32.const 308
              i32.add
              local.get 1
              call $fn_405
              br_if 1 (;@4;)
              local.get 4
              i32.load offset=4
              local.tee 0
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                local.get 4
                local.get 0
                i32.const 1
                i32.sub
                i32.store offset=4
              end
              local.get 19
              i32.const 1
              i32.sub
              local.set 19
              br 1 (;@4;)
            end
            local.get 2
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              local.get 4
              local.get 2
              i32.const 1
              i32.sub
              i32.store offset=4
            end
            local.get 19
            i32.const 1
            i32.sub
            local.set 19
          end
          local.get 14
          call $fn_1018
          drop
          local.get 22
          call $fn_1018
          drop
          local.get 24
          call $fn_1018
          drop
          local.get 18
          call $fn_1018
          drop
          local.get 16
          call $fn_1018
          drop
        end
        local.get 9
        i32.load offset=332
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 9
      i32.const 336
      i32.add
      call $fn_268
      drop
    end
    local.get 9
    i32.const 400
    i32.add
    global.set 0
    local.get 19)
  ;; Function 8710
  ;; Public source: icu::CjkBreakEngine::~CjkBreakEngine() | match: exact
  ;; Initial table slot: 4110
  (func $fn_8710 (type 0) (param i32)
    local.get 0
    call $fn_4913
    call $fn_222)
  ;; Function 8711
  ;; Public source: void (anonymous namespace)::downsample_3_1<(anonymous namespace)::ColorTypeFilter_16161616>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 170
  (func $fn_8711 (type 6) (param i32 i32 i32 i32)
    (local i64 i64 i64 i64 i64 i64 v128 v128 v128 v128 v128 v128 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i64.load
      local.tee 4
      i64.const 16
      i64.shl
      i64.const 281470681743360
      i64.and
      local.get 4
      i64.const 65535
      i64.and
      i64.or
      local.set 5
      local.get 4
      i64.const 16
      i64.shr_u
      i64.const 281470681743360
      i64.and
      local.get 4
      i64.const 32
      i64.shr_u
      i64.const 65535
      i64.and
      i64.or
      local.set 4
      i32.const 0
      local.set 2
      block  ;; label = @2
        local.get 3
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.const 8
        i32.add
        local.tee 17
        local.get 3
        i32.const 4
        i32.shl
        i32.add
        local.get 0
        i32.gt_u
        local.get 17
        local.get 0
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 1
        local.get 3
        i32.const 2147483646
        i32.and
        local.tee 2
        i32.const 4
        i32.shl
        i32.add
        local.set 1
        local.get 5
        i64x2.splat
        local.set 12
        local.get 4
        i64x2.splat
        local.set 13
        loop  ;; label = @3
          local.get 0
          local.get 16
          i32.const 3
          i32.shl
          i32.add
          local.get 17
          local.get 16
          i32.const 4
          i32.shl
          i32.add
          local.tee 18
          v128.load align=8
          local.tee 10
          local.get 18
          v128.load offset=16 align=8
          local.tee 11
          i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
          local.tee 14
          i32.const 47
          i64x2.shr_u
          v128.const i32x4 0x0001fffe 0x00000000 0x0001fffe 0x00000000
          v128.and
          local.get 13
          local.get 10
          local.get 11
          i8x16.shuffle 8 9 10 11 12 13 14 15 24 25 26 27 28 29 30 31
          local.tee 10
          i32.const 16
          i64x2.shr_u
          v128.const i32x4 0x00000000 0x0000ffff 0x00000000 0x0000ffff
          v128.and
          local.get 10
          i32.const 32
          i64x2.shr_u
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          v128.and
          local.tee 11
          v128.or
          local.tee 13
          i8x16.shuffle 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23
          local.tee 15
          i32.const 32
          i64x2.shr_u
          i64x2.add
          local.get 10
          i32.const 48
          i64x2.shr_u
          i64x2.add
          i32.const 14
          i64x2.shl
          v128.const i32x4 0xffff0000 0x00000000 0xffff0000 0x00000000
          v128.and
          local.get 14
          i32.const 31
          i64x2.shr_u
          v128.const i32x4 0x0001fffe 0x00000000 0x0001fffe 0x00000000
          v128.and
          local.get 15
          i64x2.add
          local.get 11
          i64x2.add
          i32.const 2
          i64x2.shr_u
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          v128.and
          v128.or
          i32.const 32
          i64x2.shl
          local.get 14
          i32.const 1
          i64x2.shl
          v128.const i32x4 0x0001fffe 0x00000000 0x0001fffe 0x00000000
          v128.and
          local.get 12
          local.get 10
          i32.const 16
          i64x2.shl
          v128.const i32x4 0x00000000 0x0000ffff 0x00000000 0x0000ffff
          v128.and
          local.tee 11
          local.get 10
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          v128.and
          local.tee 10
          v128.or
          local.tee 12
          i8x16.shuffle 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23
          local.tee 15
          i64x2.add
          local.get 10
          i64x2.add
          i32.const 2
          i64x2.shr_u
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          v128.and
          local.get 14
          i32.const 15
          i64x2.shr_u
          v128.const i32x4 0x0001fffe 0x00000000 0x0001fffe 0x00000000
          v128.and
          local.get 15
          i32.const 32
          i64x2.shr_u
          i64x2.add
          local.get 11
          i32.const 32
          i64x2.shr_u
          i64x2.add
          i32.const 14
          i64x2.shl
          v128.const i32x4 0xffff0000 0x00000000 0xffff0000 0x00000000
          v128.and
          v128.or
          v128.or
          v128.store align=8
          local.get 16
          i32.const 2
          i32.add
          local.tee 16
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 3
        i32.eq
        br_if 1 (;@1;)
        local.get 12
        i64x2.extract_lane 1
        local.set 5
        local.get 13
        i64x2.extract_lane 1
        local.set 4
      end
      loop  ;; label = @2
        local.get 0
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.get 1
        i64.load offset=8
        local.tee 7
        i64.const 47
        i64.shr_u
        i64.const 131070
        i64.and
        local.get 4
        i64.const 32
        i64.shr_u
        i64.add
        local.get 1
        i64.load offset=16
        local.tee 6
        i64.const 48
        i64.shr_u
        i64.add
        i64.const 14
        i64.shl
        i64.const 4294901760
        i64.and
        local.get 6
        i64.const 32
        i64.shr_u
        i64.const 65535
        i64.and
        local.tee 8
        local.get 7
        i64.const 31
        i64.shr_u
        i64.const 131070
        i64.and
        local.get 4
        i64.add
        i64.add
        i64.const 2
        i64.shr_u
        i64.const 65535
        i64.and
        i64.or
        i64.const 32
        i64.shl
        local.get 6
        i64.const 65535
        i64.and
        local.tee 9
        local.get 7
        i64.const 1
        i64.shl
        i64.const 131070
        i64.and
        local.get 5
        i64.add
        i64.add
        i64.const 2
        i64.shr_u
        i64.const 65535
        i64.and
        local.get 7
        i64.const 15
        i64.shr_u
        i64.const 131070
        i64.and
        local.get 5
        i64.const 32
        i64.shr_u
        i64.add
        local.get 6
        i64.const 16
        i64.shl
        i64.const 281470681743360
        i64.and
        local.tee 5
        i64.const 32
        i64.shr_u
        i64.add
        i64.const 14
        i64.shl
        i64.const 4294901760
        i64.and
        i64.or
        i64.or
        i64.store
        local.get 6
        i64.const 16
        i64.shr_u
        i64.const 281470681743360
        i64.and
        local.get 8
        i64.or
        local.set 4
        local.get 5
        local.get 9
        i64.or
        local.set 5
        local.get 1
        i32.const 16
        i32.add
        local.set 1
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8712
  ;; Public source: icu::KhmerBreakEngine::divideUpDictionaryRange(UText*, int, int, icu::UVector32&, signed char, UErrorCode&) const | third_party/externals/icu/source/common/dictbe.cpp | match: exact
  ;; Initial table slot: 4108
  (func $fn_8712 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 544
    i32.sub
    local.tee 11
    global.set 0
    i32.const 0
    local.set 5
    block  ;; label = @1
      local.get 6
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 2
      i32.sub
      i32.const 4
      i32.lt_s
      br_if 0 (;@1;)
      local.get 11
      i32.const 0
      i32.store offset=376
      local.get 11
      v128.const i32x4 0x00000000 0x00000000 0xffffffff 0x00000000
      v128.store offset=360 align=8
      local.get 11
      i32.const 0
      i32.store offset=196
      local.get 11
      v128.const i32x4 0x00000000 0x00000000 0xffffffff 0x00000000
      v128.store offset=180 align=4
      local.get 11
      i32.const 0
      i32.store offset=16
      local.get 11
      v128.const i32x4 0x00000000 0x00000000 0xffffffff 0x00000000
      v128.store
      local.get 1
      local.get 2
      i64.extend_i32_s
      call $fn_297
      block  ;; label = @2
        local.get 6
        i32.load
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 0
        i32.const 460
        i32.add
        local.set 18
        local.get 0
        i32.const 308
        i32.add
        local.set 19
        local.get 0
        i32.const 156
        i32.add
        local.set 20
        loop  ;; label = @3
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
          i32.wrap_i64
          local.tee 15
          i32.le_s
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=612
          local.set 7
          block (result i32)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block (result i64)  ;; label = @8
                    local.get 1
                    i32.load offset=40
                    local.tee 2
                    local.get 1
                    i32.load offset=28
                    i32.le_s
                    if  ;; label = @9
                      local.get 1
                      i64.load offset=32
                      local.get 2
                      i64.extend_i32_s
                      i64.add
                      br 1 (;@8;)
                    end
                    local.get 1
                    local.get 1
                    i32.load offset=52
                    i32.load offset=40
                    call_indirect (type 16)
                  end
                  local.tee 23
                  i32.wrap_i64
                  local.tee 9
                  local.get 11
                  local.get 5
                  i32.const 3
                  i32.rem_u
                  i32.const 180
                  i32.mul
                  i32.add
                  local.tee 2
                  i32.load offset=8
                  i32.ne
                  if  ;; label = @8
                    local.get 2
                    local.get 9
                    i32.store offset=8
                    local.get 2
                    local.get 7
                    local.get 1
                    local.get 3
                    local.get 9
                    i32.sub
                    i32.const 20
                    local.get 2
                    i32.const 20
                    i32.add
                    local.get 2
                    i32.const 100
                    i32.add
                    i32.const 0
                    local.get 2
                    i32.const 4
                    i32.add
                    local.get 7
                    i32.load
                    i32.load offset=8
                    call_indirect (type 15)
                    local.tee 7
                    i32.store
                    local.get 7
                    i32.const 0
                    i32.gt_s
                    br_if 1 (;@7;)
                    local.get 1
                    local.get 23
                    i64.extend32_s
                    call $fn_297
                  end
                  local.get 2
                  i32.load
                  local.tee 7
                  i32.const 0
                  i32.gt_s
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 7
                  i32.const 1
                  i32.sub
                  local.tee 9
                  i32.store offset=12
                  local.get 2
                  local.get 9
                  i32.store offset=16
                  i32.const 0
                  local.set 7
                  br 1 (;@6;)
                end
                local.get 1
                local.get 2
                i32.const 20
                i32.add
                local.tee 12
                local.get 7
                i32.const 2
                i32.shl
                i32.add
                i32.const 4
                i32.sub
                i32.load
                local.get 9
                i32.add
                i64.extend_i32_s
                call $fn_297
                local.get 2
                local.get 2
                i32.load
                local.tee 9
                i32.const 1
                i32.sub
                local.tee 7
                i32.store offset=16
                local.get 2
                local.get 7
                i32.store offset=12
                local.get 9
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 1
                  local.get 12
                  local.get 7
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.get 2
                  i32.load offset=8
                  i32.add
                  i64.extend_i32_s
                  call $fn_297
                  local.get 5
                  i32.const 1
                  i32.add
                  local.set 9
                  local.get 12
                  local.get 2
                  i32.load offset=12
                  i32.const 2
                  i32.shl
                  local.tee 5
                  i32.add
                  i32.load
                  local.set 7
                  local.get 2
                  local.get 5
                  i32.add
                  i32.load offset=100
                  br 3 (;@4;)
                end
                i32.const 0
                local.set 7
                local.get 9
                i32.const 2
                i32.ge_s
                br_if 1 (;@5;)
              end
              local.get 5
              local.set 9
              i32.const 0
              br 1 (;@4;)
            end
            local.get 5
            i32.const 1
            i32.add
            local.set 9
            block  ;; label = @5
              local.get 3
              block (result i64)  ;; label = @6
                local.get 1
                i32.load offset=40
                local.tee 7
                local.get 1
                i32.load offset=28
                i32.le_s
                if  ;; label = @7
                  local.get 1
                  i64.load offset=32
                  local.get 7
                  i64.extend_i32_s
                  i64.add
                  br 1 (;@6;)
                end
                local.get 1
                local.get 1
                i32.load offset=52
                i32.load offset=40
                call_indirect (type 16)
              end
              i32.wrap_i64
              i32.le_s
              br_if 0 (;@5;)
              local.get 11
              local.get 9
              i32.const 3
              i32.rem_u
              i32.const 180
              i32.mul
              i32.add
              local.tee 8
              i32.const 4
              i32.add
              local.set 16
              local.get 8
              i32.const 100
              i32.add
              local.set 17
              local.get 8
              i32.const 20
              i32.add
              local.set 13
              local.get 11
              local.get 5
              i32.const 2
              i32.add
              i32.const 3
              i32.rem_u
              i32.const 180
              i32.mul
              i32.add
              local.tee 10
              i32.const 4
              i32.add
              local.set 21
              local.get 10
              i32.const 100
              i32.add
              local.set 22
              local.get 10
              i32.const 20
              i32.add
              local.set 14
              loop  ;; label = @6
                local.get 0
                i32.load offset=612
                local.set 5
                block  ;; label = @7
                  block  ;; label = @8
                    block (result i64)  ;; label = @9
                      local.get 1
                      i32.load offset=40
                      local.tee 7
                      local.get 1
                      i32.load offset=28
                      i32.le_s
                      if  ;; label = @10
                        local.get 1
                        i64.load offset=32
                        local.get 7
                        i64.extend_i32_s
                        i64.add
                        br 1 (;@9;)
                      end
                      local.get 1
                      local.get 1
                      i32.load offset=52
                      i32.load offset=40
                      call_indirect (type 16)
                    end
                    local.tee 23
                    i32.wrap_i64
                    local.tee 7
                    local.get 8
                    i32.load offset=8
                    i32.ne
                    if  ;; label = @9
                      local.get 8
                      local.get 7
                      i32.store offset=8
                      local.get 8
                      local.get 5
                      local.get 1
                      local.get 3
                      local.get 7
                      i32.sub
                      i32.const 20
                      local.get 13
                      local.get 17
                      i32.const 0
                      local.get 16
                      local.get 5
                      i32.load
                      i32.load offset=8
                      call_indirect (type 15)
                      local.tee 5
                      i32.store
                      local.get 5
                      i32.const 0
                      i32.gt_s
                      br_if 1 (;@8;)
                      local.get 1
                      local.get 23
                      i64.extend32_s
                      call $fn_297
                    end
                    local.get 8
                    i32.load
                    local.tee 5
                    i32.const 0
                    i32.gt_s
                    br_if 0 (;@8;)
                    local.get 8
                    local.get 5
                    i32.const 1
                    i32.sub
                    local.tee 5
                    i32.store offset=12
                    local.get 8
                    local.get 5
                    i32.store offset=16
                    br 1 (;@7;)
                  end
                  local.get 1
                  local.get 5
                  i32.const 2
                  i32.shl
                  local.get 13
                  i32.add
                  i32.const 4
                  i32.sub
                  i32.load
                  local.get 7
                  i32.add
                  i64.extend_i32_s
                  call $fn_297
                  local.get 8
                  local.get 8
                  i32.load
                  local.tee 5
                  i32.const 1
                  i32.sub
                  local.tee 7
                  i32.store offset=16
                  local.get 8
                  local.get 7
                  i32.store offset=12
                  local.get 5
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 2
                  i32.load offset=16
                  i32.store offset=12
                  local.get 3
                  block (result i64)  ;; label = @8
                    local.get 1
                    i32.load offset=40
                    local.tee 5
                    local.get 1
                    i32.load offset=28
                    i32.le_s
                    if  ;; label = @9
                      local.get 1
                      i64.load offset=32
                      local.get 5
                      i64.extend_i32_s
                      i64.add
                      br 1 (;@8;)
                    end
                    local.get 1
                    local.get 1
                    i32.load offset=52
                    i32.load offset=40
                    call_indirect (type 16)
                  end
                  i32.wrap_i64
                  i32.le_s
                  br_if 2 (;@5;)
                  loop  ;; label = @8
                    local.get 0
                    i32.load offset=612
                    local.set 7
                    block  ;; label = @9
                      block  ;; label = @10
                        block (result i64)  ;; label = @11
                          local.get 1
                          i32.load offset=40
                          local.tee 5
                          local.get 1
                          i32.load offset=28
                          i32.le_s
                          if  ;; label = @12
                            local.get 1
                            i64.load offset=32
                            local.get 5
                            i64.extend_i32_s
                            i64.add
                            br 1 (;@11;)
                          end
                          local.get 1
                          local.get 1
                          i32.load offset=52
                          i32.load offset=40
                          call_indirect (type 16)
                        end
                        local.tee 23
                        i32.wrap_i64
                        local.tee 5
                        local.get 10
                        i32.load offset=8
                        i32.ne
                        if  ;; label = @11
                          local.get 10
                          local.get 5
                          i32.store offset=8
                          local.get 10
                          local.get 7
                          local.get 1
                          local.get 3
                          local.get 5
                          i32.sub
                          i32.const 20
                          local.get 14
                          local.get 22
                          i32.const 0
                          local.get 21
                          local.get 7
                          i32.load
                          i32.load offset=8
                          call_indirect (type 15)
                          local.tee 7
                          i32.store
                          local.get 7
                          i32.const 0
                          i32.gt_s
                          br_if 1 (;@10;)
                          local.get 1
                          local.get 23
                          i64.extend32_s
                          call $fn_297
                        end
                        local.get 10
                        i32.load
                        local.tee 7
                        i32.const 0
                        i32.le_s
                        br_if 1 (;@9;)
                      end
                      local.get 1
                      local.get 7
                      i32.const 2
                      i32.shl
                      local.get 14
                      i32.add
                      i32.const 4
                      i32.sub
                      i32.load
                      local.get 5
                      i32.add
                      i64.extend_i32_s
                      call $fn_297
                      local.get 10
                      i32.load
                      local.set 7
                    end
                    local.get 10
                    local.get 7
                    i32.const 1
                    i32.sub
                    local.tee 5
                    i32.store offset=12
                    local.get 10
                    local.get 5
                    i32.store offset=16
                    local.get 7
                    if  ;; label = @9
                      local.get 2
                      local.get 2
                      i32.load offset=16
                      i32.store offset=12
                      br 4 (;@5;)
                    end
                    local.get 8
                    i32.load offset=16
                    local.tee 5
                    i32.const 0
                    i32.le_s
                    br_if 1 (;@7;)
                    local.get 8
                    local.get 5
                    i32.const 1
                    i32.sub
                    local.tee 5
                    i32.store offset=16
                    local.get 1
                    local.get 13
                    local.get 5
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.get 8
                    i32.load offset=8
                    i32.add
                    i64.extend_i32_s
                    call $fn_297
                    br 0 (;@8;)
                  end
                  unreachable
                end
                local.get 2
                i32.load offset=16
                local.tee 5
                i32.const 0
                i32.le_s
                br_if 1 (;@5;)
                local.get 2
                local.get 5
                i32.const 1
                i32.sub
                local.tee 5
                i32.store offset=16
                local.get 1
                local.get 12
                local.get 5
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.get 2
                i32.load offset=8
                i32.add
                i64.extend_i32_s
                call $fn_297
                br 0 (;@6;)
              end
              unreachable
            end
            local.get 1
            local.get 12
            local.get 2
            i32.load offset=12
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.get 2
            i32.load offset=8
            i32.add
            i64.extend_i32_s
            call $fn_297
            local.get 12
            local.get 2
            i32.load offset=12
            i32.const 2
            i32.shl
            local.tee 5
            i32.add
            i32.load
            local.set 7
            local.get 2
            local.get 5
            i32.add
            i32.load offset=100
          end
          local.set 2
          block (result i64)  ;; label = @4
            local.get 1
            i32.load offset=40
            local.tee 5
            local.get 1
            i32.load offset=28
            i32.le_s
            if  ;; label = @5
              local.get 1
              i64.load offset=32
              local.get 5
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
          local.set 23
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.const 9
              i32.gt_s
              br_if 0 (;@5;)
              local.get 3
              local.get 23
              i32.wrap_i64
              i32.le_s
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=612
              local.set 5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block (result i64)  ;; label = @9
                      local.get 1
                      i32.load offset=40
                      local.tee 2
                      local.get 1
                      i32.load offset=28
                      i32.le_s
                      if  ;; label = @10
                        local.get 1
                        i64.load offset=32
                        local.get 2
                        i64.extend_i32_s
                        i64.add
                        br 1 (;@9;)
                      end
                      local.get 1
                      local.get 1
                      i32.load offset=52
                      i32.load offset=40
                      call_indirect (type 16)
                    end
                    local.tee 23
                    i32.wrap_i64
                    local.tee 8
                    local.get 11
                    local.get 9
                    i32.const 3
                    i32.rem_u
                    i32.const 180
                    i32.mul
                    i32.add
                    local.tee 2
                    i32.load offset=8
                    i32.ne
                    if  ;; label = @9
                      local.get 2
                      local.get 8
                      i32.store offset=8
                      local.get 2
                      local.get 5
                      local.get 1
                      local.get 3
                      local.get 8
                      i32.sub
                      i32.const 20
                      local.get 2
                      i32.const 20
                      i32.add
                      local.get 2
                      i32.const 100
                      i32.add
                      i32.const 0
                      local.get 2
                      i32.const 4
                      i32.add
                      local.get 5
                      i32.load
                      i32.load offset=8
                      call_indirect (type 15)
                      local.tee 5
                      i32.store
                      local.get 5
                      i32.const 0
                      i32.gt_s
                      br_if 1 (;@8;)
                      local.get 1
                      local.get 23
                      i64.extend32_s
                      call $fn_297
                    end
                    local.get 2
                    i32.load
                    local.tee 5
                    i32.const 0
                    i32.gt_s
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 5
                    i32.const 1
                    i32.sub
                    local.tee 5
                    i32.store offset=12
                    local.get 2
                    local.get 5
                    i32.store offset=16
                    br 1 (;@7;)
                  end
                  local.get 1
                  local.get 5
                  i32.const 2
                  i32.shl
                  local.get 2
                  i32.add
                  i32.load offset=16
                  local.get 8
                  i32.add
                  i64.extend_i32_s
                  call $fn_297
                  local.get 2
                  local.get 2
                  i32.load
                  local.tee 5
                  i32.const 1
                  i32.sub
                  local.tee 8
                  i32.store offset=16
                  local.get 2
                  local.get 8
                  i32.store offset=12
                  local.get 5
                  i32.const 0
                  i32.gt_s
                  br_if 1 (;@6;)
                end
                local.get 7
                if  ;; label = @7
                  local.get 2
                  i32.load offset=4
                  i32.const 4
                  i32.gt_s
                  br_if 1 (;@6;)
                end
                block (result i64)  ;; label = @7
                  local.get 1
                  i32.load offset=40
                  local.tee 2
                  local.get 1
                  i32.load offset=28
                  i32.le_s
                  if  ;; label = @8
                    local.get 1
                    i64.load offset=32
                    local.get 2
                    i64.extend_i32_s
                    i64.add
                    br 1 (;@7;)
                  end
                  local.get 1
                  local.get 1
                  i32.load offset=52
                  i32.load offset=40
                  call_indirect (type 16)
                end
                local.set 23
                local.get 1
                call $fn_401
                local.set 5
                block  ;; label = @7
                  local.get 3
                  local.get 7
                  local.get 15
                  i32.add
                  local.tee 14
                  block (result i64)  ;; label = @8
                    local.get 1
                    i32.load offset=40
                    local.tee 2
                    local.get 1
                    i32.load offset=28
                    i32.le_s
                    if  ;; label = @9
                      local.get 1
                      i64.load offset=32
                      local.get 2
                      i64.extend_i32_s
                      i64.add
                      br 1 (;@8;)
                    end
                    local.get 1
                    local.get 1
                    i32.load offset=52
                    i32.load offset=40
                    call_indirect (type 16)
                  end
                  i32.wrap_i64
                  local.get 23
                  i32.wrap_i64
                  i32.sub
                  local.tee 2
                  i32.add
                  i32.sub
                  local.tee 12
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 11
                  local.get 9
                  i32.const 1
                  i32.add
                  i32.const 3
                  i32.rem_u
                  i32.const 180
                  i32.mul
                  i32.add
                  local.tee 8
                  i32.const 4
                  i32.add
                  local.set 16
                  local.get 8
                  i32.const 100
                  i32.add
                  local.set 17
                  local.get 8
                  i32.const 20
                  i32.add
                  local.set 13
                  loop  ;; label = @8
                    local.get 1
                    call $fn_750
                    local.set 10
                    block  ;; label = @9
                      local.get 20
                      local.get 5
                      call $fn_405
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 19
                      local.get 10
                      call $fn_405
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=612
                      local.set 5
                      block  ;; label = @10
                        block  ;; label = @11
                          block (result i64)  ;; label = @12
                            local.get 1
                            i32.load offset=40
                            local.tee 10
                            local.get 1
                            i32.load offset=28
                            i32.le_s
                            if  ;; label = @13
                              local.get 1
                              i64.load offset=32
                              local.get 10
                              i64.extend_i32_s
                              i64.add
                              br 1 (;@12;)
                            end
                            local.get 1
                            local.get 1
                            i32.load offset=52
                            i32.load offset=40
                            call_indirect (type 16)
                          end
                          local.tee 23
                          i32.wrap_i64
                          local.tee 10
                          local.get 8
                          i32.load offset=8
                          i32.ne
                          if  ;; label = @12
                            local.get 8
                            local.get 10
                            i32.store offset=8
                            local.get 8
                            local.get 5
                            local.get 1
                            local.get 3
                            local.get 10
                            i32.sub
                            i32.const 20
                            local.get 13
                            local.get 17
                            i32.const 0
                            local.get 16
                            local.get 5
                            i32.load
                            i32.load offset=8
                            call_indirect (type 15)
                            local.tee 5
                            i32.store
                            local.get 5
                            i32.const 0
                            i32.gt_s
                            br_if 1 (;@11;)
                            local.get 1
                            local.get 23
                            i64.extend32_s
                            call $fn_297
                          end
                          local.get 8
                          i32.load
                          local.tee 5
                          i32.const 0
                          i32.le_s
                          br_if 1 (;@10;)
                        end
                        local.get 1
                        local.get 5
                        i32.const 2
                        i32.shl
                        local.get 13
                        i32.add
                        i32.const 4
                        i32.sub
                        i32.load
                        local.get 10
                        i32.add
                        i64.extend_i32_s
                        call $fn_297
                        local.get 8
                        i32.load
                        local.set 5
                      end
                      local.get 8
                      local.get 5
                      i32.const 1
                      i32.sub
                      local.tee 10
                      i32.store offset=12
                      local.get 8
                      local.get 10
                      i32.store offset=16
                      local.get 1
                      local.get 2
                      local.get 14
                      i32.add
                      i64.extend_i32_s
                      call $fn_297
                      local.get 5
                      i32.const 0
                      i32.gt_s
                      br_if 2 (;@7;)
                    end
                    block (result i64)  ;; label = @9
                      local.get 1
                      i32.load offset=40
                      local.tee 5
                      local.get 1
                      i32.load offset=28
                      i32.le_s
                      if  ;; label = @10
                        local.get 1
                        i64.load offset=32
                        local.get 5
                        i64.extend_i32_s
                        i64.add
                        br 1 (;@9;)
                      end
                      local.get 1
                      local.get 1
                      i32.load offset=52
                      i32.load offset=40
                      call_indirect (type 16)
                    end
                    local.set 23
                    local.get 1
                    call $fn_401
                    local.set 5
                    local.get 2
                    block (result i64)  ;; label = @9
                      local.get 1
                      i32.load offset=40
                      local.tee 2
                      local.get 1
                      i32.load offset=28
                      i32.le_s
                      if  ;; label = @10
                        local.get 1
                        i64.load offset=32
                        local.get 2
                        i64.extend_i32_s
                        i64.add
                        br 1 (;@9;)
                      end
                      local.get 1
                      local.get 1
                      i32.load offset=52
                      i32.load offset=40
                      call_indirect (type 16)
                    end
                    i32.wrap_i64
                    local.get 23
                    i32.wrap_i64
                    i32.sub
                    local.tee 10
                    i32.add
                    local.set 2
                    local.get 12
                    local.get 10
                    i32.sub
                    local.tee 12
                    i32.const 0
                    i32.gt_s
                    br_if 0 (;@8;)
                  end
                end
                local.get 9
                local.get 7
                i32.const 0
                i32.le_s
                i32.add
                local.set 5
                local.get 2
                local.get 7
                i32.add
                br 2 (;@4;)
              end
              local.get 1
              local.get 7
              local.get 15
              i32.add
              i64.extend_i32_s
              call $fn_297
            end
            local.get 9
            local.set 5
            local.get 7
          end
          local.set 2
          block  ;; label = @4
            local.get 3
            block (result i64)  ;; label = @5
              local.get 1
              i32.load offset=40
              local.tee 9
              local.get 1
              i32.load offset=28
              i32.le_s
              if  ;; label = @6
                local.get 1
                i64.load offset=32
                local.get 9
                i64.extend_i32_s
                i64.add
                br 1 (;@5;)
              end
              local.get 1
              local.get 1
              i32.load offset=52
              i32.load offset=40
              call_indirect (type 16)
            end
            i32.wrap_i64
            local.tee 7
            i32.le_s
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 18
              local.get 1
              call $fn_750
              call $fn_405
              i32.eqz
              br_if 1 (;@4;)
              local.get 1
              call $fn_401
              drop
              block (result i64)  ;; label = @6
                local.get 1
                i32.load offset=40
                local.tee 9
                local.get 1
                i32.load offset=28
                i32.le_s
                if  ;; label = @7
                  local.get 1
                  i64.load offset=32
                  local.get 9
                  i64.extend_i32_s
                  i64.add
                  br 1 (;@6;)
                end
                local.get 1
                local.get 1
                i32.load offset=52
                i32.load offset=40
                call_indirect (type 16)
              end
              i32.wrap_i64
              local.get 2
              local.get 7
              i32.sub
              i32.add
              local.set 2
              local.get 3
              block (result i64)  ;; label = @6
                local.get 1
                i32.load offset=40
                local.tee 9
                local.get 1
                i32.load offset=28
                i32.le_s
                if  ;; label = @7
                  local.get 1
                  i64.load offset=32
                  local.get 9
                  i64.extend_i32_s
                  i64.add
                  br 1 (;@6;)
                end
                local.get 1
                local.get 1
                i32.load offset=52
                i32.load offset=40
                call_indirect (type 16)
              end
              i32.wrap_i64
              local.tee 7
              i32.gt_s
              br_if 0 (;@5;)
            end
          end
          block  ;; label = @4
            local.get 2
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 4
              i32.load offset=4
              local.tee 7
              i32.const -1
              i32.ge_s
              if  ;; label = @6
                local.get 4
                i32.load offset=8
                local.get 7
                i32.gt_s
                br_if 1 (;@5;)
              end
              local.get 4
              local.get 7
              i32.const 1
              i32.add
              local.get 6
              call $fn_434
              i32.eqz
              br_if 1 (;@4;)
              local.get 4
              i32.load offset=4
              local.set 7
            end
            local.get 4
            i32.load offset=16
            local.get 7
            i32.const 2
            i32.shl
            i32.add
            local.get 2
            local.get 15
            i32.add
            i32.store
            local.get 4
            local.get 4
            i32.load offset=4
            i32.const 1
            i32.add
            i32.store offset=4
          end
          local.get 6
          i32.load
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 4
        i32.load offset=4
        local.tee 0
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 4
          i32.load offset=16
          local.get 0
          i32.const 2
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          i32.load
          local.get 3
          i32.lt_s
          br_if 2 (;@1;)
          local.get 4
          local.get 0
          i32.const 1
          i32.sub
          i32.store offset=4
          br 1 (;@2;)
        end
        local.get 3
        i32.const 0
        i32.gt_s
        br_if 1 (;@1;)
      end
      local.get 5
      i32.const 1
      i32.sub
      local.set 5
    end
    local.get 11
    i32.const 544
    i32.add
    global.set 0
    local.get 5)
  ;; Function 8713
  ;; Initial table slot: 4107
  (func $fn_8713 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1821100
    i32.store
    local.get 0
    i32.load offset=612
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 460
    i32.add
    call $fn_336
    drop
    local.get 0
    i32.const 308
    i32.add
    call $fn_336
    drop
    local.get 0
    i32.const 156
    i32.add
    call $fn_336
    drop
    local.get 0
    i32.const 1820956
    i32.store
    local.get 0
    i32.const 4
    i32.add
    call $fn_336
    drop
    local.get 0
    call $fn_222)
  ;; Function 8714
  ;; Initial table slot: 4106
  (func $fn_8714 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1821100
    i32.store
    local.get 0
    i32.load offset=612
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 460
    i32.add
    call $fn_336
    drop
    local.get 0
    i32.const 308
    i32.add
    call $fn_336
    drop
    local.get 0
    i32.const 156
    i32.add
    call $fn_336
    drop
    local.get 0
    i32.const 1820956
    i32.store
    local.get 0
    i32.const 4
    i32.add
    call $fn_336
    drop
    local.get 0)
  ;; Function 8715
  ;; Initial table slot: 4104
  (func $fn_8715 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1821064
    i32.store
    local.get 0
    i32.load offset=612
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 460
    i32.add
    call $fn_336
    drop
    local.get 0
    i32.const 308
    i32.add
    call $fn_336
    drop
    local.get 0
    i32.const 156
    i32.add
    call $fn_336
    drop
    local.get 0
    i32.const 1820956
    i32.store
    local.get 0
    i32.const 4
    i32.add
    call $fn_336
    drop
    local.get 0
    call $fn_222)
  ;; Function 8716
  ;; Initial table slot: 4103
  (func $fn_8716 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1821064
    i32.store
    local.get 0
    i32.load offset=612
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 460
    i32.add
    call $fn_336
    drop
    local.get 0
    i32.const 308
    i32.add
    call $fn_336
    drop
    local.get 0
    i32.const 156
    i32.add
    call $fn_336
    drop
    local.get 0
    i32.const 1820956
    i32.store
    local.get 0
    i32.const 4
    i32.add
    call $fn_336
    drop
    local.get 0)
  ;; Function 8717
  ;; Initial table slot: 4101
  (func $fn_8717 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1821028
    i32.store
    local.get 0
    i32.load offset=612
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 460
    i32.add
    call $fn_336
    drop
    local.get 0
    i32.const 308
    i32.add
    call $fn_336
    drop
    local.get 0
    i32.const 156
    i32.add
    call $fn_336
    drop
    local.get 0
    i32.const 1820956
    i32.store
    local.get 0
    i32.const 4
    i32.add
    call $fn_336
    drop
    local.get 0
    call $fn_222)
  ;; Function 8718
  ;; Initial table slot: 4100
  (func $fn_8718 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1821028
    i32.store
    local.get 0
    i32.load offset=612
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 460
    i32.add
    call $fn_336
    drop
    local.get 0
    i32.const 308
    i32.add
    call $fn_336
    drop
    local.get 0
    i32.const 156
    i32.add
    call $fn_336
    drop
    local.get 0
    i32.const 1820956
    i32.store
    local.get 0
    i32.const 4
    i32.add
    call $fn_336
    drop
    local.get 0)
  ;; Function 8719
  ;; Public source: void (anonymous namespace)::downsample_3_2<(anonymous namespace)::ColorTypeFilter_16161616>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 169
  (func $fn_8719 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i64 i64 i64 i64 i64 i64 i64 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.tee 24
      i64.load
      local.tee 17
      i64.const 48
      i64.shr_u
      local.get 1
      i64.load
      local.tee 18
      i64.const 48
      i64.shr_u
      i64.add
      i64.const 32
      i64.shl
      local.get 17
      i64.const 32
      i64.shr_u
      i64.const 65535
      i64.and
      local.get 18
      i64.const 32
      i64.shr_u
      i64.const 65535
      i64.and
      i64.add
      i64.or
      local.set 19
      local.get 17
      i64.const 65535
      i64.and
      local.get 18
      i64.const 65535
      i64.and
      i64.add
      local.get 17
      i32.wrap_i64
      i32.const 16
      i32.shr_u
      local.get 18
      i32.wrap_i64
      i32.const 16
      i32.shr_u
      i32.add
      i64.extend_i32_u
      i64.const 32
      i64.shl
      i64.or
      local.set 17
      block  ;; label = @2
        local.get 3
        i32.const 4
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 1
        i32.const 8
        i32.add
        local.tee 2
        i32.add
        local.tee 26
        local.get 3
        i32.const 4
        i32.shl
        local.tee 28
        i32.add
        i32.lt_u
        local.get 26
        local.get 0
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        local.tee 27
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 2
        local.get 27
        i32.lt_u
        local.get 0
        local.get 2
        local.get 28
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 24
        i32.const 8
        i32.add
        local.set 26
        local.get 2
        local.set 28
        local.get 24
        local.get 3
        i32.const 2147483646
        i32.and
        local.tee 25
        i32.const 4
        i32.shl
        local.tee 2
        i32.add
        local.set 24
        local.get 1
        local.get 2
        i32.add
        local.set 1
        local.get 17
        i64x2.splat
        local.set 5
        local.get 19
        i64x2.splat
        local.set 8
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          local.get 28
          local.get 2
          i32.const 4
          i32.shl
          local.tee 27
          i32.add
          local.tee 29
          v128.load align=8
          local.tee 4
          local.get 29
          v128.load offset=16 align=8
          local.tee 6
          i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
          local.tee 11
          i32.const 31
          i64x2.shr_u
          v128.const i32x4 0x0001fffe 0x00000000 0x0001fffe 0x00000000
          v128.and
          local.get 8
          local.get 26
          local.get 27
          i32.add
          local.tee 27
          v128.load align=8
          local.tee 9
          local.get 27
          v128.load offset=16 align=8
          local.tee 10
          i8x16.shuffle 8 9 10 11 12 13 14 15 24 25 26 27 28 29 30 31
          local.tee 7
          i32.const 48
          i64x2.shr_u
          local.get 4
          local.get 6
          i8x16.shuffle 8 9 10 11 12 13 14 15 24 25 26 27 28 29 30 31
          local.tee 12
          i32.const 48
          i64x2.shr_u
          i32x4.add
          local.get 4
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          local.tee 14
          local.get 4
          i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 0 1 2 3
          i32.const 32
          i64x2.shl
          local.get 7
          i32.const 32
          i64x2.shr_u
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          v128.and
          local.get 12
          i32.const 32
          i64x2.shr_u
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          v128.and
          i64x2.add
          local.tee 15
          v128.or
          local.tee 8
          i8x16.shuffle 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23
          local.tee 16
          i64x2.add
          local.get 9
          local.get 10
          i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
          local.tee 13
          i32.const 31
          i64x2.shr_u
          v128.const i32x4 0x0001fffe 0x00000000 0x0001fffe 0x00000000
          v128.and
          i64x2.add
          local.get 15
          i64x2.add
          local.get 4
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 3
          i32x4.shr_u
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          local.get 11
          i32.const 47
          i64x2.shr_u
          local.get 4
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          v128.const i32x4 0x0001fffe 0x0001fffe 0x0001fffe 0x0001fffe
          v128.and
          local.get 16
          i32.const 32
          i64x2.shr_u
          local.get 4
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32x4.add
          local.get 13
          i32.const 47
          i64x2.shr_u
          local.get 4
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          v128.const i32x4 0x0001fffe 0x0001fffe 0x0001fffe 0x0001fffe
          v128.and
          i32x4.add
          local.get 14
          i32x4.add
          i32.const 13
          i32x4.shl
          v128.const i32x4 0xffff0000 0xffff0000 0xffff0000 0xffff0000
          v128.and
          v128.or
          local.get 4
          i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 0 1 2 3
          i32.const 32
          i64x2.shl
          local.get 4
          local.get 6
          i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
          i32.const 15
          i32x4.shr_u
          v128.const i32x4 0x0001fffe 0x0001fffe 0x0001fffe 0x0001fffe
          v128.and
          local.get 5
          local.get 9
          local.get 10
          i8x16.shuffle 8 9 10 11 24 25 26 27 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shr_u
          local.get 4
          local.get 6
          i8x16.shuffle 8 9 10 11 24 25 26 27 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shr_u
          i32x4.add
          local.tee 6
          local.get 4
          i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 0 1 2 3
          i32.const 32
          i64x2.shl
          local.get 7
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          v128.and
          local.get 12
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          v128.and
          i64x2.add
          local.tee 4
          v128.or
          local.tee 5
          i8x16.shuffle 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23
          local.tee 7
          i32.const 32
          i64x2.shr_u
          local.get 5
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32x4.add
          local.get 9
          local.get 10
          i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
          i32.const 15
          i32x4.shr_u
          v128.const i32x4 0x0001fffe 0x0001fffe 0x0001fffe 0x0001fffe
          v128.and
          i32x4.add
          local.get 6
          i32x4.add
          i32.const 13
          i32x4.shl
          v128.const i32x4 0xffff0000 0xffff0000 0xffff0000 0xffff0000
          v128.and
          local.get 11
          i32.const 1
          i64x2.shl
          v128.const i32x4 0x0001fffe 0x00000000 0x0001fffe 0x00000000
          v128.and
          local.get 7
          i64x2.add
          local.get 13
          i32.const 1
          i64x2.shl
          v128.const i32x4 0x0001fffe 0x00000000 0x0001fffe 0x00000000
          v128.and
          i64x2.add
          local.get 4
          i64x2.add
          local.get 5
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 3
          i32x4.shr_u
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          v128.or
          i64x2.extend_low_i32x4_u
          v128.or
          v128.store align=8
          local.get 2
          i32.const 2
          i32.add
          local.tee 2
          local.get 25
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 25
        i32.eq
        br_if 1 (;@1;)
        local.get 5
        i64x2.extract_lane 1
        local.set 17
        local.get 8
        i64x2.extract_lane 1
        local.set 19
      end
      loop  ;; label = @2
        local.get 0
        local.get 25
        i32.const 3
        i32.shl
        i32.add
        local.get 24
        i64.load offset=16
        local.tee 18
        i64.const 32
        i64.shr_u
        i64.const 65535
        i64.and
        local.get 1
        i64.load offset=16
        local.tee 20
        i64.const 32
        i64.shr_u
        i64.const 65535
        i64.and
        i64.add
        local.tee 23
        local.get 1
        i64.load offset=8
        local.tee 21
        i64.const 31
        i64.shr_u
        i64.const 131070
        i64.and
        local.get 19
        i64.add
        local.get 24
        i64.load offset=8
        local.tee 22
        i64.const 31
        i64.shr_u
        i64.const 131070
        i64.and
        i64.add
        i64.add
        i32.wrap_i64
        i32.const 3
        i32.shr_u
        i32.const 65535
        i32.and
        local.get 18
        i64.const 48
        i64.shr_u
        i32.wrap_i64
        local.get 20
        i64.const 48
        i64.shr_u
        i32.wrap_i64
        i32.add
        local.tee 2
        local.get 19
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.get 21
        i64.const 47
        i64.shr_u
        i32.wrap_i64
        i32.const 131070
        i32.and
        i32.add
        local.get 22
        i64.const 47
        i64.shr_u
        i32.wrap_i64
        i32.const 131070
        i32.and
        i32.add
        i32.add
        i32.const 13
        i32.shl
        i32.const -65536
        i32.and
        i32.or
        i64.extend_i32_u
        i64.const 32
        i64.shl
        local.get 18
        i32.wrap_i64
        i32.const 16
        i32.shr_u
        local.get 20
        i32.wrap_i64
        i32.const 16
        i32.shr_u
        i32.add
        local.tee 26
        local.get 17
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.get 21
        i32.wrap_i64
        i32.const 15
        i32.shr_u
        i32.const 131070
        i32.and
        i32.add
        local.get 22
        i32.wrap_i64
        i32.const 15
        i32.shr_u
        i32.const 131070
        i32.and
        i32.add
        i32.add
        i32.const 13
        i32.shl
        i32.const -65536
        i32.and
        local.get 18
        i64.const 65535
        i64.and
        local.get 20
        i64.const 65535
        i64.and
        i64.add
        local.tee 18
        local.get 21
        i64.const 1
        i64.shl
        i64.const 131070
        i64.and
        local.get 17
        i64.add
        local.get 22
        i64.const 1
        i64.shl
        i64.const 131070
        i64.and
        i64.add
        i64.add
        i32.wrap_i64
        i32.const 3
        i32.shr_u
        i32.const 65535
        i32.and
        i32.or
        i64.extend_i32_u
        i64.or
        i64.store
        local.get 2
        i64.extend_i32_u
        i64.const 32
        i64.shl
        local.get 23
        i64.or
        local.set 19
        local.get 26
        i64.extend_i32_u
        i64.const 32
        i64.shl
        local.get 18
        i64.or
        local.set 17
        local.get 24
        i32.const 16
        i32.add
        local.set 24
        local.get 1
        i32.const 16
        i32.add
        local.set 1
        local.get 25
        i32.const 1
        i32.add
        local.tee 25
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8720
  ;; Public source: icu::ThaiBreakEngine::divideUpDictionaryRange(UText*, int, int, icu::UVector32&, signed char, UErrorCode&) const | third_party/externals/icu/source/common/dictbe.cpp | match: close
  ;; Initial table slot: 4099
  (func $fn_8720 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 544
    i32.sub
    local.tee 12
    global.set 0
    i32.const 0
    local.set 5
    block  ;; label = @1
      local.get 6
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i64.extend_i32_s
      local.tee 24
      call $fn_297
      local.get 1
      call $fn_5059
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
      local.get 3
      i64.extend_i32_s
      i64.ge_s
      br_if 0 (;@1;)
      local.get 1
      local.get 24
      call $fn_297
      local.get 12
      i32.const 0
      i32.store offset=376
      local.get 12
      v128.const i32x4 0x00000000 0x00000000 0xffffffff 0x00000000
      v128.store offset=360 align=8
      local.get 12
      i32.const 0
      i32.store offset=196
      local.get 12
      v128.const i32x4 0x00000000 0x00000000 0xffffffff 0x00000000
      v128.store offset=180 align=4
      local.get 12
      i32.const 0
      i32.store offset=16
      local.get 12
      v128.const i32x4 0x00000000 0x00000000 0xffffffff 0x00000000
      v128.store
      local.get 1
      local.get 24
      call $fn_297
      block  ;; label = @2
        local.get 6
        i32.load
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 0
        i32.const 460
        i32.add
        local.set 18
        local.get 0
        i32.const 612
        i32.add
        local.set 19
        local.get 0
        i32.const 308
        i32.add
        local.set 20
        local.get 0
        i32.const 156
        i32.add
        local.set 21
        loop  ;; label = @3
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
          i32.wrap_i64
          local.tee 14
          i32.le_s
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=764
          local.set 7
          block (result i32)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block (result i64)  ;; label = @8
                    local.get 1
                    i32.load offset=40
                    local.tee 2
                    local.get 1
                    i32.load offset=28
                    i32.le_s
                    if  ;; label = @9
                      local.get 1
                      i64.load offset=32
                      local.get 2
                      i64.extend_i32_s
                      i64.add
                      br 1 (;@8;)
                    end
                    local.get 1
                    local.get 1
                    i32.load offset=52
                    i32.load offset=40
                    call_indirect (type 16)
                  end
                  local.tee 24
                  i32.wrap_i64
                  local.tee 8
                  local.get 12
                  local.get 5
                  i32.const 3
                  i32.rem_u
                  i32.const 180
                  i32.mul
                  i32.add
                  local.tee 2
                  i32.load offset=8
                  i32.ne
                  if  ;; label = @8
                    local.get 2
                    local.get 8
                    i32.store offset=8
                    local.get 2
                    local.get 7
                    local.get 1
                    local.get 3
                    local.get 8
                    i32.sub
                    i32.const 20
                    local.get 2
                    i32.const 20
                    i32.add
                    local.get 2
                    i32.const 100
                    i32.add
                    i32.const 0
                    local.get 2
                    i32.const 4
                    i32.add
                    local.get 7
                    i32.load
                    i32.load offset=8
                    call_indirect (type 15)
                    local.tee 7
                    i32.store
                    local.get 7
                    i32.const 0
                    i32.gt_s
                    br_if 1 (;@7;)
                    local.get 1
                    local.get 24
                    i64.extend32_s
                    call $fn_297
                  end
                  local.get 2
                  i32.load
                  local.tee 7
                  i32.const 0
                  i32.gt_s
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 7
                  i32.const 1
                  i32.sub
                  local.tee 8
                  i32.store offset=12
                  local.get 2
                  local.get 8
                  i32.store offset=16
                  i32.const 0
                  local.set 7
                  br 1 (;@6;)
                end
                local.get 1
                local.get 2
                i32.const 20
                i32.add
                local.tee 10
                local.get 7
                i32.const 2
                i32.shl
                i32.add
                i32.const 4
                i32.sub
                i32.load
                local.get 8
                i32.add
                i64.extend_i32_s
                call $fn_297
                local.get 2
                local.get 2
                i32.load
                local.tee 8
                i32.const 1
                i32.sub
                local.tee 7
                i32.store offset=16
                local.get 2
                local.get 7
                i32.store offset=12
                local.get 8
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 1
                  local.get 10
                  local.get 7
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.get 2
                  i32.load offset=8
                  i32.add
                  i64.extend_i32_s
                  call $fn_297
                  local.get 5
                  i32.const 1
                  i32.add
                  local.set 8
                  local.get 10
                  local.get 2
                  i32.load offset=12
                  i32.const 2
                  i32.shl
                  local.tee 5
                  i32.add
                  i32.load
                  local.set 7
                  local.get 2
                  local.get 5
                  i32.add
                  i32.load offset=100
                  br 3 (;@4;)
                end
                i32.const 0
                local.set 7
                local.get 8
                i32.const 2
                i32.ge_s
                br_if 1 (;@5;)
              end
              local.get 5
              local.set 8
              i32.const 0
              br 1 (;@4;)
            end
            local.get 5
            i32.const 1
            i32.add
            local.set 8
            block  ;; label = @5
              local.get 3
              block (result i64)  ;; label = @6
                local.get 1
                i32.load offset=40
                local.tee 7
                local.get 1
                i32.load offset=28
                i32.le_s
                if  ;; label = @7
                  local.get 1
                  i64.load offset=32
                  local.get 7
                  i64.extend_i32_s
                  i64.add
                  br 1 (;@6;)
                end
                local.get 1
                local.get 1
                i32.load offset=52
                i32.load offset=40
                call_indirect (type 16)
              end
              i32.wrap_i64
              i32.le_s
              br_if 0 (;@5;)
              local.get 12
              local.get 8
              i32.const 3
              i32.rem_u
              i32.const 180
              i32.mul
              i32.add
              local.tee 9
              i32.const 4
              i32.add
              local.set 16
              local.get 9
              i32.const 100
              i32.add
              local.set 17
              local.get 9
              i32.const 20
              i32.add
              local.set 13
              local.get 12
              local.get 5
              i32.const 2
              i32.add
              i32.const 3
              i32.rem_u
              i32.const 180
              i32.mul
              i32.add
              local.tee 11
              i32.const 4
              i32.add
              local.set 22
              local.get 11
              i32.const 100
              i32.add
              local.set 23
              local.get 11
              i32.const 20
              i32.add
              local.set 15
              loop  ;; label = @6
                local.get 0
                i32.load offset=764
                local.set 5
                block  ;; label = @7
                  block  ;; label = @8
                    block (result i64)  ;; label = @9
                      local.get 1
                      i32.load offset=40
                      local.tee 7
                      local.get 1
                      i32.load offset=28
                      i32.le_s
                      if  ;; label = @10
                        local.get 1
                        i64.load offset=32
                        local.get 7
                        i64.extend_i32_s
                        i64.add
                        br 1 (;@9;)
                      end
                      local.get 1
                      local.get 1
                      i32.load offset=52
                      i32.load offset=40
                      call_indirect (type 16)
                    end
                    local.tee 24
                    i32.wrap_i64
                    local.tee 7
                    local.get 9
                    i32.load offset=8
                    i32.ne
                    if  ;; label = @9
                      local.get 9
                      local.get 7
                      i32.store offset=8
                      local.get 9
                      local.get 5
                      local.get 1
                      local.get 3
                      local.get 7
                      i32.sub
                      i32.const 20
                      local.get 13
                      local.get 17
                      i32.const 0
                      local.get 16
                      local.get 5
                      i32.load
                      i32.load offset=8
                      call_indirect (type 15)
                      local.tee 5
                      i32.store
                      local.get 5
                      i32.const 0
                      i32.gt_s
                      br_if 1 (;@8;)
                      local.get 1
                      local.get 24
                      i64.extend32_s
                      call $fn_297
                    end
                    local.get 9
                    i32.load
                    local.tee 5
                    i32.const 0
                    i32.gt_s
                    br_if 0 (;@8;)
                    local.get 9
                    local.get 5
                    i32.const 1
                    i32.sub
                    local.tee 5
                    i32.store offset=12
                    local.get 9
                    local.get 5
                    i32.store offset=16
                    br 1 (;@7;)
                  end
                  local.get 1
                  local.get 5
                  i32.const 2
                  i32.shl
                  local.get 13
                  i32.add
                  i32.const 4
                  i32.sub
                  i32.load
                  local.get 7
                  i32.add
                  i64.extend_i32_s
                  call $fn_297
                  local.get 9
                  local.get 9
                  i32.load
                  local.tee 5
                  i32.const 1
                  i32.sub
                  local.tee 7
                  i32.store offset=16
                  local.get 9
                  local.get 7
                  i32.store offset=12
                  local.get 5
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 2
                  i32.load offset=16
                  i32.store offset=12
                  local.get 3
                  block (result i64)  ;; label = @8
                    local.get 1
                    i32.load offset=40
                    local.tee 5
                    local.get 1
                    i32.load offset=28
                    i32.le_s
                    if  ;; label = @9
                      local.get 1
                      i64.load offset=32
                      local.get 5
                      i64.extend_i32_s
                      i64.add
                      br 1 (;@8;)
                    end
                    local.get 1
                    local.get 1
                    i32.load offset=52
                    i32.load offset=40
                    call_indirect (type 16)
                  end
                  i32.wrap_i64
                  i32.le_s
                  br_if 2 (;@5;)
                  loop  ;; label = @8
                    local.get 0
                    i32.load offset=764
                    local.set 7
                    block  ;; label = @9
                      block  ;; label = @10
                        block (result i64)  ;; label = @11
                          local.get 1
                          i32.load offset=40
                          local.tee 5
                          local.get 1
                          i32.load offset=28
                          i32.le_s
                          if  ;; label = @12
                            local.get 1
                            i64.load offset=32
                            local.get 5
                            i64.extend_i32_s
                            i64.add
                            br 1 (;@11;)
                          end
                          local.get 1
                          local.get 1
                          i32.load offset=52
                          i32.load offset=40
                          call_indirect (type 16)
                        end
                        local.tee 24
                        i32.wrap_i64
                        local.tee 5
                        local.get 11
                        i32.load offset=8
                        i32.ne
                        if  ;; label = @11
                          local.get 11
                          local.get 5
                          i32.store offset=8
                          local.get 11
                          local.get 7
                          local.get 1
                          local.get 3
                          local.get 5
                          i32.sub
                          i32.const 20
                          local.get 15
                          local.get 23
                          i32.const 0
                          local.get 22
                          local.get 7
                          i32.load
                          i32.load offset=8
                          call_indirect (type 15)
                          local.tee 7
                          i32.store
                          local.get 7
                          i32.const 0
                          i32.gt_s
                          br_if 1 (;@10;)
                          local.get 1
                          local.get 24
                          i64.extend32_s
                          call $fn_297
                        end
                        local.get 11
                        i32.load
                        local.tee 7
                        i32.const 0
                        i32.le_s
                        br_if 1 (;@9;)
                      end
                      local.get 1
                      local.get 7
                      i32.const 2
                      i32.shl
                      local.get 15
                      i32.add
                      i32.const 4
                      i32.sub
                      i32.load
                      local.get 5
                      i32.add
                      i64.extend_i32_s
                      call $fn_297
                      local.get 11
                      i32.load
                      local.set 7
                    end
                    local.get 11
                    local.get 7
                    i32.const 1
                    i32.sub
                    local.tee 5
                    i32.store offset=12
                    local.get 11
                    local.get 5
                    i32.store offset=16
                    local.get 7
                    if  ;; label = @9
                      local.get 2
                      local.get 2
                      i32.load offset=16
                      i32.store offset=12
                      br 4 (;@5;)
                    end
                    local.get 9
                    i32.load offset=16
                    local.tee 5
                    i32.const 0
                    i32.le_s
                    br_if 1 (;@7;)
                    local.get 9
                    local.get 5
                    i32.const 1
                    i32.sub
                    local.tee 5
                    i32.store offset=16
                    local.get 1
                    local.get 13
                    local.get 5
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.get 9
                    i32.load offset=8
                    i32.add
                    i64.extend_i32_s
                    call $fn_297
                    br 0 (;@8;)
                  end
                  unreachable
                end
                local.get 2
                i32.load offset=16
                local.tee 5
                i32.const 0
                i32.le_s
                br_if 1 (;@5;)
                local.get 2
                local.get 5
                i32.const 1
                i32.sub
                local.tee 5
                i32.store offset=16
                local.get 1
                local.get 10
                local.get 5
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.get 2
                i32.load offset=8
                i32.add
                i64.extend_i32_s
                call $fn_297
                br 0 (;@6;)
              end
              unreachable
            end
            local.get 1
            local.get 10
            local.get 2
            i32.load offset=12
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.get 2
            i32.load offset=8
            i32.add
            i64.extend_i32_s
            call $fn_297
            local.get 10
            local.get 2
            i32.load offset=12
            i32.const 2
            i32.shl
            local.tee 5
            i32.add
            i32.load
            local.set 7
            local.get 2
            local.get 5
            i32.add
            i32.load offset=100
          end
          local.set 2
          block (result i64)  ;; label = @4
            local.get 1
            i32.load offset=40
            local.tee 5
            local.get 1
            i32.load offset=28
            i32.le_s
            if  ;; label = @5
              local.get 1
              i64.load offset=32
              local.get 5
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
          local.set 24
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.const 2
              i32.gt_s
              br_if 0 (;@5;)
              local.get 3
              local.get 24
              i32.wrap_i64
              i32.le_s
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=764
              local.set 5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block (result i64)  ;; label = @9
                      local.get 1
                      i32.load offset=40
                      local.tee 2
                      local.get 1
                      i32.load offset=28
                      i32.le_s
                      if  ;; label = @10
                        local.get 1
                        i64.load offset=32
                        local.get 2
                        i64.extend_i32_s
                        i64.add
                        br 1 (;@9;)
                      end
                      local.get 1
                      local.get 1
                      i32.load offset=52
                      i32.load offset=40
                      call_indirect (type 16)
                    end
                    local.tee 24
                    i32.wrap_i64
                    local.tee 9
                    local.get 12
                    local.get 8
                    i32.const 3
                    i32.rem_u
                    i32.const 180
                    i32.mul
                    i32.add
                    local.tee 2
                    i32.load offset=8
                    i32.ne
                    if  ;; label = @9
                      local.get 2
                      local.get 9
                      i32.store offset=8
                      local.get 2
                      local.get 5
                      local.get 1
                      local.get 3
                      local.get 9
                      i32.sub
                      i32.const 20
                      local.get 2
                      i32.const 20
                      i32.add
                      local.get 2
                      i32.const 100
                      i32.add
                      i32.const 0
                      local.get 2
                      i32.const 4
                      i32.add
                      local.get 5
                      i32.load
                      i32.load offset=8
                      call_indirect (type 15)
                      local.tee 5
                      i32.store
                      local.get 5
                      i32.const 0
                      i32.gt_s
                      br_if 1 (;@8;)
                      local.get 1
                      local.get 24
                      i64.extend32_s
                      call $fn_297
                    end
                    local.get 2
                    i32.load
                    local.tee 5
                    i32.const 0
                    i32.gt_s
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 5
                    i32.const 1
                    i32.sub
                    local.tee 5
                    i32.store offset=12
                    local.get 2
                    local.get 5
                    i32.store offset=16
                    br 1 (;@7;)
                  end
                  local.get 1
                  local.get 5
                  i32.const 2
                  i32.shl
                  local.get 2
                  i32.add
                  i32.load offset=16
                  local.get 9
                  i32.add
                  i64.extend_i32_s
                  call $fn_297
                  local.get 2
                  local.get 2
                  i32.load
                  local.tee 5
                  i32.const 1
                  i32.sub
                  local.tee 9
                  i32.store offset=16
                  local.get 2
                  local.get 9
                  i32.store offset=12
                  local.get 5
                  i32.const 0
                  i32.gt_s
                  br_if 1 (;@6;)
                end
                local.get 7
                if  ;; label = @7
                  local.get 2
                  i32.load offset=4
                  i32.const 2
                  i32.gt_s
                  br_if 1 (;@6;)
                end
                block (result i64)  ;; label = @7
                  local.get 1
                  i32.load offset=40
                  local.tee 2
                  local.get 1
                  i32.load offset=28
                  i32.le_s
                  if  ;; label = @8
                    local.get 1
                    i64.load offset=32
                    local.get 2
                    i64.extend_i32_s
                    i64.add
                    br 1 (;@7;)
                  end
                  local.get 1
                  local.get 1
                  i32.load offset=52
                  i32.load offset=40
                  call_indirect (type 16)
                end
                local.set 24
                local.get 1
                call $fn_401
                local.set 5
                block  ;; label = @7
                  local.get 3
                  local.get 7
                  local.get 14
                  i32.add
                  local.tee 15
                  block (result i64)  ;; label = @8
                    local.get 1
                    i32.load offset=40
                    local.tee 2
                    local.get 1
                    i32.load offset=28
                    i32.le_s
                    if  ;; label = @9
                      local.get 1
                      i64.load offset=32
                      local.get 2
                      i64.extend_i32_s
                      i64.add
                      br 1 (;@8;)
                    end
                    local.get 1
                    local.get 1
                    i32.load offset=52
                    i32.load offset=40
                    call_indirect (type 16)
                  end
                  i32.wrap_i64
                  local.get 24
                  i32.wrap_i64
                  i32.sub
                  local.tee 2
                  i32.add
                  i32.sub
                  local.tee 11
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 12
                  local.get 8
                  i32.const 1
                  i32.add
                  i32.const 3
                  i32.rem_u
                  i32.const 180
                  i32.mul
                  i32.add
                  local.tee 9
                  i32.const 4
                  i32.add
                  local.set 16
                  local.get 9
                  i32.const 100
                  i32.add
                  local.set 17
                  local.get 9
                  i32.const 20
                  i32.add
                  local.set 13
                  loop  ;; label = @8
                    local.get 1
                    call $fn_750
                    local.set 10
                    block  ;; label = @9
                      local.get 21
                      local.get 5
                      call $fn_405
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 20
                      local.get 10
                      call $fn_405
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=764
                      local.set 5
                      block  ;; label = @10
                        block  ;; label = @11
                          block (result i64)  ;; label = @12
                            local.get 1
                            i32.load offset=40
                            local.tee 10
                            local.get 1
                            i32.load offset=28
                            i32.le_s
                            if  ;; label = @13
                              local.get 1
                              i64.load offset=32
                              local.get 10
                              i64.extend_i32_s
                              i64.add
                              br 1 (;@12;)
                            end
                            local.get 1
                            local.get 1
                            i32.load offset=52
                            i32.load offset=40
                            call_indirect (type 16)
                          end
                          local.tee 24
                          i32.wrap_i64
                          local.tee 10
                          local.get 9
                          i32.load offset=8
                          i32.ne
                          if  ;; label = @12
                            local.get 9
                            local.get 10
                            i32.store offset=8
                            local.get 9
                            local.get 5
                            local.get 1
                            local.get 3
                            local.get 10
                            i32.sub
                            i32.const 20
                            local.get 13
                            local.get 17
                            i32.const 0
                            local.get 16
                            local.get 5
                            i32.load
                            i32.load offset=8
                            call_indirect (type 15)
                            local.tee 5
                            i32.store
                            local.get 5
                            i32.const 0
                            i32.gt_s
                            br_if 1 (;@11;)
                            local.get 1
                            local.get 24
                            i64.extend32_s
                            call $fn_297
                          end
                          local.get 9
                          i32.load
                          local.tee 5
                          i32.const 0
                          i32.le_s
                          br_if 1 (;@10;)
                        end
                        local.get 1
                        local.get 5
                        i32.const 2
                        i32.shl
                        local.get 13
                        i32.add
                        i32.const 4
                        i32.sub
                        i32.load
                        local.get 10
                        i32.add
                        i64.extend_i32_s
                        call $fn_297
                        local.get 9
                        i32.load
                        local.set 5
                      end
                      local.get 9
                      local.get 5
                      i32.const 1
                      i32.sub
                      local.tee 10
                      i32.store offset=12
                      local.get 9
                      local.get 10
                      i32.store offset=16
                      local.get 1
                      local.get 2
                      local.get 15
                      i32.add
                      i64.extend_i32_s
                      call $fn_297
                      local.get 5
                      i32.const 0
                      i32.gt_s
                      br_if 2 (;@7;)
                    end
                    block (result i64)  ;; label = @9
                      local.get 1
                      i32.load offset=40
                      local.tee 5
                      local.get 1
                      i32.load offset=28
                      i32.le_s
                      if  ;; label = @10
                        local.get 1
                        i64.load offset=32
                        local.get 5
                        i64.extend_i32_s
                        i64.add
                        br 1 (;@9;)
                      end
                      local.get 1
                      local.get 1
                      i32.load offset=52
                      i32.load offset=40
                      call_indirect (type 16)
                    end
                    local.set 24
                    local.get 1
                    call $fn_401
                    local.set 5
                    local.get 2
                    block (result i64)  ;; label = @9
                      local.get 1
                      i32.load offset=40
                      local.tee 2
                      local.get 1
                      i32.load offset=28
                      i32.le_s
                      if  ;; label = @10
                        local.get 1
                        i64.load offset=32
                        local.get 2
                        i64.extend_i32_s
                        i64.add
                        br 1 (;@9;)
                      end
                      local.get 1
                      local.get 1
                      i32.load offset=52
                      i32.load offset=40
                      call_indirect (type 16)
                    end
                    i32.wrap_i64
                    local.get 24
                    i32.wrap_i64
                    i32.sub
                    local.tee 10
                    i32.add
                    local.set 2
                    local.get 11
                    local.get 10
                    i32.sub
                    local.tee 11
                    i32.const 0
                    i32.gt_s
                    br_if 0 (;@8;)
                  end
                end
                local.get 8
                local.get 7
                i32.const 0
                i32.le_s
                i32.add
                local.set 5
                local.get 2
                local.get 7
                i32.add
                br 2 (;@4;)
              end
              local.get 1
              local.get 7
              local.get 14
              i32.add
              i64.extend_i32_s
              call $fn_297
            end
            local.get 8
            local.set 5
            local.get 7
          end
          local.set 2
          block  ;; label = @4
            local.get 3
            block (result i64)  ;; label = @5
              local.get 1
              i32.load offset=40
              local.tee 8
              local.get 1
              i32.load offset=28
              i32.le_s
              if  ;; label = @6
                local.get 1
                i64.load offset=32
                local.get 8
                i64.extend_i32_s
                i64.add
                br 1 (;@5;)
              end
              local.get 1
              local.get 1
              i32.load offset=52
              i32.load offset=40
              call_indirect (type 16)
            end
            i32.wrap_i64
            local.tee 7
            i32.le_s
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 19
              local.get 1
              call $fn_750
              call $fn_405
              i32.eqz
              br_if 1 (;@4;)
              local.get 1
              call $fn_401
              drop
              block (result i64)  ;; label = @6
                local.get 1
                i32.load offset=40
                local.tee 8
                local.get 1
                i32.load offset=28
                i32.le_s
                if  ;; label = @7
                  local.get 1
                  i64.load offset=32
                  local.get 8
                  i64.extend_i32_s
                  i64.add
                  br 1 (;@6;)
                end
                local.get 1
                local.get 1
                i32.load offset=52
                i32.load offset=40
                call_indirect (type 16)
              end
              i32.wrap_i64
              local.get 2
              local.get 7
              i32.sub
              i32.add
              local.set 2
              local.get 3
              block (result i64)  ;; label = @6
                local.get 1
                i32.load offset=40
                local.tee 8
                local.get 1
                i32.load offset=28
                i32.le_s
                if  ;; label = @7
                  local.get 1
                  i64.load offset=32
                  local.get 8
                  i64.extend_i32_s
                  i64.add
                  br 1 (;@6;)
                end
                local.get 1
                local.get 1
                i32.load offset=52
                i32.load offset=40
                call_indirect (type 16)
              end
              i32.wrap_i64
              local.tee 7
              i32.gt_s
              br_if 0 (;@5;)
            end
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  block (result i64)  ;; label = @8
                    local.get 1
                    i32.load offset=40
                    local.tee 8
                    local.get 1
                    i32.load offset=28
                    i32.le_s
                    if  ;; label = @9
                      local.get 1
                      i64.load offset=32
                      local.get 8
                      i64.extend_i32_s
                      i64.add
                      br 1 (;@8;)
                    end
                    local.get 1
                    local.get 1
                    i32.load offset=52
                    i32.load offset=40
                    call_indirect (type 16)
                  end
                  i32.wrap_i64
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=764
                  local.set 9
                  block  ;; label = @8
                    block  ;; label = @9
                      block (result i64)  ;; label = @10
                        local.get 1
                        i32.load offset=40
                        local.tee 8
                        local.get 1
                        i32.load offset=28
                        i32.le_s
                        if  ;; label = @11
                          local.get 1
                          i64.load offset=32
                          local.get 8
                          i64.extend_i32_s
                          i64.add
                          br 1 (;@10;)
                        end
                        local.get 1
                        local.get 1
                        i32.load offset=52
                        i32.load offset=40
                        call_indirect (type 16)
                      end
                      local.tee 24
                      i32.wrap_i64
                      local.tee 7
                      local.get 12
                      local.get 5
                      i32.const 3
                      i32.rem_u
                      i32.const 180
                      i32.mul
                      i32.add
                      local.tee 8
                      i32.load offset=8
                      i32.ne
                      if  ;; label = @10
                        local.get 8
                        local.get 7
                        i32.store offset=8
                        local.get 8
                        local.get 9
                        local.get 1
                        local.get 3
                        local.get 7
                        i32.sub
                        i32.const 20
                        local.get 8
                        i32.const 20
                        i32.add
                        local.get 8
                        i32.const 100
                        i32.add
                        i32.const 0
                        local.get 8
                        i32.const 4
                        i32.add
                        local.get 9
                        i32.load
                        i32.load offset=8
                        call_indirect (type 15)
                        local.tee 11
                        i32.store
                        local.get 11
                        i32.const 0
                        i32.gt_s
                        br_if 1 (;@9;)
                        local.get 1
                        local.get 24
                        i64.extend32_s
                        call $fn_297
                      end
                      local.get 8
                      i32.load
                      local.tee 11
                      i32.const 0
                      i32.gt_s
                      br_if 0 (;@9;)
                      local.get 8
                      local.get 11
                      i32.const 1
                      i32.sub
                      local.tee 7
                      i32.store offset=12
                      local.get 8
                      local.get 7
                      i32.store offset=16
                      br 1 (;@8;)
                    end
                    local.get 1
                    local.get 11
                    i32.const 2
                    i32.shl
                    local.get 8
                    i32.add
                    i32.load offset=16
                    local.get 7
                    i32.add
                    i64.extend_i32_s
                    call $fn_297
                    local.get 8
                    local.get 8
                    i32.load
                    local.tee 7
                    i32.const 1
                    i32.sub
                    local.tee 9
                    i32.store offset=16
                    local.get 8
                    local.get 9
                    i32.store offset=12
                    local.get 7
                    i32.const 0
                    i32.gt_s
                    br_if 2 (;@6;)
                  end
                  local.get 18
                  local.get 1
                  call $fn_750
                  local.tee 8
                  call $fn_405
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 8
                  i32.const 3631
                  i32.eq
                  if (result i32)  ;; label = @8
                    local.get 18
                    local.get 1
                    call $fn_956
                    call $fn_405
                    local.get 1
                    call $fn_401
                    drop
                    br_if 3 (;@5;)
                    block (result i64)  ;; label = @9
                      local.get 1
                      i32.load offset=40
                      local.tee 8
                      local.get 1
                      i32.load offset=28
                      i32.le_s
                      if  ;; label = @10
                        local.get 1
                        i64.load offset=32
                        local.get 8
                        i64.extend_i32_s
                        i64.add
                        br 1 (;@9;)
                      end
                      local.get 1
                      local.get 1
                      i32.load offset=52
                      i32.load offset=40
                      call_indirect (type 16)
                    end
                    local.set 24
                    local.get 1
                    call $fn_401
                    drop
                    block (result i64)  ;; label = @9
                      local.get 1
                      i32.load offset=40
                      local.tee 8
                      local.get 1
                      i32.load offset=28
                      i32.le_s
                      if  ;; label = @10
                        local.get 1
                        i64.load offset=32
                        local.get 8
                        i64.extend_i32_s
                        i64.add
                        br 1 (;@9;)
                      end
                      local.get 1
                      local.get 1
                      i32.load offset=52
                      i32.load offset=40
                      call_indirect (type 16)
                    end
                    i32.wrap_i64
                    local.get 2
                    local.get 24
                    i32.wrap_i64
                    i32.sub
                    i32.add
                    local.set 2
                    local.get 1
                    call $fn_750
                  else
                    local.get 8
                  end
                  i32.const 3654
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 1
                  call $fn_956
                  local.get 1
                  call $fn_401
                  drop
                  i32.const 3654
                  i32.eq
                  br_if 0 (;@7;)
                  block (result i64)  ;; label = @8
                    local.get 1
                    i32.load offset=40
                    local.tee 8
                    local.get 1
                    i32.load offset=28
                    i32.le_s
                    if  ;; label = @9
                      local.get 1
                      i64.load offset=32
                      local.get 8
                      i64.extend_i32_s
                      i64.add
                      br 1 (;@8;)
                    end
                    local.get 1
                    local.get 1
                    i32.load offset=52
                    i32.load offset=40
                    call_indirect (type 16)
                  end
                  local.set 24
                  local.get 1
                  call $fn_401
                  drop
                  block (result i64)  ;; label = @8
                    local.get 1
                    i32.load offset=40
                    local.tee 8
                    local.get 1
                    i32.load offset=28
                    i32.le_s
                    if  ;; label = @9
                      local.get 1
                      i64.load offset=32
                      local.get 8
                      i64.extend_i32_s
                      i64.add
                      br 1 (;@8;)
                    end
                    local.get 1
                    local.get 1
                    i32.load offset=52
                    i32.load offset=40
                    call_indirect (type 16)
                  end
                  i32.wrap_i64
                  local.get 2
                  local.get 24
                  i32.wrap_i64
                  i32.sub
                  i32.add
                  local.set 2
                end
                local.get 2
                i32.const 0
                i32.le_s
                br_if 2 (;@4;)
                br 1 (;@5;)
              end
              local.get 1
              local.get 2
              local.get 14
              i32.add
              i64.extend_i32_s
              call $fn_297
            end
            block  ;; label = @5
              local.get 4
              i32.load offset=4
              local.tee 7
              i32.const -1
              i32.ge_s
              if  ;; label = @6
                local.get 4
                i32.load offset=8
                local.get 7
                i32.gt_s
                br_if 1 (;@5;)
              end
              local.get 4
              local.get 7
              i32.const 1
              i32.add
              local.get 6
              call $fn_434
              i32.eqz
              br_if 1 (;@4;)
              local.get 4
              i32.load offset=4
              local.set 7
            end
            local.get 4
            i32.load offset=16
            local.get 7
            i32.const 2
            i32.shl
            i32.add
            local.get 2
            local.get 14
            i32.add
            i32.store
            local.get 4
            local.get 4
            i32.load offset=4
            i32.const 1
            i32.add
            i32.store offset=4
          end
          local.get 6
          i32.load
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 4
        i32.load offset=4
        local.tee 0
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 4
          i32.load offset=16
          local.get 0
          i32.const 2
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          i32.load
          local.get 3
          i32.lt_s
          br_if 2 (;@1;)
          local.get 4
          local.get 0
          i32.const 1
          i32.sub
          i32.store offset=4
          br 1 (;@2;)
        end
        local.get 3
        i32.const 0
        i32.gt_s
        br_if 1 (;@1;)
      end
      local.get 5
      i32.const 1
      i32.sub
      local.set 5
    end
    local.get 12
    i32.const 544
    i32.add
    global.set 0
    local.get 5)
  ;; Function 8721
  ;; Public source: icu::ThaiBreakEngine::~ThaiBreakEngine() | match: exact
  ;; Initial table slot: 4098
  (func $fn_8721 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1820992
    i32.store
    local.get 0
    i32.load offset=764
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 612
    i32.add
    call $fn_336
    drop
    local.get 0
    i32.const 460
    i32.add
    call $fn_336
    drop
    local.get 0
    i32.const 308
    i32.add
    call $fn_336
    drop
    local.get 0
    i32.const 156
    i32.add
    call $fn_336
    drop
    local.get 0
    i32.const 1820956
    i32.store
    local.get 0
    i32.const 4
    i32.add
    call $fn_336
    drop
    local.get 0
    call $fn_222)
  ;; Function 8722
  ;; Public source: icu::ThaiBreakEngine::~ThaiBreakEngine() | third_party/externals/icu/source/common/dictbe.cpp | match: exact
  ;; Initial table slot: 4097
  (func $fn_8722 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1820992
    i32.store
    local.get 0
    i32.load offset=764
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 612
    i32.add
    call $fn_336
    drop
    local.get 0
    i32.const 460
    i32.add
    call $fn_336
    drop
    local.get 0
    i32.const 308
    i32.add
    call $fn_336
    drop
    local.get 0
    i32.const 156
    i32.add
    call $fn_336
    drop
    local.get 0
    i32.const 1820956
    i32.store
    local.get 0
    i32.const 4
    i32.add
    call $fn_336
    drop
    local.get 0)
  ;; Function 8723
  ;; Public source: icu::DictionaryBreakEngine::setCharacters(icu::UnicodeSet const&) | third_party/externals/icu/source/common/dictbe.cpp | match: likely
  ;; Initial table slot: 4096
  (func $fn_8723 (type 2) (param i32 i32)
    local.get 0
    i32.const 4
    i32.add
    local.tee 0
    local.get 1
    call $fn_1988
    local.get 0
    call $fn_640
    drop)
  ;; Function 8724
  ;; Public source: icu::DictionaryBreakEngine::findBreaks(UText*, int, int, icu::UVector32&, signed char, UErrorCode&) const | third_party/externals/icu/source/common/dictbe.cpp | match: exact
  ;; Initial table slot: 4095
  (func $fn_8724 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i64)
    local.get 6
    i32.load
    i32.const 0
    i32.le_s
    if  ;; label = @1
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
      local.set 8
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
        local.tee 10
        i32.wrap_i64
        local.tee 2
        i32.le_s
        br_if 0 (;@2;)
        local.get 0
        i32.const 4
        i32.add
        local.tee 9
        local.get 7
        call $fn_405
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
          local.tee 10
          i32.wrap_i64
          local.tee 2
          i32.le_s
          br_if 1 (;@2;)
          local.get 9
          local.get 7
          call $fn_405
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 1
      local.get 8
      local.get 2
      local.get 4
      local.get 5
      local.get 6
      local.get 0
      i32.load
      i32.load offset=24
      call_indirect (type 17)
      local.set 7
      local.get 1
      local.get 10
      i64.extend32_s
      call $fn_297
    end
    local.get 7)
  ;; Function 8725
  ;; Public source: icu::DictionaryBreakEngine::handles(int, char const*) const | third_party/externals/icu/source/common/dictbe.cpp | match: exact
  ;; Initial table slot: 4094
  (func $fn_8725 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    i32.const 4
    i32.add
    local.get 1
    call $fn_405)
  ;; Function 8726
  ;; Public source: icu::UnicodeSetIterator::~UnicodeSetIterator() | match: exact
  ;; Initial table slot: 4089
  (func $fn_8726 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=44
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
  ;; Function 8727
  ;; Initial table slot: 4088
  (func $fn_8727 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=44
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 8728
  ;; Public source: void (anonymous namespace)::downsample_3_3<(anonymous namespace)::ColorTypeFilter_16161616>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 168
  (func $fn_8728 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64 i64 i64 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.tee 5
      i64.load
      local.tee 12
      i64.const 31
      i64.shr_u
      i64.const 131070
      i64.and
      local.get 1
      i64.load
      local.tee 13
      i64.const 32
      i64.shr_u
      i64.const 65535
      i64.and
      i64.add
      local.get 2
      local.get 5
      i32.add
      local.tee 6
      i64.load
      local.tee 14
      i64.const 32
      i64.shr_u
      i64.const 65535
      i64.and
      i64.add
      local.get 12
      i64.const 47
      i64.shr_u
      i64.const 131070
      i64.and
      local.get 13
      i64.const 48
      i64.shr_u
      i64.add
      local.get 14
      i64.const 48
      i64.shr_u
      i64.add
      i64.const 32
      i64.shl
      i64.or
      local.set 15
      local.get 12
      i64.const 1
      i64.shl
      i64.const 131070
      i64.and
      local.get 13
      i64.const 65535
      i64.and
      i64.add
      local.get 14
      i64.const 65535
      i64.and
      i64.add
      local.get 12
      i32.wrap_i64
      i32.const 15
      i32.shr_u
      i32.const 131070
      i32.and
      local.get 13
      i32.wrap_i64
      i32.const 16
      i32.shr_u
      i32.add
      local.get 14
      i32.wrap_i64
      i32.const 16
      i32.shr_u
      i32.add
      i64.extend_i32_u
      i64.const 32
      i64.shl
      i64.or
      local.set 12
      block  ;; label = @2
        local.get 3
        i32.const 4
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.const 8
        i32.add
        local.tee 4
        local.get 3
        i32.const 4
        i32.shl
        local.tee 10
        i32.add
        local.tee 11
        local.get 2
        i32.const 1
        i32.shl
        local.tee 8
        i32.add
        i32.lt_u
        local.get 0
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        local.tee 9
        local.get 4
        local.get 8
        i32.add
        i32.gt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 4
        i32.add
        local.tee 2
        local.get 10
        i32.add
        i32.lt_u
        local.get 2
        local.get 9
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 11
        i32.lt_u
        local.get 4
        local.get 9
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 6
        i32.const 8
        i32.add
        local.set 9
        local.get 5
        i32.const 8
        i32.add
        local.set 10
        local.get 4
        local.set 11
        local.get 5
        local.get 3
        i32.const 2147483646
        i32.and
        local.tee 7
        i32.const 4
        i32.shl
        local.tee 2
        i32.add
        local.set 5
        local.get 2
        local.get 6
        i32.add
        local.set 6
        local.get 1
        local.get 2
        i32.add
        local.set 1
        local.get 12
        i64x2.splat
        local.set 25
        local.get 15
        i64x2.splat
        local.set 26
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          local.get 10
          local.get 2
          i32.const 4
          i32.shl
          local.tee 4
          i32.add
          local.tee 8
          v128.load align=8
          local.tee 22
          local.get 8
          v128.load offset=16 align=8
          local.tee 23
          i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
          local.tee 30
          i32.const 47
          i64x2.shr_u
          local.get 21
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          v128.const i32x4 0x0001fffe 0x0001fffe 0x0001fffe 0x0001fffe
          v128.and
          local.get 4
          local.get 11
          i32.add
          local.tee 8
          v128.load align=8
          local.tee 24
          local.get 8
          v128.load offset=16 align=8
          local.tee 27
          i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
          local.tee 31
          i32.const 48
          i64x2.shr_u
          local.get 21
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32x4.add
          local.get 4
          local.get 9
          i32.add
          local.tee 4
          v128.load align=8
          local.tee 28
          local.get 4
          v128.load offset=16 align=8
          local.tee 29
          i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
          local.tee 32
          i32.const 48
          i64x2.shr_u
          local.get 21
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32x4.add
          i32.const 1
          i32x4.shl
          local.get 26
          local.get 22
          local.get 23
          i8x16.shuffle 8 9 10 11 12 13 14 15 24 25 26 27 28 29 30 31
          local.tee 33
          i32.const 47
          i64x2.shr_u
          local.get 21
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          v128.const i32x4 0x0001fffe 0x0001fffe 0x0001fffe 0x0001fffe
          v128.and
          local.get 24
          local.get 27
          i8x16.shuffle 8 9 10 11 12 13 14 15 24 25 26 27 28 29 30 31
          local.tee 34
          i32.const 48
          i64x2.shr_u
          local.get 21
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32x4.add
          local.get 28
          local.get 29
          i8x16.shuffle 8 9 10 11 12 13 14 15 24 25 26 27 28 29 30 31
          local.tee 35
          i32.const 48
          i64x2.shr_u
          local.get 21
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32x4.add
          local.tee 36
          local.get 21
          i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 0 1 2 3
          i32.const 32
          i64x2.shl
          local.get 33
          i32.const 31
          i64x2.shr_u
          v128.const i32x4 0x0001fffe 0x00000000 0x0001fffe 0x00000000
          v128.and
          local.get 34
          i32.const 32
          i64x2.shr_u
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          local.tee 21
          v128.and
          i64x2.add
          local.get 35
          i32.const 32
          i64x2.shr_u
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          v128.and
          i64x2.add
          local.tee 37
          v128.or
          local.tee 26
          i8x16.shuffle 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23
          local.tee 38
          i32.const 32
          i64x2.shr_u
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32x4.add
          local.get 36
          i32x4.add
          i32.const 12
          i32x4.shl
          v128.const i32x4 0xffff0000 0xffff0000 0xffff0000 0xffff0000
          v128.and
          local.get 30
          i32.const 31
          i64x2.shr_u
          v128.const i32x4 0x0001fffe 0x00000000 0x0001fffe 0x00000000
          v128.and
          local.get 31
          i32.const 32
          i64x2.shr_u
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          v128.and
          i64x2.add
          local.get 32
          i32.const 32
          i64x2.shr_u
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          v128.and
          i64x2.add
          i32.const 1
          i64x2.shl
          local.get 38
          i64x2.add
          local.get 37
          i64x2.add
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 4
          i32x4.shr_u
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          v128.or
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 0 1 2 3
          i32.const 32
          i64x2.shl
          local.get 22
          local.get 23
          i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
          i32.const 15
          i32x4.shr_u
          v128.const i32x4 0x0001fffe 0x0001fffe 0x0001fffe 0x0001fffe
          v128.and
          local.get 24
          local.get 27
          i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shr_u
          i32x4.add
          local.get 28
          local.get 29
          i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shr_u
          i32x4.add
          i32.const 1
          i32x4.shl
          local.get 25
          local.get 22
          local.get 23
          i8x16.shuffle 8 9 10 11 24 25 26 27 0 1 2 3 0 1 2 3
          i32.const 15
          i32x4.shr_u
          v128.const i32x4 0x0001fffe 0x0001fffe 0x0001fffe 0x0001fffe
          v128.and
          local.get 24
          local.get 27
          i8x16.shuffle 8 9 10 11 24 25 26 27 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shr_u
          i32x4.add
          local.get 28
          local.get 29
          i8x16.shuffle 8 9 10 11 24 25 26 27 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shr_u
          i32x4.add
          local.tee 22
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 0 1 2 3
          i32.const 32
          i64x2.shl
          local.get 33
          i32.const 1
          i64x2.shl
          v128.const i32x4 0x0001fffe 0x00000000 0x0001fffe 0x00000000
          v128.and
          local.get 34
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          v128.and
          i64x2.add
          local.get 35
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          v128.and
          i64x2.add
          local.tee 23
          v128.or
          local.tee 25
          i8x16.shuffle 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23
          local.tee 24
          i32.const 32
          i64x2.shr_u
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32x4.add
          local.get 22
          i32x4.add
          i32.const 12
          i32x4.shl
          v128.const i32x4 0xffff0000 0xffff0000 0xffff0000 0xffff0000
          v128.and
          local.get 30
          i32.const 1
          i64x2.shl
          v128.const i32x4 0x0001fffe 0x00000000 0x0001fffe 0x00000000
          v128.and
          local.get 31
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          v128.and
          i64x2.add
          local.get 32
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          v128.and
          i64x2.add
          i32.const 1
          i64x2.shl
          local.get 24
          i64x2.add
          local.get 23
          i64x2.add
          v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 4
          i32x4.shr_u
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          v128.or
          i64x2.extend_low_i32x4_u
          v128.or
          v128.store align=8
          local.get 2
          i32.const 2
          i32.add
          local.tee 2
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 7
        i32.eq
        br_if 1 (;@1;)
        local.get 25
        i64x2.extract_lane 1
        local.set 12
        local.get 26
        i64x2.extract_lane 1
        local.set 15
      end
      loop  ;; label = @2
        local.get 0
        local.get 7
        i32.const 3
        i32.shl
        i32.add
        local.get 6
        i64.load offset=16
        local.tee 13
        i64.const 48
        i64.shr_u
        i32.wrap_i64
        local.get 1
        i64.load offset=16
        local.tee 14
        i64.const 48
        i64.shr_u
        i32.wrap_i64
        local.get 5
        i64.load offset=16
        local.tee 16
        i64.const 47
        i64.shr_u
        i32.wrap_i64
        i32.const 131070
        i32.and
        i32.add
        i32.add
        local.tee 2
        local.get 15
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.get 6
        i64.load offset=8
        local.tee 17
        i64.const 48
        i64.shr_u
        i32.wrap_i64
        local.get 1
        i64.load offset=8
        local.tee 18
        i64.const 48
        i64.shr_u
        i32.wrap_i64
        local.get 5
        i64.load offset=8
        local.tee 19
        i64.const 47
        i64.shr_u
        i32.wrap_i64
        i32.const 131070
        i32.and
        i32.add
        i32.add
        i32.const 1
        i32.shl
        i32.add
        i32.add
        i32.const 12
        i32.shl
        i32.const -65536
        i32.and
        local.get 16
        i64.const 31
        i64.shr_u
        i64.const 131070
        i64.and
        local.get 14
        i64.const 32
        i64.shr_u
        i64.const 65535
        i64.and
        i64.add
        local.get 13
        i64.const 32
        i64.shr_u
        i64.const 65535
        i64.and
        i64.add
        local.tee 20
        local.get 19
        i64.const 31
        i64.shr_u
        i64.const 131070
        i64.and
        local.get 18
        i64.const 32
        i64.shr_u
        i64.const 65535
        i64.and
        i64.add
        local.get 17
        i64.const 32
        i64.shr_u
        i64.const 65535
        i64.and
        i64.add
        i64.const 1
        i64.shl
        local.get 15
        i64.add
        i64.add
        i32.wrap_i64
        i32.const 4
        i32.shr_u
        i32.const 65535
        i32.and
        i32.or
        i64.extend_i32_u
        i64.const 32
        i64.shl
        local.get 16
        i32.wrap_i64
        i32.const 15
        i32.shr_u
        i32.const 131070
        i32.and
        local.get 14
        i32.wrap_i64
        i32.const 16
        i32.shr_u
        i32.add
        local.get 13
        i32.wrap_i64
        i32.const 16
        i32.shr_u
        i32.add
        local.tee 4
        local.get 12
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.get 19
        i32.wrap_i64
        i32.const 15
        i32.shr_u
        i32.const 131070
        i32.and
        local.get 18
        i32.wrap_i64
        i32.const 16
        i32.shr_u
        i32.add
        local.get 17
        i32.wrap_i64
        i32.const 16
        i32.shr_u
        i32.add
        i32.const 1
        i32.shl
        i32.add
        i32.add
        i32.const 12
        i32.shl
        i32.const -65536
        i32.and
        local.get 16
        i64.const 1
        i64.shl
        i64.const 131070
        i64.and
        local.get 14
        i64.const 65535
        i64.and
        i64.add
        local.get 13
        i64.const 65535
        i64.and
        i64.add
        local.tee 13
        local.get 19
        i64.const 1
        i64.shl
        i64.const 131070
        i64.and
        local.get 18
        i64.const 65535
        i64.and
        i64.add
        local.get 17
        i64.const 65535
        i64.and
        i64.add
        i64.const 1
        i64.shl
        local.get 12
        i64.add
        i64.add
        i32.wrap_i64
        i32.const 4
        i32.shr_u
        i32.const 65535
        i32.and
        i32.or
        i64.extend_i32_u
        i64.or
        i64.store
        local.get 2
        i64.extend_i32_u
        i64.const 32
        i64.shl
        local.get 20
        i64.or
        local.set 15
        local.get 4
        i64.extend_i32_u
        i64.const 32
        i64.shl
        local.get 13
        i64.or
        local.set 12
        local.get 6
        i32.const 16
        i32.add
        local.set 6
        local.get 5
        i32.const 16
        i32.add
        local.set 5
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
  ;; Function 8729
  ;; Initial table slot: 4090
  (func $fn_8729 (type 1) (param i32) (result i32)
    i32.const 1858098)
  ;; Function 8730
  ;; Public source: icu::ResourceBundle::~ResourceBundle() | match: exact
  ;; Initial table slot: 4086
  (func $fn_8730 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1820892
    i32.store
    local.get 0
    i32.load offset=4
    local.tee 1
    if  ;; label = @1
      local.get 1
      call $fn_305
    end
    local.get 0
    i32.load offset=8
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
  ;; Function 8731
  ;; Public source: icu::ResourceBundle::getDynamicClassID() const | third_party/externals/icu/source/common/resbund.cpp | match: exact
  ;; Initial table slot: 4087
  (func $fn_8731 (type 1) (param i32) (result i32)
    i32.const 1858097)
  ;; Function 8732
  ;; Initial table slot: 4084
  (func $fn_8732 (type 1) (param i32) (result i32)
    i32.const 1858096)
  ;; Function 8733
  ;; Initial table slot: 4081
  (func $fn_8733 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 12
    i32.add
    local.tee 2
    if  ;; label = @1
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
      local.set 0
      local.get 2
      i32.const 0
      i32.store16 offset=2 align=1
      local.get 2
      local.get 0
      i32.const 1
      i32.shl
      i32.const 440928
      i32.add
      i32.load16_u
      i32.const 2
      i32.shl
      i32.const 364304
      i32.add
      i32.load
      local.tee 0
      i32.const 26
      i32.shr_u
      i32.store8
      local.get 2
      local.get 0
      i32.const 24
      i32.shr_u
      i32.const 3
      i32.and
      i32.store8 offset=1
    end
    i32.const 0
    local.set 0
    local.get 2
    i32.const 699934
    i32.const 4
    call $fn_219
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 2
      local.get 1
      i32.const 4
      call $fn_219
      i32.const 0
      i32.le_s
      local.set 0
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 8734
  ;; Initial table slot: 167
  (func $fn_8734 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32)
    local.get 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.add
      local.set 12
      block  ;; label = @2
        local.get 3
        i32.const 4
        i32.le_u
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        i32.const 4
        i32.sub
        local.tee 11
        local.get 2
        i32.add
        i32.lt_u
        local.get 12
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.tee 2
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 11
        i32.lt_u
        local.get 1
        local.get 2
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 12
        local.get 3
        local.get 3
        i32.const 3
        i32.and
        local.tee 2
        i32.const 4
        local.get 2
        select
        i32.sub
        local.tee 13
        i32.const 3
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
          i32.const 2
          i32.shl
          i32.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 1
          local.get 2
          i32.const 3
          i32.shl
          local.tee 16
          i32.add
          local.tee 14
          v128.load align=4
          local.tee 10
          local.get 14
          v128.load offset=16 align=4
          local.tee 6
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          local.tee 7
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 4
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 7
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 7
          i32.const 3
          i32x4.shr_u
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 4
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 12
          local.get 16
          i32.add
          local.tee 14
          v128.load align=4
          local.tee 5
          local.get 14
          v128.load offset=16 align=4
          local.tee 4
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          local.tee 8
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 9
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 8
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 9
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 8
          i32.const 3
          i32x4.shr_u
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 9
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.mul
          local.tee 9
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 10
          local.get 6
          i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 6
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 7
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 6
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 7
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 6
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 5
          local.get 4
          i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 4
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 8
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 8
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 4
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.mul
          local.tee 4
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
          v128.and
          v128.or
          local.get 4
          f32x4.abs
          v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
          i32x4.min_u
          local.tee 5
          v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.pmax
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.and
          local.tee 4
          i32.const 13
          i32x4.shr_u
          local.get 5
          local.get 4
          f32x4.add
          i32x4.add
          v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
          i32x4.add
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          v128.or
          local.get 9
          f32x4.abs
          v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
          i32x4.min_u
          local.tee 5
          v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.pmax
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.and
          local.tee 4
          i32.const 13
          i32x4.shr_u
          local.get 5
          local.get 4
          f32x4.add
          i32x4.add
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x08000000 0x08000000 0x08000000 0x08000000
          i32x4.add
          v128.or
          v128.store align=4
          local.get 2
          i32.const 4
          i32.add
          local.tee 2
          local.get 13
          i32.ne
          br_if 0 (;@3;)
        end
        local.set 1
        local.set 12
      end
      loop  ;; label = @2
        local.get 0
        local.get 13
        i32.const 2
        i32.shl
        i32.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 1
        i32.load
        local.tee 11
        i32.const 16
        i32.shr_u
        local.tee 2
        i16x8.splat
        local.get 11
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 4
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 11
        i32x4.splat
        local.get 11
        i32.const 16
        i32.shl
        i32x4.replace_lane 1
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 2
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 11
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 2
        i32x4.splat
        local.get 11
        i32x4.replace_lane 1
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
        v128.and
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 4
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 12
        i32.load
        local.tee 11
        i32.const 16
        i32.shr_u
        local.tee 2
        i16x8.splat
        local.get 11
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 4
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 11
        i32x4.splat
        local.get 11
        i32.const 16
        i32.shl
        i32x4.replace_lane 1
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 2
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 11
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 2
        i32x4.splat
        local.get 11
        i32x4.replace_lane 1
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
        v128.and
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 4
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        f32x4.add
        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
        f32x4.mul
        local.tee 4
        i32x4.extract_lane 0
        i32.const -2147483648
        i32.and
        local.get 4
        i32x4.extract_lane 1
        i32.const 16
        i32.shr_u
        i32.const 32768
        i32.and
        i32.or
        local.get 4
        f32x4.abs
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
        v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
        i32x4.min_u
        local.tee 5
        v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
        f32x4.mul
        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
        f32x4.pmax
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.and
        local.tee 4
        i32.const 13
        i32x4.shr_u
        local.get 5
        local.get 4
        f32x4.add
        i32x4.add
        v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
        i32x4.add
        local.tee 4
        i32x4.extract_lane 0
        i32.const 65535
        i32.and
        i32.or
        local.get 4
        i32x4.extract_lane 1
        i32.const 16
        i32.shl
        i32.or
        i32.store
        local.get 12
        i32.const 8
        i32.add
        local.set 12
        local.get 1
        i32.const 8
        i32.add
        local.set 1
        local.get 13
        i32.const 1
        i32.add
        local.tee 13
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8735
  ;; Initial table slot: 4080
  (func $fn_8735 (type 3) (param i32 i32) (result i32)
    (local i32 i32 f64 f64)
    block (result f64)  ;; label = @1
      f64.const -0x1.d6f3454p+26 (;=-1.23457e+08;)
      local.set 4
      block  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 0
          i32.const 55295
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.const 31
            i32.and
            local.get 0
            i32.const 4
            i32.shr_u
            i32.const 268435454
            i32.and
            i32.const 392704
            i32.add
            i32.load16_u
            i32.const 2
            i32.shl
            i32.add
            br 1 (;@3;)
          end
          local.get 0
          i32.const 65535
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.const 31
            i32.and
            local.get 0
            i32.const 4
            i32.shr_u
            i32.const 268435454
            i32.and
            i32.const 393344
            i32.const 392704
            local.get 0
            i32.const 56320
            i32.lt_u
            select
            i32.add
            i32.load16_u
            i32.const 2
            i32.shl
            i32.add
            br 1 (;@3;)
          end
          i32.const 4756
          local.get 0
          i32.const 1114111
          i32.gt_u
          br_if 0 (;@3;)
          drop
          local.get 0
          i32.const 31
          i32.and
          local.get 0
          i32.const 4
          i32.shr_u
          i32.const 126
          i32.and
          i32.const 392704
          i32.add
          local.get 0
          i32.const 10
          i32.shr_u
          i32.const 4194302
          i32.and
          i32.const 392704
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
        i32.const 392704
        i32.add
        i32.load16_u
        local.tee 2
        i32.const 64
        i32.lt_u
        br_if 0 (;@2;)
        local.get 2
        i32.const 6
        i32.shr_u
        local.tee 0
        i32.const 1
        i32.sub
        f64.convert_i32_u
        local.get 2
        i32.const 703
        i32.le_u
        br_if 1 (;@1;)
        drop
        local.get 0
        i32.const 11
        i32.sub
        f64.convert_i32_u
        local.get 2
        i32.const 1343
        i32.le_u
        br_if 1 (;@1;)
        drop
        local.get 0
        i32.const 21
        i32.sub
        f64.convert_i32_u
        local.get 2
        i32.const 11263
        i32.le_u
        br_if 1 (;@1;)
        drop
        local.get 0
        i32.const 4
        i32.shr_u
        i32.const 12
        i32.sub
        f64.convert_i32_s
        local.get 0
        i32.const 15
        i32.and
        i32.const 1
        i32.add
        f64.convert_i32_u
        f64.div
        local.get 2
        i32.const 30719
        i32.le_u
        br_if 1 (;@1;)
        drop
        local.get 2
        i32.const 49151
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.const 31
          i32.and
          local.tee 3
          i32.const 2
          i32.add
          local.set 2
          local.get 0
          i32.const 5
          i32.shr_u
          i32.const 14
          i32.sub
          f64.convert_i32_u
          local.set 4
          local.get 3
          i32.const 2
          i32.ge_u
          if  ;; label = @4
            loop  ;; label = @5
              local.get 4
              f64.const 0x1.388p+13 (;=10000;)
              f64.mul
              local.set 4
              local.get 2
              i32.const 4
              i32.sub
              local.tee 2
              i32.const 3
              i32.gt_u
              br_if 0 (;@5;)
            end
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.const 1
                i32.sub
                br_table 2 (;@4;) 1 (;@5;) 0 (;@6;) 4 (;@2;)
              end
              local.get 4
              f64.const 0x1.f4p+9 (;=1000;)
              f64.mul
              br 4 (;@1;)
            end
            local.get 4
            f64.const 0x1.9p+6 (;=100;)
            f64.mul
            br 3 (;@1;)
          end
          local.get 4
          f64.const 0x1.4p+3 (;=10;)
          f64.mul
          br 2 (;@1;)
        end
        local.get 2
        i32.const 51455
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.const 3
          i32.and
          i32.const 2
          i32.shl
          i32.const 535076
          i32.add
          i32.load
          local.get 0
          i32.const 2
          i32.shr_u
          i32.const 191
          i32.sub
          i32.mul
          f64.convert_i32_u
          br 2 (;@1;)
        end
        local.get 0
        i32.const 1
        i32.shl
        i32.const 6
        i32.and
        i32.const 1
        i32.or
        f64.convert_i32_u
        local.tee 5
        i32.const 20
        local.get 0
        i32.const 804
        i32.sub
        i32.const 2
        i32.shr_u
        i32.shl
        f64.convert_i32_u
        f64.div
        local.get 2
        i32.const 52991
        i32.le_u
        br_if 1 (;@1;)
        drop
        local.get 2
        i32.const 54015
        i32.gt_u
        br_if 0 (;@2;)
        local.get 5
        i32.const 32
        local.get 0
        i32.const 828
        i32.sub
        i32.const 2
        i32.shr_u
        i32.shl
        f64.convert_i32_u
        f64.div
        local.set 4
      end
      local.get 4
    end
    local.get 1
    f64.load
    f64.eq)
  ;; Function 8736
  ;; Initial table slot: 4079
  (func $fn_8736 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    i32.load
    call $fn_2412
    local.get 1
    i32.load offset=4
    i32.eq)
  ;; Function 8737
  ;; Initial table slot: 166
  (func $fn_8737 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.add
      local.tee 16
      local.get 2
      i32.add
      local.set 17
      block  ;; label = @2
        local.get 3
        i32.const 4
        i32.le_u
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        i32.const 4
        i32.sub
        local.tee 20
        local.get 2
        i32.const 1
        i32.shl
        i32.add
        i32.lt_u
        local.get 17
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.tee 15
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 20
        i32.add
        i32.lt_u
        local.get 15
        local.get 16
        i32.gt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 20
        i32.lt_u
        local.get 1
        local.get 15
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 16
        local.get 3
        local.get 3
        i32.const 3
        i32.and
        local.tee 2
        i32.const 4
        local.get 2
        select
        i32.sub
        local.tee 18
        i32.const 3
        i32.shl
        local.tee 2
        i32.add
        local.get 2
        local.get 17
        i32.add
        local.get 1
        local.get 2
        i32.add
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 1
          local.get 2
          i32.const 3
          i32.shl
          local.tee 21
          i32.add
          local.tee 19
          v128.load align=4
          local.tee 9
          local.get 19
          v128.load offset=16 align=4
          local.tee 10
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          local.tee 6
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 4
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 6
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 6
          i32.const 3
          i32x4.shr_u
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 4
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 16
          local.get 21
          i32.add
          local.tee 19
          v128.load align=4
          local.tee 11
          local.get 19
          v128.load offset=16 align=4
          local.tee 12
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          local.tee 7
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 4
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 7
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 7
          i32.const 3
          i32x4.shr_u
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 4
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 4
          f32x4.add
          local.get 4
          f32x4.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 17
          local.get 21
          i32.add
          local.tee 19
          v128.load align=4
          local.tee 13
          local.get 19
          v128.load offset=16 align=4
          local.tee 5
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          local.tee 8
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 4
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 8
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 8
          i32.const 3
          i32x4.shr_u
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 4
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
          f32x4.mul
          local.tee 14
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 9
          local.get 10
          i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 4
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 6
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 6
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 4
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 11
          local.get 12
          i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 4
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 7
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 7
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 4
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 4
          f32x4.add
          local.get 4
          f32x4.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 13
          local.get 5
          i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 4
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 8
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 8
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 4
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
          f32x4.mul
          local.tee 4
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
          v128.and
          v128.or
          local.get 4
          f32x4.abs
          v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
          i32x4.min_u
          local.tee 5
          v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.pmax
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.and
          local.tee 4
          i32.const 13
          i32x4.shr_u
          local.get 5
          local.get 4
          f32x4.add
          i32x4.add
          v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
          i32x4.add
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          v128.or
          local.get 14
          f32x4.abs
          v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
          i32x4.min_u
          local.tee 5
          v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.pmax
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.and
          local.tee 4
          i32.const 13
          i32x4.shr_u
          local.get 5
          local.get 4
          f32x4.add
          i32x4.add
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x08000000 0x08000000 0x08000000 0x08000000
          i32x4.add
          v128.or
          v128.store align=4
          local.get 2
          i32.const 4
          i32.add
          local.tee 2
          local.get 18
          i32.ne
          br_if 0 (;@3;)
        end
        local.set 1
        local.set 17
        local.set 16
      end
      loop  ;; label = @2
        local.get 0
        local.get 18
        i32.const 2
        i32.shl
        i32.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 1
        i32.load
        local.tee 15
        i32.const 16
        i32.shr_u
        local.tee 2
        i16x8.splat
        local.get 15
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 4
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 15
        i32x4.splat
        local.get 15
        i32.const 16
        i32.shl
        i32x4.replace_lane 1
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 2
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 15
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 2
        i32x4.splat
        local.get 15
        i32x4.replace_lane 1
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
        v128.and
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 4
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 16
        i32.load
        local.tee 15
        i32.const 16
        i32.shr_u
        local.tee 2
        i16x8.splat
        local.get 15
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 4
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 15
        i32x4.splat
        local.get 15
        i32.const 16
        i32.shl
        i32x4.replace_lane 1
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 2
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 15
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 2
        i32x4.splat
        local.get 15
        i32x4.replace_lane 1
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
        v128.and
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 4
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        local.tee 4
        f32x4.add
        local.get 4
        f32x4.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 17
        i32.load
        local.tee 15
        i32.const 16
        i32.shr_u
        local.tee 2
        i16x8.splat
        local.get 15
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 4
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 15
        i32x4.splat
        local.get 15
        i32.const 16
        i32.shl
        i32x4.replace_lane 1
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 2
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 15
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 2
        i32x4.splat
        local.get 15
        i32x4.replace_lane 1
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
        v128.and
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 4
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        f32x4.add
        v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
        f32x4.mul
        local.tee 4
        i32x4.extract_lane 0
        i32.const -2147483648
        i32.and
        local.get 4
        i32x4.extract_lane 1
        i32.const 16
        i32.shr_u
        i32.const 32768
        i32.and
        i32.or
        local.get 4
        f32x4.abs
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
        v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
        i32x4.min_u
        local.tee 5
        v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
        f32x4.mul
        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
        f32x4.pmax
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.and
        local.tee 4
        i32.const 13
        i32x4.shr_u
        local.get 5
        local.get 4
        f32x4.add
        i32x4.add
        v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
        i32x4.add
        local.tee 4
        i32x4.extract_lane 0
        i32.const 65535
        i32.and
        i32.or
        local.get 4
        i32x4.extract_lane 1
        i32.const 16
        i32.shl
        i32.or
        i32.store
        local.get 17
        i32.const 8
        i32.add
        local.set 17
        local.get 16
        i32.const 8
        i32.add
        local.set 16
        local.get 1
        i32.const 8
        i32.add
        local.set 1
        local.get 18
        i32.const 1
        i32.add
        local.tee 18
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8738
  ;; Initial table slot: 4078
  (func $fn_8738 (type 19) (result i32)
    (local i32)
    i32.const 1858092
    i32.load
    local.tee 0
    if  ;; label = @1
      local.get 0
      call $fn_507
      i32.const 1858092
      i32.const 0
      i32.store
    end
    i32.const 1858076
    i32.load
    if  ;; label = @1
      i32.const 1858076
      i32.const 0
      i32.store
    end
    i32.const 1858084
    i32.const 0
    i32.atomic.store
    i32.const 1858080
    i32.const 0
    i32.store
    i32.const 1)
  ;; Function 8739
  ;; Public source: icu::isAcceptable(void*, char const*, char const*, UDataInfo const*) | third_party/externals/icu/source/common/unames.cpp | match: exact
  ;; Initial table slot: 4077
  (func $fn_8739 (type 8) (param i32 i32 i32 i32) (result i32)
    i32.const 0
    local.set 0
    block  ;; label = @1
      local.get 3
      i32.load16_u
      i32.const 20
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=4
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=5
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=8
      i32.const 117
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=9
      i32.const 110
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=10
      i32.const 97
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=11
      i32.const 109
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=12
      i32.const 1
      i32.eq
      local.set 0
    end
    local.get 0)
  ;; Function 8740
  ;; Initial table slot: 4076
  (func $fn_8740 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 1
    i32.store offset=12
    local.get 0
    local.get 3
    i32.const 16
    i32.add
    local.get 2
    i32.const 31
    i32.shr_u
    local.get 3
    i32.const 12
    i32.add
    local.get 2
    call $fn_855
    local.tee 0
    call $fn_4964
    local.get 0
    call $fn_268
    drop
    local.get 3
    local.get 3
    i32.load offset=12
    i32.store offset=8
    local.get 3
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 8741
  ;; Initial table slot: 4075
  (func $fn_8741 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    call $fn_538
    drop)
  ;; Function 8742
  ;; Initial table slot: 4074
  (func $fn_8742 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    call $fn_683)
  ;; Function 8743
  ;; Initial table slot: 4073
  (func $fn_8743 (type 19) (result i32)
    (local i32 i32 i32)
    loop  ;; label = @1
      local.get 0
      i32.const 1857056
      i32.add
      i32.load
      local.tee 1
      if  ;; label = @2
        local.get 1
        call $fn_336
        call $fn_222
      end
      i32.const 0
      local.set 1
      local.get 0
      i32.const 1857056
      i32.add
      local.tee 2
      i32.const 0
      i32.store
      local.get 2
      i32.const 0
      i32.atomic.store offset=4
      local.get 0
      i32.const 12
      i32.add
      local.tee 0
      i32.const 564
      i32.ne
      br_if 0 (;@1;)
    end
    loop  ;; label = @1
      local.get 1
      i32.const 2
      i32.shl
      i32.const 1857632
      i32.add
      local.tee 0
      i32.load
      local.tee 2
      if  ;; label = @2
        local.get 2
        call $fn_336
        call $fn_222
      end
      local.get 0
      i32.const 0
      i32.store
      local.get 1
      i32.const 1
      i32.add
      local.tee 1
      i32.const 76
      i32.ne
      br_if 0 (;@1;)
    end
    i32.const 1857936
    i32.load
    call $fn_214
    i32.const 1857936
    i32.const 0
    i32.store
    i32.const 1857940
    i32.load
    call $fn_214
    i32.const 1857940
    i32.const 0
    i32.store
    i32.const 1857944
    i32.load
    call $fn_214
    i32.const 1857944
    i32.const 0
    i32.store
    i32.const 1857948
    i32.load
    call $fn_214
    i32.const 1857948
    i32.const 0
    i32.store
    i32.const 1857952
    i32.load
    call $fn_214
    i32.const 1857952
    i32.const 0
    i32.store
    i32.const 1857956
    i32.load
    call $fn_214
    i32.const 1857956
    i32.const 0
    i32.store
    i32.const 1857960
    i32.load
    call $fn_214
    i32.const 1857960
    i32.const 0
    i32.store
    i32.const 1857964
    i32.load
    call $fn_214
    i32.const 1857964
    i32.const 0
    i32.store
    i32.const 1857968
    i32.load
    call $fn_214
    i32.const 1857968
    i32.const 0
    i32.store
    i32.const 1857972
    i32.load
    call $fn_214
    i32.const 1857972
    i32.const 0
    i32.store
    i32.const 1857976
    i32.load
    call $fn_214
    i32.const 1857976
    i32.const 0
    i32.store
    i32.const 1857980
    i32.load
    call $fn_214
    i32.const 1857980
    i32.const 0
    i32.store
    i32.const 1857984
    i32.load
    call $fn_214
    i32.const 1857984
    i32.const 0
    i32.store
    i32.const 1857988
    i32.load
    call $fn_214
    i32.const 1857988
    i32.const 0
    i32.store
    i32.const 1857992
    i32.load
    call $fn_214
    i32.const 1857992
    i32.const 0
    i32.store
    i32.const 1857996
    i32.load
    call $fn_214
    i32.const 1857996
    i32.const 0
    i32.store
    i32.const 1858000
    i32.load
    call $fn_214
    i32.const 1858000
    i32.const 0
    i32.store
    i32.const 1858004
    i32.load
    call $fn_214
    i32.const 1858004
    i32.const 0
    i32.store
    i32.const 1858008
    i32.load
    call $fn_214
    i32.const 1858008
    i32.const 0
    i32.store
    i32.const 1858012
    i32.load
    call $fn_214
    i32.const 1858012
    i32.const 0
    i32.store
    i32.const 1858016
    i32.load
    call $fn_214
    i32.const 1858016
    i32.const 0
    i32.store
    i32.const 1858020
    i32.load
    call $fn_214
    i32.const 1858020
    i32.const 0
    i32.store
    i32.const 1858024
    i32.load
    call $fn_214
    i32.const 1858024
    i32.const 0
    i32.store
    i32.const 1858028
    i32.load
    call $fn_214
    i32.const 1858028
    i32.const 0
    i32.store
    i32.const 1858032
    i32.load
    call $fn_214
    i32.const 1858032
    i32.const 0
    i32.store
    i32.const 1858036
    i32.load
    call $fn_214
    i32.const 1858036
    i32.const 0
    i32.store
    i32.const 1858040
    i32.load
    call $fn_214
    i32.const 1858040
    i32.const 0
    i32.store
    i32.const 1)
  ;; Function 8744
  ;; Initial table slot: 4072
  (func $fn_8744 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    i32.const 2
    call $fn_2003
    i32.const -268435457
    i32.gt_u)
  ;; Function 8745
  ;; Initial table slot: 4071
  (func $fn_8745 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    i32.const 0
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=12
    block  ;; label = @1
      local.get 0
      i32.const 12
      i32.add
      call $fn_1979
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1857016
      i32.load
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 1
      call $fn_1333
      local.set 2
    end
    local.get 0
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 8746
  ;; Initial table slot: 165
  (func $fn_8746 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 i32 i32 i32)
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
          i32.const 3
          i32.shl
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 1
          local.get 0
          local.get 3
          i32.const 2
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
        i32.const 2147483644
        i32.and
        local.tee 11
        i32.const 3
        i32.shl
        i32.add
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 10
          i32.const 2
          i32.shl
          i32.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 1
          local.get 10
          i32.const 3
          i32.shl
          i32.add
          local.tee 12
          v128.load align=4
          local.tee 7
          local.get 12
          v128.load offset=16 align=4
          local.tee 8
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          local.tee 4
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 5
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 5
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 4
          i32.const 3
          i32x4.shr_u
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 5
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 7
          local.get 8
          i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
          local.tee 5
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 6
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 5
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 6
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 5
          i32.const 3
          i32x4.shr_u
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 6
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.mul
          local.tee 9
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 7
          local.get 8
          i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 6
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 6
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 4
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 6
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 7
          local.get 8
          i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 4
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 5
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 5
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 4
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.mul
          local.tee 4
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
          v128.and
          v128.or
          local.get 4
          f32x4.abs
          v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
          i32x4.min_u
          local.tee 4
          v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.pmax
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.and
          local.tee 5
          i32.const 13
          i32x4.shr_u
          local.get 4
          local.get 5
          f32x4.add
          i32x4.add
          v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
          i32x4.add
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          v128.or
          local.get 9
          f32x4.abs
          v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
          i32x4.min_u
          local.tee 4
          v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.pmax
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.and
          local.tee 5
          i32.const 13
          i32x4.shr_u
          local.get 4
          local.get 5
          f32x4.add
          i32x4.add
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x08000000 0x08000000 0x08000000 0x08000000
          i32x4.add
          v128.or
          v128.store align=4
          local.get 10
          i32.const 4
          i32.add
          local.tee 10
          local.get 11
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 11
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 0
        local.get 11
        i32.const 2
        i32.shl
        i32.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 2
        v128.load64_zero align=4
        local.tee 4
        local.get 4
        i8x16.shuffle 0 1 0 1 0 1 0 1 0 1 0 1 0 1 0 1
        local.get 2
        i32.load
        local.tee 10
        i32.const 16
        i32.shr_u
        local.tee 1
        i16x8.replace_lane 0
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 4
        local.get 10
        i32.const 16
        i32.shl
        i32x4.replace_lane 1
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 4
        i32x4.extract_lane 0
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 1
        i32x4.splat
        local.get 4
        i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
        v128.and
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 5
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 4
        local.get 4
        i8x16.shuffle 0 1 4 5 0 1 0 1 0 1 0 1 0 1 0 1
        local.get 2
        i32.load offset=4
        local.tee 10
        i32.const 16
        i32.shr_u
        local.tee 1
        i16x8.replace_lane 0
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 4
        local.get 4
        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
        local.get 10
        i32.const 16
        i32.shl
        i32x4.replace_lane 1
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 4
        i32x4.extract_lane 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 4
        local.get 1
        i32x4.replace_lane 0
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
        v128.and
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 5
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        f32x4.add
        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
        f32x4.mul
        local.tee 4
        i32x4.extract_lane 0
        i32.const -2147483648
        i32.and
        local.get 4
        i32x4.extract_lane 1
        i32.const 16
        i32.shr_u
        i32.const 32768
        i32.and
        i32.or
        local.get 4
        f32x4.abs
        local.get 4
        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
        v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
        i32x4.min_u
        local.tee 4
        v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
        f32x4.mul
        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
        f32x4.pmax
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.and
        local.tee 5
        i32.const 13
        i32x4.shr_u
        local.get 4
        local.get 5
        f32x4.add
        i32x4.add
        v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
        i32x4.add
        local.tee 4
        i32x4.extract_lane 0
        i32.const 65535
        i32.and
        i32.or
        local.get 4
        i32x4.extract_lane 1
        i32.const 16
        i32.shl
        i32.or
        i32.store
        local.get 2
        i32.const 8
        i32.add
        local.set 2
        local.get 11
        i32.const 1
        i32.add
        local.tee 11
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8747
  ;; Initial table slot: 4070
  (func $fn_8747 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    i32.const 0
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=12
    block  ;; label = @1
      local.get 0
      i32.const 12
      i32.add
      call $fn_1979
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1857012
      i32.load
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 1
      call $fn_1333
      local.set 2
    end
    local.get 0
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 8748
  ;; Initial table slot: 4069
  (func $fn_8748 (type 3) (param i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    i32.const 0
    local.set 0
    local.get 2
    i32.const 0
    i32.store offset=12
    block  ;; label = @1
      local.get 2
      i32.const 12
      i32.add
      call $fn_1979
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.const 4118
            i32.sub
            br_table 0 (;@4;) 1 (;@3;) 2 (;@2;) 3 (;@1;)
          end
          i32.const 1857020
          i32.load
          local.set 0
          br 2 (;@1;)
        end
        i32.const 1857024
        i32.load
        local.set 0
        br 1 (;@1;)
      end
      i32.const 1857028
      i32.load
      local.set 0
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 8749
  ;; Initial table slot: 4068
  (func $fn_8749 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    i32.const 0
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=12
    block  ;; label = @1
      local.get 0
      i32.const 12
      i32.add
      call $fn_1979
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1857008
      i32.load
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 1
      call $fn_1333
      local.set 2
    end
    local.get 0
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 8750
  ;; Initial table slot: 4067
  (func $fn_8750 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    call $fn_4927)
  ;; Function 8751
  ;; Initial table slot: 4066
  (func $fn_8751 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    call $fn_4941
    i32.const 255
    i32.and)
  ;; Function 8752
  ;; Initial table slot: 4065
  (func $fn_8752 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    call $fn_4941
    i32.const 8
    i32.shr_u)
  ;; Function 8753
  ;; Initial table slot: 4064
  (func $fn_8753 (type 5) (param i32 i32 i32) (result i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    block (result i32)  ;; label = @1
      i32.const 1
      local.get 2
      i32.const 4106
      i32.sub
      local.tee 2
      i32.const 6
      i32.sub
      i32.const -4
      i32.lt_u
      br_if 0 (;@1;)
      drop
      local.get 0
      i32.const 0
      i32.store offset=12
      local.get 2
      local.get 0
      i32.const 12
      i32.add
      call $fn_4934
      local.set 2
      i32.const 2
      local.get 0
      i32.load offset=12
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      drop
      local.get 2
      local.get 1
      local.get 2
      i32.load
      i32.load offset=84
      call_indirect (type 3)
    end
    local.get 0
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 8754
  ;; Public source: getHangulSyllableType(IntProperty const&, int, UProperty) | third_party/externals/icu/source/common/uprops.cpp | match: exact
  ;; Initial table slot: 4063
  (func $fn_8754 (type 5) (param i32 i32 i32) (result i32)
    i32.const 0
    local.set 0
    block  ;; label = @1
      local.get 1
      i32.const 65535
      i32.gt_s
      br_if 0 (;@1;)
      local.get 1
      i32.const 2
      call $fn_2003
      i32.const 5
      i32.shr_u
      i32.const 31
      i32.and
      local.tee 1
      i32.const 9
      i32.gt_u
      br_if 0 (;@1;)
      local.get 1
      i32.const 2
      i32.shl
      i32.const 699792
      i32.add
      i32.load
      local.set 0
    end
    local.get 0)
  ;; Function 8755
  ;; Initial table slot: 4062
  (func $fn_8755 (type 3) (param i32 i32) (result i32)
    i32.const 212)
  ;; Function 8756
  ;; Public source: getScript(IntProperty const&, int, UProperty) | third_party/externals/icu/source/common/uprops.cpp | match: exact
  ;; Initial table slot: 4061
  (func $fn_8756 (type 5) (param i32 i32 i32) (result i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 1
    local.get 0
    i32.const 12
    i32.add
    call $fn_3255
    local.get 0
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 8757
  ;; Initial table slot: 164
  (func $fn_8757 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.set 14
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
          i32.const 3
          i32.shl
          i32.add
          local.tee 2
          i32.add
          i32.lt_u
          local.get 14
          local.get 0
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.tee 15
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          i32.lt_u
          local.get 1
          local.get 15
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 14
          local.get 3
          i32.const 2147483644
          i32.and
          local.tee 16
          i32.const 3
          i32.shl
          local.tee 2
          i32.add
          local.set 15
          local.get 1
          local.get 2
          i32.add
          local.set 2
          loop  ;; label = @4
            local.get 0
            local.get 17
            i32.const 2
            i32.shl
            i32.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 1
            local.get 17
            i32.const 3
            i32.shl
            local.tee 18
            i32.add
            local.tee 19
            v128.load align=4
            local.tee 9
            local.get 19
            v128.load offset=16 align=4
            local.tee 10
            i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
            local.tee 4
            i32.const 16
            i32x4.shr_u
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 5
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 4
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 5
            i32x4.extend_low_i16x8_u
            f32x4.convert_i32x4_u
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 4
            i32.const 3
            i32x4.shr_u
            v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
            v128.and
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 5
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 14
            local.get 18
            i32.add
            local.tee 18
            v128.load align=4
            local.tee 11
            local.get 18
            v128.load offset=16 align=4
            local.tee 12
            i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
            local.tee 5
            i32.const 16
            i32x4.shr_u
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 6
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 5
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 6
            i32x4.extend_low_i16x8_u
            f32x4.convert_i32x4_u
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 5
            i32.const 3
            i32x4.shr_u
            v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
            v128.and
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 6
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 9
            local.get 10
            i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
            local.tee 6
            i32.const 16
            i32x4.shr_u
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 7
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 6
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 7
            i32x4.extend_low_i16x8_u
            f32x4.convert_i32x4_u
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 6
            i32.const 3
            i32x4.shr_u
            v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
            v128.and
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 7
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 11
            local.get 12
            i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
            local.tee 7
            i32.const 16
            i32x4.shr_u
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 8
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 7
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 8
            i32x4.extend_low_i16x8_u
            f32x4.convert_i32x4_u
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 7
            i32.const 3
            i32x4.shr_u
            v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
            v128.and
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 8
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
            f32x4.mul
            local.tee 13
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 9
            local.get 10
            i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 8
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 4
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 8
            i32x4.extend_low_i16x8_u
            f32x4.convert_i32x4_u
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 4
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
            v128.and
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 8
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 11
            local.get 12
            i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 4
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 5
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 4
            i32x4.extend_low_i16x8_u
            f32x4.convert_i32x4_u
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 5
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
            v128.and
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 4
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 9
            local.get 10
            i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 4
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 6
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 4
            i32x4.extend_low_i16x8_u
            f32x4.convert_i32x4_u
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 6
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
            v128.and
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 4
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 11
            local.get 12
            i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 4
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 7
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 4
            i32x4.extend_low_i16x8_u
            f32x4.convert_i32x4_u
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 7
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
            v128.and
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 4
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
            f32x4.mul
            local.tee 4
            i32.const 16
            i32x4.shr_u
            v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
            v128.and
            v128.or
            local.get 4
            f32x4.abs
            v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
            i32x4.min_u
            local.tee 4
            v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
            f32x4.mul
            v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
            f32x4.pmax
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.and
            local.tee 5
            i32.const 13
            i32x4.shr_u
            local.get 4
            local.get 5
            f32x4.add
            i32x4.add
            v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
            i32x4.add
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            v128.or
            local.get 13
            f32x4.abs
            v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
            i32x4.min_u
            local.tee 4
            v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
            f32x4.mul
            v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
            f32x4.pmax
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.and
            local.tee 5
            i32.const 13
            i32x4.shr_u
            local.get 4
            local.get 5
            f32x4.add
            i32x4.add
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x08000000 0x08000000 0x08000000 0x08000000
            i32x4.add
            v128.or
            v128.store align=4
            local.get 17
            i32.const 4
            i32.add
            local.tee 17
            local.get 16
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 16
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 1
        local.set 2
        local.get 14
        local.set 15
      end
      loop  ;; label = @2
        local.get 0
        local.get 16
        i32.const 2
        i32.shl
        i32.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 2
        i32.load
        local.tee 1
        i32.const 16
        i32.shr_u
        local.tee 14
        i16x8.splat
        local.get 1
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 2
        v128.load64_zero align=4
        local.tee 4
        local.get 1
        i32.const 16
        i32.shl
        i32x4.replace_lane 1
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 14
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 14
        i32x4.splat
        local.get 4
        i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
        v128.and
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 5
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 15
        i32.load
        local.tee 1
        i32.const 16
        i32.shr_u
        local.tee 14
        i16x8.splat
        local.get 1
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 6
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 15
        v128.load64_zero align=4
        local.tee 5
        local.get 1
        i32.const 16
        i32.shl
        i32x4.replace_lane 1
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 14
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 14
        i32x4.splat
        local.get 5
        i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
        v128.and
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 6
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        f32x4.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 4
        local.get 4
        i8x16.shuffle 0 1 4 5 0 1 0 1 0 1 0 1 0 1 0 1
        local.get 2
        i32.load offset=4
        local.tee 14
        i32.const 16
        i32.shr_u
        local.tee 1
        i16x8.replace_lane 0
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 6
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 4
        local.get 4
        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
        local.get 14
        i32.const 16
        i32.shl
        i32x4.replace_lane 1
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 4
        i32x4.extract_lane 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 4
        local.get 1
        i32x4.replace_lane 0
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
        v128.and
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 6
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        f32x4.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 5
        local.get 4
        i8x16.shuffle 0 1 4 5 0 1 0 1 0 1 0 1 0 1 0 1
        local.get 15
        i32.load offset=4
        local.tee 14
        i32.const 16
        i32.shr_u
        local.tee 1
        i16x8.replace_lane 0
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 4
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 5
        local.get 4
        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
        local.get 14
        i32.const 16
        i32.shl
        i32x4.replace_lane 1
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 5
        i32x4.extract_lane 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 5
        local.get 1
        i32x4.replace_lane 0
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
        v128.and
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 4
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        f32x4.add
        v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
        f32x4.mul
        local.tee 4
        i32x4.extract_lane 0
        i32.const -2147483648
        i32.and
        local.get 4
        i32x4.extract_lane 1
        i32.const 16
        i32.shr_u
        i32.const 32768
        i32.and
        i32.or
        local.get 4
        f32x4.abs
        local.get 4
        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
        v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
        i32x4.min_u
        local.tee 4
        v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
        f32x4.mul
        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
        f32x4.pmax
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.and
        local.tee 5
        i32.const 13
        i32x4.shr_u
        local.get 4
        local.get 5
        f32x4.add
        i32x4.add
        v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
        i32x4.add
        local.tee 4
        i32x4.extract_lane 0
        i32.const 65535
        i32.and
        i32.or
        local.get 4
        i32x4.extract_lane 1
        i32.const 16
        i32.shl
        i32.or
        i32.store
        local.get 15
        i32.const 8
        i32.add
        local.set 15
        local.get 2
        i32.const 8
        i32.add
        local.set 2
        local.get 16
        i32.const 1
        i32.add
        local.tee 16
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8758
  ;; Initial table slot: 4060
  (func $fn_8758 (type 5) (param i32 i32 i32) (result i32)
    block (result i32)  ;; label = @1
      local.get 1
      i32.const 55295
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.const 31
        i32.and
        local.get 1
        i32.const 4
        i32.shr_u
        i32.const 268435454
        i32.and
        i32.const 392704
        i32.add
        i32.load16_u
        i32.const 2
        i32.shl
        i32.add
        br 1 (;@1;)
      end
      local.get 1
      i32.const 65535
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.const 31
        i32.and
        local.get 1
        i32.const 4
        i32.shr_u
        i32.const 268435454
        i32.and
        i32.const 393344
        i32.const 392704
        local.get 1
        i32.const 56320
        i32.lt_u
        select
        i32.add
        i32.load16_u
        i32.const 2
        i32.shl
        i32.add
        br 1 (;@1;)
      end
      i32.const 4756
      local.get 1
      i32.const 1114111
      i32.gt_u
      br_if 0 (;@1;)
      drop
      local.get 1
      i32.const 31
      i32.and
      local.get 1
      i32.const 4
      i32.shr_u
      i32.const 126
      i32.and
      i32.const 392704
      i32.add
      local.get 1
      i32.const 10
      i32.shr_u
      i32.const 4194302
      i32.and
      i32.const 392704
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
    i32.const 392704
    i32.add
    i32.load16_u
    local.tee 0
    i32.const 64
    i32.lt_u
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    i32.const 704
    i32.lt_u
    if  ;; label = @1
      i32.const 1
      return
    end
    i32.const 2
    i32.const 3
    local.get 0
    i32.const 1344
    i32.lt_u
    select)
  ;; Function 8759
  ;; Initial table slot: 4059
  (func $fn_8759 (type 5) (param i32 i32 i32) (result i32)
    block (result i32)  ;; label = @1
      local.get 1
      i32.const 55295
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.const 31
        i32.and
        local.get 1
        i32.const 4
        i32.shr_u
        i32.const 268435454
        i32.and
        i32.const 672992
        i32.add
        i32.load16_u
        i32.const 2
        i32.shl
        i32.add
        br 1 (;@1;)
      end
      local.get 1
      i32.const 65535
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.const 31
        i32.and
        local.get 1
        i32.const 4
        i32.shr_u
        i32.const 268435454
        i32.and
        i32.const 673632
        i32.const 672992
        local.get 1
        i32.const 56320
        i32.lt_u
        select
        i32.add
        i32.load16_u
        i32.const 2
        i32.shl
        i32.add
        br 1 (;@1;)
      end
      i32.const 3796
      local.get 1
      i32.const 1114111
      i32.gt_u
      br_if 0 (;@1;)
      drop
      local.get 1
      i32.const 31
      i32.and
      local.get 1
      i32.const 4
      i32.shr_u
      i32.const 126
      i32.and
      i32.const 672992
      i32.add
      local.get 1
      i32.const 10
      i32.shr_u
      i32.const 4194302
      i32.and
      i32.const 672992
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
    i32.const 672992
    i32.add
    i32.load16_u
    i32.const 5
    i32.shr_u
    i32.const 7
    i32.and)
  ;; Function 8760
  ;; Initial table slot: 4058
  (func $fn_8760 (type 5) (param i32 i32 i32) (result i32)
    i32.const -1568
    local.set 0
    block (result i32)  ;; label = @1
      local.get 1
      i32.const 1568
      i32.sub
      i32.const 684
      i32.lt_u
      if (result i32)  ;; label = @2
        i32.const 671264
      else
        i32.const -68288
        local.set 0
        i32.const 0
        local.get 1
        i32.const 68288
        i32.sub
        i32.const 1031
        i32.gt_u
        br_if 1 (;@1;)
        drop
        i32.const 671952
      end
      local.set 2
      local.get 1
      local.get 2
      i32.add
      local.get 0
      i32.add
      i32.load8_u
    end)
  ;; Function 8761
  ;; Initial table slot: 4057
  (func $fn_8761 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    call $fn_1717)
  ;; Function 8762
  ;; Initial table slot: 4056
  (func $fn_8762 (type 3) (param i32 i32) (result i32)
    block (result i32)  ;; label = @1
      i32.const 20692
      local.set 1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load
              br_table 3 (;@2;) 2 (;@3;) 0 (;@5;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 1 (;@4;) 2 (;@3;)
            end
            i32.const 50813489
            br 3 (;@1;)
          end
          i32.const 346
          br 2 (;@1;)
        end
        i32.const 0
        local.set 1
      end
      local.get 1
    end
    local.get 0
    i32.load offset=4
    i32.and
    local.get 0
    i32.load offset=8
    i32.shr_u)
  ;; Function 8763
  ;; Public source: defaultGetValue(IntProperty const&, int, UProperty) | third_party/externals/icu/source/common/uprops.cpp | match: exact
  ;; Initial table slot: 4055
  (func $fn_8763 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    local.get 0
    i32.load
    call $fn_2003
    local.get 0
    i32.load offset=4
    i32.and
    local.get 0
    i32.load offset=8
    i32.shr_s)
  ;; Function 8764
  ;; Initial table slot: 4053
  (func $fn_8764 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    i32.const 0
    local.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              i32.const 1856960
              i32.atomic.load
              i32.const 2
              i32.eq
              br_if 0 (;@5;)
              i32.const 1856960
              call $fn_467
              i32.eqz
              br_if 0 (;@5;)
              i32.const 7
              local.set 4
              i32.const 1
              local.set 3
              i32.const 56
              call $fn_228
              local.tee 2
              i32.eqz
              br_if 2 (;@3;)
              local.get 2
              i64.const 0
              i64.store offset=44 align=4
              i32.const 0
              local.set 3
              local.get 2
              i32.const 0
              i32.store offset=32
              local.get 2
              i32.const 1818552
              i32.store
              local.get 2
              i32.const 0
              i32.store offset=52
              local.get 2
              i32.const 600624
              i32.const 1818576
              i32.const 600720
              i32.const 616560
              call $fn_2419
              i32.const 44
              call $fn_228
              local.tee 0
              i32.eqz
              br_if 1 (;@4;)
              local.get 0
              local.get 2
              i32.store offset=8
              local.get 0
              local.get 2
              i32.store
              local.get 0
              local.get 2
              i32.store offset=20
              local.get 0
              i32.const 0
              i32.store8 offset=12
              local.get 0
              local.get 2
              i32.store offset=28
              local.get 0
              local.get 2
              i32.store offset=36
              local.get 0
              i32.const 1
              i32.store8 offset=40
              local.get 0
              i32.const 1818756
              i32.store offset=4
              local.get 0
              i32.const 1818648
              i32.store offset=16
              local.get 0
              i32.const 1818864
              i32.store offset=24
              local.get 0
              i32.const 1818756
              i32.store offset=32
              i32.const 0
              local.set 4
              br 2 (;@3;)
            end
            i32.const 1856964
            i32.load
            i32.const 0
            i32.gt_s
            br_if 3 (;@1;)
            br 2 (;@2;)
          end
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
          call_indirect (type 0)
          i32.const 0
          local.set 0
          i32.const 1
          local.set 3
        end
        i32.const 1856948
        local.get 0
        i32.store
        i32.const 15
        i32.const 3958
        call $fn_490
        i32.const 1856964
        local.get 4
        i32.store
        i32.const 1856424
        i32.load
        drop
        i32.const 1856960
        i32.const 2
        i32.atomic.store
        i32.const 1856432
        i32.load
        drop
        local.get 3
        br_if 1 (;@1;)
      end
      i32.const 1856948
      i32.load
      local.tee 0
      i32.const 16
      i32.add
      i32.const 0
      local.get 0
      select
      local.tee 0
      local.get 1
      local.get 0
      i32.load
      i32.load offset=40
      call_indirect (type 3)
      local.set 5
    end
    local.get 5)
  ;; Function 8765
  ;; Initial table slot: 4052
  (func $fn_8765 (type 3) (param i32 i32) (result i32)
    i32.const 346)
  ;; Function 8766
  ;; Initial table slot: 4051
  (func $fn_8766 (type 5) (param i32 i32 i32) (result i32)
    i32.const 943956
    local.get 1
    i32.const 4
    i32.shr_u
    local.get 1
    local.get 1
    i32.const 1114112
    i32.lt_u
    select
    call $fn_1333)
  ;; Function 8767
  ;; Initial table slot: 4050
  (func $fn_8767 (type 3) (param i32 i32) (result i32)
    block (result i32)  ;; label = @1
      i32.const 22
      local.set 0
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.const 4096
                i32.sub
                br_table 4 (;@2;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 0 (;@6;) 1 (;@5;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 2 (;@4;) 3 (;@3;)
              end
              i32.const 105
              br 4 (;@1;)
            end
            i32.const 5
            br 3 (;@1;)
          end
          i32.const 2
          br 2 (;@1;)
        end
        i32.const -1
        local.set 0
      end
      local.get 0
    end)
  ;; Function 8768
  ;; Initial table slot: 163
  (func $fn_8768 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.tee 22
      local.get 2
      i32.add
      local.set 23
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 4
          i32.lt_u
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          local.tee 18
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          i32.lt_u
          local.get 23
          local.get 0
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.tee 19
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          local.get 18
          i32.add
          i32.lt_u
          local.get 19
          local.get 22
          i32.gt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 18
          i32.lt_u
          local.get 1
          local.get 19
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 22
          local.get 3
          i32.const 2147483644
          i32.and
          local.tee 20
          i32.const 3
          i32.shl
          local.tee 2
          i32.add
          local.set 18
          local.get 2
          local.get 23
          i32.add
          local.set 19
          local.get 1
          local.get 2
          i32.add
          local.set 21
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 0
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 1
            local.get 2
            i32.const 3
            i32.shl
            local.tee 24
            i32.add
            local.tee 25
            v128.load align=4
            local.tee 11
            local.get 25
            v128.load offset=16 align=4
            local.tee 12
            i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
            local.tee 4
            i32.const 16
            i32x4.shr_u
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 5
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 4
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 5
            i32x4.extend_low_i16x8_u
            f32x4.convert_i32x4_u
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 4
            i32.const 3
            i32x4.shr_u
            v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
            v128.and
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 5
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 22
            local.get 24
            i32.add
            local.tee 25
            v128.load align=4
            local.tee 13
            local.get 25
            v128.load offset=16 align=4
            local.tee 14
            i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
            local.tee 5
            i32.const 16
            i32x4.shr_u
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 6
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 5
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 6
            i32x4.extend_low_i16x8_u
            f32x4.convert_i32x4_u
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 5
            i32.const 3
            i32x4.shr_u
            v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
            v128.and
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 6
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            local.tee 6
            f32x4.add
            local.get 6
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 23
            local.get 24
            i32.add
            local.tee 24
            v128.load align=4
            local.tee 15
            local.get 24
            v128.load offset=16 align=4
            local.tee 16
            i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
            local.tee 6
            i32.const 16
            i32x4.shr_u
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 7
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 6
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 7
            i32x4.extend_low_i16x8_u
            f32x4.convert_i32x4_u
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 6
            i32.const 3
            i32x4.shr_u
            v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
            v128.and
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 7
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 11
            local.get 12
            i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
            local.tee 7
            i32.const 16
            i32x4.shr_u
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 9
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 7
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 9
            i32x4.extend_low_i16x8_u
            f32x4.convert_i32x4_u
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 7
            i32.const 3
            i32x4.shr_u
            v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
            v128.and
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 9
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 13
            local.get 14
            i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
            local.tee 9
            i32.const 16
            i32x4.shr_u
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 8
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 9
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 8
            i32x4.extend_low_i16x8_u
            f32x4.convert_i32x4_u
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 9
            i32.const 3
            i32x4.shr_u
            v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
            v128.and
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 8
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            local.tee 8
            f32x4.add
            local.get 8
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 15
            local.get 16
            i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
            local.tee 8
            i32.const 16
            i32x4.shr_u
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 10
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 8
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 10
            i32x4.extend_low_i16x8_u
            f32x4.convert_i32x4_u
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 8
            i32.const 3
            i32x4.shr_u
            v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
            v128.and
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 10
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            f32x4.add
            v128.const i32x4 0x3e000000 0x3e000000 0x3e000000 0x3e000000
            f32x4.mul
            local.tee 17
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 11
            local.get 12
            i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 10
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 4
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 10
            i32x4.extend_low_i16x8_u
            f32x4.convert_i32x4_u
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 4
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
            v128.and
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 10
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 13
            local.get 14
            i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 4
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 5
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 4
            i32x4.extend_low_i16x8_u
            f32x4.convert_i32x4_u
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 5
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
            v128.and
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 4
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            local.tee 4
            f32x4.add
            local.get 4
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 15
            local.get 16
            i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 4
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 6
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 4
            i32x4.extend_low_i16x8_u
            f32x4.convert_i32x4_u
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 6
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
            v128.and
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 4
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 11
            local.get 12
            i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 4
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 7
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 4
            i32x4.extend_low_i16x8_u
            f32x4.convert_i32x4_u
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 7
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
            v128.and
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 4
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 13
            local.get 14
            i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 4
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 9
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 4
            i32x4.extend_low_i16x8_u
            f32x4.convert_i32x4_u
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 9
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
            v128.and
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 4
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            local.tee 4
            f32x4.add
            local.get 4
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 15
            local.get 16
            i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 4
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 8
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 4
            i32x4.extend_low_i16x8_u
            f32x4.convert_i32x4_u
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 8
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
            v128.and
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 4
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            f32x4.add
            v128.const i32x4 0x3e000000 0x3e000000 0x3e000000 0x3e000000
            f32x4.mul
            local.tee 4
            i32.const 16
            i32x4.shr_u
            v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
            v128.and
            v128.or
            local.get 4
            f32x4.abs
            v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
            i32x4.min_u
            local.tee 4
            v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
            f32x4.mul
            v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
            f32x4.pmax
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.and
            local.tee 5
            i32.const 13
            i32x4.shr_u
            local.get 4
            local.get 5
            f32x4.add
            i32x4.add
            v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
            i32x4.add
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            v128.or
            local.get 17
            f32x4.abs
            v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
            i32x4.min_u
            local.tee 4
            v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
            f32x4.mul
            v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
            f32x4.pmax
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.and
            local.tee 5
            i32.const 13
            i32x4.shr_u
            local.get 4
            local.get 5
            f32x4.add
            i32x4.add
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x08000000 0x08000000 0x08000000 0x08000000
            i32x4.add
            v128.or
            v128.store align=4
            local.get 2
            i32.const 4
            i32.add
            local.tee 2
            local.get 20
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 20
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 1
        local.set 21
        local.get 23
        local.set 19
        local.get 22
        local.set 18
      end
      loop  ;; label = @2
        local.get 0
        local.get 20
        i32.const 2
        i32.shl
        i32.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 21
        i32.load
        local.tee 1
        i32.const 16
        i32.shr_u
        local.tee 2
        i16x8.splat
        local.get 1
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 4
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 21
        v128.load64_zero align=4
        local.tee 5
        local.get 1
        i32.const 16
        i32.shl
        i32x4.replace_lane 1
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 2
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 1
        i32.const 3
        i32.shr_u
        i32x4.splat
        local.get 1
        i32.const 13
        i32.shl
        i32x4.replace_lane 1
        v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
        v128.and
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 4
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 18
        i32.load
        local.tee 1
        i32.const 16
        i32.shr_u
        local.tee 2
        i16x8.splat
        local.get 1
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 4
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 18
        v128.load64_zero align=4
        local.tee 6
        local.get 1
        i32.const 16
        i32.shl
        i32x4.replace_lane 1
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 2
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 1
        i32.const 3
        i32.shr_u
        i32x4.splat
        local.get 1
        i32.const 13
        i32.shl
        i32x4.replace_lane 1
        v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
        v128.and
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 4
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        local.tee 4
        f32x4.add
        local.get 4
        f32x4.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 19
        v128.load64_zero align=4
        local.tee 4
        local.get 4
        i8x16.shuffle 0 1 0 1 0 1 0 1 0 1 0 1 0 1 0 1
        local.get 19
        i32.load
        local.tee 2
        i32.const 16
        i32.shr_u
        local.tee 1
        i16x8.replace_lane 0
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 7
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 4
        local.get 2
        i32.const 16
        i32.shl
        i32x4.replace_lane 1
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 4
        i32x4.extract_lane 0
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 1
        i32x4.splat
        local.get 4
        i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
        v128.and
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 7
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        f32x4.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 21
        i32.load offset=4
        local.tee 1
        i32.const 16
        i32.shr_u
        local.tee 2
        i16x8.splat
        local.get 1
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 7
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 5
        local.get 4
        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
        local.get 1
        i32.const 16
        i32.shl
        i32x4.replace_lane 1
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 2
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 1
        i32.const 3
        i32.shr_u
        i32x4.splat
        local.get 1
        i32.const 13
        i32.shl
        i32x4.replace_lane 1
        v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
        v128.and
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 7
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 18
        i32.load offset=4
        local.tee 1
        i32.const 16
        i32.shr_u
        local.tee 2
        i16x8.splat
        local.get 1
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 6
        local.get 4
        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
        local.get 1
        i32.const 16
        i32.shl
        i32x4.replace_lane 1
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 2
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 1
        i32.const 3
        i32.shr_u
        i32x4.splat
        local.get 1
        i32.const 13
        i32.shl
        i32x4.replace_lane 1
        v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
        v128.and
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 5
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        local.tee 5
        f32x4.add
        local.get 5
        f32x4.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 4
        local.get 4
        i8x16.shuffle 0 1 4 5 0 1 0 1 0 1 0 1 0 1 0 1
        local.get 19
        i32.load offset=4
        local.tee 2
        i32.const 16
        i32.shr_u
        local.tee 1
        i16x8.replace_lane 0
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 4
        local.get 4
        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
        local.get 2
        i32.const 16
        i32.shl
        i32x4.replace_lane 1
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 4
        i32x4.extract_lane 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 4
        local.get 1
        i32x4.replace_lane 0
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
        v128.and
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 5
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        f32x4.add
        f32x4.add
        v128.const i32x4 0x3e000000 0x3e000000 0x3e000000 0x3e000000
        f32x4.mul
        local.tee 4
        i32x4.extract_lane 0
        i32.const -2147483648
        i32.and
        local.get 4
        i32x4.extract_lane 1
        i32.const 16
        i32.shr_u
        i32.const 32768
        i32.and
        i32.or
        local.get 4
        f32x4.abs
        local.get 4
        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
        v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
        i32x4.min_u
        local.tee 4
        v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
        f32x4.mul
        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
        f32x4.pmax
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.and
        local.tee 5
        i32.const 13
        i32x4.shr_u
        local.get 4
        local.get 5
        f32x4.add
        i32x4.add
        v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
        i32x4.add
        local.tee 4
        i32x4.extract_lane 0
        i32.const 65535
        i32.and
        i32.or
        local.get 4
        i32x4.extract_lane 1
        i32.const 16
        i32.shl
        i32.or
        i32.store
        local.get 19
        i32.const 8
        i32.add
        local.set 19
        local.get 18
        i32.const 8
        i32.add
        local.set 18
        local.get 21
        i32.const 8
        i32.add
        local.set 21
        local.get 20
        i32.const 1
        i32.add
        local.tee 20
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8769
  ;; Initial table slot: 4049
  (func $fn_8769 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    call $fn_1980)
  ;; Function 8770
  ;; Initial table slot: 4048
  (func $fn_8770 (type 5) (param i32 i32 i32) (result i32)
    block  ;; label = @1
      local.get 1
      i32.const 1620
      i32.lt_s
      br_if 0 (;@1;)
      i32.const 1
      local.set 0
      block  ;; label = @2
        local.get 1
        i32.const 1621
        i32.le_u
        br_if 0 (;@2;)
        local.get 1
        i32.const 1624
        i32.lt_u
        br_if 1 (;@1;)
        local.get 1
        i32.const 1624
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.const 1756
        i32.lt_u
        br_if 1 (;@1;)
        local.get 1
        i32.const 1756
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.const 1763
        i32.lt_u
        br_if 1 (;@1;)
        local.get 1
        i32.const 1763
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.const 1767
        i32.lt_u
        br_if 1 (;@1;)
        local.get 1
        i32.const 1769
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        i32.const 2250
        i32.lt_u
        br_if 1 (;@1;)
        local.get 1
        i32.const 2252
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        i32.const 2252
        i32.eq
        br_if 1 (;@1;)
        local.get 1
        i32.const 2256
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        i32.const 2259
        i32.lt_u
        br_if 1 (;@1;)
        local.get 1
        i32.const 2259
        i32.eq
        br_if 0 (;@2;)
        i32.const 0
        local.set 0
        local.get 1
        i32.const 2291
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        i32.const 2291
        i32.eq
        return
      end
      local.get 0
      return
    end
    i32.const 0)
  ;; Function 8771
  ;; Initial table slot: 4047
  (func $fn_8771 (type 5) (param i32 i32 i32) (result i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 178
        i32.lt_s
        br_if 0 (;@2;)
        i32.const 1
        local.set 0
        local.get 1
        i32.const 180
        i32.lt_u
        br_if 1 (;@1;)
        local.get 1
        i32.const 185
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        i32.const 185
        i32.eq
        br_if 1 (;@1;)
        local.get 1
        i32.const 8304
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        i32.const 8304
        i32.eq
        br_if 1 (;@1;)
        local.get 1
        i32.const 8308
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        i32.const 8319
        i32.lt_u
        br_if 1 (;@1;)
        local.get 1
        i32.const 8319
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.const 8335
        i32.lt_u
        br_if 1 (;@1;)
        i32.const 0
        local.set 0
        local.get 1
        i32.const 8706
        i32.lt_u
        br_if 1 (;@1;)
        i32.const 1
        local.set 0
        local.get 1
        i32.const 120596
        i32.le_s
        if  ;; label = @3
          local.get 1
          i32.const 120512
          i32.le_s
          if  ;; label = @4
            local.get 1
            i32.const 8706
            i32.sub
            local.tee 1
            i32.const 28
            i32.gt_u
            br_if 2 (;@2;)
            i32.const 1
            local.get 1
            i32.shl
            i32.const 268435489
            i32.and
            i32.eqz
            br_if 2 (;@2;)
            br 3 (;@1;)
          end
          local.get 1
          i32.const 120513
          i32.eq
          br_if 2 (;@1;)
          local.get 1
          i32.const 120539
          i32.eq
          br_if 2 (;@1;)
          local.get 1
          i32.const 120571
          i32.ne
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 1
        i32.const 120686
        i32.le_s
        if  ;; label = @3
          local.get 1
          i32.const 120597
          i32.eq
          br_if 2 (;@1;)
          local.get 1
          i32.const 120629
          i32.eq
          br_if 2 (;@1;)
          local.get 1
          i32.const 120655
          i32.ne
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 1
        i32.const 120744
        i32.le_s
        if  ;; label = @3
          local.get 1
          i32.const 120687
          i32.eq
          br_if 2 (;@1;)
          local.get 1
          i32.const 120713
          i32.ne
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 1
        i32.const 120745
        i32.eq
        br_if 1 (;@1;)
        local.get 1
        i32.const 120771
        i32.eq
        br_if 1 (;@1;)
      end
      i32.const 0
      local.set 0
    end
    local.get 0)
  ;; Function 8772
  ;; Initial table slot: 4046
  (func $fn_8772 (type 5) (param i32 i32 i32) (result i32)
    i32.const 0
    local.set 0
    block  ;; label = @1
      local.get 1
      i32.const 8706
      i32.lt_s
      br_if 0 (;@1;)
      i32.const 1
      local.set 0
      block  ;; label = @2
        local.get 1
        i32.const 120596
        i32.le_s
        if  ;; label = @3
          local.get 1
          i32.const 120512
          i32.le_s
          if  ;; label = @4
            local.get 1
            i32.const 8706
            i32.sub
            local.tee 1
            i32.const 28
            i32.gt_u
            br_if 2 (;@2;)
            i32.const 1
            local.get 1
            i32.shl
            i32.const 268435489
            i32.and
            i32.eqz
            br_if 2 (;@2;)
            br 3 (;@1;)
          end
          local.get 1
          i32.const 120513
          i32.eq
          br_if 2 (;@1;)
          local.get 1
          i32.const 120539
          i32.eq
          br_if 2 (;@1;)
          local.get 1
          i32.const 120571
          i32.ne
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 1
        i32.const 120686
        i32.le_s
        if  ;; label = @3
          local.get 1
          i32.const 120597
          i32.eq
          br_if 2 (;@1;)
          local.get 1
          i32.const 120629
          i32.eq
          br_if 2 (;@1;)
          local.get 1
          i32.const 120655
          i32.ne
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 1
        i32.const 120744
        i32.le_s
        if  ;; label = @3
          local.get 1
          i32.const 120687
          i32.eq
          br_if 2 (;@1;)
          local.get 1
          i32.const 120713
          i32.ne
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 1
        i32.const 120745
        i32.eq
        br_if 1 (;@1;)
        local.get 1
        i32.const 120771
        i32.eq
        br_if 1 (;@1;)
      end
      i32.const 0
      local.set 0
    end
    local.get 0)
  ;; Function 8773
  ;; Initial table slot: 4045
  (func $fn_8773 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    i32.const -2
    i32.and
    i32.const 12286
    i32.eq)
  ;; Function 8774
  ;; Initial table slot: 4044
  (func $fn_8774 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    i32.const 127462
    i32.sub
    i32.const 26
    i32.lt_u)
  ;; Function 8775
  ;; Initial table slot: 4043
  (func $fn_8775 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    i32.const 0
    local.set 0
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 0
    i32.store offset=12
    local.get 3
    i32.const 12
    i32.add
    call $fn_3202
    local.set 4
    block  ;; label = @1
      local.get 2
      i32.const 72
      i32.sub
      i32.const -15
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=12
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      i32.const 1
      local.get 2
      i32.const 57
      i32.sub
      local.tee 2
      i32.shl
      i32.const 15968
      i32.and
      br_if 0 (;@1;)
      local.get 2
      i32.const 600557
      i32.add
      i32.load8_u
      local.set 2
      local.get 4
      i32.load offset=4
      local.tee 0
      i32.load offset=4
      local.set 4
      block (result i32)  ;; label = @2
        local.get 1
        i32.const 65535
        i32.le_u
        if  ;; label = @3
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
          br 1 (;@2;)
        end
        local.get 1
        i32.const 1114111
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.load offset=16
          local.get 1
          i32.le_s
          if  ;; label = @4
            local.get 0
            i32.load offset=12
            i32.const 2
            i32.sub
            br 2 (;@2;)
          end
          local.get 0
          local.get 1
          call $fn_359
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=12
        i32.const 1
        i32.sub
      end
      local.get 4
      i32.add
      i32.load8_u
      local.get 2
      i32.shr_u
      i32.const 1
      i32.and
      local.set 0
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 8776
  ;; Public source: changesWhenNFKC_Casefolded(BinaryProperty const&, int, UProperty) | third_party/externals/icu/source/common/uprops.cpp | match: exact
  ;; Initial table slot: 4042
  (func $fn_8776 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 0
    global.set 0
    i32.const 0
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=172
    local.get 0
    i32.const 172
    i32.add
    local.tee 3
    call $fn_4933
    local.set 4
    local.get 0
    i32.load offset=172
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 0
      i32.const 108
      i32.add
      local.get 1
      call $fn_5063
      local.set 1
      local.get 0
      i32.const 2
      i32.store16 offset=48
      local.get 0
      i32.const 943520
      i32.store offset=44
      local.get 0
      i32.const 0
      i32.store8 offset=32
      local.get 0
      local.get 4
      i32.store offset=8
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=4
      local.get 0
      local.get 0
      i32.const 44
      i32.add
      i32.store offset=12
      local.get 0
      i32.const 8
      i32.add
      i32.const 5
      local.get 3
      call $fn_2420
      if  ;; label = @2
        local.get 1
        i32.load16_u offset=4
        local.tee 5
        i32.extend16_s
        local.set 3
        block  ;; label = @3
          local.get 5
          i32.const 17
          i32.and
          br_if 0 (;@3;)
          local.get 3
          i32.const 2
          i32.and
          if  ;; label = @4
            local.get 1
            i32.const 6
            i32.add
            local.set 2
            br 1 (;@3;)
          end
          local.get 1
          i32.load offset=16
          local.set 2
        end
        local.get 4
        local.get 2
        local.get 2
        local.get 1
        i32.load offset=8
        local.get 3
        i32.const 5
        i32.shr_s
        local.get 3
        i32.const 0
        i32.lt_s
        select
        i32.const 1
        i32.shl
        i32.add
        i32.const 0
        i32.const 1
        local.get 0
        i32.const 8
        i32.add
        local.get 0
        i32.const 172
        i32.add
        call $fn_1983
        drop
      end
      local.get 0
      i32.load offset=16
      local.tee 2
      if  ;; label = @2
        local.get 0
        i32.load offset=12
        local.get 0
        i32.load offset=24
        local.get 2
        i32.sub
        i32.const 1
        i32.shr_s
        call $fn_820
      end
      i32.const 0
      local.set 2
      local.get 0
      i32.load offset=172
      i32.const 0
      i32.le_s
      if  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load16_u offset=48
          local.tee 3
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 1
            i32.load8_u offset=4
            i32.const 1
            i32.and
            local.set 2
            br 1 (;@3;)
          end
          local.get 1
          i32.load16_u offset=4
          local.tee 4
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=52
          local.get 3
          i32.extend16_s
          local.tee 3
          i32.const 5
          i32.shr_s
          local.get 3
          i32.const 0
          i32.lt_s
          select
          local.tee 5
          local.get 1
          i32.load offset=8
          local.get 4
          i32.extend16_s
          local.tee 3
          i32.const 5
          i32.shr_s
          local.get 3
          i32.const 0
          i32.lt_s
          select
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.const 44
          i32.add
          local.get 1
          i32.const 6
          i32.add
          local.get 1
          i32.load offset=16
          local.get 3
          i32.const 2
          i32.and
          select
          local.get 5
          call $fn_1486
          i32.const 0
          i32.ne
          local.set 2
        end
        local.get 2
        i32.const 1
        i32.xor
        local.set 2
      end
      local.get 0
      i32.const 44
      i32.add
      call $fn_268
      drop
      local.get 1
      call $fn_268
      drop
    end
    local.get 0
    i32.const 176
    i32.add
    global.set 0
    local.get 2)
  ;; Function 8777
  ;; Initial table slot: 4041
  (func $fn_8777 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 192
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 2
    i32.store16 offset=132
    local.get 0
    i32.const 943520
    i32.store offset=128
    local.get 0
    i32.const 0
    i32.store offset=124
    local.get 0
    i32.const 124
    i32.add
    call $fn_4942
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load offset=124
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      i32.const 1
      local.get 0
      i32.const 62
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            local.get 1
            local.get 0
            i32.const 128
            i32.add
            local.get 2
            i32.load
            i32.load offset=28
            call_indirect (type 5)
            if  ;; label = @5
              local.get 0
              i32.load offset=136
              local.get 0
              i32.load16_s offset=132
              local.tee 1
              i32.const 5
              i32.shr_s
              local.get 1
              i32.const 0
              i32.lt_s
              select
              local.tee 2
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 0
                i32.const 134
                i32.add
                local.get 0
                i32.load offset=144
                local.get 1
                i32.const 2
                i32.and
                select
                i32.load16_u
                local.set 1
                br 2 (;@4;)
              end
              local.get 2
              i32.const 2
              i32.le_s
              if  ;; label = @6
                local.get 0
                i32.const 128
                i32.add
                i32.const 0
                call $fn_713
                local.tee 1
                i32.const 0
                i32.ge_s
                if  ;; label = @7
                  local.get 2
                  i32.const 1
                  i32.const 2
                  local.get 1
                  i32.const 65536
                  i32.lt_u
                  select
                  i32.eq
                  br_if 3 (;@4;)
                end
                local.get 0
                i32.load16_u offset=132
                local.set 1
              end
              i32.const 0
              local.get 1
              i32.const 17
              i32.and
              br_if 3 (;@2;)
              drop
              local.get 1
              i32.const 2
              i32.and
              i32.eqz
              br_if 2 (;@3;)
              local.get 0
              i32.const 134
              i32.add
              br 3 (;@2;)
            end
            local.get 1
            i32.const 0
            i32.lt_s
            br_if 3 (;@1;)
          end
          local.get 1
          local.get 0
          i32.const 0
          call $fn_4929
          i32.const 0
          i32.ge_s
          local.set 3
          br 2 (;@1;)
        end
        local.get 0
        i32.load offset=144
      end
      local.get 0
      i32.load offset=136
      local.get 1
      i32.extend16_s
      local.tee 1
      i32.const 5
      i32.shr_s
      local.get 1
      i32.const 0
      i32.lt_s
      select
      i32.const 4024
      local.get 0
      i32.const 124
      i32.add
      call $fn_4928
      local.set 2
      local.get 0
      i32.load offset=124
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load16_u offset=132
      local.tee 3
      i32.extend16_s
      local.set 1
      block (result i32)  ;; label = @2
        i32.const 0
        local.get 3
        i32.const 17
        i32.and
        br_if 0 (;@2;)
        drop
        local.get 0
        i32.const 134
        i32.add
        local.get 1
        i32.const 2
        i32.and
        br_if 0 (;@2;)
        drop
        local.get 0
        i32.load offset=144
      end
      local.get 0
      i32.load offset=136
      local.get 1
      i32.const 5
      i32.shr_s
      local.get 1
      i32.const 0
      i32.lt_s
      select
      local.get 0
      local.get 2
      call $fn_3267
      i32.const 0
      i32.ne
      local.set 3
    end
    local.get 0
    i32.const 128
    i32.add
    call $fn_268
    drop
    local.get 0
    i32.const 192
    i32.add
    global.set 0
    local.get 3)
  ;; Function 8778
  ;; Initial table slot: 4040
  (func $fn_8778 (type 5) (param i32 i32 i32) (result i32)
    i32.const 1
    local.set 0
    block  ;; label = @1
      local.get 1
      i32.const 97
      i32.sub
      i32.const -26
      i32.lt_u
      local.get 1
      i32.const 65
      i32.sub
      i32.const 37
      i32.le_u
      i32.and
      br_if 0 (;@1;)
      local.get 1
      i32.const 65345
      i32.sub
      i32.const -26
      i32.lt_u
      local.get 1
      i32.const 65313
      i32.sub
      i32.const 37
      i32.le_u
      i32.and
      br_if 0 (;@1;)
      block (result i32)  ;; label = @2
        local.get 1
        i32.const 55295
        i32.le_u
        if  ;; label = @3
          local.get 1
          i32.const 31
          i32.and
          local.get 1
          i32.const 4
          i32.shr_u
          i32.const 268435454
          i32.and
          i32.const 392704
          i32.add
          i32.load16_u
          i32.const 2
          i32.shl
          i32.add
          br 1 (;@2;)
        end
        local.get 1
        i32.const 65535
        i32.le_u
        if  ;; label = @3
          local.get 1
          i32.const 31
          i32.and
          local.get 1
          i32.const 4
          i32.shr_u
          i32.const 268435454
          i32.and
          i32.const 393344
          i32.const 392704
          local.get 1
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
        i32.const 4756
        local.get 1
        i32.const 1114111
        i32.gt_u
        br_if 0 (;@2;)
        drop
        local.get 1
        i32.const 31
        i32.and
        local.get 1
        i32.const 4
        i32.shr_u
        i32.const 126
        i32.and
        i32.const 392704
        i32.add
        local.get 1
        i32.const 10
        i32.shr_u
        i32.const 4194302
        i32.and
        i32.const 392704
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
      i32.const 392704
      i32.add
      i32.load16_u
      i32.const 31
      i32.and
      i32.const 9
      i32.eq
      local.set 0
    end
    local.get 0)
  ;; Function 8779
  ;; Initial table slot: 162
  (func $fn_8779 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      local.get 1
      i32.load
      local.tee 2
      i16x8.splat
      local.get 2
      i32.const 16
      i32.shr_u
      local.tee 11
      i16x8.replace_lane 1
      v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
      v128.and
      local.tee 4
      v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
      i16x8.gt_u
      i32x4.extend_low_i16x8_s
      v128.bitselect
      local.get 2
      i32.const 16
      i32.shl
      i32x4.splat
      local.get 2
      i32x4.replace_lane 1
      v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
      v128.and
      v128.or
      local.get 2
      i32.const 32767
      i32.and
      f32.convert_i32_u
      f32x4.splat
      local.get 11
      i32.const 32767
      i32.and
      f32.convert_i32_u
      f32x4.replace_lane 1
      v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
      f32x4.mul
      local.get 2
      i32x4.splat
      local.get 11
      i32x4.replace_lane 1
      i32.const 13
      i32x4.shl
      v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
      v128.and
      v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
      i32x4.add
      local.get 4
      v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
      i16x8.lt_u
      i32x4.extend_low_i16x8_s
      v128.bitselect
      v128.or
      local.set 4
      i32.const 0
      local.set 2
      block  ;; label = @2
        local.get 3
        i32.const 4
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        i32.const 4
        i32.add
        local.tee 12
        local.tee 11
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        local.get 0
        i32.gt_u
        local.get 11
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 4
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
        local.set 6
        local.get 4
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 4 5 6 7
        local.set 4
        local.get 1
        local.get 3
        i32.const 2147483644
        i32.and
        local.tee 2
        i32.const 3
        i32.shl
        i32.add
        local.set 1
        i32.const 0
        local.set 11
        loop  ;; label = @3
          local.get 0
          local.get 11
          i32.const 2
          i32.shl
          i32.add
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 12
          local.get 11
          i32.const 3
          i32.shl
          i32.add
          local.tee 13
          v128.load align=4
          local.tee 9
          local.get 13
          v128.load offset=16 align=4
          local.tee 10
          i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
          local.tee 5
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 4
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 5
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 5
          i32.const 3
          i32x4.shr_u
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 4
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 4
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 9
          local.get 10
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          local.tee 7
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 8
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 7
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 8
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 7
          i32.const 3
          i32x4.shr_u
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 8
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 8
          f32x4.add
          local.get 8
          f32x4.add
          local.get 4
          f32x4.add
          v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
          f32x4.mul
          local.tee 8
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          local.get 6
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 9
          local.get 10
          i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 6
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 5
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 6
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 5
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 6
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 6
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 9
          local.get 10
          i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 5
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 7
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 5
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 7
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 5
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 5
          f32x4.add
          local.get 5
          f32x4.add
          local.get 6
          f32x4.add
          v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
          f32x4.mul
          local.tee 5
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
          v128.and
          v128.or
          local.get 5
          f32x4.abs
          v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
          i32x4.min_u
          local.tee 5
          v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.pmax
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.and
          local.tee 7
          i32.const 13
          i32x4.shr_u
          local.get 5
          local.get 7
          f32x4.add
          i32x4.add
          v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
          i32x4.add
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          v128.or
          local.get 8
          f32x4.abs
          v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
          i32x4.min_u
          local.tee 5
          v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.pmax
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.and
          local.tee 7
          i32.const 13
          i32x4.shr_u
          local.get 5
          local.get 7
          f32x4.add
          i32x4.add
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x08000000 0x08000000 0x08000000 0x08000000
          i32x4.add
          v128.or
          v128.store align=4
          local.get 11
          i32.const 4
          i32.add
          local.tee 11
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 3
        i32.eq
        br_if 1 (;@1;)
        local.get 6
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 2 3 12 13 14 15 0 1 2 3 0 1 2 3
        local.get 4
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 2 3 12 13 14 15 0 1 2 3 0 1 2 3
        i8x16.shuffle 4 5 6 7 20 21 22 23 0 1 2 3 0 1 2 3
        local.set 4
      end
      loop  ;; label = @2
        local.get 0
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.get 4
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 1
        i32.load offset=4
        local.tee 11
        i32x4.splat
        local.tee 4
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 6
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 11
        i32.const 16
        i32.shl
        i32x4.splat
        local.get 11
        i32x4.replace_lane 1
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 4
        i16x8.extract_lane_u 0
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 4
        i16x8.extract_lane_u 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 4
        local.get 11
        i32.const 16
        i32.shr_u
        i32x4.replace_lane 1
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
        v128.and
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 6
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        local.tee 4
        f32x4.add
        local.get 4
        f32x4.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 1
        i32.load offset=8
        local.tee 11
        i16x8.splat
        local.get 11
        i32.const 16
        i32.shr_u
        local.tee 12
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 4
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 11
        i32.const 16
        i32.shl
        i32x4.splat
        local.get 11
        i32x4.replace_lane 1
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 11
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 12
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 11
        i32x4.splat
        local.get 12
        i32x4.replace_lane 1
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
        v128.and
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 4
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        local.tee 4
        f32x4.add
        v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
        f32x4.mul
        local.tee 6
        i32x4.extract_lane 1
        i32.const -2147483648
        i32.and
        local.get 6
        i32x4.extract_lane 0
        i32.const 16
        i32.shr_u
        i32.const 32768
        i32.and
        i32.or
        local.get 6
        f32x4.abs
        v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
        i32x4.min_u
        local.tee 6
        v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
        f32x4.mul
        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
        f32x4.pmax
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.and
        local.tee 5
        i32.const 13
        i32x4.shr_u
        local.get 6
        local.get 5
        f32x4.add
        i32x4.add
        v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
        i32x4.add
        local.tee 6
        i32x4.extract_lane 0
        i32.const 65535
        i32.and
        i32.or
        local.get 6
        i32x4.extract_lane 1
        i32.const 16
        i32.shl
        i32.or
        i32.store
        local.get 1
        i32.const 8
        i32.add
        local.set 1
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8780
  ;; Initial table slot: 4039
  (func $fn_8780 (type 5) (param i32 i32 i32) (result i32)
    block (result i32)  ;; label = @1
      i32.const 1
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.const 55296
          i32.ge_u
          if  ;; label = @4
            local.get 1
            i32.const 65536
            i32.lt_u
            br_if 1 (;@3;)
            i32.const 1
            local.get 1
            i32.const 1114111
            i32.le_u
            if (result i32)  ;; label = @5
              local.get 1
              i32.const 31
              i32.and
              local.get 1
              i32.const 4
              i32.shr_u
              i32.const 126
              i32.and
              i32.const 392704
              i32.add
              local.get 1
              i32.const 10
              i32.shr_u
              i32.const 4194302
              i32.and
              i32.const 392704
              i32.add
              i32.load16_u offset=4160
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              i32.const 2
              i32.shl
              i32.add
            else
              i32.const 4756
            end
            i32.const 1
            i32.shl
            i32.const 392704
            i32.add
            i32.load16_u
            i32.const 31
            i32.and
            i32.const 12
            i32.eq
            br_if 3 (;@1;)
            drop
            i32.const 4756
            local.get 1
            i32.const 1114111
            i32.gt_u
            br_if 2 (;@2;)
            drop
            local.get 1
            i32.const 31
            i32.and
            local.get 1
            i32.const 4
            i32.shr_u
            i32.const 126
            i32.and
            i32.const 392704
            i32.add
            local.get 1
            i32.const 10
            i32.shr_u
            i32.const 4194302
            i32.and
            i32.const 392704
            i32.add
            i32.load16_u offset=4160
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            i32.const 2
            i32.shl
            i32.add
            br 2 (;@2;)
          end
          i32.const 1
          local.get 1
          i32.const 4
          i32.shr_u
          i32.const 268435454
          i32.and
          i32.const 392704
          i32.add
          i32.load16_u
          local.tee 0
          i32.const 3
          i32.shl
          i32.const 392704
          i32.add
          local.get 1
          i32.const 31
          i32.and
          local.tee 1
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          i32.const 31
          i32.and
          i32.const 12
          i32.eq
          br_if 2 (;@1;)
          drop
          local.get 0
          i32.const 2
          i32.shl
          local.get 1
          i32.add
          br 1 (;@2;)
        end
        i32.const 1
        local.get 1
        i32.const 4
        i32.shr_u
        i32.const 268435454
        i32.and
        local.tee 0
        i32.const 640
        i32.const 0
        local.get 1
        i32.const 56320
        i32.lt_u
        select
        local.tee 2
        i32.const 392704
        i32.add
        i32.add
        i32.load16_u
        i32.const 3
        i32.shl
        i32.const 392704
        i32.add
        local.get 1
        i32.const 31
        i32.and
        local.tee 1
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        i32.const 31
        i32.and
        i32.const 12
        i32.eq
        br_if 1 (;@1;)
        drop
        local.get 2
        i32.const 392704
        i32.add
        local.get 0
        i32.add
        i32.load16_u
        i32.const 2
        i32.shl
        local.get 1
        i32.add
      end
      i32.const 1
      i32.shl
      i32.const 392704
      i32.add
      i32.load16_u
      i32.shl
      i32.const -323586
      i32.and
      i32.const 0
      i32.ne
    end)
  ;; Function 8781
  ;; Initial table slot: 4038
  (func $fn_8781 (type 5) (param i32 i32 i32) (result i32)
    i32.const -323586
    block (result i32)  ;; label = @1
      local.get 1
      i32.const 55295
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.const 31
        i32.and
        local.get 1
        i32.const 4
        i32.shr_u
        i32.const 268435454
        i32.and
        i32.const 392704
        i32.add
        i32.load16_u
        i32.const 2
        i32.shl
        i32.add
        br 1 (;@1;)
      end
      local.get 1
      i32.const 65535
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.const 31
        i32.and
        local.get 1
        i32.const 4
        i32.shr_u
        i32.const 268435454
        i32.and
        i32.const 393344
        i32.const 392704
        local.get 1
        i32.const 56320
        i32.lt_u
        select
        i32.add
        i32.load16_u
        i32.const 2
        i32.shl
        i32.add
        br 1 (;@1;)
      end
      i32.const 4756
      local.get 1
      i32.const 1114111
      i32.gt_u
      br_if 0 (;@1;)
      drop
      local.get 1
      i32.const 31
      i32.and
      local.get 1
      i32.const 4
      i32.shr_u
      i32.const 126
      i32.and
      i32.const 392704
      i32.add
      local.get 1
      i32.const 10
      i32.shr_u
      i32.const 4194302
      i32.and
      i32.const 392704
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
    i32.const 392704
    i32.add
    i32.load16_u
    i32.shr_u
    i32.const 1
    i32.and)
  ;; Function 8782
  ;; Initial table slot: 4037
  (func $fn_8782 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    i32.const 159
    i32.le_u
    if (result i32)  ;; label = @1
      local.get 1
      i32.const 9
      i32.eq
      local.get 1
      i32.const 32
      i32.eq
      i32.or
    else
      block (result i32)  ;; label = @2
        local.get 1
        i32.const 55295
        i32.le_u
        if  ;; label = @3
          local.get 1
          i32.const 31
          i32.and
          local.get 1
          i32.const 4
          i32.shr_u
          i32.const 268435454
          i32.and
          i32.const 392704
          i32.add
          i32.load16_u
          i32.const 2
          i32.shl
          i32.add
          br 1 (;@2;)
        end
        local.get 1
        i32.const 65535
        i32.le_u
        if  ;; label = @3
          local.get 1
          i32.const 31
          i32.and
          local.get 1
          i32.const 4
          i32.shr_u
          i32.const 268435454
          i32.and
          i32.const 393344
          i32.const 392704
          local.get 1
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
        i32.const 4756
        local.get 1
        i32.const 1114111
        i32.gt_u
        br_if 0 (;@2;)
        drop
        local.get 1
        i32.const 31
        i32.and
        local.get 1
        i32.const 4
        i32.shr_u
        i32.const 126
        i32.and
        i32.const 392704
        i32.add
        local.get 1
        i32.const 10
        i32.shr_u
        i32.const 4194302
        i32.and
        i32.const 392704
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
      i32.const 392704
      i32.add
      i32.load16_u
      i32.const 31
      i32.and
      i32.const 12
      i32.eq
    end)
  ;; Function 8783
  ;; Initial table slot: 4036
  (func $fn_8783 (type 5) (param i32 i32 i32) (result i32)
    block (result i32)  ;; label = @1
      local.get 1
      i32.const 55295
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.const 31
        i32.and
        local.get 1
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
        br 1 (;@1;)
      end
      local.get 1
      i32.const 65535
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.const 31
        i32.and
        local.get 1
        i32.const 4
        i32.shr_u
        i32.const 268435454
        i32.and
        i32.const 441568
        i32.const 440928
        local.get 1
        i32.const 56320
        i32.lt_u
        select
        i32.add
        i32.load16_u
        i32.const 2
        i32.shl
        i32.add
        br 1 (;@1;)
      end
      i32.const 6052
      local.get 1
      i32.const 1114111
      i32.gt_u
      br_if 0 (;@1;)
      drop
      local.get 1
      i32.const 31
      i32.and
      local.get 1
      i32.const 4
      i32.shr_u
      i32.const 126
      i32.and
      i32.const 440928
      i32.add
      local.get 1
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
    i32.const 2
    i32.shl
    i32.const 364309
    i32.add
    i32.load8_u
    i32.const 1
    i32.and
    if (result i32)  ;; label = @1
      i32.const 1
    else
      block (result i32)  ;; label = @2
        local.get 1
        i32.const 55295
        i32.le_u
        if  ;; label = @3
          local.get 1
          i32.const 31
          i32.and
          local.get 1
          i32.const 4
          i32.shr_u
          i32.const 268435454
          i32.and
          i32.const 392704
          i32.add
          i32.load16_u
          i32.const 2
          i32.shl
          i32.add
          br 1 (;@2;)
        end
        local.get 1
        i32.const 65535
        i32.le_u
        if  ;; label = @3
          local.get 1
          i32.const 31
          i32.and
          local.get 1
          i32.const 4
          i32.shr_u
          i32.const 268435454
          i32.and
          i32.const 393344
          i32.const 392704
          local.get 1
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
        i32.const 4756
        local.get 1
        i32.const 1114111
        i32.gt_u
        br_if 0 (;@2;)
        drop
        local.get 1
        i32.const 31
        i32.and
        local.get 1
        i32.const 4
        i32.shr_u
        i32.const 126
        i32.and
        i32.const 392704
        i32.add
        local.get 1
        i32.const 10
        i32.shr_u
        i32.const 4194302
        i32.and
        i32.const 392704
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
      i32.const 392704
      i32.add
      i32.load16_u
      i32.const 31
      i32.and
      i32.const 9
      i32.eq
    end)
  ;; Function 8784
  ;; Initial table slot: 4035
  (func $fn_8784 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    i32.const 0
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 0
    i32.const 12
    i32.add
    local.tee 3
    call $fn_1982
    local.set 4
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        i32.load
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 4
          i32.const 44
          i32.add
          local.tee 5
          i32.atomic.load
          i32.const 2
          i32.eq
          br_if 0 (;@3;)
          local.get 5
          call $fn_467
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          local.get 3
          call $fn_4949
          local.get 4
          local.get 3
          i32.load
          i32.store offset=48
          i32.const 1856424
          i32.load
          drop
          local.get 5
          i32.const 2
          i32.atomic.store
          i32.const 1856432
          i32.load
          drop
          br 1 (;@2;)
        end
        local.get 4
        i32.load offset=48
        local.tee 5
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 3
        local.get 5
        i32.store
      end
      local.get 3
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=52
      i32.load offset=4
      local.get 1
      call $fn_1333
      i32.const -1
      i32.xor
      i32.const 31
      i32.shr_u
      local.set 2
    end
    local.get 0
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 8785
  ;; Public source: isNormInert(BinaryProperty const&, int, UProperty) | third_party/externals/icu/source/common/uprops.cpp | match: exact
  ;; Initial table slot: 4034
  (func $fn_8785 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 2
    i32.const 35
    i32.sub
    local.get 0
    i32.const 12
    i32.add
    call $fn_4934
    local.set 2
    local.get 0
    i32.load offset=12
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 2
      local.get 1
      local.get 2
      i32.load
      i32.load offset=68
      call_indirect (type 3)
      i32.const 0
      i32.ne
      local.set 3
    end
    local.get 0
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 8786
  ;; Initial table slot: 4033
  (func $fn_8786 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    i32.const 0
    local.set 0
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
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
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 2
                          i32.const 22
                          i32.sub
                          br_table 0 (;@11;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 2 (;@9;) 10 (;@1;) 10 (;@1;) 1 (;@10;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 3 (;@8;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 4 (;@7;) 5 (;@6;) 6 (;@5;) 7 (;@4;) 8 (;@3;) 10 (;@1;) 9 (;@2;) 10 (;@1;)
                        end
                        block (result i32)  ;; label = @11
                          local.get 1
                          i32.const 55295
                          i32.le_u
                          if  ;; label = @12
                            local.get 1
                            i32.const 31
                            i32.and
                            local.get 1
                            i32.const 4
                            i32.shr_u
                            i32.const 268435454
                            i32.and
                            i32.const 643120
                            i32.add
                            i32.load16_u
                            i32.const 2
                            i32.shl
                            i32.add
                            br 1 (;@11;)
                          end
                          local.get 1
                          i32.const 65535
                          i32.le_u
                          if  ;; label = @12
                            local.get 1
                            i32.const 31
                            i32.and
                            local.get 1
                            i32.const 4
                            i32.shr_u
                            i32.const 268435454
                            i32.and
                            i32.const 643760
                            i32.const 643120
                            local.get 1
                            i32.const 56320
                            i32.lt_u
                            select
                            i32.add
                            i32.load16_u
                            i32.const 2
                            i32.shl
                            i32.add
                            br 1 (;@11;)
                          end
                          i32.const 3596
                          local.get 1
                          i32.const 1114111
                          i32.gt_u
                          br_if 0 (;@11;)
                          drop
                          i32.const 13540
                          local.get 1
                          i32.const 919551
                          i32.gt_u
                          br_if 0 (;@11;)
                          drop
                          local.get 1
                          i32.const 31
                          i32.and
                          local.get 1
                          i32.const 4
                          i32.shr_u
                          i32.const 126
                          i32.and
                          i32.const 643120
                          i32.add
                          local.get 1
                          i32.const 10
                          i32.shr_u
                          i32.const 4194302
                          i32.and
                          i32.const 643120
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
                        i32.const 643120
                        i32.add
                        i32.load16_u
                        i32.const 3
                        i32.and
                        i32.const 1
                        i32.eq
                        local.set 0
                        br 9 (;@1;)
                      end
                      block (result i32)  ;; label = @10
                        local.get 1
                        i32.const 55295
                        i32.le_u
                        if  ;; label = @11
                          local.get 1
                          i32.const 31
                          i32.and
                          local.get 1
                          i32.const 4
                          i32.shr_u
                          i32.const 268435454
                          i32.and
                          i32.const 643120
                          i32.add
                          i32.load16_u
                          i32.const 2
                          i32.shl
                          i32.add
                          br 1 (;@10;)
                        end
                        local.get 1
                        i32.const 65535
                        i32.le_u
                        if  ;; label = @11
                          local.get 1
                          i32.const 31
                          i32.and
                          local.get 1
                          i32.const 4
                          i32.shr_u
                          i32.const 268435454
                          i32.and
                          i32.const 643760
                          i32.const 643120
                          local.get 1
                          i32.const 56320
                          i32.lt_u
                          select
                          i32.add
                          i32.load16_u
                          i32.const 2
                          i32.shl
                          i32.add
                          br 1 (;@10;)
                        end
                        i32.const 3596
                        local.get 1
                        i32.const 1114111
                        i32.gt_u
                        br_if 0 (;@10;)
                        drop
                        i32.const 13540
                        local.get 1
                        i32.const 919551
                        i32.gt_u
                        br_if 0 (;@10;)
                        drop
                        local.get 1
                        i32.const 31
                        i32.and
                        local.get 1
                        i32.const 4
                        i32.shr_u
                        i32.const 126
                        i32.and
                        i32.const 643120
                        i32.add
                        local.get 1
                        i32.const 10
                        i32.shr_u
                        i32.const 4194302
                        i32.and
                        i32.const 643120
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
                      i32.const 643120
                      i32.add
                      i32.load16_u
                      i32.const 3
                      i32.and
                      i32.const 2
                      i32.eq
                      local.set 0
                      br 8 (;@1;)
                    end
                    block (result i32)  ;; label = @9
                      block (result i32)  ;; label = @10
                        local.get 1
                        i32.const 55295
                        i32.le_u
                        if  ;; label = @11
                          local.get 1
                          i32.const 31
                          i32.and
                          local.get 1
                          i32.const 4
                          i32.shr_u
                          i32.const 268435454
                          i32.and
                          i32.const 643120
                          i32.add
                          i32.load16_u
                          i32.const 2
                          i32.shl
                          i32.add
                          br 1 (;@10;)
                        end
                        local.get 1
                        i32.const 65535
                        i32.le_u
                        if  ;; label = @11
                          local.get 1
                          i32.const 31
                          i32.and
                          local.get 1
                          i32.const 4
                          i32.shr_u
                          i32.const 268435454
                          i32.and
                          i32.const 643760
                          i32.const 643120
                          local.get 1
                          i32.const 56320
                          i32.lt_u
                          select
                          i32.add
                          i32.load16_u
                          i32.const 2
                          i32.shl
                          i32.add
                          br 1 (;@10;)
                        end
                        i32.const 3596
                        local.get 1
                        i32.const 1114111
                        i32.gt_u
                        br_if 0 (;@10;)
                        drop
                        i32.const 13540
                        local.get 1
                        i32.const 919551
                        i32.gt_u
                        br_if 0 (;@10;)
                        drop
                        local.get 1
                        i32.const 31
                        i32.and
                        local.get 1
                        i32.const 4
                        i32.shr_u
                        i32.const 126
                        i32.and
                        i32.const 643120
                        i32.add
                        local.get 1
                        i32.const 10
                        i32.shr_u
                        i32.const 4194302
                        i32.and
                        i32.const 643120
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
                      i32.const 643120
                      i32.add
                      i32.load16_u
                      local.tee 0
                      i32.const 8
                      i32.and
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        i32.const 96
                        i32.and
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.const 3
                      i32.shr_u
                      i32.const 8190
                      i32.and
                      i32.const 639024
                      i32.add
                      i32.load16_u
                      i32.const 7
                      i32.shr_u
                      i32.const 96
                      i32.and
                    end
                    i32.const 32
                    i32.eq
                    local.set 0
                    br 7 (;@1;)
                  end
                  block (result i32)  ;; label = @8
                    block (result i32)  ;; label = @9
                      local.get 1
                      i32.const 55295
                      i32.le_u
                      if  ;; label = @10
                        local.get 1
                        i32.const 31
                        i32.and
                        local.get 1
                        i32.const 4
                        i32.shr_u
                        i32.const 268435454
                        i32.and
                        i32.const 643120
                        i32.add
                        i32.load16_u
                        i32.const 2
                        i32.shl
                        i32.add
                        br 1 (;@9;)
                      end
                      local.get 1
                      i32.const 65535
                      i32.le_u
                      if  ;; label = @10
                        local.get 1
                        i32.const 31
                        i32.and
                        local.get 1
                        i32.const 4
                        i32.shr_u
                        i32.const 268435454
                        i32.and
                        i32.const 643760
                        i32.const 643120
                        local.get 1
                        i32.const 56320
                        i32.lt_u
                        select
                        i32.add
                        i32.load16_u
                        i32.const 2
                        i32.shl
                        i32.add
                        br 1 (;@9;)
                      end
                      i32.const 3596
                      local.get 1
                      i32.const 1114111
                      i32.gt_u
                      br_if 0 (;@9;)
                      drop
                      i32.const 13540
                      local.get 1
                      i32.const 919551
                      i32.gt_u
                      br_if 0 (;@9;)
                      drop
                      local.get 1
                      i32.const 31
                      i32.and
                      local.get 1
                      i32.const 4
                      i32.shr_u
                      i32.const 126
                      i32.and
                      i32.const 643120
                      i32.add
                      local.get 1
                      i32.const 10
                      i32.shr_u
                      i32.const 4194302
                      i32.and
                      i32.const 643120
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
                    i32.const 643120
                    i32.add
                    i32.load16_u
                    local.tee 0
                    i32.const 8
                    i32.and
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.const 240
                      i32.and
                      i32.const 4
                      i32.shr_u
                      br 1 (;@8;)
                    end
                    local.get 0
                    i32.const 3
                    i32.shr_u
                    i32.const 8190
                    i32.and
                    i32.const 639024
                    i32.add
                    i32.load16_u
                    i32.const 11
                    i32.shr_u
                  end
                  i32.const 1
                  i32.and
                  local.set 0
                  br 6 (;@1;)
                end
                block (result i32)  ;; label = @7
                  local.get 1
                  i32.const 55295
                  i32.le_u
                  if  ;; label = @8
                    local.get 1
                    i32.const 31
                    i32.and
                    local.get 1
                    i32.const 4
                    i32.shr_u
                    i32.const 268435454
                    i32.and
                    i32.const 643120
                    i32.add
                    i32.load16_u
                    i32.const 2
                    i32.shl
                    i32.add
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.const 65535
                  i32.le_u
                  if  ;; label = @8
                    local.get 1
                    i32.const 31
                    i32.and
                    local.get 1
                    i32.const 4
                    i32.shr_u
                    i32.const 268435454
                    i32.and
                    i32.const 643760
                    i32.const 643120
                    local.get 1
                    i32.const 56320
                    i32.lt_u
                    select
                    i32.add
                    i32.load16_u
                    i32.const 2
                    i32.shl
                    i32.add
                    br 1 (;@7;)
                  end
                  i32.const 3596
                  local.get 1
                  i32.const 1114111
                  i32.gt_u
                  br_if 0 (;@7;)
                  drop
                  i32.const 13540
                  local.get 1
                  i32.const 919551
                  i32.gt_u
                  br_if 0 (;@7;)
                  drop
                  local.get 1
                  i32.const 31
                  i32.and
                  local.get 1
                  i32.const 4
                  i32.shr_u
                  i32.const 126
                  i32.and
                  i32.const 643120
                  i32.add
                  local.get 1
                  i32.const 10
                  i32.shr_u
                  i32.const 4194302
                  i32.and
                  i32.const 643120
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
                i32.const 643120
                i32.add
                i32.load8_u
                i32.const 3
                i32.and
                i32.const 0
                i32.ne
                local.set 0
                br 5 (;@1;)
              end
              block (result i32)  ;; label = @6
                local.get 1
                i32.const 55295
                i32.le_u
                if  ;; label = @7
                  local.get 1
                  i32.const 31
                  i32.and
                  local.get 1
                  i32.const 4
                  i32.shr_u
                  i32.const 268435454
                  i32.and
                  i32.const 643120
                  i32.add
                  i32.load16_u
                  i32.const 2
                  i32.shl
                  i32.add
                  br 1 (;@6;)
                end
                local.get 1
                i32.const 65535
                i32.le_u
                if  ;; label = @7
                  local.get 1
                  i32.const 31
                  i32.and
                  local.get 1
                  i32.const 4
                  i32.shr_u
                  i32.const 268435454
                  i32.and
                  i32.const 643760
                  i32.const 643120
                  local.get 1
                  i32.const 56320
                  i32.lt_u
                  select
                  i32.add
                  i32.load16_u
                  i32.const 2
                  i32.shl
                  i32.add
                  br 1 (;@6;)
                end
                i32.const 3596
                local.get 1
                i32.const 1114111
                i32.gt_u
                br_if 0 (;@6;)
                drop
                i32.const 13540
                local.get 1
                i32.const 919551
                i32.gt_u
                br_if 0 (;@6;)
                drop
                local.get 1
                i32.const 31
                i32.and
                local.get 1
                i32.const 4
                i32.shr_u
                i32.const 126
                i32.and
                i32.const 643120
                i32.add
                local.get 1
                i32.const 10
                i32.shr_u
                i32.const 4194302
                i32.and
                i32.const 643120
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
              i32.const 643120
              i32.add
              i32.load16_u
              i32.const 2
              i32.shr_u
              i32.const 1
              i32.and
              local.set 0
              br 4 (;@1;)
            end
            local.get 1
            local.get 3
            i32.const 12
            i32.add
            call $fn_4930
            i32.const -1
            i32.xor
            i32.const 31
            i32.shr_u
            local.set 0
            br 3 (;@1;)
          end
          local.get 1
          i32.const 0
          i32.const 0
          local.get 3
          i32.const 12
          i32.add
          i32.const 1
          i32.const 1
          call $fn_1702
          i32.const -1
          i32.xor
          i32.const 31
          i32.shr_u
          local.set 0
          br 2 (;@1;)
        end
        local.get 1
        i32.const 0
        i32.const 0
        local.get 3
        i32.const 12
        i32.add
        i32.const 1
        i32.const 0
        call $fn_1702
        i32.const -1
        i32.xor
        i32.const 31
        i32.shr_u
        local.set 0
        br 1 (;@1;)
      end
      i32.const 1
      local.set 0
      local.get 1
      local.get 3
      i32.const 12
      i32.add
      local.tee 2
      call $fn_4930
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 1
      i32.const 0
      i32.const 0
      local.get 2
      i32.const 1
      i32.const 1
      call $fn_1702
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 1
      i32.const 0
      i32.const 0
      local.get 2
      i32.const 1
      i32.const 0
      call $fn_1702
      i32.const -1
      i32.xor
      i32.const 31
      i32.shr_u
      local.set 0
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 0
    i32.extend8_s)
  ;; Function 8787
  ;; Initial table slot: 4032
  (func $fn_8787 (type 5) (param i32 i32 i32) (result i32)
    block (result i32)  ;; label = @1
      local.get 1
      i32.const 55295
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.const 31
        i32.and
        local.get 1
        i32.const 4
        i32.shr_u
        i32.const 268435454
        i32.and
        i32.const 672992
        i32.add
        i32.load16_u
        i32.const 2
        i32.shl
        i32.add
        br 1 (;@1;)
      end
      local.get 1
      i32.const 65535
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.const 31
        i32.and
        local.get 1
        i32.const 4
        i32.shr_u
        i32.const 268435454
        i32.and
        i32.const 673632
        i32.const 672992
        local.get 1
        i32.const 56320
        i32.lt_u
        select
        i32.add
        i32.load16_u
        i32.const 2
        i32.shl
        i32.add
        br 1 (;@1;)
      end
      i32.const 3796
      local.get 1
      i32.const 1114111
      i32.gt_u
      br_if 0 (;@1;)
      drop
      local.get 1
      i32.const 31
      i32.and
      local.get 1
      i32.const 4
      i32.shr_u
      i32.const 126
      i32.and
      i32.const 672992
      i32.add
      local.get 1
      i32.const 10
      i32.shr_u
      i32.const 4194302
      i32.and
      i32.const 672992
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
    i32.const 672992
    i32.add
    i32.load16_u
    i32.const 10
    i32.shr_u
    i32.const 1
    i32.and)
  ;; Function 8788
  ;; Initial table slot: 4031
  (func $fn_8788 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    i32.const 0
    local.set 0
    local.get 2
    i32.const 0
    i32.store offset=12
    local.get 2
    i32.const 12
    i32.add
    call $fn_1982
    local.set 3
    local.get 2
    i32.load offset=12
    i32.const 0
    i32.le_s
    if  ;; label = @1
      i32.const 1
      local.set 0
      local.get 1
      i32.const -1024
      i32.and
      i32.const 55296
      i32.ne
      if (result i32)  ;; label = @2
        local.get 3
        i32.load offset=32
        local.tee 0
        i32.load offset=4
        block (result i32)  ;; label = @3
          local.get 1
          i32.const 65535
          i32.le_u
          if  ;; label = @4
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
            br 1 (;@3;)
          end
          local.get 1
          i32.const 1114111
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.load offset=16
            local.get 1
            i32.le_s
            if  ;; label = @5
              local.get 0
              i32.load offset=12
              i32.const 2
              i32.sub
              br 2 (;@3;)
            end
            local.get 0
            local.get 1
            call $fn_359
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=12
          i32.const 1
          i32.sub
        end
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
      else
        i32.const 1
      end
      i32.const 65535
      i32.and
      local.tee 0
      local.get 3
      i32.load16_u offset=14
      i32.ge_u
      local.get 0
      local.get 3
      i32.load16_u offset=26
      i32.lt_u
      i32.and
      local.set 0
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 8789
  ;; Initial table slot: 4030
  (func $fn_8789 (type 5) (param i32 i32 i32) (result i32)
    block (result i32)  ;; label = @1
      local.get 1
      i32.const 55295
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.const 31
        i32.and
        local.get 1
        i32.const 4
        i32.shr_u
        i32.const 268435454
        i32.and
        i32.const 672992
        i32.add
        i32.load16_u
        i32.const 2
        i32.shl
        i32.add
        br 1 (;@1;)
      end
      local.get 1
      i32.const 65535
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.const 31
        i32.and
        local.get 1
        i32.const 4
        i32.shr_u
        i32.const 268435454
        i32.and
        i32.const 673632
        i32.const 672992
        local.get 1
        i32.const 56320
        i32.lt_u
        select
        i32.add
        i32.load16_u
        i32.const 2
        i32.shl
        i32.add
        br 1 (;@1;)
      end
      i32.const 3796
      local.get 1
      i32.const 1114111
      i32.gt_u
      br_if 0 (;@1;)
      drop
      local.get 1
      i32.const 31
      i32.and
      local.get 1
      i32.const 4
      i32.shr_u
      i32.const 126
      i32.and
      i32.const 672992
      i32.add
      local.get 1
      i32.const 10
      i32.shr_u
      i32.const 4194302
      i32.and
      i32.const 672992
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
    i32.const 672992
    i32.add
    i32.load16_u
    i32.const 12
    i32.shr_u
    i32.const 1
    i32.and)
  ;; Function 8790
  ;; Initial table slot: 161
  (func $fn_8790 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      local.get 1
      i32.load
      local.tee 16
      i16x8.splat
      local.get 16
      i32.const 16
      i32.shr_u
      local.tee 15
      i16x8.replace_lane 1
      v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
      v128.and
      local.tee 4
      v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
      i16x8.gt_u
      i32x4.extend_low_i16x8_s
      v128.bitselect
      local.get 16
      i32.const 16
      i32.shl
      i32x4.splat
      local.get 16
      i32x4.replace_lane 1
      v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
      v128.and
      v128.or
      local.get 16
      i32.const 32767
      i32.and
      f32.convert_i32_u
      f32x4.splat
      local.get 15
      i32.const 32767
      i32.and
      f32.convert_i32_u
      f32x4.replace_lane 1
      v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
      f32x4.mul
      local.get 16
      i32x4.splat
      local.get 15
      i32x4.replace_lane 1
      i32.const 13
      i32x4.shl
      v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
      v128.and
      v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
      i32x4.add
      local.get 4
      v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
      i16x8.lt_u
      i32x4.extend_low_i16x8_s
      v128.bitselect
      v128.or
      v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      local.get 1
      local.get 2
      i32.add
      local.tee 16
      i32.load
      local.tee 15
      i16x8.splat
      local.get 15
      i32.const 16
      i32.shr_u
      local.tee 17
      i16x8.replace_lane 1
      v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
      v128.and
      local.tee 4
      v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
      i16x8.gt_u
      i32x4.extend_low_i16x8_s
      v128.bitselect
      local.get 15
      i32.const 16
      i32.shl
      i32x4.splat
      local.get 15
      i32x4.replace_lane 1
      v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
      v128.and
      v128.or
      local.get 15
      i32.const 32767
      i32.and
      f32.convert_i32_u
      f32x4.splat
      local.get 17
      i32.const 32767
      i32.and
      f32.convert_i32_u
      f32x4.replace_lane 1
      v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
      f32x4.mul
      local.get 15
      i32x4.splat
      local.get 17
      i32x4.replace_lane 1
      i32.const 13
      i32x4.shl
      v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
      v128.and
      v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
      i32x4.add
      local.get 4
      v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
      i16x8.lt_u
      i32x4.extend_low_i16x8_s
      v128.bitselect
      v128.or
      f32x4.add
      local.set 4
      i32.const 0
      local.set 15
      block  ;; label = @2
        local.get 3
        i32.const 4
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 1
        i32.const 4
        i32.add
        local.tee 2
        i32.add
        local.tee 17
        local.get 3
        i32.const 3
        i32.shl
        local.tee 19
        i32.add
        i32.lt_u
        local.get 17
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.tee 18
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 2
        local.get 18
        i32.lt_u
        local.get 0
        local.get 2
        local.get 19
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 16
        i32.const 4
        i32.add
        local.set 17
        local.get 2
        local.set 19
        local.get 4
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
        local.set 6
        local.get 4
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 4 5 6 7
        local.set 4
        local.get 16
        local.get 3
        i32.const 2147483644
        i32.and
        local.tee 15
        i32.const 3
        i32.shl
        local.tee 2
        i32.add
        local.set 16
        local.get 1
        local.get 2
        i32.add
        local.set 1
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 19
          local.get 2
          i32.const 3
          i32.shl
          local.tee 18
          i32.add
          local.tee 20
          v128.load align=4
          local.tee 11
          local.get 20
          v128.load offset=16 align=4
          local.tee 12
          i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
          local.tee 5
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 4
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 5
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 5
          i32.const 3
          i32x4.shr_u
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 4
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 17
          local.get 18
          i32.add
          local.tee 18
          v128.load align=4
          local.tee 13
          local.get 18
          v128.load offset=16 align=4
          local.tee 14
          i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
          local.tee 8
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 4
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 8
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 8
          i32.const 3
          i32x4.shr_u
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 4
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          local.tee 4
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 11
          local.get 12
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          local.tee 10
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 7
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 10
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 7
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 10
          i32.const 3
          i32x4.shr_u
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 7
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 7
          local.get 7
          f32x4.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 13
          local.get 14
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          local.tee 7
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 9
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 7
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 9
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 7
          i32.const 3
          i32x4.shr_u
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 9
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 9
          f32x4.add
          local.get 9
          f32x4.add
          f32x4.add
          local.get 4
          f32x4.add
          v128.const i32x4 0x3e000000 0x3e000000 0x3e000000 0x3e000000
          f32x4.mul
          local.tee 9
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          local.get 6
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 11
          local.get 12
          i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 6
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 5
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 6
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 5
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 6
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 13
          local.get 14
          i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 6
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 8
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 6
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 8
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 6
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          local.tee 6
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 11
          local.get 12
          i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 5
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 10
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 5
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 10
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 5
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 5
          local.get 5
          f32x4.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 13
          local.get 14
          i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 5
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 7
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 5
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 7
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 5
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 5
          f32x4.add
          local.get 5
          f32x4.add
          f32x4.add
          local.get 6
          f32x4.add
          v128.const i32x4 0x3e000000 0x3e000000 0x3e000000 0x3e000000
          f32x4.mul
          local.tee 5
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
          v128.and
          v128.or
          local.get 5
          f32x4.abs
          v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
          i32x4.min_u
          local.tee 5
          v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.pmax
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.and
          local.tee 8
          i32.const 13
          i32x4.shr_u
          local.get 5
          local.get 8
          f32x4.add
          i32x4.add
          v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
          i32x4.add
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          v128.or
          local.get 9
          f32x4.abs
          v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
          i32x4.min_u
          local.tee 5
          v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.pmax
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.and
          local.tee 8
          i32.const 13
          i32x4.shr_u
          local.get 5
          local.get 8
          f32x4.add
          i32x4.add
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x08000000 0x08000000 0x08000000 0x08000000
          i32x4.add
          v128.or
          v128.store align=4
          local.get 2
          i32.const 4
          i32.add
          local.tee 2
          local.get 15
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 15
        i32.eq
        br_if 1 (;@1;)
        local.get 6
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 2 3 12 13 14 15 0 1 2 3 0 1 2 3
        local.get 4
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 2 3 12 13 14 15 0 1 2 3 0 1 2 3
        i8x16.shuffle 4 5 6 7 20 21 22 23 0 1 2 3 0 1 2 3
        local.set 4
      end
      loop  ;; label = @2
        local.get 0
        local.get 15
        i32.const 2
        i32.shl
        i32.add
        local.get 4
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 1
        i32.load offset=4
        local.tee 2
        i32x4.splat
        local.tee 4
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 6
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 2
        i32.const 16
        i32.shl
        i32x4.splat
        local.get 2
        i32x4.replace_lane 1
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 4
        i16x8.extract_lane_u 0
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 4
        i16x8.extract_lane_u 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 4
        local.get 2
        i32.const 16
        i32.shr_u
        i32x4.replace_lane 1
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
        v128.and
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 6
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        local.tee 4
        local.get 4
        f32x4.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 16
        i32.load offset=4
        local.tee 2
        i32x4.splat
        local.tee 4
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 6
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 2
        i32.const 16
        i32.shl
        i32x4.splat
        local.get 2
        i32x4.replace_lane 1
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 4
        i16x8.extract_lane_u 0
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 4
        i16x8.extract_lane_u 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 2
        i32.const 13
        i32.shl
        i32x4.splat
        local.get 2
        i32.const 3
        i32.shr_u
        i32x4.replace_lane 1
        v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
        v128.and
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 6
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        local.tee 4
        f32x4.add
        local.get 4
        f32x4.add
        f32x4.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 1
        i32.load offset=8
        local.tee 2
        i16x8.splat
        local.get 2
        i32.const 16
        i32.shr_u
        local.tee 17
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 4
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 2
        i32.const 16
        i32.shl
        i32x4.splat
        local.get 2
        i32x4.replace_lane 1
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 2
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 17
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 2
        i32x4.splat
        local.get 17
        i32x4.replace_lane 1
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
        v128.and
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 4
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 16
        i32.load offset=8
        local.tee 2
        i16x8.splat
        local.get 2
        i32.const 16
        i32.shr_u
        local.tee 17
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 4
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 2
        i32.const 16
        i32.shl
        i32x4.splat
        local.get 2
        i32x4.replace_lane 1
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 2
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 17
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 2
        i32x4.splat
        local.get 17
        i32x4.replace_lane 1
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
        v128.and
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 4
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        f32x4.add
        local.tee 4
        f32x4.add
        v128.const i32x4 0x3e000000 0x3e000000 0x3e000000 0x3e000000
        f32x4.mul
        local.tee 6
        i32x4.extract_lane 1
        i32.const -2147483648
        i32.and
        local.get 6
        i32x4.extract_lane 0
        i32.const 16
        i32.shr_u
        i32.const 32768
        i32.and
        i32.or
        local.get 6
        f32x4.abs
        v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
        i32x4.min_u
        local.tee 6
        v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
        f32x4.mul
        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
        f32x4.pmax
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.and
        local.tee 5
        i32.const 13
        i32x4.shr_u
        local.get 6
        local.get 5
        f32x4.add
        i32x4.add
        v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
        i32x4.add
        local.tee 6
        i32x4.extract_lane 0
        i32.const 65535
        i32.and
        i32.or
        local.get 6
        i32x4.extract_lane 1
        i32.const 16
        i32.shl
        i32.or
        i32.store
        local.get 16
        i32.const 8
        i32.add
        local.set 16
        local.get 1
        i32.const 8
        i32.add
        local.set 1
        local.get 15
        i32.const 1
        i32.add
        local.tee 15
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8791
  ;; Initial table slot: 4029
  (func $fn_8791 (type 5) (param i32 i32 i32) (result i32)
    block (result i32)  ;; label = @1
      local.get 1
      i32.const 55295
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.const 31
        i32.and
        local.get 1
        i32.const 4
        i32.shr_u
        i32.const 268435454
        i32.and
        i32.const 672992
        i32.add
        i32.load16_u
        i32.const 2
        i32.shl
        i32.add
        br 1 (;@1;)
      end
      local.get 1
      i32.const 65535
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.const 31
        i32.and
        local.get 1
        i32.const 4
        i32.shr_u
        i32.const 268435454
        i32.and
        i32.const 673632
        i32.const 672992
        local.get 1
        i32.const 56320
        i32.lt_u
        select
        i32.add
        i32.load16_u
        i32.const 2
        i32.shl
        i32.add
        br 1 (;@1;)
      end
      i32.const 3796
      local.get 1
      i32.const 1114111
      i32.gt_u
      br_if 0 (;@1;)
      drop
      local.get 1
      i32.const 31
      i32.and
      local.get 1
      i32.const 4
      i32.shr_u
      i32.const 126
      i32.and
      i32.const 672992
      i32.add
      local.get 1
      i32.const 10
      i32.shr_u
      i32.const 4194302
      i32.and
      i32.const 672992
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
    i32.const 672992
    i32.add
    i32.load16_u
    i32.const 11
    i32.shr_u
    i32.const 1
    i32.and)
  ;; Function 8792
  ;; Public source: defaultContains(BinaryProperty const&, int, UProperty) | third_party/externals/icu/source/common/uprops.cpp | match: exact
  ;; Initial table slot: 4028
  (func $fn_8792 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    local.get 0
    i32.load
    call $fn_2003
    local.get 0
    i32.load offset=4
    i32.and
    i32.const 0
    i32.ne)
  ;; Function 8793
  ;; Initial table slot: 4027
  (func $fn_8793 (type 19) (result i32)
    i32.const 1857040
    i32.load
    call $fn_507
    i32.const 1857040
    i32.const 0
    i32.store
    i32.const 1857008
    i32.load
    call $fn_214
    i32.const 1857008
    i32.const 0
    i32.store
    i32.const 1857012
    i32.load
    call $fn_214
    i32.const 1857012
    i32.const 0
    i32.store
    i32.const 1857016
    i32.load
    call $fn_214
    i32.const 1857020
    i32.const 0
    i32.store
    i32.const 1857016
    i32.const 0
    i32.store
    i32.const 1857024
    i32.const 0
    i32.store
    i32.const 1857028
    i32.const 0
    i32.store
    i32.const 1857032
    i32.const 0
    i32.atomic.store
    i32.const 1)
  ;; Function 8794
  ;; Public source: (anonymous namespace)::ulayout_isAcceptable(void*, char const*, char const*, UDataInfo const*) | third_party/externals/icu/source/common/uprops.cpp | match: exact
  ;; Initial table slot: 4026
  (func $fn_8794 (type 8) (param i32 i32 i32 i32) (result i32)
    i32.const 0
    local.set 0
    block  ;; label = @1
      local.get 3
      i32.load16_u
      i32.const 20
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=4
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=5
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=8
      i32.const 76
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=9
      i32.const 97
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=10
      i32.const 121
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=11
      i32.const 111
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=12
      i32.const 1
      i32.eq
      local.set 0
    end
    local.get 0)
  ;; Function 8795
  ;; Public source: u_hasBinaryProperty | third_party/externals/icu/source/common/uprops.cpp | match: exact
  ;; Initial table slot: 4397
  (func $fn_8795 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 1
    i32.const 75
    i32.le_u
    if (result i32)  ;; label = @1
      local.get 1
      i32.const 12
      i32.mul
      i32.const 1819248
      i32.add
      local.tee 2
      local.get 0
      local.get 1
      local.get 2
      i32.load offset=8
      call_indirect (type 5)
    else
      i32.const 0
    end)
  ;; Function 8796
  ;; Initial table slot: 160
  (func $fn_8796 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      local.get 1
      i32.load
      local.tee 22
      i16x8.splat
      local.get 22
      i32.const 16
      i32.shr_u
      local.tee 20
      i16x8.replace_lane 1
      v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
      v128.and
      local.tee 4
      v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
      i16x8.gt_u
      i32x4.extend_low_i16x8_s
      v128.bitselect
      local.get 22
      i32.const 16
      i32.shl
      i32x4.splat
      local.get 22
      i32x4.replace_lane 1
      v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
      v128.and
      v128.or
      local.get 22
      i32.const 32767
      i32.and
      f32.convert_i32_u
      f32x4.splat
      local.get 20
      i32.const 32767
      i32.and
      f32.convert_i32_u
      f32x4.replace_lane 1
      v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
      f32x4.mul
      local.get 22
      i32x4.splat
      local.get 20
      i32x4.replace_lane 1
      i32.const 13
      i32x4.shl
      v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
      v128.and
      v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
      i32x4.add
      local.get 4
      v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
      i16x8.lt_u
      i32x4.extend_low_i16x8_s
      v128.bitselect
      v128.or
      v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      local.get 1
      local.get 2
      i32.add
      local.tee 22
      i32.load
      local.tee 20
      i16x8.splat
      local.get 20
      i32.const 16
      i32.shr_u
      local.tee 21
      i16x8.replace_lane 1
      v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
      v128.and
      local.tee 4
      v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
      i16x8.gt_u
      i32x4.extend_low_i16x8_s
      v128.bitselect
      local.get 20
      i32.const 16
      i32.shl
      i32x4.splat
      local.get 20
      i32x4.replace_lane 1
      v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
      v128.and
      v128.or
      local.get 20
      i32.const 32767
      i32.and
      f32.convert_i32_u
      f32x4.splat
      local.get 21
      i32.const 32767
      i32.and
      f32.convert_i32_u
      f32x4.replace_lane 1
      v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
      f32x4.mul
      local.get 20
      i32x4.splat
      local.get 21
      i32x4.replace_lane 1
      i32.const 13
      i32x4.shl
      v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
      v128.and
      v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
      i32x4.add
      local.get 4
      v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
      i16x8.lt_u
      i32x4.extend_low_i16x8_s
      v128.bitselect
      v128.or
      local.tee 4
      f32x4.add
      local.get 4
      f32x4.add
      v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      local.get 2
      local.get 22
      i32.add
      local.tee 20
      i32.load
      local.tee 21
      i16x8.splat
      local.get 21
      i32.const 16
      i32.shr_u
      local.tee 19
      i16x8.replace_lane 1
      v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
      v128.and
      local.tee 4
      v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
      i16x8.gt_u
      i32x4.extend_low_i16x8_s
      v128.bitselect
      local.get 21
      i32.const 16
      i32.shl
      i32x4.splat
      local.get 21
      i32x4.replace_lane 1
      v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
      v128.and
      v128.or
      local.get 21
      i32.const 32767
      i32.and
      f32.convert_i32_u
      f32x4.splat
      local.get 19
      i32.const 32767
      i32.and
      f32.convert_i32_u
      f32x4.replace_lane 1
      v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
      f32x4.mul
      local.get 21
      i32x4.splat
      local.get 19
      i32x4.replace_lane 1
      i32.const 13
      i32x4.shl
      v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
      v128.and
      v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
      i32x4.add
      local.get 4
      v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
      i16x8.lt_u
      i32x4.extend_low_i16x8_s
      v128.bitselect
      v128.or
      f32x4.add
      local.set 4
      i32.const 0
      local.set 21
      block  ;; label = @2
        local.get 3
        i32.const 4
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.const 4
        i32.add
        local.tee 19
        local.get 3
        i32.const 3
        i32.shl
        local.tee 25
        i32.add
        local.tee 26
        local.get 2
        i32.const 1
        i32.shl
        local.tee 23
        i32.add
        i32.lt_u
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.tee 24
        local.get 19
        local.get 23
        i32.add
        i32.gt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 19
        i32.add
        local.tee 2
        local.get 25
        i32.add
        i32.lt_u
        local.get 2
        local.get 24
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 26
        i32.lt_u
        local.get 19
        local.get 24
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 20
        i32.const 4
        i32.add
        local.set 24
        local.get 22
        i32.const 4
        i32.add
        local.set 25
        local.get 19
        local.set 26
        local.get 4
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
        local.set 5
        local.get 4
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 4 5 6 7
        local.set 4
        local.get 22
        local.get 3
        i32.const 2147483644
        i32.and
        local.tee 21
        i32.const 3
        i32.shl
        local.tee 2
        i32.add
        local.set 22
        local.get 2
        local.get 20
        i32.add
        local.set 20
        local.get 1
        local.get 2
        i32.add
        local.set 1
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 26
          local.get 2
          i32.const 3
          i32.shl
          local.tee 19
          i32.add
          local.tee 23
          v128.load align=4
          local.tee 13
          local.get 23
          v128.load offset=16 align=4
          local.tee 14
          i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
          local.tee 6
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 4
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 6
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 6
          i32.const 3
          i32x4.shr_u
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 4
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 19
          local.get 25
          i32.add
          local.tee 23
          v128.load align=4
          local.tee 15
          local.get 23
          v128.load offset=16 align=4
          local.tee 16
          i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
          local.tee 8
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 4
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 8
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 8
          i32.const 3
          i32x4.shr_u
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 4
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 4
          f32x4.add
          local.get 4
          f32x4.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 19
          local.get 24
          i32.add
          local.tee 19
          v128.load align=4
          local.tee 17
          local.get 19
          v128.load offset=16 align=4
          local.tee 18
          i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
          local.tee 11
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 4
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 11
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 11
          i32.const 3
          i32x4.shr_u
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 4
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          local.tee 4
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 13
          local.get 14
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          local.tee 12
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 9
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 12
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 9
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 12
          i32.const 3
          i32x4.shr_u
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 9
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 15
          local.get 16
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          local.tee 9
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 7
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 9
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 7
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 9
          i32.const 3
          i32x4.shr_u
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 7
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 7
          f32x4.add
          local.get 7
          f32x4.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 17
          local.get 18
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          local.tee 7
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 10
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 7
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 10
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 7
          i32.const 3
          i32x4.shr_u
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 10
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          local.tee 10
          local.get 10
          f32x4.add
          f32x4.add
          local.get 4
          f32x4.add
          v128.const i32x4 0x3d800000 0x3d800000 0x3d800000 0x3d800000
          f32x4.mul
          local.tee 10
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          local.get 5
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 13
          local.get 14
          i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 5
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 6
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 5
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 6
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 5
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 15
          local.get 16
          i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 5
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 8
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 5
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 8
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 5
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 5
          f32x4.add
          local.get 5
          f32x4.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 17
          local.get 18
          i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 5
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 11
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 5
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 11
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 5
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          local.tee 5
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 13
          local.get 14
          i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 6
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 12
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 6
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 12
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 6
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 15
          local.get 16
          i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 6
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 9
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 6
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 9
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 6
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 6
          f32x4.add
          local.get 6
          f32x4.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 17
          local.get 18
          i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 6
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 7
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 6
          i32x4.extend_low_i16x8_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 7
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
          v128.and
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 6
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          local.tee 6
          local.get 6
          f32x4.add
          f32x4.add
          local.get 5
          f32x4.add
          v128.const i32x4 0x3d800000 0x3d800000 0x3d800000 0x3d800000
          f32x4.mul
          local.tee 6
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
          v128.and
          v128.or
          local.get 6
          f32x4.abs
          v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
          i32x4.min_u
          local.tee 6
          v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.pmax
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.and
          local.tee 8
          i32.const 13
          i32x4.shr_u
          local.get 6
          local.get 8
          f32x4.add
          i32x4.add
          v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
          i32x4.add
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          v128.or
          local.get 10
          f32x4.abs
          v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
          i32x4.min_u
          local.tee 6
          v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.pmax
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.and
          local.tee 8
          i32.const 13
          i32x4.shr_u
          local.get 6
          local.get 8
          f32x4.add
          i32x4.add
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x08000000 0x08000000 0x08000000 0x08000000
          i32x4.add
          v128.or
          v128.store align=4
          local.get 2
          i32.const 4
          i32.add
          local.tee 2
          local.get 21
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 21
        i32.eq
        br_if 1 (;@1;)
        local.get 5
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 2 3 12 13 14 15 0 1 2 3 0 1 2 3
        local.get 4
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 2 3 12 13 14 15 0 1 2 3 0 1 2 3
        i8x16.shuffle 4 5 6 7 20 21 22 23 0 1 2 3 0 1 2 3
        local.set 4
      end
      loop  ;; label = @2
        local.get 0
        local.get 21
        i32.const 2
        i32.shl
        i32.add
        local.get 4
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 1
        i32.load offset=4
        local.tee 2
        i32x4.splat
        local.tee 4
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 2
        i32.const 16
        i32.shl
        i32x4.splat
        local.get 2
        i32x4.replace_lane 1
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 4
        i16x8.extract_lane_u 0
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 4
        i16x8.extract_lane_u 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 4
        local.get 2
        i32.const 16
        i32.shr_u
        i32x4.replace_lane 1
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
        v128.and
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 5
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 22
        i32.load offset=4
        local.tee 2
        i32x4.splat
        local.tee 4
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 2
        i32.const 16
        i32.shl
        i32x4.splat
        local.get 2
        i32x4.replace_lane 1
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 4
        i16x8.extract_lane_u 0
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 4
        i16x8.extract_lane_u 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 4
        local.get 2
        i32.const 16
        i32.shr_u
        i32x4.replace_lane 1
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
        v128.and
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 5
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        local.tee 4
        f32x4.add
        local.get 4
        f32x4.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 20
        i32.load offset=4
        local.tee 2
        i32x4.splat
        local.tee 4
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 2
        i32.const 16
        i32.shl
        i32x4.splat
        local.get 2
        i32x4.replace_lane 1
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 4
        i16x8.extract_lane_u 0
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 4
        i16x8.extract_lane_u 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 2
        i32.const 13
        i32.shl
        i32x4.splat
        local.get 2
        i32.const 3
        i32.shr_u
        i32x4.replace_lane 1
        v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
        v128.and
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 5
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        f32x4.add
        local.tee 4
        local.get 4
        f32x4.add
        f32x4.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 1
        i32.load offset=8
        local.tee 2
        i16x8.splat
        local.get 2
        i32.const 16
        i32.shr_u
        local.tee 19
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 4
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 2
        i32.const 16
        i32.shl
        i32x4.splat
        local.get 2
        i32x4.replace_lane 1
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 2
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 19
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 2
        i32x4.splat
        local.get 19
        i32x4.replace_lane 1
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
        v128.and
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 4
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 22
        i32.load offset=8
        local.tee 2
        i16x8.splat
        local.get 2
        i32.const 16
        i32.shr_u
        local.tee 19
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 4
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 2
        i32.const 16
        i32.shl
        i32x4.splat
        local.get 2
        i32x4.replace_lane 1
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 2
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 19
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 2
        i32x4.splat
        local.get 19
        i32x4.replace_lane 1
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
        v128.and
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 4
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        local.tee 4
        f32x4.add
        local.get 4
        f32x4.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 20
        i32.load offset=8
        local.tee 2
        i16x8.splat
        local.get 2
        i32.const 16
        i32.shr_u
        local.tee 19
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 4
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 2
        i32.const 16
        i32.shl
        i32x4.splat
        local.get 2
        i32x4.replace_lane 1
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 2
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 19
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 2
        i32x4.splat
        local.get 19
        i32x4.replace_lane 1
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x0fffe000 0x0fffe000 0x0fffe000 0x0fffe000
        v128.and
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 4
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        f32x4.add
        local.tee 4
        f32x4.add
        v128.const i32x4 0x3d800000 0x3d800000 0x3d800000 0x3d800000
        f32x4.mul
        local.tee 5
        i32x4.extract_lane 1
        i32.const -2147483648
        i32.and
        local.get 5
        i32x4.extract_lane 0
        i32.const 16
        i32.shr_u
        i32.const 32768
        i32.and
        i32.or
        local.get 5
        f32x4.abs
        v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
        i32x4.min_u
        local.tee 5
        v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
        f32x4.mul
        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
        f32x4.pmax
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.and
        local.tee 6
        i32.const 13
        i32x4.shr_u
        local.get 5
        local.get 6
        f32x4.add
        i32x4.add
        v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
        i32x4.add
        local.tee 5
        i32x4.extract_lane 0
        i32.const 65535
        i32.and
        i32.or
        local.get 5
        i32x4.extract_lane 1
        i32.const 16
        i32.shl
        i32.or
        i32.store
        local.get 20
        i32.const 8
        i32.add
        local.set 20
        local.get 22
        i32.const 8
        i32.add
        local.set 22
        local.get 1
        i32.const 8
        i32.add
        local.set 1
        local.get 21
        i32.const 1
        i32.add
        local.tee 21
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8797
  ;; Initial table slot: 4024
  (func $fn_8797 (type 33) (param i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 3
    local.set 11
    local.get 4
    local.set 10
    local.get 8
    local.set 12
    i32.const 0
    local.set 2
    i32.const 0
    local.set 0
    i32.const 0
    local.set 4
    global.get 0
    i32.const 16
    i32.sub
    local.tee 13
    global.set 0
    i32.const 637776
    i32.const 637392
    local.get 1
    local.tee 8
    i32.const 7
    i32.and
    select
    local.set 16
    local.get 1
    i32.const 16384
    i32.and
    local.set 14
    block  ;; label = @1
      block  ;; label = @2
        loop  ;; label = @3
          i32.const 0
          local.set 1
          local.get 2
          local.get 6
          i32.lt_s
          if  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block (result i32)  ;; label = @8
                    local.get 5
                    local.get 2
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.load16_u
                    local.tee 3
                    i32.const 382
                    i32.le_u
                    if  ;; label = @9
                      local.get 3
                      local.get 16
                      i32.add
                      i32.load8_u
                      local.tee 1
                      i32.const 128
                      i32.eq
                      br_if 3 (;@6;)
                      local.get 2
                      i32.const 1
                      i32.add
                      local.set 2
                      local.get 1
                      i32.eqz
                      br_if 2 (;@7;)
                      local.get 1
                      i32.extend8_s
                      br 1 (;@8;)
                    end
                    local.get 3
                    i32.const 55295
                    i32.gt_u
                    br_if 2 (;@6;)
                    i32.const 1819104
                    i32.load
                    local.tee 1
                    local.get 1
                    local.get 3
                    i32.const 4
                    i32.shr_u
                    i32.const 4094
                    i32.and
                    i32.add
                    i32.load16_u
                    i32.const 3
                    i32.shl
                    i32.add
                    local.get 3
                    i32.const 31
                    i32.and
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.load16_u
                    local.tee 1
                    i32.const 8
                    i32.and
                    br_if 2 (;@6;)
                    local.get 2
                    i32.const 1
                    i32.add
                    local.set 2
                    local.get 1
                    i32.const 2
                    i32.and
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 1
                    i32.const 128
                    i32.lt_u
                    br_if 1 (;@7;)
                    local.get 1
                    i32.extend16_s
                    i32.const 7
                    i32.shr_s
                  end
                  local.set 15
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      local.get 4
                      i32.const -1
                      i32.xor
                      i32.add
                      local.tee 9
                      i32.const 0
                      i32.le_s
                      if  ;; label = @10
                        local.get 0
                        local.set 1
                        br 1 (;@9;)
                      end
                      local.get 7
                      if  ;; label = @10
                        local.get 7
                        local.get 9
                        call $fn_1106
                      end
                      local.get 14
                      if  ;; label = @10
                        local.get 0
                        local.set 1
                        br 1 (;@9;)
                      end
                      local.get 9
                      local.get 0
                      i32.const 2147483647
                      i32.xor
                      i32.gt_u
                      br_if 1 (;@8;)
                      local.get 0
                      local.get 9
                      i32.add
                      local.tee 1
                      local.get 10
                      i32.gt_s
                      br_if 0 (;@9;)
                      local.get 11
                      local.get 0
                      i32.const 1
                      i32.shl
                      i32.add
                      local.set 0
                      local.get 5
                      local.get 4
                      i32.const 1
                      i32.shl
                      i32.add
                      local.set 4
                      block  ;; label = @10
                        local.get 9
                        i32.const 0
                        i32.le_s
                        br_if 0 (;@10;)
                        local.get 9
                        i32.const 1
                        i32.shl
                        local.tee 9
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        local.get 4
                        local.get 9
                        memory.copy
                      end
                    end
                    local.get 1
                    i32.const 0
                    i32.lt_s
                    br_if 0 (;@8;)
                    local.get 3
                    local.get 15
                    i32.add
                    local.set 3
                    block (result i32)  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        local.get 10
                        i32.lt_s
                        if  ;; label = @11
                          local.get 11
                          local.get 1
                          i32.const 1
                          i32.shl
                          i32.add
                          local.get 3
                          i32.store16
                          br 1 (;@10;)
                        end
                        i32.const -1
                        local.get 1
                        i32.const 2147483647
                        i32.eq
                        br_if 1 (;@9;)
                        drop
                      end
                      local.get 1
                      i32.const 1
                      i32.add
                    end
                    local.set 0
                    local.get 7
                    if  ;; label = @9
                      local.get 7
                      i32.const 1
                      i32.const 1
                      call $fn_1197
                    end
                    local.get 2
                    local.set 4
                    local.get 0
                    i32.const 0
                    i32.ge_s
                    br_if 1 (;@7;)
                  end
                  br 5 (;@2;)
                end
                local.get 2
                local.get 6
                i32.lt_s
                br_if 1 (;@5;)
              end
            end
            local.get 3
            i32.const 65535
            i32.and
            local.set 1
          end
          local.get 2
          local.get 6
          i32.lt_s
          if  ;; label = @4
            local.get 2
            i32.const 1
            i32.add
            local.set 3
            block  ;; label = @5
              local.get 1
              i32.const 64512
              i32.and
              i32.const 55296
              i32.ne
              br_if 0 (;@5;)
              local.get 3
              local.get 6
              i32.ge_s
              br_if 0 (;@5;)
              local.get 5
              local.get 3
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              local.tee 9
              i32.const 64512
              i32.and
              i32.const 56320
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              i32.const 2
              i32.add
              local.set 3
              local.get 1
              i32.const 10
              i32.shl
              local.get 9
              i32.add
              i32.const 56613888
              i32.sub
              local.set 1
            end
            local.get 13
            i32.const 0
            i32.store offset=12
            local.get 1
            local.get 13
            i32.const 12
            i32.add
            local.get 8
            call $fn_4929
            local.tee 15
            i32.const 0
            i32.ge_s
            if  ;; label = @5
              block  ;; label = @6
                local.get 2
                local.get 4
                i32.sub
                local.tee 9
                i32.const 0
                i32.le_s
                if  ;; label = @7
                  local.get 0
                  local.set 1
                  br 1 (;@6;)
                end
                local.get 7
                if  ;; label = @7
                  local.get 7
                  local.get 9
                  call $fn_1106
                end
                local.get 14
                if  ;; label = @7
                  local.get 0
                  local.set 1
                  br 1 (;@6;)
                end
                local.get 9
                local.get 0
                i32.const 2147483647
                i32.xor
                i32.gt_u
                br_if 4 (;@2;)
                local.get 0
                local.get 9
                i32.add
                local.tee 1
                local.get 10
                i32.gt_s
                br_if 0 (;@6;)
                local.get 11
                local.get 0
                i32.const 1
                i32.shl
                i32.add
                local.set 0
                local.get 5
                local.get 4
                i32.const 1
                i32.shl
                i32.add
                local.set 4
                block  ;; label = @7
                  local.get 9
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 9
                  i32.const 1
                  i32.shl
                  local.tee 9
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 4
                  local.get 9
                  memory.copy
                end
              end
              local.get 1
              i32.const 0
              i32.lt_s
              br_if 3 (;@2;)
              local.get 3
              local.set 4
              local.get 11
              local.get 1
              local.get 10
              local.get 15
              local.get 13
              i32.load offset=12
              local.get 3
              local.get 2
              i32.sub
              local.get 8
              local.get 7
              call $fn_3193
              local.tee 0
              i32.const 0
              i32.lt_s
              br_if 3 (;@2;)
            end
            local.get 3
            local.set 2
            br 1 (;@3;)
          end
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            local.get 4
            i32.sub
            local.tee 1
            i32.const 0
            i32.le_s
            if  ;; label = @5
              local.get 0
              local.set 2
              br 1 (;@4;)
            end
            local.get 7
            if  ;; label = @5
              local.get 7
              local.get 1
              call $fn_1106
            end
            local.get 14
            if  ;; label = @5
              local.get 0
              local.set 2
              br 1 (;@4;)
            end
            local.get 1
            local.get 0
            i32.const 2147483647
            i32.xor
            i32.gt_u
            br_if 1 (;@3;)
            local.get 0
            local.get 1
            i32.add
            local.tee 2
            local.get 10
            i32.gt_s
            br_if 0 (;@4;)
            local.get 11
            local.get 0
            i32.const 1
            i32.shl
            i32.add
            local.set 0
            local.get 5
            local.get 4
            i32.const 1
            i32.shl
            i32.add
            local.set 3
            block  ;; label = @5
              local.get 1
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 1
              i32.const 1
              i32.shl
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              local.get 3
              local.get 1
              memory.copy
            end
          end
          local.get 2
          i32.const 0
          i32.ge_s
          br_if 2 (;@1;)
        end
      end
      local.get 12
      i32.const 8
      i32.store
      i32.const 0
      local.set 2
    end
    local.get 13
    i32.const 16
    i32.add
    global.set 0
    local.get 2
    local.set 0
    block  ;; label = @1
      local.get 12
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      local.get 10
      i32.gt_s
      if  ;; label = @2
        local.get 12
        i32.const 15
        i32.store
        local.get 0
        return
      end
      local.get 7
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 12
        i32.load
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 7
        i32.load offset=20
        local.tee 1
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 12
        local.get 1
        i32.store
      end
    end
    local.get 0)
  ;; Function 8798
  ;; Initial table slot: 4366
  (func $fn_8798 (type 33) (param i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 17
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.const 4
      i32.eq
      if  ;; label = @2
        local.get 1
        local.set 15
        local.get 3
        local.set 11
        i32.const 0
        local.set 3
        i32.const 0
        local.set 1
        global.get 0
        i32.const 16
        i32.sub
        local.tee 20
        global.set 0
        block  ;; label = @3
          local.get 6
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 15
          i32.const 16384
          i32.and
          local.tee 22
          local.get 7
          i32.or
          i32.eqz
          local.set 23
          loop  ;; label = @4
            block (result i32)  ;; label = @5
              local.get 1
              i32.const 1
              i32.add
              local.tee 16
              local.get 5
              local.get 1
              i32.const 1
              i32.shl
              i32.add
              local.tee 24
              i32.load16_u
              local.tee 9
              i32.const 64512
              i32.and
              i32.const 55296
              i32.ne
              br_if 0 (;@5;)
              drop
              local.get 16
              local.get 6
              local.get 16
              i32.eq
              br_if 0 (;@5;)
              drop
              local.get 16
              local.get 5
              local.get 16
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              local.tee 0
              i32.const 64512
              i32.and
              i32.const 56320
              i32.ne
              br_if 0 (;@5;)
              drop
              local.get 9
              i32.const 10
              i32.shl
              local.get 0
              i32.add
              i32.const 56613888
              i32.sub
              local.set 9
              local.get 1
              i32.const 2
              i32.add
            end
            local.set 0
            local.get 10
            i32.const 1
            i32.and
            local.tee 14
            local.get 9
            call $fn_4931
            local.tee 2
            i32.const 0
            i32.ne
            local.get 2
            i32.const 4
            i32.and
            select
            local.set 12
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 9
                  i32.const 8487
                  i32.sub
                  i32.const -7607
                  i32.lt_u
                  br_if 0 (;@7;)
                  local.get 9
                  i32.const 1024
                  i32.sub
                  i32.const 6912
                  i32.lt_u
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 9
                    i32.const 1023
                    i32.le_u
                    if (result i32)  ;; label = @9
                      local.get 9
                      i32.const 1
                      i32.shl
                      i32.const 668480
                      i32.add
                    else
                      local.get 9
                      i32.const 8191
                      i32.gt_u
                      br_if 1 (;@8;)
                      local.get 9
                      i32.const 1
                      i32.shl
                      i32.const 654656
                      i32.add
                    end
                    i32.load16_u
                    local.tee 13
                    i32.eqz
                    br_if 1 (;@7;)
                    br 2 (;@6;)
                  end
                  i32.const 5033
                  local.set 13
                  local.get 9
                  i32.const 8486
                  i32.eq
                  br_if 1 (;@6;)
                end
                local.get 11
                local.get 3
                local.get 4
                local.get 9
                i32.const 0
                i32.const 0
                local.get 20
                i32.const 12
                i32.add
                i32.const 4
                i32.const 1
                call $fn_1702
                local.get 20
                i32.load offset=12
                local.get 0
                local.get 1
                i32.sub
                local.get 15
                local.get 7
                call $fn_3193
                local.tee 3
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  local.get 8
                  i32.const 8
                  i32.store
                  i32.const 0
                  local.set 3
                  br 4 (;@3;)
                end
                local.get 0
                local.set 1
                local.get 12
                local.set 10
                br 1 (;@5;)
              end
              local.get 13
              i32.const 1023
              i32.and
              local.set 18
              block  ;; label = @6
                local.get 13
                i32.const 4096
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 10
                i32.const 6
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 18
                  i32.const 921
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 0 (;@7;) 1 (;@6;)
                end
                i32.const 32768
                i32.const 65536
                local.get 10
                i32.const 4
                i32.and
                select
                local.get 13
                i32.or
                local.set 13
              end
              local.get 13
              i32.const 13
              i32.shr_u
              i32.const 1
              i32.and
              local.set 9
              local.get 13
              i32.const 16384
              i32.and
              local.set 10
              block  ;; label = @6
                local.get 0
                local.get 6
                i32.ge_s
                br_if 0 (;@6;)
                loop  ;; label = @7
                  i32.const 16384
                  local.set 2
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 5
                            local.get 0
                            i32.const 1
                            i32.shl
                            i32.add
                            i32.load16_u
                            i32.const 768
                            i32.sub
                            br_table 4 (;@8;) 4 (;@8;) 4 (;@8;) 4 (;@8;) 3 (;@9;) 6 (;@6;) 3 (;@9;) 6 (;@6;) 0 (;@12;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 4 (;@8;) 6 (;@6;) 3 (;@9;) 3 (;@9;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 4 (;@8;) 3 (;@9;) 1 (;@11;) 2 (;@10;) 6 (;@6;)
                          end
                          i32.const 65536
                          local.set 2
                          br 3 (;@8;)
                        end
                        i32.const 81920
                        local.set 2
                        br 2 (;@8;)
                      end
                      i32.const 8192
                      local.set 2
                      br 1 (;@8;)
                    end
                    i32.const 131072
                    local.set 2
                  end
                  local.get 2
                  local.get 13
                  i32.or
                  local.set 13
                  local.get 2
                  i32.const 13
                  i32.shr_u
                  i32.const 1
                  i32.and
                  local.get 9
                  i32.add
                  local.set 9
                  local.get 0
                  i32.const 1
                  i32.add
                  local.tee 0
                  local.get 6
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 6
                local.set 0
              end
              i32.const 4
              i32.const 2
              local.get 10
              select
              i32.const 0
              local.get 13
              i32.const 53248
              i32.and
              i32.const 20480
              i32.eq
              select
              local.set 25
              block  ;; label = @6
                block  ;; label = @7
                  local.get 18
                  i32.const 919
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 13
                  i32.const 16384
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 9
                  br_if 0 (;@7;)
                  local.get 14
                  br_if 0 (;@7;)
                  local.get 10
                  i32.eqz
                  local.set 21
                  local.get 0
                  local.set 2
                  block  ;; label = @8
                    loop  ;; label = @9
                      local.get 2
                      local.get 6
                      i32.ge_s
                      br_if 1 (;@8;)
                      block (result i32)  ;; label = @10
                        local.get 2
                        i32.const 1
                        i32.add
                        local.tee 19
                        local.get 5
                        local.get 2
                        i32.const 1
                        i32.shl
                        i32.add
                        i32.load16_u
                        local.tee 14
                        i32.const 64512
                        i32.and
                        i32.const 55296
                        i32.ne
                        br_if 0 (;@10;)
                        drop
                        local.get 19
                        local.get 6
                        local.get 19
                        i32.eq
                        br_if 0 (;@10;)
                        drop
                        local.get 19
                        local.get 5
                        local.get 19
                        i32.const 1
                        i32.shl
                        i32.add
                        i32.load16_u
                        local.tee 19
                        i32.const 64512
                        i32.and
                        i32.const 56320
                        i32.ne
                        br_if 0 (;@10;)
                        drop
                        local.get 14
                        i32.const 10
                        i32.shl
                        local.get 19
                        i32.add
                        i32.const 56613888
                        i32.sub
                        local.set 14
                        local.get 2
                        i32.const 2
                        i32.add
                      end
                      local.set 2
                      local.get 14
                      call $fn_4931
                      local.tee 14
                      i32.const 4
                      i32.and
                      br_if 0 (;@9;)
                    end
                    local.get 14
                    br_if 1 (;@7;)
                  end
                  i32.const 905
                  i32.const 919
                  local.get 10
                  select
                  local.set 18
                  local.get 10
                  i32.const 0
                  i32.ne
                  local.set 14
                  br 1 (;@6;)
                end
                i32.const 0
                local.set 21
                i32.const 1
                local.set 14
                local.get 13
                i32.const 32768
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 18
                      i32.const 921
                      i32.sub
                      br_table 0 (;@9;) 3 (;@6;) 3 (;@6;) 3 (;@6;) 3 (;@6;) 3 (;@6;) 3 (;@6;) 3 (;@6;) 3 (;@6;) 3 (;@6;) 3 (;@6;) 3 (;@6;) 1 (;@8;) 3 (;@6;)
                    end
                    i32.const 938
                    local.set 18
                    i32.const 0
                    br 1 (;@7;)
                  end
                  i32.const 939
                  local.set 18
                  i32.const 0
                end
                local.set 13
              end
              local.get 12
              local.get 25
              i32.or
              local.set 10
              block  ;; label = @6
                local.get 23
                br_if 0 (;@6;)
                local.get 18
                local.get 24
                i32.load16_u
                i32.ne
                local.get 9
                i32.const 0
                i32.ne
                i32.or
                local.set 2
                local.get 13
                i32.const 98304
                i32.and
                if  ;; label = @7
                  i32.const 1
                  local.set 12
                  local.get 0
                  local.get 16
                  i32.gt_s
                  if  ;; label = @8
                    local.get 5
                    local.get 16
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.load16_u
                    i32.const 776
                    i32.ne
                    local.set 12
                  end
                  local.get 1
                  i32.const 2
                  i32.add
                  local.set 16
                  local.get 2
                  local.get 12
                  i32.or
                  local.set 2
                end
                local.get 14
                i32.eqz
                if  ;; label = @7
                  i32.const 1
                  local.set 14
                  local.get 0
                  local.get 16
                  i32.gt_s
                  if  ;; label = @8
                    local.get 5
                    local.get 16
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.load16_u
                    i32.const 769
                    i32.ne
                    local.set 14
                  end
                  local.get 16
                  i32.const 1
                  i32.add
                  local.set 16
                  local.get 2
                  local.get 14
                  i32.or
                  local.set 2
                end
                local.get 2
                local.get 0
                local.get 1
                i32.sub
                local.tee 12
                local.get 16
                local.get 1
                i32.sub
                local.get 9
                i32.add
                local.tee 1
                i32.ne
                i32.or
                if  ;; label = @7
                  local.get 7
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 7
                  local.get 12
                  local.get 1
                  call $fn_1197
                  br 1 (;@6;)
                end
                local.get 7
                if  ;; label = @7
                  local.get 7
                  local.get 12
                  call $fn_1106
                end
                local.get 22
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                local.set 1
                br 1 (;@5;)
              end
              block  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  local.get 4
                  i32.lt_s
                  if  ;; label = @8
                    local.get 11
                    local.get 3
                    i32.const 1
                    i32.shl
                    i32.add
                    local.get 18
                    i32.store16
                    br 1 (;@7;)
                  end
                  local.get 3
                  i32.const 2147483647
                  i32.eq
                  br_if 1 (;@6;)
                end
                local.get 3
                i32.const 1
                i32.add
                local.set 2
                block  ;; label = @7
                  local.get 3
                  i32.const -1
                  i32.lt_s
                  br_if 0 (;@7;)
                  local.get 13
                  i32.const 98304
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 2
                    local.get 4
                    i32.lt_s
                    if  ;; label = @9
                      local.get 11
                      local.get 2
                      i32.const 1
                      i32.shl
                      i32.add
                      i32.const 776
                      i32.store16
                      br 1 (;@8;)
                    end
                    local.get 2
                    i32.const 2147483647
                    i32.eq
                    br_if 2 (;@6;)
                  end
                  local.get 3
                  i32.const 2
                  i32.add
                  local.set 2
                end
                block  ;; label = @7
                  local.get 21
                  i32.eqz
                  local.get 2
                  i32.const 0
                  i32.lt_s
                  i32.or
                  if (result i32)  ;; label = @8
                    local.get 2
                  else
                    block  ;; label = @9
                      local.get 2
                      local.get 4
                      i32.lt_s
                      if  ;; label = @10
                        local.get 11
                        local.get 2
                        i32.const 1
                        i32.shl
                        i32.add
                        i32.const 769
                        i32.store16
                        br 1 (;@9;)
                      end
                      local.get 2
                      i32.const 2147483647
                      i32.eq
                      br_if 3 (;@6;)
                    end
                    local.get 2
                    i32.const 1
                    i32.add
                  end
                  local.tee 3
                  i32.const 0
                  i32.lt_s
                  br_if 0 (;@7;)
                  local.get 9
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 3
                      local.get 4
                      i32.lt_s
                      if  ;; label = @10
                        local.get 11
                        local.get 3
                        i32.const 1
                        i32.shl
                        i32.add
                        i32.const 921
                        i32.store16
                        br 1 (;@9;)
                      end
                      local.get 3
                      i32.const 2147483647
                      i32.eq
                      br_if 3 (;@6;)
                    end
                    local.get 3
                    i32.const 1
                    i32.add
                    local.set 3
                    local.get 9
                    i32.const 1
                    i32.gt_u
                    local.get 9
                    i32.const 1
                    i32.sub
                    local.set 9
                    br_if 0 (;@8;)
                  end
                  local.get 0
                  local.set 1
                  br 2 (;@5;)
                end
                local.get 0
                local.set 1
                local.get 3
                i32.const 0
                i32.ge_s
                br_if 1 (;@5;)
              end
              local.get 8
              i32.const 8
              i32.store
              i32.const 0
              local.set 3
              br 2 (;@3;)
            end
            local.get 1
            local.get 6
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 20
        i32.const 16
        i32.add
        global.set 0
        local.get 3
        local.set 11
        br 1 (;@1;)
      end
      local.get 17
      i64.const 0
      i64.store offset=20 align=4
      local.get 17
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=4 align=4
      local.get 17
      local.get 5
      i32.store
      local.get 17
      local.get 6
      i32.store offset=12
      i32.const 638544
      i32.const 638160
      local.get 0
      i32.const 2
      i32.eq
      select
      local.set 16
      local.get 1
      i32.const 16384
      i32.and
      local.set 13
      i32.const 0
      local.set 2
      block  ;; label = @2
        loop  ;; label = @3
          i32.const 0
          local.set 12
          block  ;; label = @4
            local.get 6
            local.get 11
            i32.le_s
            br_if 0 (;@4;)
            loop  ;; label = @5
              block  ;; label = @6
                block (result i32)  ;; label = @7
                  local.get 5
                  local.get 11
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.load16_u
                  local.tee 12
                  i32.const 382
                  i32.le_u
                  if  ;; label = @8
                    local.get 12
                    local.get 16
                    i32.add
                    i32.load8_u
                    local.tee 10
                    i32.const 128
                    i32.eq
                    br_if 4 (;@4;)
                    local.get 11
                    i32.const 1
                    i32.add
                    local.set 11
                    local.get 10
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 10
                    i32.extend8_s
                    br 1 (;@7;)
                  end
                  local.get 12
                  i32.const 55295
                  i32.gt_u
                  br_if 3 (;@4;)
                  i32.const 1819104
                  i32.load
                  local.tee 10
                  local.get 10
                  local.get 12
                  i32.const 4
                  i32.shr_u
                  i32.const 4094
                  i32.and
                  i32.add
                  i32.load16_u
                  i32.const 3
                  i32.shl
                  i32.add
                  local.get 12
                  i32.const 31
                  i32.and
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.load16_u
                  local.tee 10
                  i32.const 8
                  i32.and
                  br_if 3 (;@4;)
                  local.get 11
                  i32.const 1
                  i32.add
                  local.set 11
                  local.get 10
                  i32.const 128
                  i32.lt_u
                  br_if 1 (;@6;)
                  local.get 10
                  i32.const 3
                  i32.and
                  i32.const 1
                  i32.ne
                  br_if 1 (;@6;)
                  local.get 10
                  i32.extend16_s
                  i32.const 7
                  i32.shr_s
                end
                local.set 14
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 11
                    local.get 15
                    i32.const -1
                    i32.xor
                    i32.add
                    local.tee 9
                    i32.const 0
                    i32.le_s
                    if  ;; label = @9
                      local.get 2
                      local.set 10
                      br 1 (;@8;)
                    end
                    local.get 7
                    if  ;; label = @9
                      local.get 7
                      local.get 9
                      call $fn_1106
                    end
                    local.get 13
                    if  ;; label = @9
                      local.get 2
                      local.set 10
                      br 1 (;@8;)
                    end
                    local.get 9
                    local.get 2
                    i32.const 2147483647
                    i32.xor
                    i32.gt_u
                    br_if 1 (;@7;)
                    local.get 2
                    local.get 9
                    i32.add
                    local.tee 10
                    local.get 4
                    i32.gt_s
                    br_if 0 (;@8;)
                    local.get 3
                    local.get 2
                    i32.const 1
                    i32.shl
                    i32.add
                    local.set 2
                    local.get 5
                    local.get 15
                    i32.const 1
                    i32.shl
                    i32.add
                    local.set 15
                    block  ;; label = @9
                      local.get 9
                      i32.const 0
                      i32.le_s
                      br_if 0 (;@9;)
                      local.get 9
                      i32.const 1
                      i32.shl
                      local.tee 9
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      local.get 15
                      local.get 9
                      memory.copy
                    end
                  end
                  local.get 10
                  i32.const 0
                  i32.lt_s
                  br_if 0 (;@7;)
                  local.get 12
                  local.get 14
                  i32.add
                  local.set 12
                  block (result i32)  ;; label = @8
                    block  ;; label = @9
                      local.get 4
                      local.get 10
                      i32.gt_s
                      if  ;; label = @10
                        local.get 3
                        local.get 10
                        i32.const 1
                        i32.shl
                        i32.add
                        local.get 12
                        i32.store16
                        br 1 (;@9;)
                      end
                      i32.const -1
                      local.get 10
                      i32.const 2147483647
                      i32.eq
                      br_if 1 (;@8;)
                      drop
                    end
                    local.get 10
                    i32.const 1
                    i32.add
                  end
                  local.set 2
                  local.get 7
                  if  ;; label = @8
                    local.get 7
                    i32.const 1
                    i32.const 1
                    call $fn_1197
                  end
                  local.get 11
                  local.set 15
                  local.get 2
                  i32.const 0
                  i32.ge_s
                  br_if 1 (;@6;)
                end
                br 4 (;@2;)
              end
              local.get 6
              local.get 11
              i32.gt_s
              br_if 0 (;@5;)
            end
            local.get 12
            i32.const 65535
            i32.and
            local.set 12
          end
          local.get 6
          local.get 11
          i32.gt_s
          if  ;; label = @4
            local.get 17
            local.get 11
            i32.store offset=16
            local.get 11
            i32.const 1
            i32.add
            local.set 10
            block  ;; label = @5
              local.get 12
              i32.const 64512
              i32.and
              i32.const 55296
              i32.ne
              br_if 0 (;@5;)
              local.get 6
              local.get 10
              i32.le_s
              br_if 0 (;@5;)
              local.get 5
              local.get 10
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              local.tee 9
              i32.const 64512
              i32.and
              i32.const 56320
              i32.ne
              br_if 0 (;@5;)
              local.get 11
              i32.const 2
              i32.add
              local.set 10
              local.get 12
              i32.const 10
              i32.shl
              local.get 9
              i32.add
              i32.const 56613888
              i32.sub
              local.set 12
            end
            local.get 17
            local.get 10
            i32.store offset=20
            local.get 17
            i32.const 0
            i32.store offset=28
            local.get 12
            i32.const 4023
            local.get 17
            local.get 17
            i32.const 28
            i32.add
            local.get 0
            i32.const 1
            call $fn_1702
            local.tee 14
            i32.const 0
            i32.ge_s
            if  ;; label = @5
              block  ;; label = @6
                local.get 11
                local.get 15
                i32.sub
                local.tee 9
                i32.const 0
                i32.le_s
                if  ;; label = @7
                  local.get 2
                  local.set 12
                  br 1 (;@6;)
                end
                local.get 7
                if  ;; label = @7
                  local.get 7
                  local.get 9
                  call $fn_1106
                end
                local.get 13
                if  ;; label = @7
                  local.get 2
                  local.set 12
                  br 1 (;@6;)
                end
                local.get 9
                local.get 2
                i32.const 2147483647
                i32.xor
                i32.gt_u
                br_if 4 (;@2;)
                local.get 2
                local.get 9
                i32.add
                local.tee 12
                local.get 4
                i32.gt_s
                br_if 0 (;@6;)
                local.get 3
                local.get 2
                i32.const 1
                i32.shl
                i32.add
                local.set 2
                local.get 5
                local.get 15
                i32.const 1
                i32.shl
                i32.add
                local.set 15
                block  ;; label = @7
                  local.get 9
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 9
                  i32.const 1
                  i32.shl
                  local.tee 9
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 15
                  local.get 9
                  memory.copy
                end
              end
              local.get 12
              i32.const 0
              i32.lt_s
              br_if 3 (;@2;)
              local.get 10
              local.set 15
              local.get 3
              local.get 12
              local.get 4
              local.get 14
              local.get 17
              i32.load offset=28
              local.get 10
              local.get 11
              i32.sub
              local.get 1
              local.get 7
              call $fn_3193
              local.tee 2
              i32.const 0
              i32.lt_s
              br_if 3 (;@2;)
            end
            local.get 10
            local.set 11
            br 1 (;@3;)
          end
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 11
            local.get 15
            i32.sub
            local.tee 0
            i32.const 0
            i32.le_s
            if  ;; label = @5
              local.get 2
              local.set 11
              br 1 (;@4;)
            end
            local.get 7
            if  ;; label = @5
              local.get 7
              local.get 0
              call $fn_1106
            end
            local.get 13
            if  ;; label = @5
              local.get 2
              local.set 11
              br 1 (;@4;)
            end
            local.get 0
            local.get 2
            i32.const 2147483647
            i32.xor
            i32.gt_u
            br_if 1 (;@3;)
            local.get 0
            local.get 2
            i32.add
            local.tee 11
            local.get 4
            i32.gt_s
            br_if 0 (;@4;)
            local.get 3
            local.get 2
            i32.const 1
            i32.shl
            i32.add
            local.set 1
            local.get 5
            local.get 15
            i32.const 1
            i32.shl
            i32.add
            local.set 2
            block  ;; label = @5
              local.get 0
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 0
              i32.const 1
              i32.shl
              local.tee 0
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              local.get 2
              local.get 0
              memory.copy
            end
          end
          local.get 11
          i32.const 0
          i32.ge_s
          br_if 2 (;@1;)
        end
      end
      local.get 8
      i32.const 8
      i32.store
      i32.const 0
      local.set 11
    end
    block  ;; label = @1
      local.get 8
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 4
      local.get 11
      i32.lt_s
      if  ;; label = @2
        local.get 8
        i32.const 15
        i32.store
        br 1 (;@1;)
      end
      local.get 7
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 8
        i32.load
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 7
        i32.load offset=20
        local.tee 0
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 8
        local.get 0
        i32.store
      end
    end
    local.get 17
    i32.const 32
    i32.add
    global.set 0
    local.get 11)
  ;; Function 8799
  ;; Initial table slot: 4023
  (func $fn_8799 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.store8 offset=24
            local.get 0
            local.get 0
            i32.load offset=16
            local.tee 1
            i32.store offset=8
            br 1 (;@3;)
          end
          local.get 1
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.store8 offset=24
            local.get 0
            local.get 0
            i32.load offset=20
            local.tee 1
            i32.store offset=8
            br 2 (;@2;)
          end
          local.get 0
          i32.load offset=8
          local.set 1
          local.get 0
          i32.load8_s offset=24
          i32.const 0
          i32.ge_s
          br_if 1 (;@2;)
        end
        local.get 1
        local.get 0
        i32.load offset=4
        local.tee 4
        i32.le_s
        if  ;; label = @3
          i32.const -1
          return
        end
        local.get 0
        local.get 1
        i32.const 1
        i32.sub
        local.tee 2
        i32.store offset=8
        local.get 0
        i32.load
        local.tee 5
        local.get 2
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        local.set 3
        local.get 2
        local.get 4
        i32.le_s
        br_if 1 (;@1;)
        local.get 3
        i32.const 64512
        i32.and
        i32.const 56320
        i32.ne
        br_if 1 (;@1;)
        local.get 5
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        i32.const 4
        i32.sub
        i32.load16_u
        local.tee 2
        i32.const 64512
        i32.and
        i32.const 55296
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        i32.const 2
        i32.sub
        i32.store offset=8
        local.get 3
        local.get 2
        i32.const 10
        i32.shl
        i32.add
        i32.const 56613888
        i32.sub
        return
      end
      local.get 0
      i32.load offset=12
      local.tee 4
      local.get 1
      i32.le_s
      if  ;; label = @2
        i32.const -1
        return
      end
      local.get 0
      local.get 1
      i32.const 1
      i32.add
      local.tee 2
      i32.store offset=8
      local.get 0
      i32.load
      local.tee 5
      local.get 1
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
      local.tee 3
      i32.const 64512
      i32.and
      i32.const 55296
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      local.get 4
      i32.eq
      br_if 0 (;@1;)
      local.get 5
      local.get 2
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
      local.tee 2
      i32.const 64512
      i32.and
      i32.const 56320
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 2
      i32.add
      i32.store offset=8
      local.get 3
      i32.const 10
      i32.shl
      local.get 2
      i32.add
      i32.const 56613888
      i32.sub
      local.set 3
    end
    local.get 3)
