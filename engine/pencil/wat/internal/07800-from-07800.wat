  ;; Function 7800
  ;; Public source: HD4_C | third_party/externals/libwebp/src/dsp/dec.c | match: exact
  ;; Initial table slot: 5239
  (func $fn_7800 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 0
    i32.load8_u offset=31
    local.tee 3
    local.get 0
    i32.load8_u offset=63
    local.tee 4
    i32.add
    i32.const 1
    i32.add
    i32.const 1
    i32.shr_u
    local.tee 1
    i32.store8 offset=98
    local.get 0
    local.get 4
    local.get 0
    i32.load8_u offset=95
    local.tee 7
    i32.add
    i32.const 1
    i32.add
    i32.const 1
    i32.shr_u
    i32.store8 offset=96
    local.get 0
    local.get 1
    i32.store8 offset=64
    local.get 0
    local.get 0
    i32.const 1
    i32.sub
    i32.load8_u
    local.tee 1
    local.get 0
    i32.const 33
    i32.sub
    i32.load8_u
    local.tee 5
    i32.add
    i32.const 1
    i32.add
    i32.const 1
    i32.shr_u
    local.tee 2
    i32.store8 offset=34
    local.get 0
    local.get 1
    local.get 3
    i32.add
    i32.const 1
    i32.add
    i32.const 1
    i32.shr_u
    local.tee 6
    i32.store8 offset=66
    local.get 0
    local.get 2
    i32.store8
    local.get 0
    local.get 6
    i32.store8 offset=32
    local.get 0
    local.get 0
    i32.const 32
    i32.sub
    i32.load8_u
    local.tee 2
    local.get 1
    i32.const 2
    i32.add
    local.tee 6
    local.get 5
    i32.const 1
    i32.shl
    i32.add
    i32.add
    i32.const 2
    i32.shr_u
    local.tee 8
    i32.store8 offset=35
    local.get 0
    local.get 0
    i32.const 30
    i32.sub
    i32.load8_u
    local.get 2
    local.get 0
    i32.const 31
    i32.sub
    i32.load8_u
    local.tee 9
    i32.const 1
    i32.shl
    i32.add
    i32.add
    i32.const 2
    i32.add
    i32.const 2
    i32.shr_u
    i32.store8 offset=3
    local.get 0
    local.get 9
    local.get 5
    local.get 2
    i32.const 1
    i32.shl
    i32.add
    i32.add
    i32.const 2
    i32.add
    i32.const 2
    i32.shr_u
    i32.store8 offset=2
    local.get 0
    local.get 5
    local.get 3
    i32.const 2
    i32.add
    local.tee 2
    local.get 1
    i32.const 1
    i32.shl
    i32.add
    i32.add
    i32.const 2
    i32.shr_u
    local.tee 1
    i32.store8 offset=67
    local.get 0
    local.get 8
    i32.store8 offset=1
    local.get 0
    local.get 4
    local.get 6
    i32.add
    local.get 3
    i32.const 1
    i32.shl
    i32.add
    i32.const 2
    i32.shr_u
    local.tee 3
    i32.store8 offset=99
    local.get 0
    local.get 1
    i32.store8 offset=33
    local.get 0
    local.get 2
    local.get 7
    i32.add
    local.get 4
    i32.const 1
    i32.shl
    i32.add
    i32.const 2
    i32.shr_u
    i32.store8 offset=97
    local.get 0
    local.get 3
    i32.store8 offset=65)
  ;; Function 7801
  ;; Public source: HU4_C | third_party/externals/libwebp/src/dsp/dec.c | match: exact
  ;; Initial table slot: 5238
  (func $fn_7801 (type 0) (param i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    local.get 0
    i32.load8_u offset=95
    local.tee 1
    i32.store8 offset=99
    local.get 0
    local.get 1
    i32.store8 offset=98
    local.get 0
    local.get 1
    i32.store8 offset=97
    local.get 0
    local.get 1
    i32.store8 offset=96
    local.get 0
    local.get 0
    i32.load8_u offset=31
    local.tee 2
    local.get 0
    i32.load8_u offset=63
    local.tee 3
    i32.add
    i32.const 1
    i32.add
    i32.const 1
    i32.shr_u
    local.tee 4
    i32.store8 offset=32
    local.get 0
    local.get 1
    local.get 3
    i32.add
    i32.const 1
    i32.add
    i32.const 1
    i32.shr_u
    local.tee 5
    i32.store8 offset=64
    local.get 0
    local.get 4
    i32.store8 offset=2
    local.get 0
    local.get 5
    i32.store8 offset=34
    local.get 0
    local.get 2
    local.get 0
    i32.const 1
    i32.sub
    i32.load8_u
    local.tee 4
    i32.add
    i32.const 1
    i32.add
    i32.const 1
    i32.shr_u
    i32.store8
    local.get 0
    local.get 1
    local.get 2
    i32.add
    local.get 3
    i32.const 1
    i32.shl
    i32.add
    i32.const 2
    i32.add
    i32.const 2
    i32.shr_u
    local.tee 5
    i32.store8 offset=33
    local.get 0
    local.get 4
    local.get 3
    i32.const 2
    i32.add
    local.tee 3
    i32.add
    local.get 2
    i32.const 1
    i32.shl
    i32.add
    i32.const 2
    i32.shr_u
    i32.store8 offset=1
    local.get 0
    local.get 1
    local.get 3
    i32.add
    local.get 1
    i32.const 1
    i32.shl
    i32.add
    i32.const 2
    i32.shr_u
    local.tee 2
    i32.store8 offset=65
    local.get 0
    local.get 5
    i32.store8 offset=3
    local.get 0
    local.get 2
    i32.store8 offset=35
    local.get 0
    local.get 1
    i32.store8 offset=67
    local.get 0
    local.get 1
    i32.store8 offset=66)
  ;; Function 7802
  ;; Public source: DC4_C | third_party/externals/libwebp/src/dsp/dec.c | match: exact
  ;; Initial table slot: 5237
  (func $fn_7802 (type 0) (param i32)
    (local i32)
    local.get 0
    local.get 0
    i32.load8_u offset=95
    local.get 0
    i32.const 29
    i32.sub
    i32.load8_u
    local.get 0
    i32.load8_u offset=63
    local.get 0
    i32.const 30
    i32.sub
    i32.load8_u
    local.get 0
    i32.load8_u offset=31
    local.get 0
    i32.const 31
    i32.sub
    i32.load8_u
    local.get 0
    i32.const 32
    i32.sub
    i32.load8_u
    local.get 0
    i32.const 1
    i32.sub
    i32.load8_u
    i32.add
    i32.add
    i32.add
    i32.add
    i32.add
    i32.add
    i32.add
    i32.const 4
    i32.add
    i32.const 3
    i32.shr_u
    i32.const 16843009
    i32.mul
    local.tee 1
    i32.store offset=96 align=1
    local.get 0
    local.get 1
    i32.store offset=64 align=1
    local.get 0
    local.get 1
    i32.store offset=32 align=1
    local.get 0
    local.get 1
    i32.store align=1)
  ;; Function 7803
  ;; Public source: TM4_C | third_party/externals/libwebp/src/dsp/dec.c | match: exact
  ;; Initial table slot: 5236
  (func $fn_7803 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 1827984
    i32.load
    local.get 0
    i32.const 33
    i32.sub
    i32.load8_u
    i32.sub
    local.tee 2
    local.get 0
    i32.const 1
    i32.sub
    i32.load8_u
    i32.add
    local.tee 1
    local.get 0
    i32.const 32
    i32.sub
    i32.load8_u
    local.tee 3
    i32.add
    i32.load8_u
    i32.store8
    local.get 0
    local.get 1
    local.get 0
    i32.const 31
    i32.sub
    i32.load8_u
    local.tee 4
    i32.add
    i32.load8_u
    i32.store8 offset=1
    local.get 0
    local.get 1
    local.get 0
    i32.const 30
    i32.sub
    i32.load8_u
    local.tee 5
    i32.add
    i32.load8_u
    i32.store8 offset=2
    local.get 0
    local.get 1
    local.get 0
    i32.const 29
    i32.sub
    i32.load8_u
    local.tee 6
    i32.add
    i32.load8_u
    i32.store8 offset=3
    local.get 0
    local.get 3
    local.get 2
    local.get 0
    i32.load8_u offset=31
    i32.add
    local.tee 1
    i32.add
    i32.load8_u
    i32.store8 offset=32
    local.get 0
    local.get 1
    local.get 4
    i32.add
    i32.load8_u
    i32.store8 offset=33
    local.get 0
    local.get 1
    local.get 5
    i32.add
    i32.load8_u
    i32.store8 offset=34
    local.get 0
    local.get 1
    local.get 6
    i32.add
    i32.load8_u
    i32.store8 offset=35
    local.get 0
    local.get 3
    local.get 2
    local.get 0
    i32.load8_u offset=63
    i32.add
    local.tee 1
    i32.add
    i32.load8_u
    i32.store8 offset=64
    local.get 0
    local.get 1
    local.get 4
    i32.add
    i32.load8_u
    i32.store8 offset=65
    local.get 0
    local.get 1
    local.get 5
    i32.add
    i32.load8_u
    i32.store8 offset=66
    local.get 0
    local.get 1
    local.get 6
    i32.add
    i32.load8_u
    i32.store8 offset=67
    local.get 0
    local.get 3
    local.get 2
    local.get 0
    i32.load8_u offset=95
    i32.add
    local.tee 2
    i32.add
    i32.load8_u
    i32.store8 offset=96
    local.get 0
    local.get 2
    local.get 4
    i32.add
    i32.load8_u
    i32.store8 offset=97
    local.get 0
    local.get 2
    local.get 5
    i32.add
    i32.load8_u
    i32.store8 offset=98
    local.get 0
    local.get 2
    local.get 6
    i32.add
    i32.load8_u
    i32.store8 offset=99)
  ;; Function 7804
  ;; Public source: VE4_C | third_party/externals/libwebp/src/dsp/dec.c | match: exact
  ;; Initial table slot: 5235
  (func $fn_7804 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 0
    i32.const 28
    i32.sub
    i32.load8_u
    local.get 0
    i32.const 30
    i32.sub
    i32.load8_u
    local.tee 2
    i32.const 2
    i32.add
    local.tee 3
    local.get 0
    i32.const 29
    i32.sub
    i32.load8_u
    local.tee 1
    i32.const 1
    i32.shl
    i32.add
    i32.add
    i32.const 2
    i32.shr_u
    local.tee 4
    i32.store8 offset=99
    local.get 0
    local.get 1
    local.get 0
    i32.const 31
    i32.sub
    i32.load8_u
    local.tee 5
    i32.const 2
    i32.add
    local.tee 6
    local.get 2
    i32.const 1
    i32.shl
    i32.add
    i32.add
    i32.const 2
    i32.shr_u
    local.tee 2
    i32.store8 offset=98
    local.get 0
    local.get 3
    local.get 0
    i32.const 32
    i32.sub
    i32.load8_u
    local.tee 1
    i32.add
    local.get 5
    i32.const 1
    i32.shl
    i32.add
    i32.const 2
    i32.shr_u
    local.tee 3
    i32.store8 offset=97
    local.get 0
    local.get 6
    local.get 0
    i32.const 33
    i32.sub
    i32.load8_u
    i32.add
    local.get 1
    i32.const 1
    i32.shl
    i32.add
    i32.const 2
    i32.shr_u
    local.tee 1
    i32.store8 offset=96
    local.get 0
    local.get 4
    i32.store8 offset=67
    local.get 0
    local.get 2
    i32.store8 offset=66
    local.get 0
    local.get 3
    i32.store8 offset=65
    local.get 0
    local.get 1
    i32.store8 offset=64
    local.get 0
    local.get 4
    i32.store8 offset=35
    local.get 0
    local.get 2
    i32.store8 offset=34
    local.get 0
    local.get 3
    i32.store8 offset=33
    local.get 0
    local.get 1
    i32.store8 offset=32
    local.get 0
    local.get 4
    i32.store8 offset=3
    local.get 0
    local.get 2
    i32.store8 offset=2
    local.get 0
    local.get 3
    i32.store8 offset=1
    local.get 0
    local.get 1
    i32.store8)
  ;; Function 7805
  ;; Public source: portable::callback(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 311
  (func $fn_7805 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 4
    local.get 5
    i8x16.shuffle 12 13 14 15 28 29 30 31 0 1 2 3 0 1 2 3
    local.get 6
    local.get 7
    i8x16.shuffle 0 1 2 3 0 1 2 3 12 13 14 15 28 29 30 31
    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
    v128.store offset=52 align=4
    local.get 12
    local.get 4
    local.get 5
    i8x16.shuffle 8 9 10 11 24 25 26 27 0 1 2 3 0 1 2 3
    local.get 6
    local.get 7
    i8x16.shuffle 0 1 2 3 0 1 2 3 8 9 10 11 24 25 26 27
    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
    v128.store offset=36 align=4
    local.get 12
    local.get 4
    local.get 5
    i8x16.shuffle 4 5 6 7 20 21 22 23 0 1 2 3 0 1 2 3
    local.get 6
    local.get 7
    i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 20 21 22 23
    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
    v128.store offset=20 align=4
    local.get 12
    local.get 4
    local.get 5
    i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
    local.get 6
    local.get 7
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 16 17 18 19
    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
    v128.store offset=4 align=4
    local.get 12
    i32.const 4
    local.get 12
    i32.load
    call_indirect (type 2)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 12
    i32.load offset=260
    local.tee 1
    v128.load align=1
    local.tee 4
    local.get 1
    v128.load offset=16 align=1
    local.tee 5
    i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
    local.get 1
    v128.load offset=32 align=1
    local.tee 6
    local.get 1
    v128.load offset=48 align=1
    local.tee 7
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 16 17 18 19
    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
    local.get 4
    local.get 5
    i8x16.shuffle 4 5 6 7 20 21 22 23 0 1 2 3 0 1 2 3
    local.get 6
    local.get 7
    i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 20 21 22 23
    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
    local.get 4
    local.get 5
    i8x16.shuffle 8 9 10 11 24 25 26 27 0 1 2 3 0 1 2 3
    local.get 6
    local.get 7
    i8x16.shuffle 0 1 2 3 0 1 2 3 8 9 10 11 24 25 26 27
    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
    local.get 4
    local.get 5
    i8x16.shuffle 12 13 14 15 28 29 30 31 0 1 2 3 0 1 2 3
    local.get 6
    local.get 7
    i8x16.shuffle 0 1 2 3 0 1 2 3 12 13 14 15 28 29 30 31
    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7806
  ;; Public source: RD4_C | third_party/externals/libwebp/src/dsp/dec.c | match: exact
  ;; Initial table slot: 5234
  (func $fn_7806 (type 0) (param i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    local.get 0
    i32.load8_u offset=95
    local.get 0
    i32.load8_u offset=31
    local.tee 1
    i32.const 2
    i32.add
    local.tee 3
    local.get 0
    i32.load8_u offset=63
    local.tee 2
    i32.const 1
    i32.shl
    i32.add
    i32.add
    i32.const 2
    i32.shr_u
    i32.store8 offset=96
    local.get 0
    local.get 2
    local.get 0
    i32.const 1
    i32.sub
    i32.load8_u
    local.tee 4
    i32.const 2
    i32.add
    local.tee 5
    local.get 1
    i32.const 1
    i32.shl
    i32.add
    i32.add
    i32.const 2
    i32.shr_u
    local.tee 1
    i32.store8 offset=97
    local.get 0
    local.get 1
    i32.store8 offset=64
    local.get 0
    local.get 0
    i32.const 33
    i32.sub
    i32.load8_u
    local.tee 2
    local.get 3
    local.get 4
    i32.const 1
    i32.shl
    i32.add
    i32.add
    i32.const 2
    i32.shr_u
    local.tee 1
    i32.store8 offset=98
    local.get 0
    local.get 1
    i32.store8 offset=65
    local.get 0
    local.get 1
    i32.store8 offset=32
    local.get 0
    local.get 5
    local.get 0
    i32.const 32
    i32.sub
    i32.load8_u
    local.tee 3
    i32.add
    local.get 2
    i32.const 1
    i32.shl
    i32.add
    i32.const 2
    i32.shr_u
    local.tee 1
    i32.store8 offset=99
    local.get 0
    local.get 1
    i32.store8 offset=66
    local.get 0
    local.get 1
    i32.store8 offset=33
    local.get 0
    local.get 1
    i32.store8
    local.get 0
    i32.const 29
    i32.sub
    i32.load8_u
    local.set 5
    local.get 0
    i32.const 30
    i32.sub
    i32.load8_u
    local.set 1
    local.get 0
    local.get 2
    local.get 0
    i32.const 31
    i32.sub
    i32.load8_u
    local.tee 4
    i32.add
    local.get 3
    i32.const 1
    i32.shl
    i32.add
    i32.const 2
    i32.add
    i32.const 2
    i32.shr_u
    local.tee 2
    i32.store8 offset=67
    local.get 0
    local.get 2
    i32.store8 offset=34
    local.get 0
    local.get 2
    i32.store8 offset=1
    local.get 0
    local.get 1
    local.get 3
    i32.add
    local.get 4
    i32.const 1
    i32.shl
    i32.add
    i32.const 2
    i32.add
    i32.const 2
    i32.shr_u
    local.tee 2
    i32.store8 offset=35
    local.get 0
    local.get 2
    i32.store8 offset=2
    local.get 0
    local.get 4
    local.get 5
    i32.add
    local.get 1
    i32.const 1
    i32.shl
    i32.add
    i32.const 2
    i32.add
    i32.const 2
    i32.shr_u
    i32.store8 offset=3)
  ;; Function 7807
  ;; Public source: LD4_C | third_party/externals/libwebp/src/dsp/dec.c | match: exact
  ;; Initial table slot: 5233
  (func $fn_7807 (type 0) (param i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    local.get 0
    i32.const 29
    i32.sub
    i32.load8_u
    local.tee 2
    i32.const 2
    i32.add
    local.tee 5
    local.get 0
    i32.const 31
    i32.sub
    i32.load8_u
    local.tee 3
    i32.add
    local.get 0
    i32.const 30
    i32.sub
    i32.load8_u
    local.tee 1
    i32.const 1
    i32.shl
    i32.add
    i32.const 2
    i32.shr_u
    local.tee 4
    i32.store8 offset=32
    local.get 0
    local.get 1
    i32.const 2
    i32.add
    local.tee 1
    local.get 0
    i32.const 32
    i32.sub
    i32.load8_u
    i32.add
    local.get 3
    i32.const 1
    i32.shl
    i32.add
    i32.const 2
    i32.shr_u
    i32.store8
    local.get 0
    local.get 0
    i32.const 28
    i32.sub
    i32.load8_u
    local.tee 3
    local.get 1
    local.get 2
    i32.const 1
    i32.shl
    i32.add
    i32.add
    i32.const 2
    i32.shr_u
    local.tee 1
    i32.store8 offset=64
    local.get 0
    local.get 4
    i32.store8 offset=1
    local.get 0
    local.get 1
    i32.store8 offset=33
    local.get 0
    local.get 0
    i32.const 27
    i32.sub
    i32.load8_u
    local.tee 4
    local.get 5
    local.get 3
    i32.const 1
    i32.shl
    i32.add
    i32.add
    i32.const 2
    i32.shr_u
    local.tee 2
    i32.store8 offset=96
    local.get 0
    local.get 1
    i32.store8 offset=2
    local.get 0
    local.get 2
    i32.store8 offset=65
    local.get 0
    local.get 2
    i32.store8 offset=34
    local.get 0
    local.get 2
    i32.store8 offset=3
    local.get 0
    local.get 0
    i32.const 26
    i32.sub
    i32.load8_u
    local.tee 2
    local.get 3
    local.get 4
    i32.const 1
    i32.shl
    i32.add
    i32.add
    i32.const 2
    i32.add
    i32.const 2
    i32.shr_u
    local.tee 3
    i32.store8 offset=97
    local.get 0
    local.get 0
    i32.const 25
    i32.sub
    i32.load8_u
    local.tee 1
    local.get 4
    local.get 2
    i32.const 1
    i32.shl
    i32.add
    i32.add
    i32.const 2
    i32.add
    i32.const 2
    i32.shr_u
    local.tee 4
    i32.store8 offset=98
    local.get 0
    local.get 3
    i32.store8 offset=35
    local.get 0
    local.get 3
    i32.store8 offset=66
    local.get 0
    local.get 1
    local.get 2
    i32.add
    local.get 1
    i32.const 1
    i32.shl
    i32.add
    i32.const 2
    i32.add
    i32.const 2
    i32.shr_u
    i32.store8 offset=99
    local.get 0
    local.get 4
    i32.store8 offset=67)
  ;; Function 7808
  ;; Public source: HFilter8i_C | third_party/externals/libwebp/src/dsp/dec.c | match: exact
  ;; Initial table slot: 5232
  (func $fn_7808 (type 11) (param i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 4
    i32.add
    i32.const 1
    local.get 2
    i32.const 8
    local.get 3
    local.get 4
    local.get 5
    call $fn_1090
    local.get 1
    i32.const 4
    i32.add
    i32.const 1
    local.get 2
    i32.const 8
    local.get 3
    local.get 4
    local.get 5
    call $fn_1090)
  ;; Function 7809
  ;; Initial table slot: 5231
  (func $fn_7809 (type 11) (param i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 1
    local.get 2
    i32.const 8
    local.get 3
    local.get 4
    local.get 5
    call $fn_1677
    local.get 1
    i32.const 1
    local.get 2
    i32.const 8
    local.get 3
    local.get 4
    local.get 5
    call $fn_1677)
  ;; Function 7810
  ;; Public source: HFilter16i_C | third_party/externals/libwebp/src/dsp/dec.c | match: exact
  ;; Initial table slot: 5230
  (func $fn_7810 (type 9) (param i32 i32 i32 i32 i32)
    local.get 0
    i32.const 4
    i32.add
    i32.const 1
    local.get 1
    i32.const 16
    local.get 2
    local.get 3
    local.get 4
    call $fn_1090
    local.get 0
    i32.const 8
    i32.add
    i32.const 1
    local.get 1
    i32.const 16
    local.get 2
    local.get 3
    local.get 4
    call $fn_1090
    local.get 0
    i32.const 12
    i32.add
    i32.const 1
    local.get 1
    i32.const 16
    local.get 2
    local.get 3
    local.get 4
    call $fn_1090)
  ;; Function 7811
  ;; Public source: SimpleHFilter16i_C | third_party/externals/libwebp/src/dsp/dec.c | match: exact
  ;; Initial table slot: 5229
  (func $fn_7811 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 4
    i32.add
    local.set 11
    local.get 2
    i32.const 1
    i32.shl
    i32.const 1
    i32.or
    local.set 12
    i32.const 1827984
    i32.load
    local.set 8
    i32.const 1827980
    i32.load
    local.set 9
    i32.const 1827976
    i32.load
    local.set 13
    i32.const 1827988
    i32.load
    local.set 10
    i32.const 0
    local.set 2
    loop  ;; label = @1
      local.get 12
      local.get 10
      local.get 11
      local.get 1
      local.get 2
      i32.mul
      i32.add
      local.tee 3
      i32.const 1
      i32.sub
      local.tee 6
      i32.load8_u
      local.tee 5
      local.get 3
      i32.load8_u
      local.tee 7
      i32.sub
      i32.add
      i32.load8_u
      i32.const 2
      i32.shl
      local.get 10
      local.get 3
      i32.const 2
      i32.sub
      i32.load8_u
      local.get 3
      i32.load8_u offset=1
      i32.sub
      local.tee 4
      i32.add
      i32.load8_u
      i32.add
      i32.ge_s
      if  ;; label = @2
        local.get 9
        local.get 4
        local.get 13
        i32.add
        i32.load8_s
        local.get 7
        local.get 5
        i32.sub
        i32.const 3
        i32.mul
        i32.add
        local.tee 4
        i32.const 4
        i32.add
        i32.const 3
        i32.shr_s
        i32.add
        i32.load8_s
        local.set 14
        local.get 6
        local.get 9
        local.get 4
        i32.const 3
        i32.add
        i32.const 3
        i32.shr_s
        i32.add
        i32.load8_s
        local.get 5
        local.get 8
        i32.add
        i32.add
        i32.load8_u
        i32.store8
        local.get 3
        local.get 8
        local.get 7
        local.get 14
        i32.sub
        i32.add
        i32.load8_u
        i32.store8
      end
      local.get 2
      i32.const 1
      i32.add
      local.tee 2
      i32.const 16
      i32.ne
      br_if 0 (;@1;)
    end
    local.get 0
    i32.const 8
    i32.add
    local.set 11
    i32.const 0
    local.set 2
    loop  ;; label = @1
      local.get 12
      local.get 10
      local.get 11
      local.get 1
      local.get 2
      i32.mul
      i32.add
      local.tee 3
      i32.const 1
      i32.sub
      local.tee 6
      i32.load8_u
      local.tee 5
      local.get 3
      i32.load8_u
      local.tee 7
      i32.sub
      i32.add
      i32.load8_u
      i32.const 2
      i32.shl
      local.get 10
      local.get 3
      i32.const 2
      i32.sub
      i32.load8_u
      local.get 3
      i32.load8_u offset=1
      i32.sub
      local.tee 4
      i32.add
      i32.load8_u
      i32.add
      i32.ge_s
      if  ;; label = @2
        local.get 9
        local.get 4
        local.get 13
        i32.add
        i32.load8_s
        local.get 7
        local.get 5
        i32.sub
        i32.const 3
        i32.mul
        i32.add
        local.tee 4
        i32.const 4
        i32.add
        i32.const 3
        i32.shr_s
        i32.add
        i32.load8_s
        local.set 14
        local.get 6
        local.get 9
        local.get 4
        i32.const 3
        i32.add
        i32.const 3
        i32.shr_s
        i32.add
        i32.load8_s
        local.get 5
        local.get 8
        i32.add
        i32.add
        i32.load8_u
        i32.store8
        local.get 3
        local.get 8
        local.get 7
        local.get 14
        i32.sub
        i32.add
        i32.load8_u
        i32.store8
      end
      local.get 2
      i32.const 1
      i32.add
      local.tee 2
      i32.const 16
      i32.ne
      br_if 0 (;@1;)
    end
    local.get 0
    i32.const 12
    i32.add
    local.set 7
    i32.const 0
    local.set 2
    loop  ;; label = @1
      local.get 12
      local.get 10
      local.get 7
      local.get 1
      local.get 2
      i32.mul
      i32.add
      local.tee 0
      i32.const 1
      i32.sub
      local.tee 11
      i32.load8_u
      local.tee 3
      local.get 0
      i32.load8_u
      local.tee 5
      i32.sub
      i32.add
      i32.load8_u
      i32.const 2
      i32.shl
      local.get 10
      local.get 0
      i32.const 2
      i32.sub
      i32.load8_u
      local.get 0
      i32.load8_u offset=1
      i32.sub
      local.tee 6
      i32.add
      i32.load8_u
      i32.add
      i32.ge_s
      if  ;; label = @2
        local.get 9
        local.get 6
        local.get 13
        i32.add
        i32.load8_s
        local.get 5
        local.get 3
        i32.sub
        i32.const 3
        i32.mul
        i32.add
        local.tee 6
        i32.const 4
        i32.add
        i32.const 3
        i32.shr_s
        i32.add
        i32.load8_s
        local.set 4
        local.get 11
        local.get 9
        local.get 6
        i32.const 3
        i32.add
        i32.const 3
        i32.shr_s
        i32.add
        i32.load8_s
        local.get 3
        local.get 8
        i32.add
        i32.add
        i32.load8_u
        i32.store8
        local.get 0
        local.get 8
        local.get 5
        local.get 4
        i32.sub
        i32.add
        i32.load8_u
        i32.store8
      end
      local.get 2
      i32.const 1
      i32.add
      local.tee 2
      i32.const 16
      i32.ne
      br_if 0 (;@1;)
    end)
  ;; Function 7812
  ;; Public source: SimpleVFilter16i_C | third_party/externals/libwebp/src/dsp/dec.c | match: exact
  ;; Initial table slot: 5228
  (func $fn_7812 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    i32.const 0
    local.get 1
    i32.sub
    local.set 12
    local.get 0
    local.get 1
    i32.const 2
    i32.shl
    local.tee 11
    i32.add
    local.set 6
    i32.const 0
    local.get 1
    i32.const 1
    i32.shl
    i32.sub
    local.set 13
    local.get 2
    i32.const 1
    i32.shl
    i32.const 1
    i32.or
    local.set 14
    i32.const 1827984
    i32.load
    local.set 0
    i32.const 1827980
    i32.load
    local.set 2
    i32.const 1827976
    i32.load
    local.set 15
    i32.const 1827988
    i32.load
    local.set 10
    loop  ;; label = @1
      local.get 14
      local.get 10
      local.get 4
      local.get 6
      i32.add
      local.tee 3
      local.get 12
      i32.add
      local.tee 7
      i32.load8_u
      local.tee 8
      local.get 3
      i32.load8_u
      local.tee 9
      i32.sub
      i32.add
      i32.load8_u
      i32.const 2
      i32.shl
      local.get 10
      local.get 3
      local.get 13
      i32.add
      i32.load8_u
      local.get 1
      local.get 3
      i32.add
      i32.load8_u
      i32.sub
      local.tee 5
      i32.add
      i32.load8_u
      i32.add
      i32.ge_s
      if  ;; label = @2
        local.get 2
        local.get 5
        local.get 15
        i32.add
        i32.load8_s
        local.get 9
        local.get 8
        i32.sub
        i32.const 3
        i32.mul
        i32.add
        local.tee 5
        i32.const 4
        i32.add
        i32.const 3
        i32.shr_s
        i32.add
        i32.load8_s
        local.set 16
        local.get 7
        local.get 2
        local.get 5
        i32.const 3
        i32.add
        i32.const 3
        i32.shr_s
        i32.add
        i32.load8_s
        local.get 0
        local.get 8
        i32.add
        i32.add
        i32.load8_u
        i32.store8
        local.get 3
        local.get 0
        local.get 9
        local.get 16
        i32.sub
        i32.add
        i32.load8_u
        i32.store8
      end
      local.get 4
      i32.const 1
      i32.add
      local.tee 4
      i32.const 16
      i32.ne
      br_if 0 (;@1;)
    end
    local.get 6
    local.get 11
    i32.add
    local.set 6
    i32.const 0
    local.set 4
    loop  ;; label = @1
      local.get 14
      local.get 10
      local.get 4
      local.get 6
      i32.add
      local.tee 3
      local.get 12
      i32.add
      local.tee 7
      i32.load8_u
      local.tee 8
      local.get 3
      i32.load8_u
      local.tee 9
      i32.sub
      i32.add
      i32.load8_u
      i32.const 2
      i32.shl
      local.get 10
      local.get 3
      local.get 13
      i32.add
      i32.load8_u
      local.get 1
      local.get 3
      i32.add
      i32.load8_u
      i32.sub
      local.tee 5
      i32.add
      i32.load8_u
      i32.add
      i32.ge_s
      if  ;; label = @2
        local.get 2
        local.get 5
        local.get 15
        i32.add
        i32.load8_s
        local.get 9
        local.get 8
        i32.sub
        i32.const 3
        i32.mul
        i32.add
        local.tee 5
        i32.const 4
        i32.add
        i32.const 3
        i32.shr_s
        i32.add
        i32.load8_s
        local.set 16
        local.get 7
        local.get 2
        local.get 5
        i32.const 3
        i32.add
        i32.const 3
        i32.shr_s
        i32.add
        i32.load8_s
        local.get 0
        local.get 8
        i32.add
        i32.add
        i32.load8_u
        i32.store8
        local.get 3
        local.get 0
        local.get 9
        local.get 16
        i32.sub
        i32.add
        i32.load8_u
        i32.store8
      end
      local.get 4
      i32.const 1
      i32.add
      local.tee 4
      i32.const 16
      i32.ne
      br_if 0 (;@1;)
    end
    local.get 6
    local.get 11
    i32.add
    local.set 8
    i32.const 0
    local.set 4
    loop  ;; label = @1
      local.get 14
      local.get 10
      local.get 4
      local.get 8
      i32.add
      local.tee 3
      local.get 12
      i32.add
      local.tee 9
      i32.load8_u
      local.tee 11
      local.get 3
      i32.load8_u
      local.tee 6
      i32.sub
      i32.add
      i32.load8_u
      i32.const 2
      i32.shl
      local.get 10
      local.get 3
      local.get 13
      i32.add
      i32.load8_u
      local.get 1
      local.get 3
      i32.add
      i32.load8_u
      i32.sub
      local.tee 7
      i32.add
      i32.load8_u
      i32.add
      i32.ge_s
      if  ;; label = @2
        local.get 2
        local.get 7
        local.get 15
        i32.add
        i32.load8_s
        local.get 6
        local.get 11
        i32.sub
        i32.const 3
        i32.mul
        i32.add
        local.tee 7
        i32.const 4
        i32.add
        i32.const 3
        i32.shr_s
        i32.add
        i32.load8_s
        local.set 5
        local.get 9
        local.get 2
        local.get 7
        i32.const 3
        i32.add
        i32.const 3
        i32.shr_s
        i32.add
        i32.load8_s
        local.get 0
        local.get 11
        i32.add
        i32.add
        i32.load8_u
        i32.store8
        local.get 3
        local.get 0
        local.get 6
        local.get 5
        i32.sub
        i32.add
        i32.load8_u
        i32.store8
      end
      local.get 4
      i32.const 1
      i32.add
      local.tee 4
      i32.const 16
      i32.ne
      br_if 0 (;@1;)
    end)
  ;; Function 7813
  ;; Public source: SimpleHFilter16_C | third_party/externals/libwebp/src/dsp/dec.c | match: exact
  ;; Initial table slot: 5227
  (func $fn_7813 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 2
    i32.const 1
    i32.shl
    i32.const 1
    i32.or
    local.set 10
    i32.const 1827984
    i32.load
    local.set 5
    i32.const 1827980
    i32.load
    local.set 6
    i32.const 1827976
    i32.load
    local.set 11
    i32.const 1827988
    i32.load
    local.set 7
    loop  ;; label = @1
      local.get 10
      local.get 7
      local.get 0
      local.get 1
      local.get 3
      i32.mul
      i32.add
      local.tee 2
      i32.const 1
      i32.sub
      local.tee 12
      i32.load8_u
      local.tee 8
      local.get 2
      i32.load8_u
      local.tee 9
      i32.sub
      i32.add
      i32.load8_u
      i32.const 2
      i32.shl
      local.get 7
      local.get 2
      i32.const 2
      i32.sub
      i32.load8_u
      local.get 2
      i32.load8_u offset=1
      i32.sub
      local.tee 4
      i32.add
      i32.load8_u
      i32.add
      i32.ge_s
      if  ;; label = @2
        local.get 6
        local.get 4
        local.get 11
        i32.add
        i32.load8_s
        local.get 9
        local.get 8
        i32.sub
        i32.const 3
        i32.mul
        i32.add
        local.tee 4
        i32.const 4
        i32.add
        i32.const 3
        i32.shr_s
        i32.add
        i32.load8_s
        local.set 13
        local.get 12
        local.get 6
        local.get 4
        i32.const 3
        i32.add
        i32.const 3
        i32.shr_s
        i32.add
        i32.load8_s
        local.get 5
        local.get 8
        i32.add
        i32.add
        i32.load8_u
        i32.store8
        local.get 2
        local.get 5
        local.get 9
        local.get 13
        i32.sub
        i32.add
        i32.load8_u
        i32.store8
      end
      local.get 3
      i32.const 1
      i32.add
      local.tee 3
      i32.const 16
      i32.ne
      br_if 0 (;@1;)
    end)
  ;; Function 7814
  ;; Public source: SimpleVFilter16_C | third_party/externals/libwebp/src/dsp/dec.c | match: exact
  ;; Initial table slot: 5226
  (func $fn_7814 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    i32.const 0
    local.get 1
    i32.sub
    local.set 10
    i32.const 0
    local.get 1
    i32.const 1
    i32.shl
    i32.sub
    local.set 11
    local.get 2
    i32.const 1
    i32.shl
    i32.const 1
    i32.or
    local.set 12
    i32.const 1827984
    i32.load
    local.set 5
    i32.const 1827980
    i32.load
    local.set 6
    i32.const 1827976
    i32.load
    local.set 13
    i32.const 1827988
    i32.load
    local.set 7
    loop  ;; label = @1
      local.get 12
      local.get 7
      local.get 0
      local.get 3
      i32.add
      local.tee 2
      local.get 10
      i32.add
      local.tee 14
      i32.load8_u
      local.tee 8
      local.get 2
      i32.load8_u
      local.tee 9
      i32.sub
      i32.add
      i32.load8_u
      i32.const 2
      i32.shl
      local.get 7
      local.get 2
      local.get 11
      i32.add
      i32.load8_u
      local.get 1
      local.get 2
      i32.add
      i32.load8_u
      i32.sub
      local.tee 4
      i32.add
      i32.load8_u
      i32.add
      i32.ge_s
      if  ;; label = @2
        local.get 6
        local.get 4
        local.get 13
        i32.add
        i32.load8_s
        local.get 9
        local.get 8
        i32.sub
        i32.const 3
        i32.mul
        i32.add
        local.tee 4
        i32.const 4
        i32.add
        i32.const 3
        i32.shr_s
        i32.add
        i32.load8_s
        local.set 15
        local.get 14
        local.get 6
        local.get 4
        i32.const 3
        i32.add
        i32.const 3
        i32.shr_s
        i32.add
        i32.load8_s
        local.get 5
        local.get 8
        i32.add
        i32.add
        i32.load8_u
        i32.store8
        local.get 2
        local.get 5
        local.get 9
        local.get 15
        i32.sub
        i32.add
        i32.load8_u
        i32.store8
      end
      local.get 3
      i32.const 1
      i32.add
      local.tee 3
      i32.const 16
      i32.ne
      br_if 0 (;@1;)
    end)
  ;; Function 7815
  ;; Public source: VFilter8i_C | third_party/externals/libwebp/src/dsp/dec.c | match: exact
  ;; Initial table slot: 5225
  (func $fn_7815 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32)
    local.get 0
    local.get 2
    i32.const 2
    i32.shl
    local.tee 6
    i32.add
    local.get 2
    i32.const 1
    i32.const 8
    local.get 3
    local.get 4
    local.get 5
    call $fn_1090
    local.get 1
    local.get 6
    i32.add
    local.get 2
    i32.const 1
    i32.const 8
    local.get 3
    local.get 4
    local.get 5
    call $fn_1090)
  ;; Function 7816
  ;; Public source: portable::debug_a_255(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 310
  (func $fn_7816 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 i32)
    local.get 0
    i32.load offset=4
    local.tee 13
    i32.load
    local.get 13
    i32.load offset=4
    local.get 2
    i32.mul
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 7
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.mul
    local.tee 12
    f32x4.add
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.lt
    v128.bitselect
    local.tee 12
    f32x4.nearest
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    local.get 12
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    local.tee 12
    i32.const 16
    i32x4.shl
    local.get 12
    i32.const 8
    i32x4.shl
    v128.or
    local.get 12
    i32.const 24
    i32x4.shl
    v128.or
    local.get 12
    v128.or
    v128.store align=4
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
  ;; Function 7817
  ;; Initial table slot: 5224
  (func $fn_7817 (type 11) (param i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 2
    i32.const 1
    i32.const 8
    local.get 3
    local.get 4
    local.get 5
    call $fn_1677
    local.get 1
    local.get 2
    i32.const 1
    i32.const 8
    local.get 3
    local.get 4
    local.get 5
    call $fn_1677)
  ;; Function 7818
  ;; Initial table slot: 5223
  (func $fn_7818 (type 9) (param i32 i32 i32 i32 i32)
    local.get 0
    i32.const 1
    local.get 1
    i32.const 16
    local.get 2
    local.get 3
    local.get 4
    call $fn_1677)
  ;; Function 7819
  ;; Public source: VFilter16i_C | third_party/externals/libwebp/src/dsp/dec.c | match: exact
  ;; Initial table slot: 5222
  (func $fn_7819 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    local.get 0
    local.get 1
    i32.const 2
    i32.shl
    local.tee 5
    i32.add
    local.tee 0
    local.get 1
    i32.const 1
    i32.const 16
    local.get 2
    local.get 3
    local.get 4
    call $fn_1090
    local.get 0
    local.get 5
    i32.add
    local.tee 0
    local.get 1
    i32.const 1
    i32.const 16
    local.get 2
    local.get 3
    local.get 4
    call $fn_1090
    local.get 0
    local.get 5
    i32.add
    local.get 1
    i32.const 1
    i32.const 16
    local.get 2
    local.get 3
    local.get 4
    call $fn_1090)
  ;; Function 7820
  ;; Initial table slot: 5221
  (func $fn_7820 (type 9) (param i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    i32.const 1
    i32.const 16
    local.get 2
    local.get 3
    local.get 4
    call $fn_1677)
  ;; Function 7821
  ;; Public source: TransformDCUV_C | third_party/externals/libwebp/src/dsp/dec.c | match: exact
  ;; Initial table slot: 5220
  (func $fn_7821 (type 2) (param i32 i32)
    local.get 0
    i32.load16_u
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.const 1867096
      i32.load
      call_indirect (type 2)
    end
    local.get 0
    i32.load16_u offset=32
    if  ;; label = @1
      local.get 0
      i32.const 32
      i32.add
      local.get 1
      i32.const 4
      i32.add
      i32.const 1867096
      i32.load
      call_indirect (type 2)
    end
    local.get 0
    i32.load16_u offset=64
    if  ;; label = @1
      local.get 0
      i32.const -64
      i32.sub
      local.get 1
      i32.const 128
      i32.add
      i32.const 1867096
      i32.load
      call_indirect (type 2)
    end
    local.get 0
    i32.load16_u offset=96
    if  ;; label = @1
      local.get 0
      i32.const 96
      i32.add
      local.get 1
      i32.const 132
      i32.add
      i32.const 1867096
      i32.load
      call_indirect (type 2)
    end)
  ;; Function 7822
  ;; Public source: TransformUV_C | third_party/externals/libwebp/src/dsp/dec.c | match: exact
  ;; Initial table slot: 5219
  (func $fn_7822 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    i32.const 1
    i32.const 1867084
    i32.load
    call_indirect (type 4)
    local.get 0
    i32.const -64
    i32.sub
    local.get 1
    i32.const 128
    i32.add
    i32.const 1
    i32.const 1867084
    i32.load
    call_indirect (type 4))
  ;; Function 7823
  ;; Initial table slot: 5218
  (func $fn_7823 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.const 255
    local.get 1
    i32.load8_u offset=32
    local.get 0
    i32.load16_s offset=2
    local.tee 4
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    local.get 4
    i32.add
    local.tee 5
    local.get 0
    i32.load16_s offset=8
    local.tee 3
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    local.tee 7
    local.get 0
    i32.load16_s
    i32.const 4
    i32.add
    local.tee 6
    i32.add
    local.tee 2
    i32.add
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 0
    i32.const 0
    local.get 0
    i32.const 0
    i32.gt_s
    select
    local.tee 0
    local.get 0
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=32
    local.get 1
    i32.const 255
    local.get 1
    i32.load8_u offset=33
    local.get 2
    local.get 4
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    local.tee 0
    i32.add
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 4
    i32.const 0
    local.get 4
    i32.const 0
    i32.gt_s
    select
    local.tee 4
    local.get 4
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=33
    local.get 1
    i32.const 255
    local.get 1
    i32.load8_u offset=34
    local.get 2
    local.get 0
    i32.sub
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 4
    i32.const 0
    local.get 4
    i32.const 0
    i32.gt_s
    select
    local.tee 4
    local.get 4
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=34
    local.get 1
    i32.const 255
    local.get 1
    i32.load8_u offset=35
    local.get 2
    local.get 5
    i32.sub
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 2
    i32.const 0
    local.get 2
    i32.const 0
    i32.gt_s
    select
    local.tee 2
    local.get 2
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=35
    local.get 1
    i32.const 255
    local.get 1
    i32.load8_u
    local.get 3
    local.get 3
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    i32.add
    local.tee 4
    local.get 6
    i32.add
    local.tee 2
    local.get 5
    i32.add
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 3
    i32.const 0
    local.get 3
    i32.const 0
    i32.gt_s
    select
    local.tee 3
    local.get 3
    i32.const 255
    i32.ge_s
    select
    i32.store8
    local.get 1
    i32.const 255
    local.get 1
    i32.load8_u offset=1
    local.get 0
    local.get 2
    i32.add
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 3
    i32.const 0
    local.get 3
    i32.const 0
    i32.gt_s
    select
    local.tee 3
    local.get 3
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=1
    local.get 1
    i32.const 255
    local.get 1
    i32.load8_u offset=2
    local.get 2
    local.get 0
    i32.sub
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 3
    i32.const 0
    local.get 3
    i32.const 0
    i32.gt_s
    select
    local.tee 3
    local.get 3
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=2
    local.get 1
    i32.const 255
    local.get 1
    i32.load8_u offset=3
    local.get 2
    local.get 5
    i32.sub
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 2
    i32.const 0
    local.get 2
    i32.const 0
    i32.gt_s
    select
    local.tee 2
    local.get 2
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=3
    local.get 1
    i32.const 255
    local.get 1
    i32.load8_u offset=64
    local.get 5
    local.get 6
    local.get 7
    i32.sub
    local.tee 2
    i32.add
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 3
    i32.const 0
    local.get 3
    i32.const 0
    i32.gt_s
    select
    local.tee 3
    local.get 3
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=64
    local.get 1
    i32.const 255
    local.get 1
    i32.load8_u offset=65
    local.get 0
    local.get 2
    i32.add
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 3
    i32.const 0
    local.get 3
    i32.const 0
    i32.gt_s
    select
    local.tee 3
    local.get 3
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=65
    local.get 1
    i32.const 255
    local.get 1
    i32.load8_u offset=66
    local.get 2
    local.get 0
    i32.sub
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 3
    i32.const 0
    local.get 3
    i32.const 0
    i32.gt_s
    select
    local.tee 3
    local.get 3
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=66
    local.get 1
    i32.const 255
    local.get 1
    i32.load8_u offset=67
    local.get 2
    local.get 5
    i32.sub
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 2
    i32.const 0
    local.get 2
    i32.const 0
    i32.gt_s
    select
    local.tee 2
    local.get 2
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=67
    local.get 1
    i32.const 255
    local.get 1
    i32.load8_u offset=96
    local.get 6
    local.get 4
    i32.sub
    local.tee 6
    local.get 5
    i32.add
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 2
    i32.const 0
    local.get 2
    i32.const 0
    i32.gt_s
    select
    local.tee 2
    local.get 2
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=96
    local.get 1
    i32.const 255
    local.get 1
    i32.load8_u offset=97
    local.get 0
    local.get 6
    i32.add
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 2
    i32.const 0
    local.get 2
    i32.const 0
    i32.gt_s
    select
    local.tee 2
    local.get 2
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=97
    local.get 1
    i32.const 255
    local.get 1
    i32.load8_u offset=98
    local.get 6
    local.get 0
    i32.sub
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 0
    i32.const 0
    local.get 0
    i32.const 0
    i32.gt_s
    select
    local.tee 0
    local.get 0
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=98
    local.get 1
    i32.const 255
    local.get 1
    i32.load8_u offset=99
    local.get 6
    local.get 5
    i32.sub
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 0
    i32.const 0
    local.get 0
    i32.const 0
    i32.gt_s
    select
    local.tee 0
    local.get 0
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=99)
  ;; Function 7824
  ;; Public source: TransformDC_C | third_party/externals/libwebp/src/dsp/dec.c | match: exact
  ;; Initial table slot: 5217
  (func $fn_7824 (type 2) (param i32 i32)
    (local i32)
    local.get 1
    i32.const 255
    local.get 0
    i32.load16_s
    i32.const 4
    i32.add
    i32.const 3
    i32.shr_s
    local.tee 0
    local.get 1
    i32.load8_u
    i32.add
    local.tee 2
    i32.const 0
    local.get 2
    i32.const 0
    i32.gt_s
    select
    local.tee 2
    local.get 2
    i32.const 255
    i32.ge_s
    select
    i32.store8
    local.get 1
    i32.const 255
    local.get 0
    local.get 1
    i32.load8_u offset=1
    i32.add
    local.tee 2
    i32.const 0
    local.get 2
    i32.const 0
    i32.gt_s
    select
    local.tee 2
    local.get 2
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=1
    local.get 1
    i32.const 255
    local.get 0
    local.get 1
    i32.load8_u offset=2
    i32.add
    local.tee 2
    i32.const 0
    local.get 2
    i32.const 0
    i32.gt_s
    select
    local.tee 2
    local.get 2
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=2
    local.get 1
    i32.const 255
    local.get 0
    local.get 1
    i32.load8_u offset=3
    i32.add
    local.tee 2
    i32.const 0
    local.get 2
    i32.const 0
    i32.gt_s
    select
    local.tee 2
    local.get 2
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=3
    local.get 1
    i32.const 255
    local.get 0
    local.get 1
    i32.load8_u offset=32
    i32.add
    local.tee 2
    i32.const 0
    local.get 2
    i32.const 0
    i32.gt_s
    select
    local.tee 2
    local.get 2
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=32
    local.get 1
    i32.const 255
    local.get 0
    local.get 1
    i32.load8_u offset=33
    i32.add
    local.tee 2
    i32.const 0
    local.get 2
    i32.const 0
    i32.gt_s
    select
    local.tee 2
    local.get 2
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=33
    local.get 1
    i32.const 255
    local.get 0
    local.get 1
    i32.load8_u offset=34
    i32.add
    local.tee 2
    i32.const 0
    local.get 2
    i32.const 0
    i32.gt_s
    select
    local.tee 2
    local.get 2
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=34
    local.get 1
    i32.const 255
    local.get 0
    local.get 1
    i32.load8_u offset=35
    i32.add
    local.tee 2
    i32.const 0
    local.get 2
    i32.const 0
    i32.gt_s
    select
    local.tee 2
    local.get 2
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=35
    local.get 1
    i32.const 255
    local.get 0
    local.get 1
    i32.load8_u offset=64
    i32.add
    local.tee 2
    i32.const 0
    local.get 2
    i32.const 0
    i32.gt_s
    select
    local.tee 2
    local.get 2
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=64
    local.get 1
    i32.const 255
    local.get 0
    local.get 1
    i32.load8_u offset=65
    i32.add
    local.tee 2
    i32.const 0
    local.get 2
    i32.const 0
    i32.gt_s
    select
    local.tee 2
    local.get 2
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=65
    local.get 1
    i32.const 255
    local.get 0
    local.get 1
    i32.load8_u offset=66
    i32.add
    local.tee 2
    i32.const 0
    local.get 2
    i32.const 0
    i32.gt_s
    select
    local.tee 2
    local.get 2
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=66
    local.get 1
    i32.const 255
    local.get 0
    local.get 1
    i32.load8_u offset=67
    i32.add
    local.tee 2
    i32.const 0
    local.get 2
    i32.const 0
    i32.gt_s
    select
    local.tee 2
    local.get 2
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=67
    local.get 1
    i32.const 255
    local.get 0
    local.get 1
    i32.load8_u offset=96
    i32.add
    local.tee 2
    i32.const 0
    local.get 2
    i32.const 0
    i32.gt_s
    select
    local.tee 2
    local.get 2
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=96
    local.get 1
    i32.const 255
    local.get 0
    local.get 1
    i32.load8_u offset=97
    i32.add
    local.tee 2
    i32.const 0
    local.get 2
    i32.const 0
    i32.gt_s
    select
    local.tee 2
    local.get 2
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=97
    local.get 1
    i32.const 255
    local.get 0
    local.get 1
    i32.load8_u offset=98
    i32.add
    local.tee 2
    i32.const 0
    local.get 2
    i32.const 0
    i32.gt_s
    select
    local.tee 2
    local.get 2
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=98
    local.get 1
    i32.const 255
    local.get 0
    local.get 1
    i32.load8_u offset=99
    i32.add
    local.tee 0
    i32.const 0
    local.get 0
    i32.const 0
    i32.gt_s
    select
    local.tee 0
    local.get 0
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=99)
  ;; Function 7825
  ;; Public source: TransformWHT_C | third_party/externals/libwebp/src/dsp/dec.c | match: exact
  ;; Initial table slot: 5216
  (func $fn_7825 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    local.get 0
    i32.load16_s
    local.tee 3
    local.get 0
    i32.load16_s offset=24
    local.tee 6
    i32.sub
    local.tee 4
    local.get 0
    i32.load16_s offset=8
    local.tee 2
    local.get 0
    i32.load16_s offset=16
    local.tee 7
    i32.sub
    local.tee 11
    i32.sub
    i32.const 3
    i32.add
    local.tee 8
    local.get 0
    i32.load16_s offset=6
    local.tee 5
    local.get 0
    i32.load16_s offset=30
    local.tee 9
    i32.sub
    local.tee 12
    local.get 0
    i32.load16_s offset=14
    local.tee 13
    local.get 0
    i32.load16_s offset=22
    local.tee 14
    i32.sub
    local.tee 18
    i32.sub
    local.tee 10
    i32.sub
    local.tee 15
    local.get 0
    i32.load16_s offset=2
    local.tee 16
    local.get 0
    i32.load16_s offset=26
    local.tee 17
    i32.sub
    local.tee 19
    local.get 0
    i32.load16_s offset=10
    local.tee 20
    local.get 0
    i32.load16_s offset=18
    local.tee 21
    i32.sub
    local.tee 22
    i32.sub
    local.tee 23
    local.get 0
    i32.load16_s offset=4
    local.tee 24
    local.get 0
    i32.load16_s offset=28
    local.tee 25
    i32.sub
    local.tee 26
    local.get 0
    i32.load16_s offset=12
    local.tee 27
    local.get 0
    i32.load16_s offset=20
    local.tee 0
    i32.sub
    local.tee 28
    i32.sub
    local.tee 29
    i32.sub
    local.tee 30
    i32.sub
    i32.const 3
    i32.shr_u
    i32.store16 offset=480
    local.get 1
    local.get 8
    local.get 10
    i32.add
    local.tee 8
    local.get 23
    local.get 29
    i32.add
    local.tee 10
    i32.sub
    i32.const 3
    i32.shr_u
    i32.store16 offset=448
    local.get 1
    local.get 15
    local.get 30
    i32.add
    i32.const 3
    i32.shr_u
    i32.store16 offset=416
    local.get 1
    local.get 8
    local.get 10
    i32.add
    i32.const 3
    i32.shr_u
    i32.store16 offset=384
    local.get 1
    local.get 3
    local.get 6
    i32.add
    local.tee 3
    local.get 2
    local.get 7
    i32.add
    local.tee 6
    i32.sub
    i32.const 3
    i32.add
    local.tee 2
    local.get 5
    local.get 9
    i32.add
    local.tee 7
    local.get 13
    local.get 14
    i32.add
    local.tee 8
    i32.sub
    local.tee 5
    i32.sub
    local.tee 9
    local.get 16
    local.get 17
    i32.add
    local.tee 13
    local.get 20
    local.get 21
    i32.add
    local.tee 14
    i32.sub
    local.tee 10
    local.get 24
    local.get 25
    i32.add
    local.tee 15
    local.get 0
    local.get 27
    i32.add
    local.tee 0
    i32.sub
    local.tee 16
    i32.sub
    local.tee 17
    i32.sub
    i32.const 3
    i32.shr_u
    i32.store16 offset=352
    local.get 1
    local.get 2
    local.get 5
    i32.add
    local.tee 2
    local.get 10
    local.get 16
    i32.add
    local.tee 5
    i32.sub
    i32.const 3
    i32.shr_u
    i32.store16 offset=320
    local.get 1
    local.get 9
    local.get 17
    i32.add
    i32.const 3
    i32.shr_u
    i32.store16 offset=288
    local.get 1
    local.get 2
    local.get 5
    i32.add
    i32.const 3
    i32.shr_u
    i32.store16 offset=256
    local.get 1
    local.get 4
    local.get 11
    i32.add
    i32.const 3
    i32.add
    local.tee 4
    local.get 12
    local.get 18
    i32.add
    local.tee 2
    i32.sub
    local.tee 11
    local.get 19
    local.get 22
    i32.add
    local.tee 5
    local.get 26
    local.get 28
    i32.add
    local.tee 9
    i32.sub
    local.tee 12
    i32.sub
    i32.const 3
    i32.shr_u
    i32.store16 offset=224
    local.get 1
    local.get 2
    local.get 4
    i32.add
    local.tee 4
    local.get 5
    local.get 9
    i32.add
    local.tee 2
    i32.sub
    i32.const 3
    i32.shr_u
    i32.store16 offset=192
    local.get 1
    local.get 11
    local.get 12
    i32.add
    i32.const 3
    i32.shr_u
    i32.store16 offset=160
    local.get 1
    local.get 2
    local.get 4
    i32.add
    i32.const 3
    i32.shr_u
    i32.store16 offset=128
    local.get 1
    local.get 3
    local.get 6
    i32.add
    i32.const 3
    i32.add
    local.tee 3
    local.get 7
    local.get 8
    i32.add
    local.tee 6
    i32.sub
    local.tee 4
    local.get 13
    local.get 14
    i32.add
    local.tee 2
    local.get 0
    local.get 15
    i32.add
    local.tee 0
    i32.sub
    local.tee 7
    i32.sub
    i32.const 3
    i32.shr_u
    i32.store16 offset=96
    local.get 1
    local.get 3
    local.get 6
    i32.add
    local.tee 3
    local.get 0
    local.get 2
    i32.add
    local.tee 0
    i32.sub
    i32.const 3
    i32.shr_u
    i32.store16 offset=64
    local.get 1
    local.get 4
    local.get 7
    i32.add
    i32.const 3
    i32.shr_u
    i32.store16 offset=32
    local.get 1
    local.get 0
    local.get 3
    i32.add
    i32.const 3
    i32.shr_u
    i32.store16)
  ;; Function 7826
  ;; Public source: TransformTwo_C | third_party/externals/libwebp/src/dsp/dec.c | match: exact
  ;; Initial table slot: 5215
  (func $fn_7826 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 1
    call $fn_4516
    local.get 2
    if  ;; label = @1
      local.get 0
      i32.const 32
      i32.add
      local.get 1
      i32.const 4
      i32.add
      call $fn_4516
    end)
  ;; Function 7827
  ;; Public source: portable::debug_b_255(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 309
  (func $fn_7827 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 i32)
    local.get 0
    i32.load offset=4
    local.tee 13
    i32.load
    local.get 13
    i32.load offset=4
    local.get 2
    i32.mul
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 6
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.mul
    local.tee 12
    f32x4.add
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.lt
    v128.bitselect
    local.tee 12
    f32x4.nearest
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    local.get 12
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    i32.const 16
    i32x4.shl
    v128.const i32x4 0xff000000 0xff000000 0xff000000 0xff000000
    v128.or
    v128.store align=4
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
  ;; Function 7828
  ;; Public source: AccumulateSSE_C | third_party/externals/libwebp/src/dsp/ssim.c | match: exact
  ;; Initial table slot: 5214
  (func $fn_7828 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 v128 v128)
    local.get 2
    i32.const 0
    i32.le_s
    if  ;; label = @1
      i32.const 0
      return
    end
    block  ;; label = @1
      local.get 2
      i32.const 4
      i32.ge_u
      if  ;; label = @2
        local.get 2
        i32.const 2147483644
        i32.and
        local.set 4
        loop  ;; label = @3
          local.get 0
          local.get 3
          i32.add
          v128.load32_zero align=1
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.get 1
          local.get 3
          i32.add
          v128.load32_zero align=1
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.sub
          local.tee 6
          local.get 6
          i32x4.mul
          local.get 5
          i32x4.add
          local.set 5
          local.get 3
          i32.const 4
          i32.add
          local.tee 3
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 5
        local.get 5
        local.get 5
        i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
        i32x4.add
        local.tee 5
        local.get 5
        local.get 5
        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
        i32x4.add
        i32x4.extract_lane 0
        local.set 3
        local.get 2
        local.get 4
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 3
        local.get 0
        local.get 4
        i32.add
        i32.load8_u
        local.get 1
        local.get 4
        i32.add
        i32.load8_u
        i32.sub
        local.tee 3
        local.get 3
        i32.mul
        i32.add
        local.set 3
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 3)
  ;; Function 7829
  ;; Public source: SSIMGetClipped_C | third_party/externals/libwebp/src/dsp/ssim.c | match: exact
  ;; Initial table slot: 5213
  (func $fn_7829 (type 40) (param i32 i32 i32 i32 i32 i32 i32 i32) (result f64)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i64 i64 i64 i64 i64 i64 i64 i64 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f64)
    f64.const 0x1p+0 (;=1;)
    local.set 44
    block (result i64)  ;; label = @1
      i32.const 3
      local.get 5
      local.get 5
      i32.const 3
      i32.le_s
      select
      i32.const 3
      i32.sub
      local.tee 30
      local.get 5
      i32.const 3
      i32.add
      local.tee 31
      local.get 7
      i32.const 1
      i32.sub
      local.tee 7
      local.get 7
      local.get 31
      i32.gt_s
      select
      local.tee 41
      i32.gt_s
      if  ;; label = @2
        i64.const 0
        br 1 (;@1;)
      end
      i64.const 0
      i32.const 3
      local.get 4
      local.get 4
      i32.const 3
      i32.le_s
      select
      local.tee 7
      i32.const 3
      i32.sub
      local.tee 31
      local.get 4
      i32.const 3
      i32.add
      local.tee 28
      local.get 6
      i32.const 1
      i32.sub
      local.tee 6
      local.get 6
      local.get 28
      i32.gt_s
      select
      local.tee 36
      i32.gt_s
      br_if 0 (;@1;)
      drop
      local.get 2
      local.get 3
      local.get 30
      i32.mul
      i32.add
      local.set 34
      local.get 0
      local.get 1
      local.get 30
      i32.mul
      i32.add
      local.set 35
      local.get 31
      local.get 36
      local.get 7
      i32.sub
      i32.const 4
      i32.add
      local.tee 37
      i32.const -4
      i32.and
      local.tee 38
      i32.add
      local.set 6
      i32.const 0
      local.set 2
      i32.const 0
      local.set 0
      i32.const 0
      local.set 28
      loop  ;; label = @2
        local.get 30
        local.get 5
        i32.sub
        i32.const 2
        i32.shl
        i32.const 818812
        i32.add
        i32.load
        local.set 39
        block  ;; label = @3
          block  ;; label = @4
            local.get 37
            i32.const 4
            i32.lt_u
            if  ;; label = @5
              local.get 31
              local.set 7
              br 1 (;@4;)
            end
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 27
            i32x4.replace_lane 0
            local.set 8
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 33
            i32x4.replace_lane 0
            local.set 10
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 32
            i32x4.replace_lane 0
            local.set 11
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 28
            i32x4.replace_lane 0
            local.set 12
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 0
            i32x4.replace_lane 0
            local.set 13
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 2
            i32x4.replace_lane 0
            local.set 14
            local.get 39
            i32x4.splat
            local.set 16
            i32.const 0
            local.set 7
            loop  ;; label = @5
              local.get 16
              local.get 7
              local.get 31
              i32.add
              local.tee 0
              local.get 4
              i32.sub
              i32.const 2
              i32.shl
              i32.const 818812
              i32.add
              v128.load align=4
              i32x4.mul
              local.tee 9
              local.get 8
              i32x4.add
              local.set 8
              local.get 9
              local.get 0
              local.get 34
              i32.add
              v128.load32_zero align=1
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 15
              i32x4.mul
              local.tee 17
              local.get 11
              i32x4.add
              local.set 11
              local.get 9
              local.get 0
              local.get 35
              i32.add
              v128.load32_zero align=1
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 18
              i32x4.mul
              local.tee 9
              local.get 10
              i32x4.add
              local.set 10
              local.get 17
              local.get 15
              i32x4.mul
              local.get 14
              i32x4.add
              local.set 14
              local.get 9
              local.get 15
              i32x4.mul
              local.get 13
              i32x4.add
              local.set 13
              local.get 9
              local.get 18
              i32x4.mul
              local.get 12
              i32x4.add
              local.set 12
              local.get 7
              i32.const 4
              i32.add
              local.tee 7
              local.get 38
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 8
            local.get 8
            local.get 9
            i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
            i32x4.add
            local.tee 8
            local.get 8
            local.get 8
            i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
            i32x4.add
            i32x4.extract_lane 0
            local.set 27
            local.get 10
            local.get 10
            local.get 8
            i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
            i32x4.add
            local.tee 8
            local.get 8
            local.get 8
            i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
            i32x4.add
            i32x4.extract_lane 0
            local.set 33
            local.get 11
            local.get 11
            local.get 8
            i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
            i32x4.add
            local.tee 8
            local.get 8
            local.get 8
            i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
            i32x4.add
            i32x4.extract_lane 0
            local.set 32
            local.get 12
            local.get 12
            local.get 8
            i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
            i32x4.add
            local.tee 8
            local.get 8
            local.get 8
            i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
            i32x4.add
            i32x4.extract_lane 0
            local.set 28
            local.get 13
            local.get 13
            local.get 8
            i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
            i32x4.add
            local.tee 8
            local.get 8
            local.get 8
            i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
            i32x4.add
            i32x4.extract_lane 0
            local.set 0
            local.get 14
            local.get 14
            local.get 8
            i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
            i32x4.add
            local.tee 8
            local.get 8
            local.get 8
            i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
            i32x4.add
            i32x4.extract_lane 0
            local.set 2
            local.get 6
            local.set 7
            local.get 37
            local.get 38
            i32.eq
            br_if 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 39
            local.get 7
            local.get 4
            i32.sub
            i32.const 2
            i32.shl
            i32.const 818812
            i32.add
            i32.load
            i32.mul
            local.tee 29
            local.get 27
            i32.add
            local.set 27
            local.get 29
            local.get 7
            local.get 34
            i32.add
            i32.load8_u
            local.tee 40
            i32.mul
            local.tee 42
            local.get 32
            i32.add
            local.set 32
            local.get 29
            local.get 7
            local.get 35
            i32.add
            i32.load8_u
            local.tee 43
            i32.mul
            local.tee 29
            local.get 33
            i32.add
            local.set 33
            local.get 40
            local.get 42
            i32.mul
            local.get 2
            i32.add
            local.set 2
            local.get 29
            local.get 40
            i32.mul
            local.get 0
            i32.add
            local.set 0
            local.get 29
            local.get 43
            i32.mul
            local.get 28
            i32.add
            local.set 28
            local.get 7
            local.get 36
            i32.ne
            local.get 7
            i32.const 1
            i32.add
            local.set 7
            br_if 0 (;@4;)
          end
        end
        local.get 3
        local.get 34
        i32.add
        local.set 34
        local.get 1
        local.get 35
        i32.add
        local.set 35
        local.get 30
        local.get 41
        i32.lt_s
        local.get 30
        i32.const 1
        i32.add
        local.set 30
        br_if 0 (;@2;)
      end
      local.get 2
      i64.extend_i32_u
      local.set 23
      local.get 28
      i64.extend_i32_u
      local.set 21
      local.get 0
      i64.extend_i32_u
      local.set 22
      local.get 33
      i64.extend_i32_u
      local.set 19
      local.get 32
      i64.extend_i32_u
    end
    local.tee 20
    local.get 20
    i64.mul
    local.get 19
    local.get 19
    i64.mul
    i64.add
    local.tee 24
    local.get 27
    local.get 27
    i32.mul
    local.tee 0
    i32.const 6
    i32.shl
    i64.extend_i32_u
    i64.ge_u
    if (result f64)  ;; label = @1
      local.get 0
      i32.const 60
      i32.mul
      i64.extend_i32_u
      local.tee 25
      local.get 22
      local.get 27
      i64.extend_i32_u
      local.tee 26
      i64.mul
      local.get 19
      local.get 20
      i64.mul
      local.tee 20
      i64.sub
      local.tee 19
      i64.const 0
      local.get 19
      i64.const 0
      i64.gt_s
      select
      i64.const 1
      i64.shl
      i64.add
      i64.const 8
      i64.shr_u
      local.get 0
      i32.const 20
      i32.mul
      i64.extend_i32_u
      local.tee 19
      local.get 20
      i64.const 1
      i64.shl
      i64.add
      i64.mul
      f64.convert_i64_u
      local.get 19
      local.get 24
      i64.add
      local.get 25
      local.get 24
      i64.sub
      local.get 21
      local.get 23
      i64.add
      local.get 26
      i64.mul
      i64.add
      i64.const 8
      i64.shr_u
      i64.mul
      f64.convert_i64_u
      f64.div
    else
      f64.const 0x1p+0 (;=1;)
    end)
  ;; Function 7830
  ;; Public source: SSIMGet_C | third_party/externals/libwebp/src/dsp/ssim.c | match: exact
  ;; Initial table slot: 5212
  (func $fn_7830 (type 127) (param i32 i32 i32 i32) (result f64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 f64)
    loop  ;; label = @1
      local.get 8
      i32.const 2
      i32.shl
      i32.const 818800
      i32.add
      i32.load
      local.tee 4
      local.get 2
      i32.load8_u offset=6
      local.tee 14
      i32.mul
      local.tee 24
      local.get 4
      i32.const 1
      i32.shl
      local.tee 5
      local.get 2
      i32.load8_u offset=5
      local.tee 15
      i32.mul
      local.tee 25
      local.get 4
      i32.const 3
      i32.mul
      local.tee 6
      local.get 2
      i32.load8_u offset=4
      local.tee 16
      i32.mul
      local.tee 26
      local.get 4
      i32.const 2
      i32.shl
      local.tee 7
      local.get 2
      i32.load8_u offset=3
      local.tee 17
      i32.mul
      local.tee 27
      local.get 6
      local.get 2
      i32.load8_u offset=2
      local.tee 18
      i32.mul
      local.tee 28
      local.get 5
      local.get 2
      i32.load8_u offset=1
      local.tee 19
      i32.mul
      local.tee 29
      local.get 4
      local.get 2
      i32.load8_u
      local.tee 20
      i32.mul
      local.tee 30
      local.get 12
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      local.set 12
      local.get 4
      local.get 0
      i32.load8_u offset=6
      local.tee 31
      i32.mul
      local.tee 21
      local.get 5
      local.get 0
      i32.load8_u offset=5
      local.tee 32
      i32.mul
      local.tee 22
      local.get 6
      local.get 0
      i32.load8_u offset=4
      local.tee 33
      i32.mul
      local.tee 23
      local.get 7
      local.get 0
      i32.load8_u offset=3
      local.tee 34
      i32.mul
      local.tee 7
      local.get 6
      local.get 0
      i32.load8_u offset=2
      local.tee 35
      i32.mul
      local.tee 6
      local.get 5
      local.get 0
      i32.load8_u offset=1
      local.tee 36
      i32.mul
      local.tee 5
      local.get 4
      local.get 0
      i32.load8_u
      local.tee 37
      i32.mul
      local.tee 4
      local.get 13
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      local.set 13
      local.get 20
      local.get 30
      i32.mul
      local.get 9
      i32.add
      local.get 19
      local.get 29
      i32.mul
      i32.add
      local.get 18
      local.get 28
      i32.mul
      i32.add
      local.get 17
      local.get 27
      i32.mul
      i32.add
      local.get 16
      local.get 26
      i32.mul
      i32.add
      local.get 15
      local.get 25
      i32.mul
      i32.add
      local.get 14
      local.get 24
      i32.mul
      i32.add
      local.set 9
      local.get 4
      local.get 20
      i32.mul
      local.get 10
      i32.add
      local.get 5
      local.get 19
      i32.mul
      i32.add
      local.get 6
      local.get 18
      i32.mul
      i32.add
      local.get 7
      local.get 17
      i32.mul
      i32.add
      local.get 16
      local.get 23
      i32.mul
      i32.add
      local.get 15
      local.get 22
      i32.mul
      i32.add
      local.get 14
      local.get 21
      i32.mul
      i32.add
      local.set 10
      local.get 4
      local.get 37
      i32.mul
      local.get 11
      i32.add
      local.get 5
      local.get 36
      i32.mul
      i32.add
      local.get 6
      local.get 35
      i32.mul
      i32.add
      local.get 7
      local.get 34
      i32.mul
      i32.add
      local.get 23
      local.get 33
      i32.mul
      i32.add
      local.get 22
      local.get 32
      i32.mul
      i32.add
      local.get 21
      local.get 31
      i32.mul
      i32.add
      local.set 11
      local.get 2
      local.get 3
      i32.add
      local.set 2
      local.get 0
      local.get 1
      i32.add
      local.set 0
      local.get 8
      i32.const 1
      i32.add
      local.tee 8
      i32.const 7
      i32.ne
      br_if 0 (;@1;)
    end
    f64.const 0x1p+0 (;=1;)
    local.set 41
    local.get 12
    i64.extend_i32_u
    local.tee 38
    local.get 38
    i64.mul
    local.get 13
    i64.extend_i32_u
    local.tee 39
    local.get 39
    i64.mul
    i64.add
    local.tee 40
    i64.const 4194304
    i64.ge_u
    if (result f64)  ;; label = @1
      local.get 10
      i64.extend_i32_u
      i64.const 8
      i64.shl
      local.get 38
      local.get 39
      i64.mul
      local.tee 38
      i64.sub
      local.tee 39
      i64.const 0
      local.get 39
      i64.const 0
      i64.gt_s
      select
      i64.const 1
      i64.shl
      i64.const 3932160
      i64.add
      i64.const 8
      i64.shr_u
      local.get 38
      i64.const 1
      i64.shl
      i64.const 1310720
      i64.add
      i64.mul
      f64.convert_i64_u
      local.get 40
      i64.const 1310720
      i64.add
      local.get 9
      i64.extend_i32_u
      local.get 11
      i64.extend_i32_u
      i64.add
      i64.const 8
      i64.shl
      local.get 40
      i64.sub
      i64.const 3932160
      i64.add
      i64.const 8
      i64.shr_u
      i64.mul
      f64.convert_i64_u
      f64.div
    else
      f64.const 0x1p+0 (;=1;)
    end)
  ;; Function 7831
  ;; Public source: Sync | third_party/externals/libwebp/src/utils/thread_utils.c | match: exact
  ;; Initial table slot: 5208
  (func $fn_7831 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=20
    i32.eqz)
  ;; Function 7832
  ;; Public source: Reset | third_party/externals/libwebp/src/utils/thread_utils.c | match: exact
  ;; Initial table slot: 5207
  (func $fn_7832 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 0
    i32.load offset=4
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.store offset=4
    end
    i32.const 1)
  ;; Function 7833
  ;; Initial table slot: 5206
  (func $fn_7833 (type 0) (param i32)
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 0
    i64.const 0
    i64.store offset=16 align=4)
  ;; Function 7834
  ;; Public source: portable::debug_g_255(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 308
  (func $fn_7834 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 i32)
    local.get 0
    i32.load offset=4
    local.tee 13
    i32.load
    local.get 13
    i32.load offset=4
    local.get 2
    i32.mul
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 5
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.mul
    local.tee 12
    f32x4.add
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.lt
    v128.bitselect
    local.tee 12
    f32x4.nearest
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    local.get 12
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    i32.const 8
    i32x4.shl
    v128.const i32x4 0xff000000 0xff000000 0xff000000 0xff000000
    v128.or
    v128.store align=4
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
  ;; Function 7835
  ;; Public source: WebPPictureImportRGBX | third_party/externals/libwebp/src/enc/picture_csp_enc.c | match: exact
  ;; Initial table slot: 5347
  (func $fn_7835 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 2
          local.get 2
          i32.const 31
          i32.shr_s
          local.tee 3
          i32.xor
          local.get 3
          i32.sub
          local.get 0
          i32.load offset=8
          local.tee 7
          i32.const 3
          i32.mul
          i32.lt_s
          br_if 0 (;@3;)
          local.get 1
          i32.const 2
          i32.add
          local.set 3
          local.get 1
          i32.const 1
          i32.add
          local.set 4
          local.get 0
          i32.load
          i32.eqz
          if  ;; label = @4
            local.get 1
            local.get 4
            local.get 3
            i32.const 0
            local.get 2
            f32.const 0x0p+0 (;=0;)
            i32.const 0
            local.get 0
            call $via_image_encode_to_bytes_2353
            br 2 (;@2;)
          end
          local.get 0
          i32.load offset=12
          local.set 6
          local.get 0
          call $via_image_encode_to_bytes_3047
          i32.eqz
          br_if 0 (;@3;)
          call $via_image_encode_to_bytes_1933
          call $via_image_encode_to_bytes_1009
          i32.const 1
          local.set 9
          local.get 6
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=52
          local.set 5
          local.get 6
          i32.const 1
          i32.ne
          if  ;; label = @4
            local.get 6
            i32.const 2147483646
            i32.and
            local.set 10
            loop  ;; label = @5
              local.get 1
              local.get 4
              local.get 3
              local.get 7
              i32.const 4
              local.get 5
              i32.const 1859660
              i32.load
              call_indirect (type 11)
              local.get 1
              local.get 2
              i32.add
              local.tee 1
              local.get 2
              local.get 4
              i32.add
              local.tee 4
              local.get 2
              local.get 3
              i32.add
              local.tee 3
              local.get 7
              i32.const 4
              local.get 5
              local.get 0
              i32.load offset=56
              i32.const 2
              i32.shl
              i32.add
              local.tee 5
              i32.const 1859660
              i32.load
              call_indirect (type 11)
              local.get 5
              local.get 0
              i32.load offset=56
              i32.const 2
              i32.shl
              i32.add
              local.set 5
              local.get 2
              local.get 3
              i32.add
              local.set 3
              local.get 2
              local.get 4
              i32.add
              local.set 4
              local.get 1
              local.get 2
              i32.add
              local.set 1
              local.get 8
              i32.const 2
              i32.add
              local.tee 8
              local.get 10
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 6
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 4
          local.get 3
          local.get 7
          i32.const 4
          local.get 5
          i32.const 1859660
          i32.load
          call_indirect (type 11)
        end
        local.get 9
      end
      local.set 3
    end
    local.get 3)
  ;; Function 7836
  ;; Public source: WebPPictureImportRGBA | third_party/externals/libwebp/src/enc/picture_csp_enc.c | match: exact
  ;; Initial table slot: 5348
  (func $fn_7836 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.const 31
      i32.shr_s
      local.tee 3
      i32.xor
      local.get 3
      i32.sub
      local.get 0
      i32.load offset=8
      local.tee 6
      i32.const 2
      i32.shl
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load
      i32.eqz
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.const 1
        i32.add
        local.get 1
        i32.const 2
        i32.add
        local.get 1
        i32.const 3
        i32.add
        local.get 2
        f32.const 0x0p+0 (;=0;)
        i32.const 0
        local.get 0
        call $via_image_encode_to_bytes_2353
        return
      end
      local.get 0
      i32.load offset=12
      local.set 3
      local.get 0
      call $via_image_encode_to_bytes_3047
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1
      local.set 5
      call $via_image_encode_to_bytes_1933
      call $via_image_encode_to_bytes_1009
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=52
      local.set 4
      local.get 3
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 3
        i32.const -2
        i32.and
        local.set 8
        loop  ;; label = @3
          local.get 1
          local.get 6
          local.get 4
          i32.const 1859808
          i32.load
          call_indirect (type 4)
          local.get 1
          local.get 2
          i32.add
          local.tee 1
          local.get 6
          local.get 4
          local.get 0
          i32.load offset=56
          i32.const 2
          i32.shl
          i32.add
          local.tee 4
          i32.const 1859808
          i32.load
          call_indirect (type 4)
          local.get 4
          local.get 0
          i32.load offset=56
          i32.const 2
          i32.shl
          i32.add
          local.set 4
          local.get 1
          local.get 2
          i32.add
          local.set 1
          local.get 7
          i32.const 2
          i32.add
          local.tee 7
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 6
      local.get 4
      i32.const 1859808
      i32.load
      call_indirect (type 4)
    end
    local.get 5)
  ;; Function 7837
  ;; Initial table slot: 5204
  (func $fn_7837 (type 4) (param i32 i32 i32)
    (local v128 v128 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        i32.const 16
        i32.lt_u
        if  ;; label = @3
          local.get 0
          local.set 5
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 1
          local.get 0
          local.get 2
          i32.const 3
          i32.mul
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          local.get 2
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 0
          local.set 5
          br 1 (;@2;)
        end
        local.get 0
        local.get 2
        i32.const 2147483632
        i32.and
        local.tee 6
        i32.const 3
        i32.mul
        i32.add
        local.set 5
        loop  ;; label = @3
          local.get 1
          local.get 7
          i32.add
          local.get 0
          local.get 7
          i32.const 3
          i32.mul
          i32.add
          local.tee 8
          v128.load align=1
          local.tee 3
          local.get 3
          i8x16.shuffle 2 5 8 11 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x000041c7 0x000041c7 0x000041c7 0x000041c7
          i32x4.mul
          local.get 3
          local.get 3
          i8x16.shuffle 1 4 7 10 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00008123 0x00008123 0x00008123 0x00008123
          i32x4.mul
          i32x4.add
          local.get 3
          local.get 3
          i8x16.shuffle 0 3 6 9 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00001914 0x00001914 0x00001914 0x00001914
          i32x4.mul
          i32x4.add
          v128.const i32x4 0x00108000 0x00108000 0x00108000 0x00108000
          i32x4.add
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 3
          local.get 8
          v128.load offset=16 align=1
          local.tee 4
          i8x16.shuffle 14 17 20 23 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x000041c7 0x000041c7 0x000041c7 0x000041c7
          i32x4.mul
          local.get 3
          local.get 4
          i8x16.shuffle 13 16 19 22 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00008123 0x00008123 0x00008123 0x00008123
          i32x4.mul
          i32x4.add
          local.get 3
          local.get 4
          i8x16.shuffle 12 15 18 21 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00001914 0x00001914 0x00001914 0x00001914
          i32x4.mul
          i32x4.add
          v128.const i32x4 0x00108000 0x00108000 0x00108000 0x00108000
          i32x4.add
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          local.get 4
          local.get 8
          v128.load offset=32 align=1
          local.tee 3
          i8x16.shuffle 10 13 16 19 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x000041c7 0x000041c7 0x000041c7 0x000041c7
          i32x4.mul
          local.get 4
          local.get 3
          i8x16.shuffle 9 12 15 18 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00008123 0x00008123 0x00008123 0x00008123
          i32x4.mul
          i32x4.add
          local.get 4
          local.get 3
          i8x16.shuffle 8 11 14 17 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00001914 0x00001914 0x00001914 0x00001914
          i32x4.mul
          i32x4.add
          v128.const i32x4 0x00108000 0x00108000 0x00108000 0x00108000
          i32x4.add
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 3
          local.get 3
          i8x16.shuffle 6 9 12 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x000041c7 0x000041c7 0x000041c7 0x000041c7
          i32x4.mul
          local.get 3
          local.get 3
          i8x16.shuffle 5 8 11 14 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00008123 0x00008123 0x00008123 0x00008123
          i32x4.mul
          i32x4.add
          local.get 3
          local.get 3
          i8x16.shuffle 4 7 10 13 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00001914 0x00001914 0x00001914 0x00001914
          i32x4.mul
          i32x4.add
          v128.const i32x4 0x00108000 0x00108000 0x00108000 0x00108000
          i32x4.add
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          i8x16.narrow_i16x8_u
          v128.store align=1
          local.get 7
          i32.const 16
          i32.add
          local.tee 7
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 6
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 6
      i32.const 1
      i32.or
      local.set 0
      local.get 2
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 1
        local.get 6
        i32.add
        local.get 5
        i32.load8_u offset=2
        i32.const 16839
        i32.mul
        local.get 5
        i32.load8_u offset=1
        i32.const 33059
        i32.mul
        i32.add
        local.get 5
        i32.load8_u
        i32.const 6420
        i32.mul
        i32.add
        i32.const 1081344
        i32.add
        i32.const 16
        i32.shr_u
        i32.store8
        local.get 0
        local.set 6
        local.get 5
        i32.const 3
        i32.add
        local.set 5
      end
      local.get 0
      local.get 2
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.const 1
      i32.add
      local.set 0
      loop  ;; label = @2
        local.get 1
        local.get 6
        i32.add
        local.get 5
        i32.load8_u offset=2
        i32.const 16839
        i32.mul
        local.get 5
        i32.load8_u offset=1
        i32.const 33059
        i32.mul
        i32.add
        local.get 5
        i32.load8_u
        i32.const 6420
        i32.mul
        i32.add
        i32.const 1081344
        i32.add
        i32.const 16
        i32.shr_u
        i32.store8
        local.get 0
        local.get 6
        i32.add
        local.get 5
        i32.load8_u offset=5
        i32.const 16839
        i32.mul
        local.get 5
        i32.load8_u offset=4
        i32.const 33059
        i32.mul
        i32.add
        local.get 5
        i32.load8_u offset=3
        i32.const 6420
        i32.mul
        i32.add
        i32.const 1081344
        i32.add
        i32.const 16
        i32.shr_u
        i32.store8
        local.get 5
        i32.const 6
        i32.add
        local.set 5
        local.get 6
        i32.const 2
        i32.add
        local.tee 6
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7838
  ;; Initial table slot: 5203
  (func $fn_7838 (type 4) (param i32 i32 i32)
    (local v128 v128 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        i32.const 16
        i32.lt_u
        if  ;; label = @3
          local.get 0
          local.set 5
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 1
          local.get 0
          local.get 2
          i32.const 3
          i32.mul
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          local.get 2
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 0
          local.set 5
          br 1 (;@2;)
        end
        local.get 0
        local.get 2
        i32.const 2147483632
        i32.and
        local.tee 6
        i32.const 3
        i32.mul
        i32.add
        local.set 5
        loop  ;; label = @3
          local.get 1
          local.get 7
          i32.add
          local.get 0
          local.get 7
          i32.const 3
          i32.mul
          i32.add
          local.tee 8
          v128.load align=1
          local.tee 3
          local.get 3
          i8x16.shuffle 0 3 6 9 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x000041c7 0x000041c7 0x000041c7 0x000041c7
          i32x4.mul
          local.get 3
          local.get 3
          i8x16.shuffle 1 4 7 10 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00008123 0x00008123 0x00008123 0x00008123
          i32x4.mul
          i32x4.add
          local.get 3
          local.get 3
          i8x16.shuffle 2 5 8 11 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00001914 0x00001914 0x00001914 0x00001914
          i32x4.mul
          i32x4.add
          v128.const i32x4 0x00108000 0x00108000 0x00108000 0x00108000
          i32x4.add
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 3
          local.get 8
          v128.load offset=16 align=1
          local.tee 4
          i8x16.shuffle 12 15 18 21 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x000041c7 0x000041c7 0x000041c7 0x000041c7
          i32x4.mul
          local.get 3
          local.get 4
          i8x16.shuffle 13 16 19 22 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00008123 0x00008123 0x00008123 0x00008123
          i32x4.mul
          i32x4.add
          local.get 3
          local.get 4
          i8x16.shuffle 14 17 20 23 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00001914 0x00001914 0x00001914 0x00001914
          i32x4.mul
          i32x4.add
          v128.const i32x4 0x00108000 0x00108000 0x00108000 0x00108000
          i32x4.add
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          local.get 4
          local.get 8
          v128.load offset=32 align=1
          local.tee 3
          i8x16.shuffle 8 11 14 17 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x000041c7 0x000041c7 0x000041c7 0x000041c7
          i32x4.mul
          local.get 4
          local.get 3
          i8x16.shuffle 9 12 15 18 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00008123 0x00008123 0x00008123 0x00008123
          i32x4.mul
          i32x4.add
          local.get 4
          local.get 3
          i8x16.shuffle 10 13 16 19 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00001914 0x00001914 0x00001914 0x00001914
          i32x4.mul
          i32x4.add
          v128.const i32x4 0x00108000 0x00108000 0x00108000 0x00108000
          i32x4.add
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 3
          local.get 3
          i8x16.shuffle 4 7 10 13 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x000041c7 0x000041c7 0x000041c7 0x000041c7
          i32x4.mul
          local.get 3
          local.get 3
          i8x16.shuffle 5 8 11 14 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00008123 0x00008123 0x00008123 0x00008123
          i32x4.mul
          i32x4.add
          local.get 3
          local.get 3
          i8x16.shuffle 6 9 12 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00001914 0x00001914 0x00001914 0x00001914
          i32x4.mul
          i32x4.add
          v128.const i32x4 0x00108000 0x00108000 0x00108000 0x00108000
          i32x4.add
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          i8x16.narrow_i16x8_u
          v128.store align=1
          local.get 7
          i32.const 16
          i32.add
          local.tee 7
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 6
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 6
      i32.const 1
      i32.or
      local.set 0
      local.get 2
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 1
        local.get 6
        i32.add
        local.get 5
        i32.load8_u
        i32.const 16839
        i32.mul
        local.get 5
        i32.load8_u offset=1
        i32.const 33059
        i32.mul
        i32.add
        local.get 5
        i32.load8_u offset=2
        i32.const 6420
        i32.mul
        i32.add
        i32.const 1081344
        i32.add
        i32.const 16
        i32.shr_u
        i32.store8
        local.get 0
        local.set 6
        local.get 5
        i32.const 3
        i32.add
        local.set 5
      end
      local.get 0
      local.get 2
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.const 1
      i32.add
      local.set 0
      loop  ;; label = @2
        local.get 1
        local.get 6
        i32.add
        local.get 5
        i32.load8_u
        i32.const 16839
        i32.mul
        local.get 5
        i32.load8_u offset=1
        i32.const 33059
        i32.mul
        i32.add
        local.get 5
        i32.load8_u offset=2
        i32.const 6420
        i32.mul
        i32.add
        i32.const 1081344
        i32.add
        i32.const 16
        i32.shr_u
        i32.store8
        local.get 0
        local.get 6
        i32.add
        local.get 5
        i32.load8_u offset=3
        i32.const 16839
        i32.mul
        local.get 5
        i32.load8_u offset=4
        i32.const 33059
        i32.mul
        i32.add
        local.get 5
        i32.load8_u offset=5
        i32.const 6420
        i32.mul
        i32.add
        i32.const 1081344
        i32.add
        i32.const 16
        i32.shr_u
        i32.store8
        local.get 5
        i32.const 6
        i32.add
        local.set 5
        local.get 6
        i32.const 2
        i32.add
        local.tee 6
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7839
  ;; Initial table slot: 5202
  (func $fn_7839 (type 4) (param i32 i32 i32)
    (local i32 i32 v128)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        i32.const 4
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        local.get 2
        i32.add
        i32.lt_u
        local.get 0
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.get 1
        i32.gt_u
        i32.and
        br_if 0 (;@2;)
        local.get 2
        i32.const 2147483644
        i32.and
        local.set 3
        loop  ;; label = @3
          local.get 1
          local.get 4
          i32.add
          local.get 0
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          v128.load align=4
          local.tee 5
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.const i32x4 0x00001914 0x00001914 0x00001914 0x00001914
          i32x4.mul
          local.get 5
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.const i32x4 0x000041c7 0x000041c7 0x000041c7 0x000041c7
          i32x4.mul
          i32x4.add
          local.get 5
          i32.const 8
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.const i32x4 0x00008123 0x00008123 0x00008123 0x00008123
          i32x4.mul
          i32x4.add
          v128.const i32x4 0x00108000 0x00108000 0x00108000 0x00108000
          i32x4.add
          i32.const 16
          i32x4.shr_u
          local.get 5
          i8x16.shuffle 0 4 8 12 0 0 0 0 0 0 0 0 0 0 0 0
          v128.store32_lane align=1 0
          local.get 4
          i32.const 4
          i32.add
          local.tee 4
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 3
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 1
        local.get 3
        i32.add
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 4
        i32.const 255
        i32.and
        i32.const 6420
        i32.mul
        local.get 4
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        i32.const 16839
        i32.mul
        i32.add
        local.get 4
        i32.const 8
        i32.shr_u
        i32.const 255
        i32.and
        i32.const 33059
        i32.mul
        i32.add
        i32.const 1081344
        i32.add
        i32.const 16
        i32.shr_u
        i32.store8
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7840
  ;; Initial table slot: 5205
  (func $fn_7840 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 v128 v128 v128 v128)
    local.get 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.const 9
        i32.lt_u
        if  ;; label = @3
          br 1 (;@2;)
        end
        local.get 1
        local.get 2
        local.get 3
        i32.add
        local.tee 5
        i32.lt_u
        local.get 2
        local.get 1
        local.get 3
        i32.add
        local.tee 4
        i32.lt_u
        i32.and
        if  ;; label = @3
          i32.const 0
          local.set 4
          br 1 (;@2;)
        end
        local.get 0
        local.get 4
        i32.lt_u
        local.get 1
        local.get 0
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        i32.const 2
        i32.sub
        local.tee 4
        i32.lt_u
        i32.and
        if  ;; label = @3
          i32.const 0
          local.set 4
          br 1 (;@2;)
        end
        local.get 2
        local.get 4
        i32.lt_u
        local.get 0
        local.get 5
        i32.lt_u
        i32.and
        if  ;; label = @3
          i32.const 0
          local.set 4
          br 1 (;@2;)
        end
        local.get 0
        local.get 3
        local.get 3
        i32.const 3
        i32.and
        local.tee 5
        i32.const 4
        local.get 5
        select
        i32.sub
        local.tee 4
        i32.const 3
        i32.shl
        i32.add
        loop  ;; label = @3
          local.get 1
          local.get 6
          i32.add
          local.get 0
          local.get 6
          i32.const 3
          i32.shl
          i32.add
          local.tee 7
          v128.load align=2
          local.tee 9
          local.get 7
          v128.load offset=16 align=2
          local.tee 10
          i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 11
          v128.const i32x4 0xffffda09 0xffffda09 0xffffda09 0xffffda09
          i32x4.mul
          local.get 9
          local.get 10
          i8x16.shuffle 2 3 10 11 18 19 26 27 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 12
          v128.const i32x4 0xffffb577 0xffffb577 0xffffb577 0xffffb577
          i32x4.mul
          i32x4.add
          local.get 9
          local.get 10
          i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 9
          v128.const i32x4 0x00007080 0x00007080 0x00007080 0x00007080
          i32x4.mul
          i32x4.add
          v128.const i32x4 0x02020000 0x02020000 0x02020000 0x02020000
          i32x4.add
          i32.const 18
          i32x4.shr_s
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          i32x4.max_s
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i32x4.min_s
          local.get 9
          i8x16.shuffle 0 4 8 12 0 0 0 0 0 0 0 0 0 0 0 0
          v128.store32_lane align=1 0
          local.get 2
          local.get 6
          i32.add
          local.get 11
          v128.const i32x4 0x00007080 0x00007080 0x00007080 0x00007080
          i32x4.mul
          local.get 12
          v128.const i32x4 0xffffa1cc 0xffffa1cc 0xffffa1cc 0xffffa1cc
          i32x4.mul
          i32x4.add
          local.get 9
          v128.const i32x4 0xffffedb4 0xffffedb4 0xffffedb4 0xffffedb4
          i32x4.mul
          i32x4.add
          v128.const i32x4 0x02020000 0x02020000 0x02020000 0x02020000
          i32x4.add
          i32.const 18
          i32x4.shr_s
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          i32x4.max_s
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i32x4.min_s
          local.get 9
          i8x16.shuffle 0 4 8 12 0 0 0 0 0 0 0 0 0 0 0 0
          v128.store32_lane align=1 0
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
        local.set 0
      end
      loop  ;; label = @2
        local.get 1
        local.get 4
        i32.add
        i32.const 255
        local.get 0
        i32.load16_u
        local.tee 5
        i32.const -9719
        i32.mul
        local.get 0
        i32.load16_u offset=2
        local.tee 6
        i32.const -19081
        i32.mul
        i32.add
        local.get 0
        i32.load16_u offset=4
        local.tee 7
        i32.const 28800
        i32.mul
        i32.add
        i32.const 33685504
        i32.add
        i32.const 18
        i32.shr_s
        local.tee 8
        i32.const 0
        local.get 8
        i32.const 0
        i32.gt_s
        select
        local.tee 8
        local.get 8
        i32.const 255
        i32.ge_s
        select
        i32.store8
        local.get 2
        local.get 4
        i32.add
        i32.const 255
        local.get 5
        i32.const 28800
        i32.mul
        local.get 6
        i32.const -24116
        i32.mul
        i32.add
        local.get 7
        i32.const -4684
        i32.mul
        i32.add
        i32.const 33685504
        i32.add
        i32.const 18
        i32.shr_s
        local.tee 5
        i32.const 0
        local.get 5
        i32.const 0
        i32.gt_s
        select
        local.tee 5
        local.get 5
        i32.const 255
        i32.ge_s
        select
        i32.store8
        local.get 0
        i32.const 8
        i32.add
        local.set 0
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7841
  ;; Public source: portable::debug_r_255(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 307
  (func $fn_7841 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 i32)
    local.get 0
    i32.load offset=4
    local.tee 13
    i32.load
    local.get 13
    i32.load offset=4
    local.get 2
    i32.mul
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 4
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.mul
    local.tee 12
    f32x4.add
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.lt
    v128.bitselect
    local.tee 12
    f32x4.nearest
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    local.get 12
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    v128.const i32x4 0xff000000 0xff000000 0xff000000 0xff000000
    v128.or
    v128.store align=4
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
  ;; Function 7842
  ;; Initial table slot: 5201
  (func $fn_7842 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128)
    block  ;; label = @1
      local.get 3
      i32.const 1
      i32.shr_s
      local.tee 8
      i32.const 0
      i32.le_s
      if  ;; label = @2
        i32.const 0
        local.set 8
        br 1 (;@1;)
      end
      local.get 4
      if  ;; label = @2
        block  ;; label = @3
          local.get 8
          i32.const 4
          i32.lt_u
          br_if 0 (;@3;)
          local.get 1
          local.get 2
          local.get 8
          i32.add
          local.tee 5
          i32.lt_u
          local.get 2
          local.get 1
          local.get 8
          i32.add
          local.tee 7
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 7
          i32.lt_u
          local.get 1
          local.get 0
          local.get 8
          i32.const 3
          i32.shl
          i32.add
          local.tee 7
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 2
          local.get 7
          i32.lt_u
          local.get 0
          local.get 5
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 8
          i32.const 2147483644
          i32.and
          local.set 6
          i32.const 0
          local.set 5
          loop  ;; label = @4
            local.get 1
            local.get 5
            i32.add
            local.get 0
            local.get 5
            i32.const 3
            i32.shl
            i32.add
            local.tee 7
            v128.load align=4
            local.tee 12
            local.get 7
            v128.load offset=16 align=4
            local.tee 13
            i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
            local.tee 11
            i32.const 15
            i32x4.shr_u
            v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
            v128.and
            local.get 12
            local.get 13
            i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
            local.tee 12
            i32.const 15
            i32x4.shr_u
            v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
            v128.and
            i32x4.add
            local.tee 13
            v128.const i32x4 0x03ffda09 0x03ffda09 0x03ffda09 0x03ffda09
            i32x4.mul
            local.get 11
            i32.const 7
            i32x4.shr_u
            v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
            v128.and
            local.get 12
            i32.const 7
            i32x4.shr_u
            v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
            v128.and
            i32x4.add
            local.tee 14
            v128.const i32x4 0x03ffb577 0x03ffb577 0x03ffb577 0x03ffb577
            i32x4.mul
            i32x4.add
            local.get 11
            i32.const 1
            i32x4.shl
            v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
            v128.and
            local.get 12
            i32.const 1
            i32x4.shl
            v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
            v128.and
            i32x4.add
            local.tee 11
            v128.const i32x4 0x00007080 0x00007080 0x00007080 0x00007080
            i32x4.mul
            i32x4.add
            v128.const i32x4 0x02020000 0x02020000 0x02020000 0x02020000
            i32x4.add
            i32.const 18
            i32x4.shr_u
            local.get 11
            i8x16.shuffle 0 4 8 12 0 0 0 0 0 0 0 0 0 0 0 0
            v128.store32_lane align=1 0
            local.get 2
            local.get 5
            i32.add
            local.get 13
            v128.const i32x4 0x00007080 0x00007080 0x00007080 0x00007080
            i32x4.mul
            local.get 14
            v128.const i32x4 0x03ffa1cc 0x03ffa1cc 0x03ffa1cc 0x03ffa1cc
            i32x4.mul
            i32x4.add
            local.get 11
            v128.const i32x4 0x03ffedb4 0x03ffedb4 0x03ffedb4 0x03ffedb4
            i32x4.mul
            i32x4.add
            v128.const i32x4 0x02020000 0x02020000 0x02020000 0x02020000
            i32x4.add
            i32.const 18
            i32x4.shr_u
            local.get 11
            i8x16.shuffle 0 4 8 12 0 0 0 0 0 0 0 0 0 0 0 0
            v128.store32_lane align=1 0
            local.get 5
            i32.const 4
            i32.add
            local.tee 5
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 6
          local.get 8
          i32.eq
          br_if 2 (;@1;)
        end
        loop  ;; label = @3
          local.get 1
          local.get 6
          i32.add
          local.get 0
          local.get 6
          i32.const 3
          i32.shl
          i32.add
          local.tee 7
          i32.load offset=4
          local.tee 5
          i32.const 15
          i32.shr_u
          i32.const 510
          i32.and
          local.get 7
          i32.load
          local.tee 7
          i32.const 15
          i32.shr_u
          i32.const 510
          i32.and
          i32.add
          local.tee 9
          i32.const 67099145
          i32.mul
          local.get 5
          i32.const 7
          i32.shr_u
          i32.const 510
          i32.and
          local.get 7
          i32.const 7
          i32.shr_u
          i32.const 510
          i32.and
          i32.add
          local.tee 10
          i32.const 67089783
          i32.mul
          i32.add
          local.get 5
          i32.const 1
          i32.shl
          i32.const 510
          i32.and
          local.get 7
          i32.const 1
          i32.shl
          i32.const 510
          i32.and
          i32.add
          local.tee 5
          i32.const 28800
          i32.mul
          i32.add
          i32.const 33685504
          i32.add
          i32.const 18
          i32.shr_u
          i32.store8
          local.get 2
          local.get 6
          i32.add
          local.get 9
          i32.const 28800
          i32.mul
          local.get 10
          i32.const 67084748
          i32.mul
          i32.add
          local.get 5
          i32.const 67104180
          i32.mul
          i32.add
          i32.const 33685504
          i32.add
          i32.const 18
          i32.shr_u
          i32.store8
          local.get 6
          i32.const 1
          i32.add
          local.tee 6
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 8
        i32.const 4
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        local.get 2
        local.get 8
        i32.add
        local.tee 5
        i32.lt_u
        local.get 2
        local.get 1
        local.get 8
        i32.add
        local.tee 7
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 7
        i32.lt_u
        local.get 1
        local.get 0
        local.get 8
        i32.const 3
        i32.shl
        i32.add
        local.tee 7
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 2
        local.get 7
        i32.lt_u
        local.get 0
        local.get 5
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 8
        i32.const 2147483644
        i32.and
        local.set 6
        i32.const 0
        local.set 5
        loop  ;; label = @3
          local.get 1
          local.get 5
          i32.add
          local.tee 7
          local.get 0
          local.get 5
          i32.const 3
          i32.shl
          i32.add
          local.tee 9
          v128.load align=4
          local.tee 12
          local.get 9
          v128.load offset=16 align=4
          local.tee 13
          i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
          local.tee 11
          i32.const 15
          i32x4.shr_u
          v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
          v128.and
          local.get 12
          local.get 13
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          local.tee 12
          i32.const 15
          i32x4.shr_u
          v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
          v128.and
          i32x4.add
          local.tee 13
          v128.const i32x4 0xffffda09 0xffffda09 0xffffda09 0xffffda09
          i32x4.mul
          local.get 11
          i32.const 7
          i32x4.shr_u
          v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
          v128.and
          local.get 12
          i32.const 7
          i32x4.shr_u
          v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
          v128.and
          i32x4.add
          local.tee 14
          v128.const i32x4 0xffffb577 0xffffb577 0xffffb577 0xffffb577
          i32x4.mul
          i32x4.add
          local.get 11
          i32.const 1
          i32x4.shl
          v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
          v128.and
          local.get 12
          i32.const 1
          i32x4.shl
          v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
          v128.and
          i32x4.add
          local.tee 11
          v128.const i32x4 0x00007080 0x00007080 0x00007080 0x00007080
          i32x4.mul
          i32x4.add
          v128.const i32x4 0x02020000 0x02020000 0x02020000 0x02020000
          i32x4.add
          i32.const 18
          i32x4.shr_u
          local.get 11
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          local.get 6
          i16x8.replace_lane 4
          local.get 6
          i16x8.replace_lane 5
          local.get 6
          i16x8.replace_lane 6
          local.get 6
          i16x8.replace_lane 7
          local.tee 12
          local.get 7
          v128.load32_zero align=1
          i16x8.extend_low_i8x16_u
          local.tee 15
          v128.or
          local.get 12
          local.get 15
          v128.xor
          i32.const 1
          i16x8.shr_u
          i16x8.sub
          local.get 11
          i8x16.shuffle 0 2 4 6 0 0 0 0 0 0 0 0 0 0 0 0
          v128.store32_lane align=1 0
          local.get 2
          local.get 5
          i32.add
          local.tee 7
          local.get 13
          v128.const i32x4 0x00007080 0x00007080 0x00007080 0x00007080
          i32x4.mul
          local.get 14
          v128.const i32x4 0xffffa1cc 0xffffa1cc 0xffffa1cc 0xffffa1cc
          i32x4.mul
          i32x4.add
          local.get 11
          v128.const i32x4 0xffffedb4 0xffffedb4 0xffffedb4 0xffffedb4
          i32x4.mul
          i32x4.add
          v128.const i32x4 0x02020000 0x02020000 0x02020000 0x02020000
          i32x4.add
          i32.const 18
          i32x4.shr_u
          local.get 11
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          local.get 6
          i16x8.replace_lane 4
          local.get 6
          i16x8.replace_lane 5
          local.get 6
          i16x8.replace_lane 6
          local.get 6
          i16x8.replace_lane 7
          local.tee 11
          local.get 7
          v128.load32_zero align=1
          i16x8.extend_low_i8x16_u
          local.tee 12
          v128.or
          local.get 11
          local.get 12
          v128.xor
          i32.const 1
          i16x8.shr_u
          i16x8.sub
          local.get 11
          i8x16.shuffle 0 2 4 6 0 0 0 0 0 0 0 0 0 0 0 0
          v128.store32_lane align=1 0
          local.get 5
          i32.const 4
          i32.add
          local.tee 5
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 6
        local.get 8
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 1
        local.get 6
        i32.add
        local.tee 5
        local.get 5
        i32.load8_u
        local.get 0
        local.get 6
        i32.const 3
        i32.shl
        i32.add
        local.tee 7
        i32.load offset=4
        local.tee 5
        i32.const 15
        i32.shr_u
        i32.const 510
        i32.and
        local.get 7
        i32.load
        local.tee 7
        i32.const 15
        i32.shr_u
        i32.const 510
        i32.and
        i32.add
        local.tee 9
        i32.const -9719
        i32.mul
        local.get 5
        i32.const 7
        i32.shr_u
        i32.const 510
        i32.and
        local.get 7
        i32.const 7
        i32.shr_u
        i32.const 510
        i32.and
        i32.add
        local.tee 10
        i32.const -19081
        i32.mul
        i32.add
        local.get 5
        i32.const 1
        i32.shl
        i32.const 510
        i32.and
        local.get 7
        i32.const 1
        i32.shl
        i32.const 510
        i32.and
        i32.add
        local.tee 5
        i32.const 28800
        i32.mul
        i32.add
        i32.const 33685504
        i32.add
        i32.const 18
        i32.shr_u
        i32.add
        i32.const 1
        i32.add
        i32.const 1
        i32.shr_u
        i32.store8
        local.get 2
        local.get 6
        i32.add
        local.tee 7
        local.get 7
        i32.load8_u
        local.get 9
        i32.const 28800
        i32.mul
        local.get 10
        i32.const -24116
        i32.mul
        i32.add
        local.get 5
        i32.const -4684
        i32.mul
        i32.add
        i32.const 33685504
        i32.add
        i32.const 18
        i32.shr_u
        i32.add
        i32.const 1
        i32.add
        i32.const 1
        i32.shr_u
        i32.store8
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 8
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      local.get 8
      i32.const 3
      i32.shl
      i32.add
      i32.load
      local.tee 0
      i32.const 14
      i32.shr_u
      i32.const 1020
      i32.and
      local.tee 3
      i32.const 28800
      i32.mul
      local.get 0
      i32.const 6
      i32.shr_u
      i32.const 1020
      i32.and
      local.tee 6
      i32.const -24116
      i32.mul
      i32.add
      local.get 0
      i32.const 2
      i32.shl
      i32.const 1020
      i32.and
      local.tee 5
      i32.const -4684
      i32.mul
      i32.add
      i32.const 33685504
      i32.add
      i32.const 18
      i32.shr_u
      local.set 0
      local.get 3
      i32.const -9719
      i32.mul
      local.get 6
      i32.const -19081
      i32.mul
      i32.add
      local.get 5
      i32.const 28800
      i32.mul
      i32.add
      i32.const 33685504
      i32.add
      i32.const 18
      i32.shr_u
      local.set 3
      local.get 4
      if  ;; label = @2
        local.get 1
        local.get 8
        i32.add
        local.get 3
        i32.store8
        local.get 2
        local.get 8
        i32.add
        local.get 0
        i32.store8
        return
      end
      local.get 1
      local.get 8
      i32.add
      local.tee 1
      local.get 3
      local.get 1
      i32.load8_u
      i32.add
      i32.const 1
      i32.add
      i32.const 1
      i32.shr_u
      i32.store8
      local.get 2
      local.get 8
      i32.add
      local.tee 1
      local.get 0
      local.get 1
      i32.load8_u
      i32.add
      i32.const 1
      i32.add
      i32.const 1
      i32.shr_u
      i32.store8
    end)
  ;; Function 7843
  ;; Initial table slot: 5200
  (func $fn_7843 (type 9) (param i32 i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 4
    i32.const -2
    i32.and
    local.tee 26
    if  ;; label = @1
      local.get 3
      local.get 26
      i32.const 3
      i32.mul
      local.tee 26
      i32.add
      local.set 33
      local.get 26
      i32.const 6
      i32.sub
      local.tee 26
      i32.const 6
      i32.div_u
      local.set 30
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 26
            i32.const 90
            i32.lt_u
            br_if 0 (;@4;)
            local.get 3
            local.get 0
            local.get 26
            i32.const 6
            i32.div_u
            local.tee 26
            i32.const 1
            i32.shl
            i32.add
            i32.const 2
            i32.add
            i32.lt_u
            local.get 0
            local.get 3
            local.get 26
            i32.const 6
            i32.mul
            i32.add
            i32.const 6
            i32.add
            local.tee 28
            i32.lt_u
            i32.and
            br_if 0 (;@4;)
            local.get 1
            local.get 28
            i32.lt_u
            local.get 3
            local.get 1
            local.get 26
            i32.const 1
            i32.add
            local.tee 26
            i32.add
            i32.lt_u
            i32.and
            br_if 0 (;@4;)
            local.get 2
            local.get 28
            i32.lt_u
            local.get 3
            local.get 2
            local.get 26
            i32.add
            i32.lt_u
            i32.and
            br_if 0 (;@4;)
            local.get 2
            local.get 30
            i32.const 1
            i32.add
            local.tee 34
            i32.const 2147483632
            i32.and
            local.tee 31
            i32.add
            local.set 26
            local.get 1
            local.get 31
            i32.add
            local.set 28
            local.get 3
            local.get 31
            i32.const 6
            i32.mul
            i32.add
            local.set 29
            local.get 0
            local.get 31
            i32.const 1
            i32.shl
            i32.add
            local.set 30
            loop  ;; label = @5
              local.get 3
              local.get 27
              i32.const 6
              i32.mul
              i32.add
              local.tee 32
              local.get 2
              local.get 27
              i32.add
              v128.load align=1
              local.tee 10
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 6
              v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 17
              local.get 0
              local.get 27
              i32.const 1
              i32.shl
              i32.add
              local.tee 35
              v128.load align=1
              local.tee 9
              local.get 5
              i8x16.shuffle 0 2 4 6 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 7
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 8
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 8
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.get 10
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 18
              v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 22
              local.get 9
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 8 10 12 14 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 11
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 8
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 8
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              i8x16.shuffle 0 4 8 12 16 20 24 28 0 0 0 0 0 0 0 0
              local.get 10
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 19
              v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 23
              local.get 35
              v128.load offset=16 align=1
              local.tee 5
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 0 2 4 6 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 12
              i32x4.add
              local.tee 8
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 13
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 8
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 13
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 8
              i32x4.extract_lane 0
              i8x16.replace_lane 8
              local.get 8
              i32x4.extract_lane 1
              i8x16.replace_lane 9
              local.get 8
              i32x4.extract_lane 2
              i8x16.replace_lane 10
              local.get 8
              i32x4.extract_lane 3
              i8x16.replace_lane 11
              local.get 10
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 20
              v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 24
              local.get 5
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 8 10 12 14 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 13
              i32x4.add
              local.tee 10
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 8
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 10
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 8
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 10
              i32x4.extract_lane 0
              i8x16.replace_lane 12
              local.get 10
              i32x4.extract_lane 1
              i8x16.replace_lane 13
              local.get 10
              i32x4.extract_lane 2
              i8x16.replace_lane 14
              local.get 10
              i32x4.extract_lane 3
              i8x16.replace_lane 15
              local.tee 10
              local.get 7
              local.get 1
              local.get 27
              i32.add
              v128.load align=1
              local.tee 8
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 21
              v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 6
              v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              i32x4.add
              local.tee 25
              i32x4.sub
              local.tee 6
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 14
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 6
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 14
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.get 11
              local.get 8
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 14
              v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 18
              v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              i32x4.add
              local.tee 18
              i32x4.sub
              local.tee 6
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 15
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 6
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 15
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              i8x16.shuffle 0 4 8 12 16 20 24 28 0 0 0 0 0 0 0 0
              local.get 12
              local.get 8
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 15
              v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 19
              v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              i32x4.add
              local.tee 19
              i32x4.sub
              local.tee 6
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 16
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 6
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 16
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 6
              i32x4.extract_lane 0
              i8x16.replace_lane 8
              local.get 6
              i32x4.extract_lane 1
              i8x16.replace_lane 9
              local.get 6
              i32x4.extract_lane 2
              i8x16.replace_lane 10
              local.get 6
              i32x4.extract_lane 3
              i8x16.replace_lane 11
              local.get 13
              local.get 8
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 16
              v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 20
              v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              i32x4.add
              local.tee 20
              i32x4.sub
              local.tee 8
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 6
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 8
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 6
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 8
              i32x4.extract_lane 0
              i8x16.replace_lane 12
              local.get 8
              i32x4.extract_lane 1
              i8x16.replace_lane 13
              local.get 8
              i32x4.extract_lane 2
              i8x16.replace_lane 14
              local.get 8
              i32x4.extract_lane 3
              i8x16.replace_lane 15
              local.tee 8
              i8x16.shuffle 0 0 3 19 0 0 0 0 4 20 0 0 0 0 5 21
              local.get 21
              v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 21
              local.get 7
              i32x4.add
              local.tee 6
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 7
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 6
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 7
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.get 14
              v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 14
              local.get 11
              i32x4.add
              local.tee 6
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 7
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 6
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 7
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              i8x16.shuffle 0 4 8 12 16 20 24 28 0 0 0 0 0 0 0 0
              local.get 15
              v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 15
              local.get 12
              i32x4.add
              local.tee 6
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 7
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 6
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 7
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 6
              i32x4.extract_lane 0
              i8x16.replace_lane 8
              local.get 6
              i32x4.extract_lane 1
              i8x16.replace_lane 9
              local.get 6
              i32x4.extract_lane 2
              i8x16.replace_lane 10
              local.get 6
              i32x4.extract_lane 3
              i8x16.replace_lane 11
              local.get 16
              v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 16
              local.get 13
              i32x4.add
              local.tee 6
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 7
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 6
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 7
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 6
              i32x4.extract_lane 0
              i8x16.replace_lane 12
              local.get 6
              i32x4.extract_lane 1
              i8x16.replace_lane 13
              local.get 6
              i32x4.extract_lane 2
              i8x16.replace_lane 14
              local.get 6
              i32x4.extract_lane 3
              i8x16.replace_lane 15
              local.tee 6
              local.get 17
              local.get 9
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 1 3 5 7 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 11
              i32x4.add
              local.tee 7
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 12
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 7
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 12
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.get 22
              local.get 9
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 9 11 13 15 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 12
              i32x4.add
              local.tee 9
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 7
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 9
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 7
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              i8x16.shuffle 0 4 8 12 16 20 24 28 0 0 0 0 0 0 0 0
              local.get 23
              local.get 5
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 1 3 5 7 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 13
              i32x4.add
              local.tee 9
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 7
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 9
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 7
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 9
              i32x4.extract_lane 0
              i8x16.replace_lane 8
              local.get 9
              i32x4.extract_lane 1
              i8x16.replace_lane 9
              local.get 9
              i32x4.extract_lane 2
              i8x16.replace_lane 10
              local.get 9
              i32x4.extract_lane 3
              i8x16.replace_lane 11
              local.get 24
              local.get 5
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 9 11 13 15 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 17
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 9
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 9
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 5
              i32x4.extract_lane 0
              i8x16.replace_lane 12
              local.get 5
              i32x4.extract_lane 1
              i8x16.replace_lane 13
              local.get 5
              i32x4.extract_lane 2
              i8x16.replace_lane 14
              local.get 5
              i32x4.extract_lane 3
              i8x16.replace_lane 15
              local.tee 9
              i8x16.shuffle 0 0 0 0 3 19 0 0 0 0 4 20 0 0 0 0
              i8x16.shuffle 0 0 2 3 20 21 0 0 8 9 26 27 0 0 14 15
              local.get 11
              local.get 25
              i32x4.sub
              local.tee 5
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 7
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 7
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 12
              local.get 18
              i32x4.sub
              local.tee 5
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 7
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 7
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              local.get 13
              local.get 19
              i32x4.sub
              local.tee 5
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 7
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 7
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 17
              local.get 20
              i32x4.sub
              local.tee 5
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 7
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 7
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              i8x16.narrow_i16x8_u
              local.tee 7
              i8x16.shuffle 18 0 2 3 4 5 19 0 8 9 10 11 20 0 14 15
              local.get 21
              local.get 11
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 11
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 11
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 14
              local.get 12
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 11
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 11
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              local.get 15
              local.get 13
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 11
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 11
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 16
              local.get 17
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 11
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 11
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              i8x16.narrow_i16x8_u
              local.tee 5
              i8x16.shuffle 0 18 2 3 4 5 6 19 8 9 10 11 12 20 14 15
              v128.store offset=16 align=1
              local.get 32
              local.get 10
              local.get 8
              i8x16.shuffle 0 0 0 0 6 22 0 0 0 0 7 23 0 0 0 0
              local.get 6
              local.get 9
              i8x16.shuffle 5 21 0 0 0 0 6 22 0 0 0 0 7 23 0 0
              i8x16.shuffle 16 17 0 0 4 5 22 23 0 0 10 11 28 29 0 0
              local.get 7
              i8x16.shuffle 0 1 21 0 4 5 6 7 22 0 10 11 12 13 23 0
              local.get 5
              i8x16.shuffle 0 1 2 21 4 5 6 7 8 22 10 11 12 13 14 23
              v128.store offset=32 align=1
              local.get 32
              local.get 10
              local.get 8
              i8x16.shuffle 8 24 0 0 0 0 9 25 0 0 0 0 10 26 0 0
              local.get 6
              local.get 9
              i8x16.shuffle 0 0 8 24 0 0 0 0 9 25 0 0 0 0 10 26
              i8x16.shuffle 0 1 18 19 0 0 6 7 24 25 0 0 12 13 30 31
              local.get 7
              i8x16.shuffle 0 1 2 3 24 0 6 7 8 9 25 0 12 13 14 15
              local.get 5
              i8x16.shuffle 0 1 2 3 4 24 6 7 8 9 10 25 12 13 14 15
              v128.store offset=48 align=1
              local.get 32
              local.get 10
              local.get 8
              i8x16.shuffle 0 0 11 27 0 0 0 0 12 28 0 0 0 0 13 29
              local.get 6
              local.get 9
              i8x16.shuffle 0 0 0 0 11 27 0 0 0 0 12 28 0 0 0 0
              i8x16.shuffle 0 0 2 3 20 21 0 0 8 9 26 27 0 0 14 15
              local.get 7
              i8x16.shuffle 26 0 2 3 4 5 27 0 8 9 10 11 28 0 14 15
              local.get 5
              i8x16.shuffle 0 26 2 3 4 5 6 27 8 9 10 11 12 28 14 15
              v128.store offset=64 align=1
              local.get 32
              local.get 10
              local.get 8
              i8x16.shuffle 0 0 0 0 14 30 0 0 0 0 15 31 0 0 0 0
              local.get 6
              local.get 9
              i8x16.shuffle 13 29 0 0 0 0 14 30 0 0 0 0 15 31 0 0
              i8x16.shuffle 16 17 0 0 4 5 22 23 0 0 10 11 28 29 0 0
              local.get 7
              i8x16.shuffle 0 1 29 0 4 5 6 7 30 0 10 11 12 13 31 0
              local.get 5
              i8x16.shuffle 0 1 2 29 4 5 6 7 8 30 10 11 12 13 14 31
              v128.store offset=80 align=1
              local.get 32
              local.get 10
              local.get 8
              i8x16.shuffle 0 16 0 0 0 0 1 17 0 0 0 0 2 18 0 0
              local.get 6
              local.get 9
              i8x16.shuffle 0 0 0 16 0 0 0 0 1 17 0 0 0 0 2 18
              i8x16.shuffle 0 1 18 19 0 0 6 7 24 25 0 0 12 13 30 31
              local.get 7
              i8x16.shuffle 0 1 2 3 16 0 6 7 8 9 17 0 12 13 14 15
              local.get 5
              i8x16.shuffle 0 1 2 3 4 16 6 7 8 9 10 17 12 13 14 15
              v128.store align=1
              local.get 27
              i32.const 16
              i32.add
              local.tee 27
              local.get 31
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 31
            local.get 34
            i32.eq
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
          local.get 0
          local.set 30
          local.get 1
          local.set 28
          local.get 3
          local.set 29
          local.get 2
          local.set 26
        end
        loop  ;; label = @3
          local.get 26
          i32.load8_u
          local.set 0
          local.get 29
          local.get 30
          i32.load8_u
          i32.const 19077
          i32.mul
          i32.const 8
          i32.shr_u
          local.tee 1
          local.get 28
          i32.load8_u
          local.tee 2
          i32.const 33050
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          local.tee 3
          i32.const 17685
          i32.sub
          local.tee 27
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 3
          i32.const 17685
          i32.ge_u
          select
          local.get 27
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=2
          local.get 29
          local.get 0
          i32.const 26149
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 1
          i32.add
          local.tee 3
          i32.const 14234
          i32.sub
          local.tee 27
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 3
          i32.const 14234
          i32.ge_u
          select
          local.get 27
          i32.const 16384
          i32.lt_u
          select
          i32.store8
          local.get 29
          local.get 1
          local.get 2
          i32.const 6419
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 0
          i32.const 13320
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          i32.sub
          local.tee 0
          i32.const 8708
          i32.add
          local.tee 1
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 0
          i32.const -8708
          i32.ge_s
          select
          local.get 1
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=1
          local.get 26
          i32.load8_u
          local.set 0
          local.get 29
          local.get 30
          i32.load8_u offset=1
          i32.const 19077
          i32.mul
          i32.const 8
          i32.shr_u
          local.tee 1
          local.get 28
          i32.load8_u
          local.tee 2
          i32.const 33050
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          local.tee 3
          i32.const 17685
          i32.sub
          local.tee 27
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 3
          i32.const 17685
          i32.ge_u
          select
          local.get 27
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=5
          local.get 29
          local.get 0
          i32.const 26149
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 1
          i32.add
          local.tee 3
          i32.const 14234
          i32.sub
          local.tee 27
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 3
          i32.const 14234
          i32.ge_u
          select
          local.get 27
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=3
          local.get 29
          local.get 1
          local.get 2
          i32.const 6419
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 0
          i32.const 13320
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          i32.sub
          local.tee 0
          i32.const 8708
          i32.add
          local.tee 1
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 0
          i32.const -8708
          i32.ge_s
          select
          local.get 1
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=4
          local.get 26
          i32.const 1
          i32.add
          local.set 26
          local.get 28
          i32.const 1
          i32.add
          local.set 28
          local.get 30
          i32.const 2
          i32.add
          local.set 30
          local.get 29
          i32.const 6
          i32.add
          local.tee 29
          local.get 33
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 26
      local.set 2
      local.get 33
      local.set 3
      local.get 28
      local.set 1
      local.get 30
      local.set 0
    end
    local.get 4
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      i32.load8_u
      local.set 2
      local.get 3
      local.get 0
      i32.load8_u
      i32.const 19077
      i32.mul
      i32.const 8
      i32.shr_u
      local.tee 0
      local.get 1
      i32.load8_u
      local.tee 1
      i32.const 33050
      i32.mul
      i32.const 8
      i32.shr_u
      i32.add
      local.tee 4
      i32.const 17685
      i32.sub
      local.tee 26
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 4
      i32.const 17685
      i32.ge_u
      select
      local.get 26
      i32.const 16384
      i32.lt_u
      select
      i32.store8 offset=2
      local.get 3
      local.get 2
      i32.const 26149
      i32.mul
      i32.const 8
      i32.shr_u
      local.get 0
      i32.add
      local.tee 4
      i32.const 14234
      i32.sub
      local.tee 26
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 4
      i32.const 14234
      i32.ge_u
      select
      local.get 26
      i32.const 16384
      i32.lt_u
      select
      i32.store8
      local.get 3
      local.get 0
      local.get 1
      i32.const 6419
      i32.mul
      i32.const 8
      i32.shr_u
      local.get 2
      i32.const 13320
      i32.mul
      i32.const 8
      i32.shr_u
      i32.add
      i32.sub
      local.tee 0
      i32.const 8708
      i32.add
      local.tee 1
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 0
      i32.const -8708
      i32.ge_s
      select
      local.get 1
      i32.const 16384
      i32.lt_u
      select
      i32.store8 offset=1
    end)
  ;; Function 7844
  ;; Initial table slot: 5199
  (func $fn_7844 (type 9) (param i32 i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 4
    i32.const -2
    i32.and
    local.tee 28
    if  ;; label = @1
      local.get 3
      local.get 28
      i32.const 3
      i32.mul
      local.tee 28
      i32.add
      local.set 35
      local.get 28
      i32.const 6
      i32.sub
      local.tee 28
      i32.const 6
      i32.div_u
      local.set 32
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 28
            i32.const 90
            i32.lt_u
            br_if 0 (;@4;)
            local.get 3
            local.get 0
            local.get 28
            i32.const 6
            i32.div_u
            local.tee 28
            i32.const 1
            i32.shl
            i32.add
            i32.const 2
            i32.add
            i32.lt_u
            local.get 0
            local.get 3
            local.get 28
            i32.const 6
            i32.mul
            i32.add
            i32.const 6
            i32.add
            local.tee 30
            i32.lt_u
            i32.and
            br_if 0 (;@4;)
            local.get 1
            local.get 30
            i32.lt_u
            local.get 3
            local.get 1
            local.get 28
            i32.const 1
            i32.add
            local.tee 28
            i32.add
            i32.lt_u
            i32.and
            br_if 0 (;@4;)
            local.get 2
            local.get 30
            i32.lt_u
            local.get 3
            local.get 2
            local.get 28
            i32.add
            i32.lt_u
            i32.and
            br_if 0 (;@4;)
            local.get 2
            local.get 32
            i32.const 1
            i32.add
            local.tee 36
            i32.const 2147483632
            i32.and
            local.tee 33
            i32.add
            local.set 28
            local.get 1
            local.get 33
            i32.add
            local.set 30
            local.get 3
            local.get 33
            i32.const 6
            i32.mul
            i32.add
            local.set 31
            local.get 0
            local.get 33
            i32.const 1
            i32.shl
            i32.add
            local.set 32
            loop  ;; label = @5
              local.get 3
              local.get 29
              i32.const 6
              i32.mul
              i32.add
              local.tee 34
              local.get 2
              local.get 29
              i32.add
              v128.load align=1
              local.tee 10
              local.get 5
              i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 7
              v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 12
              local.get 0
              local.get 29
              i32.const 1
              i32.shl
              i32.add
              local.tee 37
              v128.load align=1
              local.tee 9
              local.get 5
              i8x16.shuffle 8 10 12 14 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 8
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 6
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 6
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 17
              local.get 1
              local.get 29
              i32.add
              v128.load align=1
              local.tee 5
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 13
              v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 14
              local.get 9
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 9 11 13 15 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 6
              i32x4.add
              local.tee 15
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 16
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 15
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 16
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 18
              i8x16.shuffle 4 20 0 0 0 0 8 24 0 0 0 0 12 28 0 0
              local.get 14
              local.get 8
              i32x4.add
              local.tee 14
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 15
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 14
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 15
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 14
              i32x4.extract_lane 2
              i8x16.replace_lane 4
              local.get 8
              local.get 13
              v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 7
              v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              i32x4.add
              local.tee 8
              i32x4.sub
              local.tee 7
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 13
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 7
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 13
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 13
              i32x4.extract_lane 2
              i8x16.replace_lane 5
              local.get 14
              i32x4.extract_lane 3
              i8x16.replace_lane 10
              local.get 13
              i32x4.extract_lane 3
              i8x16.replace_lane 11
              local.get 9
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 1 3 5 7 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 15
              local.get 5
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 23
              v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 10
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 21
              v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              i32x4.add
              local.tee 24
              i32x4.sub
              local.tee 7
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 16
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 7
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 16
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 6
              local.get 8
              i32x4.sub
              local.tee 8
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 7
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 8
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 7
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              local.get 37
              v128.load offset=16 align=1
              local.tee 7
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 1 3 5 7 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 16
              local.get 5
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 25
              v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 10
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 8
              v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              i32x4.add
              local.tee 26
              i32x4.sub
              local.tee 11
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 19
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 11
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 19
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 7
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 9 11 13 15 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 11
              local.get 5
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 19
              v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 10
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 5
              v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              i32x4.add
              local.tee 27
              i32x4.sub
              local.tee 10
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 20
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 10
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 20
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              i8x16.narrow_i16x8_u
              local.tee 10
              i8x16.shuffle 0 1 21 0 4 5 6 7 22 0 10 11 12 13 23 0
              local.get 21
              v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 21
              local.get 15
              i32x4.add
              local.tee 20
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 22
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 20
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 22
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 12
              local.get 6
              i32x4.add
              local.tee 6
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 12
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 6
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 12
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              local.get 8
              v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 20
              local.get 16
              i32x4.add
              local.tee 8
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 6
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 8
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 6
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 5
              v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 5
              local.get 11
              i32x4.add
              local.tee 8
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 6
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 8
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 6
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              i8x16.narrow_i16x8_u
              local.tee 8
              i8x16.shuffle 0 1 2 21 4 5 6 7 8 22 10 11 12 13 14 23
              v128.store offset=32 align=1
              local.get 34
              local.get 5
              local.get 7
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 8 10 12 14 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 5
              i32x4.add
              local.tee 6
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 12
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 6
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 12
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 22
              local.get 19
              v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 6
              local.get 11
              i32x4.add
              local.tee 11
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 12
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 11
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 12
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 19
              i8x16.shuffle 4 20 0 0 0 0 8 24 0 0 0 0 12 28 0 0
              local.get 6
              local.get 5
              i32x4.add
              local.tee 6
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 11
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 6
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 11
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 11
              i32x4.extract_lane 2
              i8x16.replace_lane 4
              local.get 5
              local.get 27
              i32x4.sub
              local.tee 5
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 6
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 6
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 12
              i32x4.extract_lane 2
              i8x16.replace_lane 5
              local.get 11
              i32x4.extract_lane 3
              i8x16.replace_lane 10
              local.get 12
              i32x4.extract_lane 3
              i8x16.replace_lane 11
              local.get 10
              i8x16.shuffle 0 1 29 0 4 5 6 7 30 0 10 11 12 13 31 0
              local.get 8
              i8x16.shuffle 0 1 2 29 4 5 6 7 8 30 10 11 12 13 14 31
              v128.store offset=80 align=1
              local.get 34
              local.get 14
              local.get 13
              i8x16.shuffle 0 0 0 0 0 0 0 0 0 16 0 0 0 0 4 20
              local.get 23
              v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 6
              local.get 9
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 0 2 4 6 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 5
              i32x4.add
              local.tee 9
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 14
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 9
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 14
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 14
              i32x4.extract_lane 3
              i8x16.replace_lane 2
              local.get 5
              local.get 24
              i32x4.sub
              local.tee 9
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 13
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 9
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 13
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 13
              i32x4.extract_lane 3
              i8x16.replace_lane 3
              local.get 21
              local.get 5
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 9
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 9
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 9
              i32x4.extract_lane 3
              i8x16.replace_lane 4
              local.get 6
              local.get 15
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 6
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 6
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 6
              i32x4.extract_lane 3
              i8x16.replace_lane 5
              local.get 17
              i32x4.extract_lane 0
              i8x16.replace_lane 10
              local.get 18
              i32x4.extract_lane 0
              i8x16.replace_lane 11
              local.get 10
              i8x16.shuffle 18 0 2 3 4 5 19 0 8 9 10 11 20 0 14 15
              local.get 8
              i8x16.shuffle 0 18 2 3 4 5 6 19 8 9 10 11 12 20 14 15
              v128.store offset=16 align=1
              local.get 34
              local.get 25
              v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 15
              local.get 7
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 0 2 4 6 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 5
              i32x4.add
              local.tee 7
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 17
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 7
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 17
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 17
              local.get 5
              local.get 26
              i32x4.sub
              local.tee 7
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 18
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 7
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 18
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 18
              i8x16.shuffle 0 16 0 0 0 0 4 20 0 0 0 0 8 24 0 0
              local.get 20
              local.get 5
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 7
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 7
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 7
              i32x4.extract_lane 0
              i8x16.replace_lane 2
              local.get 15
              local.get 16
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 15
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 15
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 5
              i32x4.extract_lane 0
              i8x16.replace_lane 3
              local.get 7
              i32x4.extract_lane 1
              i8x16.replace_lane 8
              local.get 5
              i32x4.extract_lane 1
              i8x16.replace_lane 9
              local.get 7
              i32x4.extract_lane 2
              i8x16.replace_lane 14
              local.get 5
              i32x4.extract_lane 2
              i8x16.replace_lane 15
              local.get 10
              i8x16.shuffle 0 1 2 3 24 0 6 7 8 9 25 0 12 13 14 15
              local.get 8
              i8x16.shuffle 0 1 2 3 4 24 6 7 8 9 10 25 12 13 14 15
              v128.store offset=48 align=1
              local.get 34
              local.get 11
              local.get 12
              i8x16.shuffle 0 0 0 0 0 0 0 0 0 16 0 0 0 0 4 20
              local.get 17
              i32x4.extract_lane 3
              i8x16.replace_lane 2
              local.get 18
              i32x4.extract_lane 3
              i8x16.replace_lane 3
              local.get 7
              i32x4.extract_lane 3
              i8x16.replace_lane 4
              local.get 5
              i32x4.extract_lane 3
              i8x16.replace_lane 5
              local.get 22
              i32x4.extract_lane 0
              i8x16.replace_lane 10
              local.get 19
              i32x4.extract_lane 0
              i8x16.replace_lane 11
              local.get 10
              i8x16.shuffle 26 0 2 3 4 5 27 0 8 9 10 11 28 0 14 15
              local.get 8
              i8x16.shuffle 0 26 2 3 4 5 6 27 8 9 10 11 12 28 14 15
              v128.store offset=64 align=1
              local.get 34
              local.get 14
              local.get 13
              i8x16.shuffle 0 16 0 0 0 0 4 20 0 0 0 0 8 24 0 0
              local.get 9
              i32x4.extract_lane 0
              i8x16.replace_lane 2
              local.get 6
              i32x4.extract_lane 0
              i8x16.replace_lane 3
              local.get 9
              i32x4.extract_lane 1
              i8x16.replace_lane 8
              local.get 6
              i32x4.extract_lane 1
              i8x16.replace_lane 9
              local.get 9
              i32x4.extract_lane 2
              i8x16.replace_lane 14
              local.get 6
              i32x4.extract_lane 2
              i8x16.replace_lane 15
              local.get 10
              i8x16.shuffle 0 1 2 3 16 0 6 7 8 9 17 0 12 13 14 15
              local.get 8
              i8x16.shuffle 0 1 2 3 4 16 6 7 8 9 10 17 12 13 14 15
              v128.store align=1
              local.get 29
              i32.const 16
              i32.add
              local.tee 29
              local.get 33
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 33
            local.get 36
            i32.eq
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
          local.get 0
          local.set 32
          local.get 1
          local.set 30
          local.get 3
          local.set 31
          local.get 2
          local.set 28
        end
        loop  ;; label = @3
          local.get 30
          i32.load8_u
          local.set 0
          local.get 31
          local.get 32
          i32.load8_u
          i32.const 19077
          i32.mul
          i32.const 8
          i32.shr_u
          local.tee 1
          local.get 28
          i32.load8_u
          local.tee 2
          i32.const 26149
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          local.tee 3
          i32.const 14234
          i32.sub
          local.tee 29
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 3
          i32.const 14234
          i32.ge_u
          select
          local.get 29
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=2
          local.get 31
          local.get 0
          i32.const 33050
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 1
          i32.add
          local.tee 3
          i32.const 17685
          i32.sub
          local.tee 29
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 3
          i32.const 17685
          i32.ge_u
          select
          local.get 29
          i32.const 16384
          i32.lt_u
          select
          i32.store8
          local.get 31
          local.get 1
          local.get 0
          i32.const 6419
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 2
          i32.const 13320
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          i32.sub
          local.tee 0
          i32.const 8708
          i32.add
          local.tee 1
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 0
          i32.const -8708
          i32.ge_s
          select
          local.get 1
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=1
          local.get 30
          i32.load8_u
          local.set 0
          local.get 31
          local.get 32
          i32.load8_u offset=1
          i32.const 19077
          i32.mul
          i32.const 8
          i32.shr_u
          local.tee 1
          local.get 28
          i32.load8_u
          local.tee 2
          i32.const 26149
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          local.tee 3
          i32.const 14234
          i32.sub
          local.tee 29
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 3
          i32.const 14234
          i32.ge_u
          select
          local.get 29
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=5
          local.get 31
          local.get 0
          i32.const 33050
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 1
          i32.add
          local.tee 3
          i32.const 17685
          i32.sub
          local.tee 29
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 3
          i32.const 17685
          i32.ge_u
          select
          local.get 29
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=3
          local.get 31
          local.get 1
          local.get 0
          i32.const 6419
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 2
          i32.const 13320
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          i32.sub
          local.tee 0
          i32.const 8708
          i32.add
          local.tee 1
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 0
          i32.const -8708
          i32.ge_s
          select
          local.get 1
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=4
          local.get 28
          i32.const 1
          i32.add
          local.set 28
          local.get 30
          i32.const 1
          i32.add
          local.set 30
          local.get 32
          i32.const 2
          i32.add
          local.set 32
          local.get 31
          i32.const 6
          i32.add
          local.tee 31
          local.get 35
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 28
      local.set 2
      local.get 35
      local.set 3
      local.get 30
      local.set 1
      local.get 32
      local.set 0
    end
    local.get 4
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 1
      i32.load8_u
      local.set 1
      local.get 3
      local.get 0
      i32.load8_u
      i32.const 19077
      i32.mul
      i32.const 8
      i32.shr_u
      local.tee 0
      local.get 2
      i32.load8_u
      local.tee 2
      i32.const 26149
      i32.mul
      i32.const 8
      i32.shr_u
      i32.add
      local.tee 4
      i32.const 14234
      i32.sub
      local.tee 28
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 4
      i32.const 14234
      i32.ge_u
      select
      local.get 28
      i32.const 16384
      i32.lt_u
      select
      i32.store8 offset=2
      local.get 3
      local.get 1
      i32.const 33050
      i32.mul
      i32.const 8
      i32.shr_u
      local.get 0
      i32.add
      local.tee 4
      i32.const 17685
      i32.sub
      local.tee 28
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 4
      i32.const 17685
      i32.ge_u
      select
      local.get 28
      i32.const 16384
      i32.lt_u
      select
      i32.store8
      local.get 3
      local.get 0
      local.get 1
      i32.const 6419
      i32.mul
      i32.const 8
      i32.shr_u
      local.get 2
      i32.const 13320
      i32.mul
      i32.const 8
      i32.shr_u
      i32.add
      i32.sub
      local.tee 0
      i32.const 8708
      i32.add
      local.tee 1
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 0
      i32.const -8708
      i32.ge_s
      select
      local.get 1
      i32.const 16384
      i32.lt_u
      select
      i32.store8 offset=1
    end)
  ;; Function 7845
  ;; Initial table slot: 5198
  (func $fn_7845 (type 9) (param i32 i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 4
    i32.const 1
    i32.shl
    local.tee 16
    i32.const -4
    i32.and
    local.tee 17
    if  ;; label = @1
      local.get 3
      local.get 17
      i32.add
      local.set 23
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 16
            i32.const 4
            i32.sub
            local.tee 16
            local.tee 17
            i32.const 60
            i32.lt_u
            br_if 0 (;@4;)
            local.get 3
            local.get 0
            local.get 16
            i32.const 2
            i32.shr_u
            local.tee 18
            i32.const 1
            i32.shl
            i32.add
            i32.const 2
            i32.add
            i32.lt_u
            local.get 0
            local.get 3
            local.get 16
            i32.const -4
            i32.and
            i32.add
            i32.const 4
            i32.add
            local.tee 16
            i32.lt_u
            i32.and
            br_if 0 (;@4;)
            local.get 1
            local.get 16
            i32.lt_u
            local.get 3
            local.get 1
            local.get 18
            i32.const 1
            i32.add
            local.tee 18
            i32.add
            i32.lt_u
            i32.and
            br_if 0 (;@4;)
            local.get 2
            local.get 16
            i32.lt_u
            local.get 3
            local.get 2
            local.get 18
            i32.add
            i32.lt_u
            i32.and
            br_if 0 (;@4;)
            local.get 2
            local.get 17
            i32.const 2
            i32.shr_u
            i32.const 1
            i32.add
            local.tee 24
            i32.const 2147483632
            i32.and
            local.tee 21
            i32.add
            local.set 16
            local.get 1
            local.get 21
            i32.add
            local.set 17
            local.get 3
            local.get 21
            i32.const 2
            i32.shl
            i32.add
            local.set 19
            local.get 0
            local.get 21
            i32.const 1
            i32.shl
            i32.add
            local.set 18
            loop  ;; label = @5
              local.get 0
              local.get 20
              i32.const 1
              i32.shl
              i32.add
              local.tee 25
              v128.load align=1
              local.set 11
              local.get 3
              local.get 20
              i32.const 2
              i32.shl
              i32.add
              local.tee 22
              local.get 25
              v128.load offset=16 align=1
              local.tee 6
              local.get 5
              i8x16.shuffle 0 2 4 6 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 7
              local.get 1
              local.get 20
              i32.add
              v128.load align=1
              local.tee 14
              local.get 5
              i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 8
              v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 2
              local.get 20
              i32.add
              v128.load align=1
              local.tee 13
              local.get 5
              i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 5
              v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              i32x4.add
              local.tee 9
              i32x4.sub
              local.tee 12
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 10
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 12
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 10
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 12
              i32.const 3
              i32x4.shl
              v128.const i32x4 0x000000e0 0x000000e0 0x000000e0 0x000000e0
              v128.and
              local.get 8
              v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 8
              local.get 7
              i32x4.add
              local.tee 10
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 15
              i32.const 9
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x0000001f 0x0000001f 0x0000001f 0x0000001f
              local.get 10
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 15
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.or
              local.get 5
              v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 10
              local.get 7
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 7
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x000000f8 0x000000f8 0x000000f8 0x000000f8
              v128.and
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000f8 0x000000f8 0x000000f8 0x000000f8
              local.get 5
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 7
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.get 12
              i32.const 5
              i32x4.shr_u
              v128.or
              i8x16.shuffle 0 16 0 0 4 20 0 0 8 24 0 0 12 28 0 0
              local.get 6
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i8x16.shuffle 1 3 5 7 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 7
              local.get 9
              i32x4.sub
              local.tee 5
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 9
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 9
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 9
              i32.const 3
              i32x4.shl
              v128.const i32x4 0x000000e0 0x000000e0 0x000000e0 0x000000e0
              v128.and
              local.get 8
              local.get 7
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 8
              i32.const 9
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x0000001f 0x0000001f 0x0000001f 0x0000001f
              local.get 5
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 8
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.or
              local.tee 5
              i32x4.extract_lane 0
              i8x16.replace_lane 2
              local.get 10
              local.get 7
              i32x4.add
              local.tee 7
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 8
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x000000f8 0x000000f8 0x000000f8 0x000000f8
              v128.and
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000f8 0x000000f8 0x000000f8 0x000000f8
              local.get 7
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 8
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.get 9
              i32.const 5
              i32x4.shr_u
              v128.or
              local.tee 7
              i32x4.extract_lane 0
              i8x16.replace_lane 3
              local.get 5
              i32x4.extract_lane 1
              i8x16.replace_lane 6
              local.get 7
              i32x4.extract_lane 1
              i8x16.replace_lane 7
              local.get 5
              i32x4.extract_lane 2
              i8x16.replace_lane 10
              local.get 7
              i32x4.extract_lane 2
              i8x16.replace_lane 11
              local.get 5
              i32x4.extract_lane 3
              i8x16.replace_lane 14
              local.get 7
              i32x4.extract_lane 3
              i8x16.replace_lane 15
              v128.store offset=32 align=1
              local.get 22
              local.get 6
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i8x16.shuffle 8 10 12 14 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 5
              local.get 14
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 7
              v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 13
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 8
              v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              i32x4.add
              local.tee 9
              i32x4.sub
              local.tee 12
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 10
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 12
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 10
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 12
              i32.const 3
              i32x4.shl
              v128.const i32x4 0x000000e0 0x000000e0 0x000000e0 0x000000e0
              v128.and
              local.get 7
              v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 7
              local.get 5
              i32x4.add
              local.tee 10
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 15
              i32.const 9
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x0000001f 0x0000001f 0x0000001f 0x0000001f
              local.get 10
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 15
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.or
              local.get 8
              v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 8
              local.get 5
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 10
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x000000f8 0x000000f8 0x000000f8 0x000000f8
              v128.and
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000f8 0x000000f8 0x000000f8 0x000000f8
              local.get 5
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 10
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.get 12
              i32.const 5
              i32x4.shr_u
              v128.or
              i8x16.shuffle 0 16 0 0 4 20 0 0 8 24 0 0 12 28 0 0
              local.get 6
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i8x16.shuffle 9 11 13 15 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 6
              local.get 9
              i32x4.sub
              local.tee 5
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 9
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 9
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 9
              i32.const 3
              i32x4.shl
              v128.const i32x4 0x000000e0 0x000000e0 0x000000e0 0x000000e0
              v128.and
              local.get 7
              local.get 6
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 7
              i32.const 9
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x0000001f 0x0000001f 0x0000001f 0x0000001f
              local.get 5
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 7
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.or
              local.tee 5
              i32x4.extract_lane 0
              i8x16.replace_lane 2
              local.get 8
              local.get 6
              i32x4.add
              local.tee 6
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 7
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x000000f8 0x000000f8 0x000000f8 0x000000f8
              v128.and
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000f8 0x000000f8 0x000000f8 0x000000f8
              local.get 6
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 7
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.get 9
              i32.const 5
              i32x4.shr_u
              v128.or
              local.tee 6
              i32x4.extract_lane 0
              i8x16.replace_lane 3
              local.get 5
              i32x4.extract_lane 1
              i8x16.replace_lane 6
              local.get 6
              i32x4.extract_lane 1
              i8x16.replace_lane 7
              local.get 5
              i32x4.extract_lane 2
              i8x16.replace_lane 10
              local.get 6
              i32x4.extract_lane 2
              i8x16.replace_lane 11
              local.get 5
              i32x4.extract_lane 3
              i8x16.replace_lane 14
              local.get 6
              i32x4.extract_lane 3
              i8x16.replace_lane 15
              v128.store offset=48 align=1
              local.get 22
              local.get 11
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i8x16.shuffle 0 2 4 6 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 5
              local.get 14
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 6
              v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 13
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 7
              v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              i32x4.add
              local.tee 8
              i32x4.sub
              local.tee 9
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 12
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 9
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 12
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 9
              i32.const 3
              i32x4.shl
              v128.const i32x4 0x000000e0 0x000000e0 0x000000e0 0x000000e0
              v128.and
              local.get 6
              v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 12
              local.get 5
              i32x4.add
              local.tee 6
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 10
              i32.const 9
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x0000001f 0x0000001f 0x0000001f 0x0000001f
              local.get 6
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 10
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.or
              local.get 7
              v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 7
              local.get 5
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 6
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x000000f8 0x000000f8 0x000000f8 0x000000f8
              v128.and
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000f8 0x000000f8 0x000000f8 0x000000f8
              local.get 5
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 6
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.get 9
              i32.const 5
              i32x4.shr_u
              v128.or
              i8x16.shuffle 0 16 0 0 4 20 0 0 8 24 0 0 12 28 0 0
              local.get 11
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i8x16.shuffle 1 3 5 7 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 6
              local.get 8
              i32x4.sub
              local.tee 5
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 8
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 8
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 8
              i32.const 3
              i32x4.shl
              v128.const i32x4 0x000000e0 0x000000e0 0x000000e0 0x000000e0
              v128.and
              local.get 12
              local.get 6
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 9
              i32.const 9
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x0000001f 0x0000001f 0x0000001f 0x0000001f
              local.get 5
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 9
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.or
              local.tee 5
              i32x4.extract_lane 0
              i8x16.replace_lane 2
              local.get 7
              local.get 6
              i32x4.add
              local.tee 6
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 7
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x000000f8 0x000000f8 0x000000f8 0x000000f8
              v128.and
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000f8 0x000000f8 0x000000f8 0x000000f8
              local.get 6
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 7
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.get 8
              i32.const 5
              i32x4.shr_u
              v128.or
              local.tee 6
              i32x4.extract_lane 0
              i8x16.replace_lane 3
              local.get 5
              i32x4.extract_lane 1
              i8x16.replace_lane 6
              local.get 6
              i32x4.extract_lane 1
              i8x16.replace_lane 7
              local.get 5
              i32x4.extract_lane 2
              i8x16.replace_lane 10
              local.get 6
              i32x4.extract_lane 2
              i8x16.replace_lane 11
              local.get 5
              i32x4.extract_lane 3
              i8x16.replace_lane 14
              local.get 6
              i32x4.extract_lane 3
              i8x16.replace_lane 15
              v128.store align=1
              local.get 22
              local.get 11
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i8x16.shuffle 8 10 12 14 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 5
              local.get 14
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 6
              v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 13
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 14
              v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              i32x4.add
              local.tee 13
              i32x4.sub
              local.tee 7
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 8
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 7
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 8
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 7
              i32.const 3
              i32x4.shl
              v128.const i32x4 0x000000e0 0x000000e0 0x000000e0 0x000000e0
              v128.and
              local.get 6
              v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 6
              local.get 5
              i32x4.add
              local.tee 8
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 9
              i32.const 9
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x0000001f 0x0000001f 0x0000001f 0x0000001f
              local.get 8
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 9
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.or
              local.get 14
              v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 14
              local.get 5
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 8
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x000000f8 0x000000f8 0x000000f8 0x000000f8
              v128.and
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000f8 0x000000f8 0x000000f8 0x000000f8
              local.get 5
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 8
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.get 7
              i32.const 5
              i32x4.shr_u
              v128.or
              i8x16.shuffle 0 16 0 0 4 20 0 0 8 24 0 0 12 28 0 0
              local.get 11
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i8x16.shuffle 9 11 13 15 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 5
              local.get 13
              i32x4.sub
              local.tee 11
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 13
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 11
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 13
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 13
              i32.const 3
              i32x4.shl
              v128.const i32x4 0x000000e0 0x000000e0 0x000000e0 0x000000e0
              v128.and
              local.get 6
              local.get 5
              i32x4.add
              local.tee 11
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 6
              i32.const 9
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x0000001f 0x0000001f 0x0000001f 0x0000001f
              local.get 11
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 6
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.or
              local.tee 11
              i32x4.extract_lane 0
              i8x16.replace_lane 2
              local.get 14
              local.get 5
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 6
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x000000f8 0x000000f8 0x000000f8 0x000000f8
              v128.and
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000f8 0x000000f8 0x000000f8 0x000000f8
              local.get 5
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 6
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.get 13
              i32.const 5
              i32x4.shr_u
              v128.or
              local.tee 5
              i32x4.extract_lane 0
              i8x16.replace_lane 3
              local.get 11
              i32x4.extract_lane 1
              i8x16.replace_lane 6
              local.get 5
              i32x4.extract_lane 1
              i8x16.replace_lane 7
              local.get 11
              i32x4.extract_lane 2
              i8x16.replace_lane 10
              local.get 5
              i32x4.extract_lane 2
              i8x16.replace_lane 11
              local.get 11
              i32x4.extract_lane 3
              i8x16.replace_lane 14
              local.get 5
              i32x4.extract_lane 3
              i8x16.replace_lane 15
              v128.store offset=16 align=1
              local.get 20
              i32.const 16
              i32.add
              local.tee 20
              local.get 21
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 21
            local.get 24
            i32.eq
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
          local.get 0
          local.set 18
          local.get 1
          local.set 17
          local.get 3
          local.set 19
          local.get 2
          local.set 16
        end
        loop  ;; label = @3
          local.get 19
          local.get 18
          i32.load8_u
          i32.const 19077
          i32.mul
          i32.const 8
          i32.shr_u
          local.tee 0
          local.get 16
          i32.load8_u
          local.tee 1
          i32.const 26149
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          local.tee 2
          i32.const 14234
          i32.sub
          local.tee 3
          i32.const 6
          i32.shr_u
          i32.const 248
          i32.and
          i32.const 248
          i32.const 0
          local.get 2
          i32.const 14234
          i32.ge_u
          select
          local.get 3
          i32.const 16384
          i32.lt_u
          select
          local.get 0
          local.get 17
          i32.load8_u
          local.tee 2
          i32.const 6419
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 1
          i32.const 13320
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          i32.sub
          local.tee 1
          i32.const 8708
          i32.add
          local.tee 3
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 1
          i32.const -8708
          i32.ge_s
          select
          local.get 3
          i32.const 16384
          i32.lt_u
          select
          local.tee 1
          i32.const 5
          i32.shr_u
          i32.or
          i32.store8 offset=1
          local.get 19
          local.get 1
          i32.const 3
          i32.shl
          i32.const 224
          i32.and
          local.get 2
          i32.const 33050
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 0
          i32.add
          local.tee 0
          i32.const 17685
          i32.sub
          local.tee 1
          i32.const 9
          i32.shr_u
          i32.const 31
          i32.const 0
          local.get 0
          i32.const 17685
          i32.ge_u
          select
          local.get 1
          i32.const 16384
          i32.lt_u
          select
          i32.or
          i32.store8
          local.get 19
          local.get 18
          i32.load8_u offset=1
          i32.const 19077
          i32.mul
          i32.const 8
          i32.shr_u
          local.tee 0
          local.get 16
          i32.load8_u
          local.tee 1
          i32.const 26149
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          local.tee 2
          i32.const 14234
          i32.sub
          local.tee 3
          i32.const 6
          i32.shr_u
          i32.const 248
          i32.and
          i32.const 248
          i32.const 0
          local.get 2
          i32.const 14234
          i32.ge_u
          select
          local.get 3
          i32.const 16384
          i32.lt_u
          select
          local.get 0
          local.get 17
          i32.load8_u
          local.tee 2
          i32.const 6419
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 1
          i32.const 13320
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          i32.sub
          local.tee 1
          i32.const 8708
          i32.add
          local.tee 3
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 1
          i32.const -8708
          i32.ge_s
          select
          local.get 3
          i32.const 16384
          i32.lt_u
          select
          local.tee 1
          i32.const 5
          i32.shr_u
          i32.or
          i32.store8 offset=3
          local.get 19
          local.get 1
          i32.const 3
          i32.shl
          i32.const 224
          i32.and
          local.get 2
          i32.const 33050
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 0
          i32.add
          local.tee 0
          i32.const 17685
          i32.sub
          local.tee 1
          i32.const 9
          i32.shr_u
          i32.const 31
          i32.const 0
          local.get 0
          i32.const 17685
          i32.ge_u
          select
          local.get 1
          i32.const 16384
          i32.lt_u
          select
          i32.or
          i32.store8 offset=2
          local.get 16
          i32.const 1
          i32.add
          local.set 16
          local.get 17
          i32.const 1
          i32.add
          local.set 17
          local.get 18
          i32.const 2
          i32.add
          local.set 18
          local.get 19
          i32.const 4
          i32.add
          local.tee 19
          local.get 23
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 16
      local.set 2
      local.get 23
      local.set 3
      local.get 17
      local.set 1
      local.get 18
      local.set 0
    end
    local.get 4
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 3
      local.get 0
      i32.load8_u
      i32.const 19077
      i32.mul
      i32.const 8
      i32.shr_u
      local.tee 0
      local.get 2
      i32.load8_u
      local.tee 2
      i32.const 26149
      i32.mul
      i32.const 8
      i32.shr_u
      i32.add
      local.tee 4
      i32.const 14234
      i32.sub
      local.tee 16
      i32.const 6
      i32.shr_u
      i32.const 248
      i32.and
      i32.const 248
      i32.const 0
      local.get 4
      i32.const 14234
      i32.ge_u
      select
      local.get 16
      i32.const 16384
      i32.lt_u
      select
      local.get 0
      local.get 1
      i32.load8_u
      local.tee 1
      i32.const 6419
      i32.mul
      i32.const 8
      i32.shr_u
      local.get 2
      i32.const 13320
      i32.mul
      i32.const 8
      i32.shr_u
      i32.add
      i32.sub
      local.tee 2
      i32.const 8708
      i32.add
      local.tee 4
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 2
      i32.const -8708
      i32.ge_s
      select
      local.get 4
      i32.const 16384
      i32.lt_u
      select
      local.tee 2
      i32.const 5
      i32.shr_u
      i32.or
      i32.store8 offset=1
      local.get 3
      local.get 2
      i32.const 3
      i32.shl
      i32.const 224
      i32.and
      local.get 1
      i32.const 33050
      i32.mul
      i32.const 8
      i32.shr_u
      local.get 0
      i32.add
      local.tee 0
      i32.const 17685
      i32.sub
      local.tee 1
      i32.const 9
      i32.shr_u
      i32.const 31
      i32.const 0
      local.get 0
      i32.const 17685
      i32.ge_u
      select
      local.get 1
      i32.const 16384
      i32.lt_u
      select
      i32.or
      i32.store8
    end)
  ;; Function 7846
  ;; Initial table slot: 5197
  (func $fn_7846 (type 9) (param i32 i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 4
    i32.const 2
    i32.shl
    local.tee 26
    i32.const -8
    i32.and
    local.tee 29
    if  ;; label = @1
      local.get 3
      local.get 29
      i32.add
      local.set 33
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 26
            i32.const 8
            i32.sub
            local.tee 26
            local.tee 29
            i32.const 120
            i32.lt_u
            br_if 0 (;@4;)
            local.get 3
            local.get 0
            local.get 26
            i32.const 3
            i32.shr_u
            local.tee 30
            i32.const 1
            i32.shl
            i32.add
            i32.const 2
            i32.add
            i32.lt_u
            local.get 0
            local.get 3
            local.get 26
            i32.const -8
            i32.and
            i32.add
            i32.const 8
            i32.add
            local.tee 26
            i32.lt_u
            i32.and
            br_if 0 (;@4;)
            local.get 1
            local.get 26
            i32.lt_u
            local.get 3
            local.get 1
            local.get 30
            i32.const 1
            i32.add
            local.tee 30
            i32.add
            i32.lt_u
            i32.and
            br_if 0 (;@4;)
            local.get 2
            local.get 26
            i32.lt_u
            local.get 3
            local.get 2
            local.get 30
            i32.add
            i32.lt_u
            i32.and
            br_if 0 (;@4;)
            local.get 2
            local.get 29
            i32.const 3
            i32.shr_u
            i32.const 1
            i32.add
            local.tee 34
            i32.const 1073741808
            i32.and
            local.tee 32
            i32.add
            local.set 26
            local.get 1
            local.get 32
            i32.add
            local.set 29
            local.get 3
            local.get 32
            i32.const 3
            i32.shl
            i32.add
            local.set 28
            local.get 0
            local.get 32
            i32.const 1
            i32.shl
            i32.add
            local.set 30
            loop  ;; label = @5
              local.get 3
              local.get 31
              i32.const 3
              i32.shl
              i32.add
              local.tee 27
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              local.get 2
              local.get 31
              i32.add
              v128.load align=1
              local.tee 10
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 8
              v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 17
              local.get 0
              local.get 31
              i32.const 1
              i32.shl
              i32.add
              local.tee 35
              v128.load align=1
              local.tee 9
              local.get 5
              i8x16.shuffle 0 2 4 6 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 6
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 7
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 7
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.get 10
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 18
              v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 22
              local.get 9
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 8 10 12 14 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 11
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 7
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 7
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              i8x16.shuffle 0 4 8 12 16 20 24 28 0 0 0 0 0 0 0 0
              local.get 10
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 19
              v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 23
              local.get 35
              v128.load offset=16 align=1
              local.tee 5
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 0 2 4 6 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 12
              i32x4.add
              local.tee 7
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 13
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 7
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 13
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 7
              i32x4.extract_lane 0
              i8x16.replace_lane 8
              local.get 7
              i32x4.extract_lane 1
              i8x16.replace_lane 9
              local.get 7
              i32x4.extract_lane 2
              i8x16.replace_lane 10
              local.get 7
              i32x4.extract_lane 3
              i8x16.replace_lane 11
              local.get 10
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 20
              v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 24
              local.get 5
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 8 10 12 14 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 13
              i32x4.add
              local.tee 10
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 7
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 10
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 7
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 10
              i32x4.extract_lane 0
              i8x16.replace_lane 12
              local.get 10
              i32x4.extract_lane 1
              i8x16.replace_lane 13
              local.get 10
              i32x4.extract_lane 2
              i8x16.replace_lane 14
              local.get 10
              i32x4.extract_lane 3
              i8x16.replace_lane 15
              local.tee 10
              i8x16.shuffle 28 0 0 12 0 0 0 0 29 0 0 13 0 0 0 0
              local.get 6
              local.get 1
              local.get 31
              i32.add
              v128.load align=1
              local.tee 7
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 21
              v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 8
              v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              i32x4.add
              local.tee 25
              i32x4.sub
              local.tee 8
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 15
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 8
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 15
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.get 11
              local.get 7
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 15
              v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 18
              v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              i32x4.add
              local.tee 18
              i32x4.sub
              local.tee 8
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 16
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 8
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 16
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              i8x16.shuffle 0 4 8 12 16 20 24 28 0 0 0 0 0 0 0 0
              local.get 12
              local.get 7
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 16
              v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 19
              v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              i32x4.add
              local.tee 19
              i32x4.sub
              local.tee 8
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 14
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 8
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 14
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 8
              i32x4.extract_lane 0
              i8x16.replace_lane 8
              local.get 8
              i32x4.extract_lane 1
              i8x16.replace_lane 9
              local.get 8
              i32x4.extract_lane 2
              i8x16.replace_lane 10
              local.get 8
              i32x4.extract_lane 3
              i8x16.replace_lane 11
              local.get 13
              local.get 7
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 8
              v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 20
              v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              i32x4.add
              local.tee 20
              i32x4.sub
              local.tee 7
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 14
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 7
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 14
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 7
              i32x4.extract_lane 0
              i8x16.replace_lane 12
              local.get 7
              i32x4.extract_lane 1
              i8x16.replace_lane 13
              local.get 7
              i32x4.extract_lane 2
              i8x16.replace_lane 14
              local.get 7
              i32x4.extract_lane 3
              i8x16.replace_lane 15
              local.tee 7
              local.get 21
              v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 21
              local.get 6
              i32x4.add
              local.tee 6
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 14
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 6
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 14
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 15
              v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 15
              local.get 11
              i32x4.add
              local.tee 6
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 11
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 6
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 11
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              local.get 16
              v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 16
              local.get 12
              i32x4.add
              local.tee 6
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 11
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 6
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 11
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 8
              v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 14
              local.get 13
              i32x4.add
              local.tee 8
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 6
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 8
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 6
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              i8x16.narrow_i16x8_u
              local.tee 8
              i8x16.shuffle 0 12 28 0 0 0 0 0 0 13 29 0 0 0 0 0
              i8x16.shuffle 0 17 18 3 0 0 0 0 8 25 26 11 0 0 0 0
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              local.get 17
              local.get 9
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 1 3 5 7 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 11
              i32x4.add
              local.tee 6
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 12
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 6
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 12
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.get 22
              local.get 9
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 9 11 13 15 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 12
              i32x4.add
              local.tee 9
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 6
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 9
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 6
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              i8x16.shuffle 0 4 8 12 16 20 24 28 0 0 0 0 0 0 0 0
              local.get 23
              local.get 5
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 1 3 5 7 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 13
              i32x4.add
              local.tee 9
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 6
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 9
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 6
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 9
              i32x4.extract_lane 0
              i8x16.replace_lane 8
              local.get 9
              i32x4.extract_lane 1
              i8x16.replace_lane 9
              local.get 9
              i32x4.extract_lane 2
              i8x16.replace_lane 10
              local.get 9
              i32x4.extract_lane 3
              i8x16.replace_lane 11
              local.get 24
              local.get 5
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 9 11 13 15 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 17
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 9
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 9
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 5
              i32x4.extract_lane 0
              i8x16.replace_lane 12
              local.get 5
              i32x4.extract_lane 1
              i8x16.replace_lane 13
              local.get 5
              i32x4.extract_lane 2
              i8x16.replace_lane 14
              local.get 5
              i32x4.extract_lane 3
              i8x16.replace_lane 15
              local.tee 9
              i8x16.shuffle 0 0 0 0 28 0 0 12 0 0 0 0 29 0 0 13
              local.get 11
              local.get 25
              i32x4.sub
              local.tee 5
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 6
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 6
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.get 12
              local.get 18
              i32x4.sub
              local.tee 5
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 6
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 6
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              i8x16.shuffle 0 4 8 12 16 20 24 28 0 0 0 0 0 0 0 0
              local.get 13
              local.get 19
              i32x4.sub
              local.tee 5
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 6
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 6
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 5
              i32x4.extract_lane 0
              i8x16.replace_lane 8
              local.get 5
              i32x4.extract_lane 1
              i8x16.replace_lane 9
              local.get 5
              i32x4.extract_lane 2
              i8x16.replace_lane 10
              local.get 5
              i32x4.extract_lane 3
              i8x16.replace_lane 11
              local.get 17
              local.get 20
              i32x4.sub
              local.tee 5
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 6
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 6
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 5
              i32x4.extract_lane 0
              i8x16.replace_lane 12
              local.get 5
              i32x4.extract_lane 1
              i8x16.replace_lane 13
              local.get 5
              i32x4.extract_lane 2
              i8x16.replace_lane 14
              local.get 5
              i32x4.extract_lane 3
              i8x16.replace_lane 15
              local.tee 6
              local.get 21
              local.get 11
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 11
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 11
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 15
              local.get 12
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 11
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 11
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              local.get 16
              local.get 13
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 11
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 11
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 14
              local.get 17
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 11
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 11
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              i8x16.narrow_i16x8_u
              local.tee 5
              i8x16.shuffle 0 0 0 0 0 12 28 0 0 0 0 0 0 13 29 0
              i8x16.shuffle 0 0 0 0 4 21 22 7 0 0 0 0 12 29 30 15
              i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 28 29 30 31
              v128.store offset=96 align=1
              local.get 27
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              local.get 10
              i8x16.shuffle 30 0 0 14 0 0 0 0 31 0 0 15 0 0 0 0
              local.get 7
              local.get 8
              i8x16.shuffle 0 14 30 0 0 0 0 0 0 15 31 0 0 0 0 0
              i8x16.shuffle 0 17 18 3 0 0 0 0 8 25 26 11 0 0 0 0
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              local.get 9
              i8x16.shuffle 0 0 0 0 30 0 0 14 0 0 0 0 31 0 0 15
              local.get 6
              local.get 5
              i8x16.shuffle 0 0 0 0 0 14 30 0 0 0 0 0 0 15 31 0
              i8x16.shuffle 0 0 0 0 4 21 22 7 0 0 0 0 12 29 30 15
              i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 28 29 30 31
              v128.store offset=112 align=1
              local.get 27
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              local.get 10
              i8x16.shuffle 24 0 0 8 0 0 0 0 25 0 0 9 0 0 0 0
              local.get 7
              local.get 8
              i8x16.shuffle 0 8 24 0 0 0 0 0 0 9 25 0 0 0 0 0
              i8x16.shuffle 0 17 18 3 0 0 0 0 8 25 26 11 0 0 0 0
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              local.get 9
              i8x16.shuffle 0 0 0 0 24 0 0 8 0 0 0 0 25 0 0 9
              local.get 6
              local.get 5
              i8x16.shuffle 0 0 0 0 0 8 24 0 0 0 0 0 0 9 25 0
              i8x16.shuffle 0 0 0 0 4 21 22 7 0 0 0 0 12 29 30 15
              i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 28 29 30 31
              v128.store offset=64 align=1
              local.get 27
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              local.get 10
              i8x16.shuffle 26 0 0 10 0 0 0 0 27 0 0 11 0 0 0 0
              local.get 7
              local.get 8
              i8x16.shuffle 0 10 26 0 0 0 0 0 0 11 27 0 0 0 0 0
              i8x16.shuffle 0 17 18 3 0 0 0 0 8 25 26 11 0 0 0 0
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              local.get 9
              i8x16.shuffle 0 0 0 0 26 0 0 10 0 0 0 0 27 0 0 11
              local.get 6
              local.get 5
              i8x16.shuffle 0 0 0 0 0 10 26 0 0 0 0 0 0 11 27 0
              i8x16.shuffle 0 0 0 0 4 21 22 7 0 0 0 0 12 29 30 15
              i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 28 29 30 31
              v128.store offset=80 align=1
              local.get 27
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              local.get 10
              i8x16.shuffle 20 0 0 4 0 0 0 0 21 0 0 5 0 0 0 0
              local.get 7
              local.get 8
              i8x16.shuffle 0 4 20 0 0 0 0 0 0 5 21 0 0 0 0 0
              i8x16.shuffle 0 17 18 3 0 0 0 0 8 25 26 11 0 0 0 0
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              local.get 9
              i8x16.shuffle 0 0 0 0 20 0 0 4 0 0 0 0 21 0 0 5
              local.get 6
              local.get 5
              i8x16.shuffle 0 0 0 0 0 4 20 0 0 0 0 0 0 5 21 0
              i8x16.shuffle 0 0 0 0 4 21 22 7 0 0 0 0 12 29 30 15
              i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 28 29 30 31
              v128.store offset=32 align=1
              local.get 27
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              local.get 10
              i8x16.shuffle 22 0 0 6 0 0 0 0 23 0 0 7 0 0 0 0
              local.get 7
              local.get 8
              i8x16.shuffle 0 6 22 0 0 0 0 0 0 7 23 0 0 0 0 0
              i8x16.shuffle 0 17 18 3 0 0 0 0 8 25 26 11 0 0 0 0
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              local.get 9
              i8x16.shuffle 0 0 0 0 22 0 0 6 0 0 0 0 23 0 0 7
              local.get 6
              local.get 5
              i8x16.shuffle 0 0 0 0 0 6 22 0 0 0 0 0 0 7 23 0
              i8x16.shuffle 0 0 0 0 4 21 22 7 0 0 0 0 12 29 30 15
              i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 28 29 30 31
              v128.store offset=48 align=1
              local.get 27
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              local.get 10
              i8x16.shuffle 16 0 0 0 0 0 0 0 17 0 0 1 0 0 0 0
              local.get 7
              local.get 8
              i8x16.shuffle 0 0 16 0 0 0 0 0 0 1 17 0 0 0 0 0
              i8x16.shuffle 0 17 18 3 0 0 0 0 8 25 26 11 0 0 0 0
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              local.get 9
              i8x16.shuffle 0 0 0 0 16 0 0 0 0 0 0 0 17 0 0 1
              local.get 6
              local.get 5
              i8x16.shuffle 0 0 0 0 0 0 16 0 0 0 0 0 0 1 17 0
              i8x16.shuffle 0 0 0 0 4 21 22 7 0 0 0 0 12 29 30 15
              i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 28 29 30 31
              v128.store align=1
              local.get 27
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              local.get 10
              i8x16.shuffle 18 0 0 2 0 0 0 0 19 0 0 3 0 0 0 0
              local.get 7
              local.get 8
              i8x16.shuffle 0 2 18 0 0 0 0 0 0 3 19 0 0 0 0 0
              i8x16.shuffle 0 17 18 3 0 0 0 0 8 25 26 11 0 0 0 0
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              local.get 9
              i8x16.shuffle 0 0 0 0 18 0 0 2 0 0 0 0 19 0 0 3
              local.get 6
              local.get 5
              i8x16.shuffle 0 0 0 0 0 2 18 0 0 0 0 0 0 3 19 0
              i8x16.shuffle 0 0 0 0 4 21 22 7 0 0 0 0 12 29 30 15
              i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 28 29 30 31
              v128.store offset=16 align=1
              local.get 31
              i32.const 16
              i32.add
              local.tee 31
              local.get 32
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 32
            local.get 34
            i32.eq
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
          local.get 0
          local.set 30
          local.get 1
          local.set 29
          local.get 3
          local.set 28
          local.get 2
          local.set 26
        end
        loop  ;; label = @3
          local.get 26
          i32.load8_u
          local.set 0
          local.get 29
          i32.load8_u
          local.set 1
          local.get 30
          i32.load8_u
          local.set 2
          local.get 28
          i32.const 255
          i32.store8 offset=3
          local.get 28
          local.get 2
          i32.const 19077
          i32.mul
          i32.const 8
          i32.shr_u
          local.tee 2
          local.get 1
          i32.const 33050
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          local.tee 3
          i32.const 17685
          i32.sub
          local.tee 27
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 3
          i32.const 17685
          i32.ge_u
          select
          local.get 27
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=2
          local.get 28
          local.get 0
          i32.const 26149
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 2
          i32.add
          local.tee 3
          i32.const 14234
          i32.sub
          local.tee 27
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 3
          i32.const 14234
          i32.ge_u
          select
          local.get 27
          i32.const 16384
          i32.lt_u
          select
          i32.store8
          local.get 28
          local.get 2
          local.get 1
          i32.const 6419
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 0
          i32.const 13320
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          i32.sub
          local.tee 0
          i32.const 8708
          i32.add
          local.tee 1
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 0
          i32.const -8708
          i32.ge_s
          select
          local.get 1
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=1
          local.get 26
          i32.load8_u
          local.set 0
          local.get 29
          i32.load8_u
          local.set 1
          local.get 30
          i32.load8_u offset=1
          local.set 2
          local.get 28
          i32.const 255
          i32.store8 offset=7
          local.get 28
          local.get 2
          i32.const 19077
          i32.mul
          i32.const 8
          i32.shr_u
          local.tee 2
          local.get 1
          i32.const 33050
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          local.tee 3
          i32.const 17685
          i32.sub
          local.tee 27
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 3
          i32.const 17685
          i32.ge_u
          select
          local.get 27
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=6
          local.get 28
          local.get 0
          i32.const 26149
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 2
          i32.add
          local.tee 3
          i32.const 14234
          i32.sub
          local.tee 27
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 3
          i32.const 14234
          i32.ge_u
          select
          local.get 27
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=4
          local.get 28
          local.get 2
          local.get 1
          i32.const 6419
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 0
          i32.const 13320
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          i32.sub
          local.tee 0
          i32.const 8708
          i32.add
          local.tee 1
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 0
          i32.const -8708
          i32.ge_s
          select
          local.get 1
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=5
          local.get 26
          i32.const 1
          i32.add
          local.set 26
          local.get 29
          i32.const 1
          i32.add
          local.set 29
          local.get 30
          i32.const 2
          i32.add
          local.set 30
          local.get 28
          i32.const 8
          i32.add
          local.tee 28
          local.get 33
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 26
      local.set 2
      local.get 33
      local.set 3
      local.get 29
      local.set 1
      local.get 30
      local.set 0
    end
    local.get 4
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      i32.load8_u
      local.set 2
      local.get 1
      i32.load8_u
      local.set 1
      local.get 0
      i32.load8_u
      local.set 0
      local.get 3
      i32.const 255
      i32.store8 offset=3
      local.get 3
      local.get 0
      i32.const 19077
      i32.mul
      i32.const 8
      i32.shr_u
      local.tee 0
      local.get 1
      i32.const 33050
      i32.mul
      i32.const 8
      i32.shr_u
      i32.add
      local.tee 4
      i32.const 17685
      i32.sub
      local.tee 26
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 4
      i32.const 17685
      i32.ge_u
      select
      local.get 26
      i32.const 16384
      i32.lt_u
      select
      i32.store8 offset=2
      local.get 3
      local.get 2
      i32.const 26149
      i32.mul
      i32.const 8
      i32.shr_u
      local.get 0
      i32.add
      local.tee 4
      i32.const 14234
      i32.sub
      local.tee 26
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 4
      i32.const 14234
      i32.ge_u
      select
      local.get 26
      i32.const 16384
      i32.lt_u
      select
      i32.store8
      local.get 3
      local.get 0
      local.get 1
      i32.const 6419
      i32.mul
      i32.const 8
      i32.shr_u
      local.get 2
      i32.const 13320
      i32.mul
      i32.const 8
      i32.shr_u
      i32.add
      i32.sub
      local.tee 0
      i32.const 8708
      i32.add
      local.tee 1
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 0
      i32.const -8708
      i32.ge_s
      select
      local.get 1
      i32.const 16384
      i32.lt_u
      select
      i32.store8 offset=1
    end)
  ;; Function 7847
  ;; Initial table slot: 5196
  (func $fn_7847 (type 9) (param i32 i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 4
    i32.const 2
    i32.shl
    local.tee 26
    i32.const -8
    i32.and
    local.tee 29
    if  ;; label = @1
      local.get 3
      local.get 29
      i32.add
      local.set 33
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 26
            i32.const 8
            i32.sub
            local.tee 26
            local.tee 29
            i32.const 120
            i32.lt_u
            br_if 0 (;@4;)
            local.get 3
            local.get 0
            local.get 26
            i32.const 3
            i32.shr_u
            local.tee 30
            i32.const 1
            i32.shl
            i32.add
            i32.const 2
            i32.add
            i32.lt_u
            local.get 0
            local.get 3
            local.get 26
            i32.const -8
            i32.and
            i32.add
            i32.const 8
            i32.add
            local.tee 26
            i32.lt_u
            i32.and
            br_if 0 (;@4;)
            local.get 1
            local.get 26
            i32.lt_u
            local.get 3
            local.get 1
            local.get 30
            i32.const 1
            i32.add
            local.tee 30
            i32.add
            i32.lt_u
            i32.and
            br_if 0 (;@4;)
            local.get 2
            local.get 26
            i32.lt_u
            local.get 3
            local.get 2
            local.get 30
            i32.add
            i32.lt_u
            i32.and
            br_if 0 (;@4;)
            local.get 2
            local.get 29
            i32.const 3
            i32.shr_u
            i32.const 1
            i32.add
            local.tee 34
            i32.const 1073741808
            i32.and
            local.tee 32
            i32.add
            local.set 26
            local.get 1
            local.get 32
            i32.add
            local.set 29
            local.get 3
            local.get 32
            i32.const 3
            i32.shl
            i32.add
            local.set 28
            local.get 0
            local.get 32
            i32.const 1
            i32.shl
            i32.add
            local.set 30
            loop  ;; label = @5
              local.get 3
              local.get 31
              i32.const 3
              i32.shl
              i32.add
              local.tee 27
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              local.get 1
              local.get 31
              i32.add
              v128.load align=1
              local.tee 10
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 8
              v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 17
              local.get 0
              local.get 31
              i32.const 1
              i32.shl
              i32.add
              local.tee 35
              v128.load align=1
              local.tee 9
              local.get 5
              i8x16.shuffle 0 2 4 6 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 6
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 7
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 7
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.get 10
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 15
              v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 22
              local.get 9
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 8 10 12 14 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 11
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 7
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 7
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              i8x16.shuffle 0 4 8 12 16 20 24 28 0 0 0 0 0 0 0 0
              local.get 10
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 16
              v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 23
              local.get 35
              v128.load offset=16 align=1
              local.tee 5
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 0 2 4 6 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 12
              i32x4.add
              local.tee 7
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 13
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 7
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 13
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 7
              i32x4.extract_lane 0
              i8x16.replace_lane 8
              local.get 7
              i32x4.extract_lane 1
              i8x16.replace_lane 9
              local.get 7
              i32x4.extract_lane 2
              i8x16.replace_lane 10
              local.get 7
              i32x4.extract_lane 3
              i8x16.replace_lane 11
              local.get 10
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 18
              v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 24
              local.get 5
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 8 10 12 14 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 13
              i32x4.add
              local.tee 10
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 7
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 10
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 7
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 10
              i32x4.extract_lane 0
              i8x16.replace_lane 12
              local.get 10
              i32x4.extract_lane 1
              i8x16.replace_lane 13
              local.get 10
              i32x4.extract_lane 2
              i8x16.replace_lane 14
              local.get 10
              i32x4.extract_lane 3
              i8x16.replace_lane 15
              local.tee 10
              i8x16.shuffle 28 0 0 12 0 0 0 0 29 0 0 13 0 0 0 0
              local.get 6
              local.get 8
              v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 2
              local.get 31
              i32.add
              v128.load align=1
              local.tee 7
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 19
              v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              i32x4.add
              local.tee 25
              i32x4.sub
              local.tee 8
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 20
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 8
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 20
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.get 11
              local.get 15
              v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 7
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 15
              v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              i32x4.add
              local.tee 20
              i32x4.sub
              local.tee 8
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 21
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 8
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 21
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              i8x16.shuffle 0 4 8 12 16 20 24 28 0 0 0 0 0 0 0 0
              local.get 12
              local.get 16
              v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 7
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 16
              v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              i32x4.add
              local.tee 21
              i32x4.sub
              local.tee 8
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 14
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 8
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 14
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 8
              i32x4.extract_lane 0
              i8x16.replace_lane 8
              local.get 8
              i32x4.extract_lane 1
              i8x16.replace_lane 9
              local.get 8
              i32x4.extract_lane 2
              i8x16.replace_lane 10
              local.get 8
              i32x4.extract_lane 3
              i8x16.replace_lane 11
              local.get 13
              local.get 18
              v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 7
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 8
              v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              i32x4.add
              local.tee 18
              i32x4.sub
              local.tee 7
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 14
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 7
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 14
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 7
              i32x4.extract_lane 0
              i8x16.replace_lane 12
              local.get 7
              i32x4.extract_lane 1
              i8x16.replace_lane 13
              local.get 7
              i32x4.extract_lane 2
              i8x16.replace_lane 14
              local.get 7
              i32x4.extract_lane 3
              i8x16.replace_lane 15
              local.tee 7
              local.get 19
              v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 19
              local.get 6
              i32x4.add
              local.tee 6
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 14
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 6
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 14
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 15
              v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 15
              local.get 11
              i32x4.add
              local.tee 6
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 11
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 6
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 11
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              local.get 16
              v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 16
              local.get 12
              i32x4.add
              local.tee 6
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 11
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 6
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 11
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 8
              v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 14
              local.get 13
              i32x4.add
              local.tee 8
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 6
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 8
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 6
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              i8x16.narrow_i16x8_u
              local.tee 8
              i8x16.shuffle 0 12 28 0 0 0 0 0 0 13 29 0 0 0 0 0
              i8x16.shuffle 0 17 18 3 0 0 0 0 8 25 26 11 0 0 0 0
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              local.get 17
              local.get 9
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 1 3 5 7 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 11
              i32x4.add
              local.tee 6
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 12
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 6
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 12
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.get 22
              local.get 9
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 9 11 13 15 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 12
              i32x4.add
              local.tee 9
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 6
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 9
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 6
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              i8x16.shuffle 0 4 8 12 16 20 24 28 0 0 0 0 0 0 0 0
              local.get 23
              local.get 5
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 1 3 5 7 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 13
              i32x4.add
              local.tee 9
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 6
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 9
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 6
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 9
              i32x4.extract_lane 0
              i8x16.replace_lane 8
              local.get 9
              i32x4.extract_lane 1
              i8x16.replace_lane 9
              local.get 9
              i32x4.extract_lane 2
              i8x16.replace_lane 10
              local.get 9
              i32x4.extract_lane 3
              i8x16.replace_lane 11
              local.get 24
              local.get 5
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 9 11 13 15 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 17
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 9
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 9
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 5
              i32x4.extract_lane 0
              i8x16.replace_lane 12
              local.get 5
              i32x4.extract_lane 1
              i8x16.replace_lane 13
              local.get 5
              i32x4.extract_lane 2
              i8x16.replace_lane 14
              local.get 5
              i32x4.extract_lane 3
              i8x16.replace_lane 15
              local.tee 9
              i8x16.shuffle 0 0 0 0 28 0 0 12 0 0 0 0 29 0 0 13
              local.get 11
              local.get 25
              i32x4.sub
              local.tee 5
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 6
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 6
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.get 12
              local.get 20
              i32x4.sub
              local.tee 5
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 6
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 6
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              i8x16.shuffle 0 4 8 12 16 20 24 28 0 0 0 0 0 0 0 0
              local.get 13
              local.get 21
              i32x4.sub
              local.tee 5
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 6
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 6
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 5
              i32x4.extract_lane 0
              i8x16.replace_lane 8
              local.get 5
              i32x4.extract_lane 1
              i8x16.replace_lane 9
              local.get 5
              i32x4.extract_lane 2
              i8x16.replace_lane 10
              local.get 5
              i32x4.extract_lane 3
              i8x16.replace_lane 11
              local.get 17
              local.get 18
              i32x4.sub
              local.tee 5
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 6
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 6
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.tee 5
              i32x4.extract_lane 0
              i8x16.replace_lane 12
              local.get 5
              i32x4.extract_lane 1
              i8x16.replace_lane 13
              local.get 5
              i32x4.extract_lane 2
              i8x16.replace_lane 14
              local.get 5
              i32x4.extract_lane 3
              i8x16.replace_lane 15
              local.tee 6
              local.get 19
              local.get 11
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 11
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 11
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 15
              local.get 12
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 11
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 11
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              local.get 16
              local.get 13
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 11
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 11
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 14
              local.get 17
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 11
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 11
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              i8x16.narrow_i16x8_u
              local.tee 5
              i8x16.shuffle 0 0 0 0 0 12 28 0 0 0 0 0 0 13 29 0
              i8x16.shuffle 0 0 0 0 4 21 22 7 0 0 0 0 12 29 30 15
              i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 28 29 30 31
              v128.store offset=96 align=1
              local.get 27
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              local.get 10
              i8x16.shuffle 30 0 0 14 0 0 0 0 31 0 0 15 0 0 0 0
              local.get 7
              local.get 8
              i8x16.shuffle 0 14 30 0 0 0 0 0 0 15 31 0 0 0 0 0
              i8x16.shuffle 0 17 18 3 0 0 0 0 8 25 26 11 0 0 0 0
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              local.get 9
              i8x16.shuffle 0 0 0 0 30 0 0 14 0 0 0 0 31 0 0 15
              local.get 6
              local.get 5
              i8x16.shuffle 0 0 0 0 0 14 30 0 0 0 0 0 0 15 31 0
              i8x16.shuffle 0 0 0 0 4 21 22 7 0 0 0 0 12 29 30 15
              i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 28 29 30 31
              v128.store offset=112 align=1
              local.get 27
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              local.get 10
              i8x16.shuffle 24 0 0 8 0 0 0 0 25 0 0 9 0 0 0 0
              local.get 7
              local.get 8
              i8x16.shuffle 0 8 24 0 0 0 0 0 0 9 25 0 0 0 0 0
              i8x16.shuffle 0 17 18 3 0 0 0 0 8 25 26 11 0 0 0 0
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              local.get 9
              i8x16.shuffle 0 0 0 0 24 0 0 8 0 0 0 0 25 0 0 9
              local.get 6
              local.get 5
              i8x16.shuffle 0 0 0 0 0 8 24 0 0 0 0 0 0 9 25 0
              i8x16.shuffle 0 0 0 0 4 21 22 7 0 0 0 0 12 29 30 15
              i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 28 29 30 31
              v128.store offset=64 align=1
              local.get 27
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              local.get 10
              i8x16.shuffle 26 0 0 10 0 0 0 0 27 0 0 11 0 0 0 0
              local.get 7
              local.get 8
              i8x16.shuffle 0 10 26 0 0 0 0 0 0 11 27 0 0 0 0 0
              i8x16.shuffle 0 17 18 3 0 0 0 0 8 25 26 11 0 0 0 0
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              local.get 9
              i8x16.shuffle 0 0 0 0 26 0 0 10 0 0 0 0 27 0 0 11
              local.get 6
              local.get 5
              i8x16.shuffle 0 0 0 0 0 10 26 0 0 0 0 0 0 11 27 0
              i8x16.shuffle 0 0 0 0 4 21 22 7 0 0 0 0 12 29 30 15
              i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 28 29 30 31
              v128.store offset=80 align=1
              local.get 27
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              local.get 10
              i8x16.shuffle 20 0 0 4 0 0 0 0 21 0 0 5 0 0 0 0
              local.get 7
              local.get 8
              i8x16.shuffle 0 4 20 0 0 0 0 0 0 5 21 0 0 0 0 0
              i8x16.shuffle 0 17 18 3 0 0 0 0 8 25 26 11 0 0 0 0
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              local.get 9
              i8x16.shuffle 0 0 0 0 20 0 0 4 0 0 0 0 21 0 0 5
              local.get 6
              local.get 5
              i8x16.shuffle 0 0 0 0 0 4 20 0 0 0 0 0 0 5 21 0
              i8x16.shuffle 0 0 0 0 4 21 22 7 0 0 0 0 12 29 30 15
              i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 28 29 30 31
              v128.store offset=32 align=1
              local.get 27
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              local.get 10
              i8x16.shuffle 22 0 0 6 0 0 0 0 23 0 0 7 0 0 0 0
              local.get 7
              local.get 8
              i8x16.shuffle 0 6 22 0 0 0 0 0 0 7 23 0 0 0 0 0
              i8x16.shuffle 0 17 18 3 0 0 0 0 8 25 26 11 0 0 0 0
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              local.get 9
              i8x16.shuffle 0 0 0 0 22 0 0 6 0 0 0 0 23 0 0 7
              local.get 6
              local.get 5
              i8x16.shuffle 0 0 0 0 0 6 22 0 0 0 0 0 0 7 23 0
              i8x16.shuffle 0 0 0 0 4 21 22 7 0 0 0 0 12 29 30 15
              i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 28 29 30 31
              v128.store offset=48 align=1
              local.get 27
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              local.get 10
              i8x16.shuffle 16 0 0 0 0 0 0 0 17 0 0 1 0 0 0 0
              local.get 7
              local.get 8
              i8x16.shuffle 0 0 16 0 0 0 0 0 0 1 17 0 0 0 0 0
              i8x16.shuffle 0 17 18 3 0 0 0 0 8 25 26 11 0 0 0 0
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              local.get 9
              i8x16.shuffle 0 0 0 0 16 0 0 0 0 0 0 0 17 0 0 1
              local.get 6
              local.get 5
              i8x16.shuffle 0 0 0 0 0 0 16 0 0 0 0 0 0 1 17 0
              i8x16.shuffle 0 0 0 0 4 21 22 7 0 0 0 0 12 29 30 15
              i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 28 29 30 31
              v128.store align=1
              local.get 27
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              local.get 10
              i8x16.shuffle 18 0 0 2 0 0 0 0 19 0 0 3 0 0 0 0
              local.get 7
              local.get 8
              i8x16.shuffle 0 2 18 0 0 0 0 0 0 3 19 0 0 0 0 0
              i8x16.shuffle 0 17 18 3 0 0 0 0 8 25 26 11 0 0 0 0
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              local.get 9
              i8x16.shuffle 0 0 0 0 18 0 0 2 0 0 0 0 19 0 0 3
              local.get 6
              local.get 5
              i8x16.shuffle 0 0 0 0 0 2 18 0 0 0 0 0 0 3 19 0
              i8x16.shuffle 0 0 0 0 4 21 22 7 0 0 0 0 12 29 30 15
              i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 28 29 30 31
              v128.store offset=16 align=1
              local.get 31
              i32.const 16
              i32.add
              local.tee 31
              local.get 32
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 32
            local.get 34
            i32.eq
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
          local.get 0
          local.set 30
          local.get 1
          local.set 29
          local.get 3
          local.set 28
          local.get 2
          local.set 26
        end
        loop  ;; label = @3
          local.get 29
          i32.load8_u
          local.set 0
          local.get 26
          i32.load8_u
          local.set 1
          local.get 30
          i32.load8_u
          local.set 2
          local.get 28
          i32.const 255
          i32.store8 offset=3
          local.get 28
          local.get 2
          i32.const 19077
          i32.mul
          i32.const 8
          i32.shr_u
          local.tee 2
          local.get 1
          i32.const 26149
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          local.tee 3
          i32.const 14234
          i32.sub
          local.tee 27
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 3
          i32.const 14234
          i32.ge_u
          select
          local.get 27
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=2
          local.get 28
          local.get 0
          i32.const 33050
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 2
          i32.add
          local.tee 3
          i32.const 17685
          i32.sub
          local.tee 27
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 3
          i32.const 17685
          i32.ge_u
          select
          local.get 27
          i32.const 16384
          i32.lt_u
          select
          i32.store8
          local.get 28
          local.get 2
          local.get 0
          i32.const 6419
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 1
          i32.const 13320
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          i32.sub
          local.tee 0
          i32.const 8708
          i32.add
          local.tee 1
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 0
          i32.const -8708
          i32.ge_s
          select
          local.get 1
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=1
          local.get 29
          i32.load8_u
          local.set 0
          local.get 26
          i32.load8_u
          local.set 1
          local.get 30
          i32.load8_u offset=1
          local.set 2
          local.get 28
          i32.const 255
          i32.store8 offset=7
          local.get 28
          local.get 2
          i32.const 19077
          i32.mul
          i32.const 8
          i32.shr_u
          local.tee 2
          local.get 1
          i32.const 26149
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          local.tee 3
          i32.const 14234
          i32.sub
          local.tee 27
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 3
          i32.const 14234
          i32.ge_u
          select
          local.get 27
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=6
          local.get 28
          local.get 0
          i32.const 33050
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 2
          i32.add
          local.tee 3
          i32.const 17685
          i32.sub
          local.tee 27
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 3
          i32.const 17685
          i32.ge_u
          select
          local.get 27
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=4
          local.get 28
          local.get 2
          local.get 0
          i32.const 6419
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 1
          i32.const 13320
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          i32.sub
          local.tee 0
          i32.const 8708
          i32.add
          local.tee 1
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 0
          i32.const -8708
          i32.ge_s
          select
          local.get 1
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=5
          local.get 26
          i32.const 1
          i32.add
          local.set 26
          local.get 29
          i32.const 1
          i32.add
          local.set 29
          local.get 30
          i32.const 2
          i32.add
          local.set 30
          local.get 28
          i32.const 8
          i32.add
          local.tee 28
          local.get 33
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 26
      local.set 2
      local.get 33
      local.set 3
      local.get 29
      local.set 1
      local.get 30
      local.set 0
    end
    local.get 4
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 1
      i32.load8_u
      local.set 1
      local.get 2
      i32.load8_u
      local.set 2
      local.get 0
      i32.load8_u
      local.set 0
      local.get 3
      i32.const 255
      i32.store8 offset=3
      local.get 3
      local.get 0
      i32.const 19077
      i32.mul
      i32.const 8
      i32.shr_u
      local.tee 0
      local.get 2
      i32.const 26149
      i32.mul
      i32.const 8
      i32.shr_u
      i32.add
      local.tee 4
      i32.const 14234
      i32.sub
      local.tee 26
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 4
      i32.const 14234
      i32.ge_u
      select
      local.get 26
      i32.const 16384
      i32.lt_u
      select
      i32.store8 offset=2
      local.get 3
      local.get 1
      i32.const 33050
      i32.mul
      i32.const 8
      i32.shr_u
      local.get 0
      i32.add
      local.tee 4
      i32.const 17685
      i32.sub
      local.tee 26
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 4
      i32.const 17685
      i32.ge_u
      select
      local.get 26
      i32.const 16384
      i32.lt_u
      select
      i32.store8
      local.get 3
      local.get 0
      local.get 1
      i32.const 6419
      i32.mul
      i32.const 8
      i32.shr_u
      local.get 2
      i32.const 13320
      i32.mul
      i32.const 8
      i32.shr_u
      i32.add
      i32.sub
      local.tee 0
      i32.const 8708
      i32.add
      local.tee 1
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 0
      i32.const -8708
      i32.ge_s
      select
      local.get 1
      i32.const 16384
      i32.lt_u
      select
      i32.store8 offset=1
    end)
  ;; Function 7848
  ;; Initial table slot: 5195
  (func $fn_7848 (type 9) (param i32 i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 4
    i32.const 2
    i32.shl
    local.tee 19
    i32.const -8
    i32.and
    local.tee 21
    if  ;; label = @1
      local.get 3
      local.get 21
      i32.add
      local.set 25
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 19
            i32.const 8
            i32.sub
            local.tee 19
            local.tee 21
            i32.const 120
            i32.lt_u
            br_if 0 (;@4;)
            local.get 3
            local.get 0
            local.get 19
            i32.const 3
            i32.shr_u
            local.tee 22
            i32.const 1
            i32.shl
            i32.add
            i32.const 2
            i32.add
            i32.lt_u
            local.get 0
            local.get 3
            local.get 19
            i32.const -8
            i32.and
            i32.add
            i32.const 8
            i32.add
            local.tee 19
            i32.lt_u
            i32.and
            br_if 0 (;@4;)
            local.get 1
            local.get 19
            i32.lt_u
            local.get 3
            local.get 1
            local.get 22
            i32.const 1
            i32.add
            local.tee 22
            i32.add
            i32.lt_u
            i32.and
            br_if 0 (;@4;)
            local.get 2
            local.get 19
            i32.lt_u
            local.get 3
            local.get 2
            local.get 22
            i32.add
            i32.lt_u
            i32.and
            br_if 0 (;@4;)
            local.get 2
            local.get 21
            i32.const 3
            i32.shr_u
            i32.const 1
            i32.add
            local.tee 26
            i32.const 1073741808
            i32.and
            local.tee 24
            i32.add
            local.set 19
            local.get 1
            local.get 24
            i32.add
            local.set 21
            local.get 3
            local.get 24
            i32.const 3
            i32.shl
            i32.add
            local.set 20
            local.get 0
            local.get 24
            i32.const 1
            i32.shl
            i32.add
            local.set 22
            loop  ;; label = @5
              local.get 1
              local.get 23
              i32.add
              local.tee 27
              v128.load align=1
              local.set 6
              local.get 0
              local.get 23
              i32.const 1
              i32.shl
              i32.add
              local.tee 18
              v128.load align=1
              local.set 11
              local.get 18
              v128.load offset=16 align=1
              local.set 15
              local.get 2
              local.get 23
              i32.add
              local.tee 28
              v128.load align=1
              local.set 9
              local.get 3
              local.get 23
              i32.const 3
              i32.shl
              i32.add
              local.tee 18
              i32.const 255
              i32.store8 offset=120
              local.get 18
              i32.const 255
              i32.store8 offset=112
              local.get 18
              i32.const 255
              i32.store8 offset=104
              local.get 18
              i32.const 255
              i32.store8 offset=96
              local.get 18
              i32.const 255
              i32.store8 offset=88
              local.get 18
              i32.const 255
              i32.store8 offset=80
              local.get 18
              i32.const 255
              i32.store8 offset=72
              local.get 18
              i32.const -64
              i32.sub
              i32.const 255
              i32.store8
              local.get 18
              i32.const 255
              i32.store8 offset=56
              local.get 18
              i32.const 255
              i32.store8 offset=48
              local.get 18
              i32.const 255
              i32.store8 offset=40
              local.get 18
              i32.const 255
              i32.store8 offset=32
              local.get 18
              i32.const 255
              i32.store8 offset=24
              local.get 18
              i32.const 255
              i32.store8 offset=16
              local.get 18
              i32.const 255
              i32.store8 offset=8
              local.get 18
              i32.const 255
              i32.store8
              local.get 18
              i32.const 121
              i32.add
              local.get 9
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 8
              v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 11
              local.get 5
              i8x16.shuffle 0 2 4 6 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 7
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 13
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 13
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 9
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 14
              v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 11
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 8 10 12 14 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 13
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 10
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 10
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              local.get 9
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 12
              v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 15
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 0 2 4 6 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 10
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 16
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 16
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 9
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 16
              v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 15
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 8 10 12 14 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 9
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 17
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 17
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              i8x16.narrow_i16x8_u
              local.tee 5
              v128.store8_lane 15
              local.get 18
              i32.const 113
              i32.add
              local.get 5
              v128.store8_lane 14
              local.get 18
              i32.const 105
              i32.add
              local.get 5
              v128.store8_lane 13
              local.get 18
              i32.const 97
              i32.add
              local.get 5
              v128.store8_lane 12
              local.get 18
              i32.const 89
              i32.add
              local.get 5
              v128.store8_lane 11
              local.get 18
              i32.const 81
              i32.add
              local.get 5
              v128.store8_lane 10
              local.get 18
              i32.const 73
              i32.add
              local.get 5
              v128.store8_lane 9
              local.get 18
              i32.const 65
              i32.add
              local.get 5
              v128.store8_lane 8
              local.get 18
              i32.const 57
              i32.add
              local.get 5
              v128.store8_lane 7
              local.get 18
              i32.const 49
              i32.add
              local.get 5
              v128.store8_lane 6
              local.get 18
              i32.const 41
              i32.add
              local.get 5
              v128.store8_lane 5
              local.get 18
              i32.const 33
              i32.add
              local.get 5
              v128.store8_lane 4
              local.get 18
              i32.const 25
              i32.add
              local.get 5
              v128.store8_lane 3
              local.get 18
              i32.const 17
              i32.add
              local.get 5
              v128.store8_lane 2
              local.get 18
              i32.const 9
              i32.add
              local.get 5
              v128.store8_lane 1
              local.get 18
              local.get 5
              v128.store8_lane offset=1 0
              local.get 18
              i32.const 122
              i32.add
              local.get 7
              local.get 6
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 17
              v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 8
              v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              i32x4.add
              i32x4.sub
              local.tee 5
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 8
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 8
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 13
              local.get 6
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 8
              v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 14
              v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              i32x4.add
              i32x4.sub
              local.tee 5
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 14
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 14
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              local.get 10
              local.get 6
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 14
              v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 12
              v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              i32x4.add
              i32x4.sub
              local.tee 5
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 12
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 12
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 9
              local.get 6
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 6
              v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 16
              v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              i32x4.add
              i32x4.sub
              local.tee 5
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 12
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 12
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              i8x16.narrow_i16x8_u
              local.tee 5
              v128.store8_lane 15
              local.get 18
              i32.const 114
              i32.add
              local.get 5
              v128.store8_lane 14
              local.get 18
              i32.const 106
              i32.add
              local.get 5
              v128.store8_lane 13
              local.get 18
              i32.const 98
              i32.add
              local.get 5
              v128.store8_lane 12
              local.get 18
              i32.const 90
              i32.add
              local.get 5
              v128.store8_lane 11
              local.get 18
              i32.const 82
              i32.add
              local.get 5
              v128.store8_lane 10
              local.get 18
              i32.const 74
              i32.add
              local.get 5
              v128.store8_lane 9
              local.get 18
              i32.const 66
              i32.add
              local.get 5
              v128.store8_lane 8
              local.get 18
              i32.const 58
              i32.add
              local.get 5
              v128.store8_lane 7
              local.get 18
              i32.const 50
              i32.add
              local.get 5
              v128.store8_lane 6
              local.get 18
              i32.const 42
              i32.add
              local.get 5
              v128.store8_lane 5
              local.get 18
              i32.const 34
              i32.add
              local.get 5
              v128.store8_lane 4
              local.get 18
              i32.const 26
              i32.add
              local.get 5
              v128.store8_lane 3
              local.get 18
              i32.const 18
              i32.add
              local.get 5
              v128.store8_lane 2
              local.get 18
              i32.const 10
              i32.add
              local.get 5
              v128.store8_lane 1
              local.get 18
              local.get 5
              v128.store8_lane offset=2 0
              local.get 18
              i32.const 123
              i32.add
              local.get 17
              v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 7
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 7
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 7
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 8
              v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 13
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 7
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 7
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              local.get 14
              v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 10
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 7
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 7
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 6
              v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 9
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 6
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 6
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              i8x16.narrow_i16x8_u
              local.tee 5
              v128.store8_lane 15
              local.get 18
              i32.const 115
              i32.add
              local.get 5
              v128.store8_lane 14
              local.get 18
              i32.const 107
              i32.add
              local.get 5
              v128.store8_lane 13
              local.get 18
              i32.const 99
              i32.add
              local.get 5
              v128.store8_lane 12
              local.get 18
              i32.const 91
              i32.add
              local.get 5
              v128.store8_lane 11
              local.get 18
              i32.const 83
              i32.add
              local.get 5
              v128.store8_lane 10
              local.get 18
              i32.const 75
              i32.add
              local.get 5
              v128.store8_lane 9
              local.get 18
              i32.const 67
              i32.add
              local.get 5
              v128.store8_lane 8
              local.get 18
              i32.const 59
              i32.add
              local.get 5
              v128.store8_lane 7
              local.get 18
              i32.const 51
              i32.add
              local.get 5
              v128.store8_lane 6
              local.get 18
              i32.const 43
              i32.add
              local.get 5
              v128.store8_lane 5
              local.get 18
              i32.const 35
              i32.add
              local.get 5
              v128.store8_lane 4
              local.get 18
              i32.const 27
              i32.add
              local.get 5
              v128.store8_lane 3
              local.get 18
              i32.const 19
              i32.add
              local.get 5
              v128.store8_lane 2
              local.get 18
              i32.const 11
              i32.add
              local.get 5
              v128.store8_lane 1
              local.get 18
              local.get 5
              v128.store8_lane offset=3 0
              local.get 27
              v128.load align=1
              local.set 6
              local.get 28
              v128.load align=1
              local.set 5
              local.get 18
              i32.const 255
              i32.store8 offset=124
              local.get 18
              i32.const 255
              i32.store8 offset=116
              local.get 18
              i32.const 255
              i32.store8 offset=108
              local.get 18
              i32.const 255
              i32.store8 offset=100
              local.get 18
              i32.const 255
              i32.store8 offset=92
              local.get 18
              i32.const 255
              i32.store8 offset=84
              local.get 18
              i32.const 255
              i32.store8 offset=76
              local.get 18
              i32.const 255
              i32.store8 offset=68
              local.get 18
              i32.const 255
              i32.store8 offset=60
              local.get 18
              i32.const 255
              i32.store8 offset=52
              local.get 18
              i32.const 255
              i32.store8 offset=44
              local.get 18
              i32.const 255
              i32.store8 offset=36
              local.get 18
              i32.const 255
              i32.store8 offset=28
              local.get 18
              i32.const 255
              i32.store8 offset=20
              local.get 18
              i32.const 255
              i32.store8 offset=12
              local.get 18
              i32.const 255
              i32.store8 offset=4
              local.get 18
              i32.const 125
              i32.add
              local.get 5
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 13
              v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 11
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 1 3 5 7 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 9
              i32x4.add
              local.tee 7
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 10
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 7
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 10
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 5
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 10
              v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 11
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 9 11 13 15 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 11
              i32x4.add
              local.tee 7
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 8
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 7
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 8
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              local.get 5
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 8
              v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 15
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 1 3 5 7 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 7
              i32x4.add
              local.tee 14
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 12
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 14
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 12
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 5
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 14
              v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 15
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 9 11 13 15 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 15
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 12
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 12
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              i8x16.narrow_i16x8_u
              local.tee 5
              v128.store8_lane 15
              local.get 18
              i32.const 117
              i32.add
              local.get 5
              v128.store8_lane 14
              local.get 18
              i32.const 109
              i32.add
              local.get 5
              v128.store8_lane 13
              local.get 18
              i32.const 101
              i32.add
              local.get 5
              v128.store8_lane 12
              local.get 18
              i32.const 93
              i32.add
              local.get 5
              v128.store8_lane 11
              local.get 18
              i32.const 85
              i32.add
              local.get 5
              v128.store8_lane 10
              local.get 18
              i32.const 77
              i32.add
              local.get 5
              v128.store8_lane 9
              local.get 18
              i32.const 69
              i32.add
              local.get 5
              v128.store8_lane 8
              local.get 18
              i32.const 61
              i32.add
              local.get 5
              v128.store8_lane 7
              local.get 18
              i32.const 53
              i32.add
              local.get 5
              v128.store8_lane 6
              local.get 18
              i32.const 45
              i32.add
              local.get 5
              v128.store8_lane 5
              local.get 18
              i32.const 37
              i32.add
              local.get 5
              v128.store8_lane 4
              local.get 18
              i32.const 29
              i32.add
              local.get 5
              v128.store8_lane 3
              local.get 18
              i32.const 21
              i32.add
              local.get 5
              v128.store8_lane 2
              local.get 18
              i32.const 13
              i32.add
              local.get 5
              v128.store8_lane 1
              local.get 18
              local.get 5
              v128.store8_lane offset=5 0
              local.get 18
              i32.const 126
              i32.add
              local.get 9
              local.get 6
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 12
              v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 13
              v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              i32x4.add
              i32x4.sub
              local.tee 5
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 13
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 13
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 11
              local.get 6
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 13
              v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 10
              v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              i32x4.add
              i32x4.sub
              local.tee 5
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 10
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 10
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              local.get 7
              local.get 6
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 10
              v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 8
              v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              i32x4.add
              i32x4.sub
              local.tee 5
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 8
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 8
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 15
              local.get 6
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 6
              v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 14
              v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              i32x4.add
              i32x4.sub
              local.tee 5
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 8
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 8
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              i8x16.narrow_i16x8_u
              local.tee 5
              v128.store8_lane 15
              local.get 18
              i32.const 118
              i32.add
              local.get 5
              v128.store8_lane 14
              local.get 18
              i32.const 110
              i32.add
              local.get 5
              v128.store8_lane 13
              local.get 18
              i32.const 102
              i32.add
              local.get 5
              v128.store8_lane 12
              local.get 18
              i32.const 94
              i32.add
              local.get 5
              v128.store8_lane 11
              local.get 18
              i32.const 86
              i32.add
              local.get 5
              v128.store8_lane 10
              local.get 18
              i32.const 78
              i32.add
              local.get 5
              v128.store8_lane 9
              local.get 18
              i32.const 70
              i32.add
              local.get 5
              v128.store8_lane 8
              local.get 18
              i32.const 62
              i32.add
              local.get 5
              v128.store8_lane 7
              local.get 18
              i32.const 54
              i32.add
              local.get 5
              v128.store8_lane 6
              local.get 18
              i32.const 46
              i32.add
              local.get 5
              v128.store8_lane 5
              local.get 18
              i32.const 38
              i32.add
              local.get 5
              v128.store8_lane 4
              local.get 18
              i32.const 30
              i32.add
              local.get 5
              v128.store8_lane 3
              local.get 18
              i32.const 22
              i32.add
              local.get 5
              v128.store8_lane 2
              local.get 18
              i32.const 14
              i32.add
              local.get 5
              v128.store8_lane 1
              local.get 18
              local.get 5
              v128.store8_lane offset=6 0
              local.get 18
              i32.const 127
              i32.add
              local.get 12
              v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 9
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 9
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 9
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 13
              v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 11
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 11
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 11
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              local.get 10
              v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 7
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 11
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 11
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 6
              v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 15
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 6
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              local.get 5
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 6
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              i8x16.narrow_i16x8_u
              local.tee 5
              v128.store8_lane 15
              local.get 18
              i32.const 119
              i32.add
              local.get 5
              v128.store8_lane 14
              local.get 18
              i32.const 111
              i32.add
              local.get 5
              v128.store8_lane 13
              local.get 18
              i32.const 103
              i32.add
              local.get 5
              v128.store8_lane 12
              local.get 18
              i32.const 95
              i32.add
              local.get 5
              v128.store8_lane 11
              local.get 18
              i32.const 87
              i32.add
              local.get 5
              v128.store8_lane 10
              local.get 18
              i32.const 79
              i32.add
              local.get 5
              v128.store8_lane 9
              local.get 18
              i32.const 71
              i32.add
              local.get 5
              v128.store8_lane 8
              local.get 18
              i32.const 63
              i32.add
              local.get 5
              v128.store8_lane 7
              local.get 18
              i32.const 55
              i32.add
              local.get 5
              v128.store8_lane 6
              local.get 18
              i32.const 47
              i32.add
              local.get 5
              v128.store8_lane 5
              local.get 18
              i32.const 39
              i32.add
              local.get 5
              v128.store8_lane 4
              local.get 18
              i32.const 31
              i32.add
              local.get 5
              v128.store8_lane 3
              local.get 18
              i32.const 23
              i32.add
              local.get 5
              v128.store8_lane 2
              local.get 18
              i32.const 15
              i32.add
              local.get 5
              v128.store8_lane 1
              local.get 18
              local.get 5
              v128.store8_lane offset=7 0
              local.get 23
              i32.const 16
              i32.add
              local.tee 23
              local.get 24
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 24
            local.get 26
            i32.eq
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
          local.get 0
          local.set 22
          local.get 1
          local.set 21
          local.get 3
          local.set 20
          local.get 2
          local.set 19
        end
        loop  ;; label = @3
          local.get 19
          i32.load8_u
          local.set 0
          local.get 21
          i32.load8_u
          local.set 1
          local.get 22
          i32.load8_u
          local.set 2
          local.get 20
          i32.const 255
          i32.store8
          local.get 20
          local.get 2
          i32.const 19077
          i32.mul
          i32.const 8
          i32.shr_u
          local.tee 2
          local.get 1
          i32.const 33050
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          local.tee 3
          i32.const 17685
          i32.sub
          local.tee 18
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 3
          i32.const 17685
          i32.ge_u
          select
          local.get 18
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=3
          local.get 20
          local.get 0
          i32.const 26149
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 2
          i32.add
          local.tee 3
          i32.const 14234
          i32.sub
          local.tee 18
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 3
          i32.const 14234
          i32.ge_u
          select
          local.get 18
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=1
          local.get 20
          local.get 2
          local.get 1
          i32.const 6419
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 0
          i32.const 13320
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          i32.sub
          local.tee 0
          i32.const 8708
          i32.add
          local.tee 1
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 0
          i32.const -8708
          i32.ge_s
          select
          local.get 1
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=2
          local.get 19
          i32.load8_u
          local.set 0
          local.get 21
          i32.load8_u
          local.set 1
          local.get 22
          i32.load8_u offset=1
          local.set 2
          local.get 20
          i32.const 255
          i32.store8 offset=4
          local.get 20
          local.get 2
          i32.const 19077
          i32.mul
          i32.const 8
          i32.shr_u
          local.tee 2
          local.get 1
          i32.const 33050
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          local.tee 3
          i32.const 17685
          i32.sub
          local.tee 18
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 3
          i32.const 17685
          i32.ge_u
          select
          local.get 18
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=7
          local.get 20
          local.get 0
          i32.const 26149
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 2
          i32.add
          local.tee 3
          i32.const 14234
          i32.sub
          local.tee 18
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 3
          i32.const 14234
          i32.ge_u
          select
          local.get 18
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=5
          local.get 20
          local.get 2
          local.get 1
          i32.const 6419
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 0
          i32.const 13320
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          i32.sub
          local.tee 0
          i32.const 8708
          i32.add
          local.tee 1
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 0
          i32.const -8708
          i32.ge_s
          select
          local.get 1
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=6
          local.get 19
          i32.const 1
          i32.add
          local.set 19
          local.get 21
          i32.const 1
          i32.add
          local.set 21
          local.get 22
          i32.const 2
          i32.add
          local.set 22
          local.get 20
          i32.const 8
          i32.add
          local.tee 20
          local.get 25
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 19
      local.set 2
      local.get 25
      local.set 3
      local.get 21
      local.set 1
      local.get 22
      local.set 0
    end
    local.get 4
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      i32.load8_u
      local.set 2
      local.get 1
      i32.load8_u
      local.set 1
      local.get 0
      i32.load8_u
      local.set 0
      local.get 3
      i32.const 255
      i32.store8
      local.get 3
      local.get 0
      i32.const 19077
      i32.mul
      i32.const 8
      i32.shr_u
      local.tee 0
      local.get 1
      i32.const 33050
      i32.mul
      i32.const 8
      i32.shr_u
      i32.add
      local.tee 4
      i32.const 17685
      i32.sub
      local.tee 19
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 4
      i32.const 17685
      i32.ge_u
      select
      local.get 19
      i32.const 16384
      i32.lt_u
      select
      i32.store8 offset=3
      local.get 3
      local.get 2
      i32.const 26149
      i32.mul
      i32.const 8
      i32.shr_u
      local.get 0
      i32.add
      local.tee 4
      i32.const 14234
      i32.sub
      local.tee 19
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 4
      i32.const 14234
      i32.ge_u
      select
      local.get 19
      i32.const 16384
      i32.lt_u
      select
      i32.store8 offset=1
      local.get 3
      local.get 0
      local.get 1
      i32.const 6419
      i32.mul
      i32.const 8
      i32.shr_u
      local.get 2
      i32.const 13320
      i32.mul
      i32.const 8
      i32.shr_u
      i32.add
      i32.sub
      local.tee 0
      i32.const 8708
      i32.add
      local.tee 1
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 0
      i32.const -8708
      i32.ge_s
      select
      local.get 1
      i32.const 16384
      i32.lt_u
      select
      i32.store8 offset=2
    end)
  ;; Function 7849
  ;; Initial table slot: 5194
  (func $fn_7849 (type 9) (param i32 i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 4
    i32.const 1
    i32.shl
    local.tee 25
    i32.const -4
    i32.and
    local.tee 27
    if  ;; label = @1
      local.get 3
      local.get 27
      i32.add
      local.set 32
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 25
            i32.const 4
            i32.sub
            local.tee 25
            local.tee 27
            i32.const 60
            i32.lt_u
            br_if 0 (;@4;)
            local.get 3
            local.get 0
            local.get 25
            i32.const 2
            i32.shr_u
            local.tee 28
            i32.const 1
            i32.shl
            i32.add
            i32.const 2
            i32.add
            i32.lt_u
            local.get 0
            local.get 3
            local.get 25
            i32.const -4
            i32.and
            i32.add
            i32.const 4
            i32.add
            local.tee 25
            i32.lt_u
            i32.and
            br_if 0 (;@4;)
            local.get 1
            local.get 25
            i32.lt_u
            local.get 3
            local.get 1
            local.get 28
            i32.const 1
            i32.add
            local.tee 28
            i32.add
            i32.lt_u
            i32.and
            br_if 0 (;@4;)
            local.get 2
            local.get 25
            i32.lt_u
            local.get 3
            local.get 2
            local.get 28
            i32.add
            i32.lt_u
            i32.and
            br_if 0 (;@4;)
            local.get 2
            local.get 27
            i32.const 2
            i32.shr_u
            i32.const 1
            i32.add
            local.tee 33
            i32.const 2147483632
            i32.and
            local.tee 30
            i32.add
            local.set 25
            local.get 1
            local.get 30
            i32.add
            local.set 27
            local.get 3
            local.get 30
            i32.const 2
            i32.shl
            i32.add
            local.set 29
            local.get 0
            local.get 30
            i32.const 1
            i32.shl
            i32.add
            local.set 28
            loop  ;; label = @5
              local.get 3
              local.get 26
              i32.const 2
              i32.shl
              i32.add
              local.tee 31
              local.get 1
              local.get 26
              i32.add
              v128.load align=1
              local.tee 10
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 12
              v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 13
              local.get 0
              local.get 26
              i32.const 1
              i32.shl
              i32.add
              local.tee 34
              v128.load align=1
              local.tee 9
              local.get 8
              i8x16.shuffle 0 2 4 6 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 5
              i32x4.add
              local.tee 8
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 7
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
              local.get 8
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 7
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 10
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 18
              v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 19
              local.get 9
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i8x16.shuffle 8 10 12 14 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 6
              i32x4.add
              local.tee 8
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 7
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
              local.get 8
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 7
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              local.get 10
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 20
              v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 21
              local.get 34
              v128.load offset=16 align=1
              local.tee 8
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i8x16.shuffle 0 2 4 6 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 11
              i32x4.add
              local.tee 7
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 15
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
              local.get 7
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 15
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 10
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 22
              v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 23
              local.get 8
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i8x16.shuffle 8 10 12 14 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 15
              i32x4.add
              local.tee 10
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 7
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
              local.get 10
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 7
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              i8x16.narrow_i16x8_u
              v128.const i32x4 0x0f0f0f0f 0x0f0f0f0f 0x0f0f0f0f 0x0f0f0f0f
              v128.or
              local.tee 10
              local.get 2
              local.get 26
              i32.add
              v128.load align=1
              local.tee 7
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 16
              v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 24
              local.get 5
              i32x4.add
              local.tee 17
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 14
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
              v128.and
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
              local.get 17
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 14
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.get 5
              local.get 12
              v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 16
              v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              i32x4.add
              local.tee 12
              i32x4.sub
              local.tee 5
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 16
              i32.const 10
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x0000000f 0x0000000f 0x0000000f 0x0000000f
              local.get 5
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 16
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.or
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 7
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 5
              v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 16
              local.get 6
              i32x4.add
              local.tee 17
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 14
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
              v128.and
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
              local.get 17
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 14
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.get 6
              local.get 18
              v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 5
              v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              i32x4.add
              local.tee 18
              i32x4.sub
              local.tee 5
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 6
              i32.const 10
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x0000000f 0x0000000f 0x0000000f 0x0000000f
              local.get 5
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 6
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.or
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              local.get 7
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 5
              v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 17
              local.get 11
              i32x4.add
              local.tee 6
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 14
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
              v128.and
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
              local.get 6
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 14
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.get 11
              local.get 20
              v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 5
              v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              i32x4.add
              local.tee 20
              i32x4.sub
              local.tee 5
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 6
              i32.const 10
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x0000000f 0x0000000f 0x0000000f 0x0000000f
              local.get 5
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 6
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.or
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 7
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.tee 7
              v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 14
              local.get 15
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 6
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
              v128.and
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
              local.get 5
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 6
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.get 15
              local.get 22
              v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.get 7
              v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              i32x4.add
              local.tee 15
              i32x4.sub
              local.tee 7
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 5
              i32.const 10
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x0000000f 0x0000000f 0x0000000f 0x0000000f
              local.get 7
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 5
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.or
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              i8x16.narrow_i16x8_u
              local.tee 7
              i8x16.shuffle 8 24 0 0 9 25 0 0 10 26 0 0 11 27 0 0
              local.get 13
              local.get 9
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i8x16.shuffle 1 3 5 7 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 5
              i32x4.add
              local.tee 6
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 11
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
              local.get 6
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 11
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 19
              local.get 9
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i8x16.shuffle 9 11 13 15 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 6
              i32x4.add
              local.tee 9
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 11
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
              local.get 9
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 11
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              local.get 21
              local.get 8
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i8x16.shuffle 1 3 5 7 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 11
              i32x4.add
              local.tee 9
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 13
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
              local.get 9
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 13
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 23
              local.get 8
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i8x16.shuffle 9 11 13 15 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              local.tee 8
              i32x4.add
              local.tee 9
              v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
              i32x4.add
              local.tee 13
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
              local.get 9
              v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
              i32x4.lt_u
              v128.bitselect
              local.get 13
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              i8x16.narrow_i16x8_u
              v128.const i32x4 0x0f0f0f0f 0x0f0f0f0f 0x0f0f0f0f 0x0f0f0f0f
              v128.or
              local.tee 9
              local.get 24
              local.get 5
              i32x4.add
              local.tee 13
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 19
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
              v128.and
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
              local.get 13
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 19
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.get 5
              local.get 12
              i32x4.sub
              local.tee 5
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 12
              i32.const 10
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x0000000f 0x0000000f 0x0000000f 0x0000000f
              local.get 5
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 12
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.or
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 16
              local.get 6
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 12
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
              v128.and
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
              local.get 5
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 12
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.get 6
              local.get 18
              i32x4.sub
              local.tee 5
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 6
              i32.const 10
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x0000000f 0x0000000f 0x0000000f 0x0000000f
              local.get 5
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 6
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.or
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              local.get 17
              local.get 11
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 6
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
              v128.and
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
              local.get 5
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 6
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.get 11
              local.get 20
              i32x4.sub
              local.tee 5
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 6
              i32.const 10
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x0000000f 0x0000000f 0x0000000f 0x0000000f
              local.get 5
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 6
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.or
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              local.get 14
              local.get 8
              i32x4.add
              local.tee 5
              v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
              i32x4.add
              local.tee 6
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
              v128.and
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
              local.get 5
              v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
              i32x4.lt_u
              v128.bitselect
              local.get 6
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              local.get 8
              local.get 15
              i32x4.sub
              local.tee 8
              v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
              i32x4.add
              local.tee 5
              i32.const 10
              i32x4.shr_u
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x0000000f 0x0000000f 0x0000000f 0x0000000f
              local.get 8
              v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
              i32x4.lt_s
              v128.bitselect
              local.get 5
              v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
              i32x4.lt_u
              v128.bitselect
              v128.or
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              v128.and
              i16x8.narrow_i32x4_u
              i8x16.narrow_i16x8_u
              local.tee 8
              i8x16.shuffle 0 0 8 24 0 0 9 25 0 0 10 26 0 0 11 27
              i8x16.shuffle 0 1 18 19 4 5 22 23 8 9 26 27 12 13 30 31
              v128.store offset=32 align=1
              local.get 31
              local.get 10
              local.get 7
              i8x16.shuffle 12 28 0 0 13 29 0 0 14 30 0 0 15 31 0 0
              local.get 9
              local.get 8
              i8x16.shuffle 0 0 12 28 0 0 13 29 0 0 14 30 0 0 15 31
              i8x16.shuffle 0 1 18 19 4 5 22 23 8 9 26 27 12 13 30 31
              v128.store offset=48 align=1
              local.get 31
              local.get 10
              local.get 7
              i8x16.shuffle 0 16 0 0 1 17 0 0 2 18 0 0 3 19 0 0
              local.get 9
              local.get 8
              i8x16.shuffle 0 0 0 16 0 0 1 17 0 0 2 18 0 0 3 19
              i8x16.shuffle 0 1 18 19 4 5 22 23 8 9 26 27 12 13 30 31
              v128.store align=1
              local.get 31
              local.get 10
              local.get 7
              i8x16.shuffle 4 20 0 0 5 21 0 0 6 22 0 0 7 23 0 0
              local.get 9
              local.get 8
              i8x16.shuffle 0 0 4 20 0 0 5 21 0 0 6 22 0 0 7 23
              i8x16.shuffle 0 1 18 19 4 5 22 23 8 9 26 27 12 13 30 31
              v128.store offset=16 align=1
              local.get 26
              i32.const 16
              i32.add
              local.tee 26
              local.get 30
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 30
            local.get 33
            i32.eq
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
          local.get 0
          local.set 28
          local.get 1
          local.set 27
          local.get 3
          local.set 29
          local.get 2
          local.set 25
        end
        loop  ;; label = @3
          local.get 25
          i32.load8_u
          local.set 0
          local.get 29
          local.get 28
          i32.load8_u
          i32.const 19077
          i32.mul
          i32.const 8
          i32.shr_u
          local.tee 1
          local.get 27
          i32.load8_u
          local.tee 2
          i32.const 33050
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          local.tee 3
          i32.const 17685
          i32.sub
          local.tee 26
          i32.const 6
          i32.shr_u
          i32.const 240
          i32.const 0
          local.get 3
          i32.const 17685
          i32.ge_u
          select
          local.get 26
          i32.const 16384
          i32.lt_u
          select
          i32.const 15
          i32.or
          i32.store8
          local.get 29
          local.get 0
          i32.const 26149
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 1
          i32.add
          local.tee 3
          i32.const 14234
          i32.sub
          local.tee 26
          i32.const 6
          i32.shr_u
          i32.const 240
          i32.and
          i32.const 240
          i32.const 0
          local.get 3
          i32.const 14234
          i32.ge_u
          select
          local.get 26
          i32.const 16384
          i32.lt_u
          select
          local.get 1
          local.get 2
          i32.const 6419
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 0
          i32.const 13320
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          i32.sub
          local.tee 0
          i32.const 8708
          i32.add
          local.tee 1
          i32.const 10
          i32.shr_u
          i32.const 15
          i32.const 0
          local.get 0
          i32.const -8708
          i32.ge_s
          select
          local.get 1
          i32.const 16384
          i32.lt_u
          select
          i32.or
          i32.store8 offset=1
          local.get 25
          i32.load8_u
          local.set 0
          local.get 29
          local.get 28
          i32.load8_u offset=1
          i32.const 19077
          i32.mul
          i32.const 8
          i32.shr_u
          local.tee 1
          local.get 27
          i32.load8_u
          local.tee 2
          i32.const 33050
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          local.tee 3
          i32.const 17685
          i32.sub
          local.tee 26
          i32.const 6
          i32.shr_u
          i32.const 240
          i32.const 0
          local.get 3
          i32.const 17685
          i32.ge_u
          select
          local.get 26
          i32.const 16384
          i32.lt_u
          select
          i32.const 15
          i32.or
          i32.store8 offset=2
          local.get 29
          local.get 0
          i32.const 26149
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 1
          i32.add
          local.tee 3
          i32.const 14234
          i32.sub
          local.tee 26
          i32.const 6
          i32.shr_u
          i32.const 240
          i32.and
          i32.const 240
          i32.const 0
          local.get 3
          i32.const 14234
          i32.ge_u
          select
          local.get 26
          i32.const 16384
          i32.lt_u
          select
          local.get 1
          local.get 2
          i32.const 6419
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 0
          i32.const 13320
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          i32.sub
          local.tee 0
          i32.const 8708
          i32.add
          local.tee 1
          i32.const 10
          i32.shr_u
          i32.const 15
          i32.const 0
          local.get 0
          i32.const -8708
          i32.ge_s
          select
          local.get 1
          i32.const 16384
          i32.lt_u
          select
          i32.or
          i32.store8 offset=3
          local.get 25
          i32.const 1
          i32.add
          local.set 25
          local.get 27
          i32.const 1
          i32.add
          local.set 27
          local.get 28
          i32.const 2
          i32.add
          local.set 28
          local.get 29
          i32.const 4
          i32.add
          local.tee 29
          local.get 32
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 25
      local.set 2
      local.get 32
      local.set 3
      local.get 27
      local.set 1
      local.get 28
      local.set 0
    end
    local.get 4
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      i32.load8_u
      local.set 2
      local.get 3
      local.get 0
      i32.load8_u
      i32.const 19077
      i32.mul
      i32.const 8
      i32.shr_u
      local.tee 0
      local.get 1
      i32.load8_u
      local.tee 1
      i32.const 33050
      i32.mul
      i32.const 8
      i32.shr_u
      i32.add
      local.tee 4
      i32.const 17685
      i32.sub
      local.tee 25
      i32.const 6
      i32.shr_u
      i32.const 240
      i32.const 0
      local.get 4
      i32.const 17685
      i32.ge_u
      select
      local.get 25
      i32.const 16384
      i32.lt_u
      select
      i32.const 15
      i32.or
      i32.store8
      local.get 3
      local.get 2
      i32.const 26149
      i32.mul
      i32.const 8
      i32.shr_u
      local.get 0
      i32.add
      local.tee 3
      i32.const 14234
      i32.sub
      local.tee 4
      i32.const 6
      i32.shr_u
      i32.const 240
      i32.and
      i32.const 240
      i32.const 0
      local.get 3
      i32.const 14234
      i32.ge_u
      select
      local.get 4
      i32.const 16384
      i32.lt_u
      select
      local.get 0
      local.get 1
      i32.const 6419
      i32.mul
      i32.const 8
      i32.shr_u
      local.get 2
      i32.const 13320
      i32.mul
      i32.const 8
      i32.shr_u
      i32.add
      i32.sub
      local.tee 0
      i32.const 8708
      i32.add
      local.tee 1
      i32.const 10
      i32.shr_u
      i32.const 15
      i32.const 0
      local.get 0
      i32.const -8708
      i32.ge_s
      select
      local.get 1
      i32.const 16384
      i32.lt_u
      select
      i32.or
      i32.store8 offset=1
    end)
  ;; Function 7850
  ;; Initial table slot: 306
  (func $fn_7850 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 i32)
    local.get 0
    i32.load offset=4
    local.tee 13
    i32.load
    local.get 13
    i32.load offset=4
    local.get 2
    i32.mul
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    local.get 7
    f32x4.abs
    local.tee 12
    v128.const i32x4 0x3b800000 0x3b800000 0x3b800000 0x3b800000
    f32x4.mul
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
    v128.and
    local.get 12
    i32x4.trunc_sat_f32x4_s
    i32.const 8
    i32x4.shl
    v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
    v128.and
    v128.or
    local.get 12
    v128.const i32x4 0x43800000 0x43800000 0x43800000 0x43800000
    f32x4.mul
    i32x4.trunc_sat_f32x4_s
    i32.const 16
    i32x4.shl
    v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
    v128.and
    v128.or
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 7
    v128.const i32x4 0xc3800000 0xc3800000 0xc3800000 0xc3800000
    f32x4.mul
    v128.const i32x4 0x43800000 0x43800000 0x43800000 0x43800000
    f32x4.mul
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.mul
    local.tee 12
    f32x4.add
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.lt
    v128.bitselect
    local.tee 12
    f32x4.nearest
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    local.get 12
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    i32.const 24
    i32x4.shl
    v128.or
    v128.store align=4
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
  ;; Function 7851
  ;; Initial table slot: 5193
  (func $fn_7851 (type 3) (param i32 i32) (result i32)
    i32.const -1
    i32.const 1
    local.get 0
    i32.load align=1
    local.get 1
    i32.load align=1
    i32.lt_u
    select)
  ;; Function 7852
  ;; Public source: SharpYuvFilterRow_C | third_party/externals/libwebp/sharpyuv/sharpyuv_dsp.c | match: exact
  ;; Initial table slot: 5192
  (func $fn_7852 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const -1
      local.get 5
      i32.shl
      i32.const -1
      i32.xor
      local.set 9
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 8
          i32.lt_u
          br_if 0 (;@3;)
          local.get 4
          local.get 0
          local.get 2
          i32.const 1
          i32.shl
          i32.const 2
          i32.add
          local.tee 6
          i32.add
          i32.lt_u
          local.get 0
          local.get 4
          local.get 2
          i32.const 2
          i32.shl
          local.tee 7
          i32.add
          local.tee 5
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 1
          local.get 5
          i32.lt_u
          local.get 4
          local.get 1
          local.get 6
          i32.add
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 3
          local.get 5
          i32.lt_u
          local.get 4
          local.get 3
          local.get 7
          i32.add
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 1
          local.get 2
          i32.const 2147483640
          i32.and
          local.tee 7
          i32.const 1
          i32.shl
          local.tee 6
          i32.add
          local.set 5
          local.get 0
          local.get 6
          i32.add
          local.set 6
          local.get 9
          i32x4.splat
          local.set 14
          loop  ;; label = @4
            local.get 4
            local.get 8
            i32.const 2
            i32.shl
            local.tee 10
            i32.add
            local.tee 12
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 0
            local.get 8
            i32.const 1
            i32.shl
            local.tee 11
            i32.add
            local.tee 13
            v128.load align=2
            local.tee 15
            i32x4.extend_low_i16x8_s
            local.tee 16
            v128.const i32x4 0x00000009 0x00000009 0x00000009 0x00000009
            i32x4.mul
            local.get 1
            local.get 11
            i32.add
            local.tee 11
            v128.load offset=2 align=2
            local.tee 17
            i32x4.extend_low_i16x8_s
            local.tee 21
            i32x4.add
            local.get 11
            v128.load align=2
            local.tee 18
            i32x4.extend_low_i16x8_s
            local.tee 22
            local.get 13
            v128.load offset=2 align=2
            local.tee 19
            i32x4.extend_low_i16x8_s
            local.tee 23
            i32x4.add
            v128.const i32x4 0x00000003 0x00000003 0x00000003 0x00000003
            i32x4.mul
            i32x4.add
            v128.const i32x4 0x00000008 0x00000008 0x00000008 0x00000008
            i32x4.add
            i32.const 4
            i32x4.shr_s
            local.get 3
            local.get 10
            i32.add
            local.tee 10
            v128.load align=2
            local.tee 24
            local.get 14
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            i32x4.add
            local.tee 20
            local.get 14
            i32x4.min_s
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            local.get 15
            i32x4.extend_high_i16x8_s
            local.tee 15
            v128.const i32x4 0x00000009 0x00000009 0x00000009 0x00000009
            i32x4.mul
            local.get 17
            i32x4.extend_high_i16x8_s
            local.tee 17
            i32x4.add
            local.get 18
            i32x4.extend_high_i16x8_s
            local.tee 18
            local.get 19
            i32x4.extend_high_i16x8_s
            local.tee 19
            i32x4.add
            v128.const i32x4 0x00000003 0x00000003 0x00000003 0x00000003
            i32x4.mul
            i32x4.add
            v128.const i32x4 0x00000008 0x00000008 0x00000008 0x00000008
            i32x4.add
            i32.const 4
            i32x4.shr_s
            local.get 10
            v128.load offset=16 align=2
            local.tee 25
            local.get 14
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            i32x4.add
            local.tee 26
            local.get 14
            i32x4.min_s
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            i16x8.narrow_i32x4_u
            local.get 20
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i32x4.lt_s
            local.get 26
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i32x4.lt_s
            i8x16.shuffle 0 1 4 5 8 9 12 13 16 17 20 21 24 25 28 29
            v128.bitselect
            local.tee 20
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 23
            v128.const i32x4 0x00000009 0x00000009 0x00000009 0x00000009
            i32x4.mul
            local.get 22
            i32x4.add
            local.get 21
            local.get 16
            i32x4.add
            v128.const i32x4 0x00000003 0x00000003 0x00000003 0x00000003
            i32x4.mul
            i32x4.add
            v128.const i32x4 0x00000008 0x00000008 0x00000008 0x00000008
            i32x4.add
            i32.const 4
            i32x4.shr_s
            local.get 24
            local.get 14
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            i32x4.add
            local.tee 16
            local.get 14
            i32x4.min_s
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            local.get 19
            v128.const i32x4 0x00000009 0x00000009 0x00000009 0x00000009
            i32x4.mul
            local.get 18
            i32x4.add
            local.get 17
            local.get 15
            i32x4.add
            v128.const i32x4 0x00000003 0x00000003 0x00000003 0x00000003
            i32x4.mul
            i32x4.add
            v128.const i32x4 0x00000008 0x00000008 0x00000008 0x00000008
            i32x4.add
            i32.const 4
            i32x4.shr_s
            local.get 25
            local.get 14
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            i32x4.add
            local.tee 15
            local.get 14
            i32x4.min_s
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            i16x8.narrow_i32x4_u
            local.get 16
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i32x4.lt_s
            local.get 15
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i32x4.lt_s
            i8x16.shuffle 0 1 4 5 8 9 12 13 16 17 20 21 24 25 28 29
            v128.bitselect
            local.tee 15
            i8x16.shuffle 8 9 24 25 10 11 26 27 12 13 28 29 14 15 30 31
            v128.store offset=16 align=2
            local.get 12
            local.get 20
            local.get 15
            i8x16.shuffle 0 1 16 17 2 3 18 19 4 5 20 21 6 7 22 23
            v128.store align=2
            local.get 8
            i32.const 8
            i32.add
            local.tee 8
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 2
          local.get 7
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 0
        local.set 6
        local.get 1
        local.set 5
        i32.const 0
        local.set 7
      end
      loop  ;; label = @2
        local.get 4
        local.get 7
        i32.const 2
        i32.shl
        local.tee 0
        i32.add
        local.get 0
        local.get 3
        i32.add
        i32.load16_u
        local.get 5
        i32.load16_s offset=2
        local.tee 8
        local.get 6
        i32.load16_s
        local.tee 10
        i32.const 9
        i32.mul
        i32.add
        local.get 5
        i32.load16_s
        local.tee 12
        local.get 6
        i32.load16_s offset=2
        local.tee 11
        i32.add
        i32.const 3
        i32.mul
        i32.add
        i32.const 8
        i32.add
        i32.const 4
        i32.shr_s
        i32.add
        local.tee 1
        local.get 9
        local.get 1
        local.get 9
        i32.lt_s
        select
        i32.const 0
        local.get 1
        i32.const 0
        i32.ge_s
        select
        i32.store16
        local.get 4
        local.get 0
        i32.const 2
        i32.or
        local.tee 0
        i32.add
        local.get 0
        local.get 3
        i32.add
        i32.load16_u
        local.get 12
        local.get 11
        i32.const 9
        i32.mul
        i32.add
        local.get 8
        local.get 10
        i32.add
        i32.const 3
        i32.mul
        i32.add
        i32.const 8
        i32.add
        i32.const 4
        i32.shr_s
        i32.add
        local.tee 0
        local.get 9
        local.get 0
        local.get 9
        i32.lt_s
        select
        i32.const 0
        local.get 0
        i32.const 0
        i32.ge_s
        select
        i32.store16
        local.get 5
        i32.const 2
        i32.add
        local.set 5
        local.get 6
        i32.const 2
        i32.add
        local.set 6
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7853
  ;; Public source: SharpYuvUpdateY_C | third_party/externals/libwebp/sharpyuv/sharpyuv_dsp.c | match: exact
  ;; Initial table slot: 5191
  (func $fn_7853 (type 133) (param i32 i32 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 v128 v128 v128 v128 v128 i64)
    local.get 3
    i32.const 0
    i32.le_s
    if  ;; label = @1
      i64.const 0
      return
    end
    i32.const -1
    local.get 4
    i32.shl
    i32.const -1
    i32.xor
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.const 6
        i32.lt_u
        if  ;; label = @3
          i32.const 0
          local.set 4
          br 1 (;@2;)
        end
        local.get 2
        local.get 0
        local.get 3
        i32.const 1
        i32.shl
        local.tee 5
        i32.add
        i32.lt_u
        local.get 0
        local.get 2
        local.get 5
        i32.add
        local.tee 6
        i32.lt_u
        i32.and
        if  ;; label = @3
          i32.const 0
          local.set 4
          br 1 (;@2;)
        end
        i32.const 0
        local.set 4
        local.get 1
        local.get 6
        i32.lt_u
        local.get 2
        local.get 1
        local.get 5
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 3
        i32.const 2147483646
        i32.and
        local.set 4
        local.get 7
        i32x4.splat
        local.set 12
        i32.const 0
        local.set 5
        loop  ;; label = @3
          local.get 2
          local.get 5
          i32.const 1
          i32.shl
          local.tee 6
          i32.add
          local.tee 8
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 0
          local.get 6
          i32.add
          v128.load32_zero align=2
          local.tee 9
          i32x4.extend_low_i16x8_u
          local.get 1
          local.get 6
          i32.add
          v128.load32_zero align=2
          local.tee 11
          i32x4.extend_low_i16x8_u
          i32x4.sub
          local.get 8
          v128.load32_zero align=2
          i32x4.extend_low_i16x8_u
          i32x4.add
          local.tee 13
          local.get 12
          i32x4.min_s
          local.get 9
          i8x16.shuffle 0 1 4 5 0 1 0 1 0 1 0 1 0 1 0 1
          local.get 13
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          i32x4.lt_s
          local.get 9
          i8x16.shuffle 0 1 4 5 0 1 0 1 0 1 0 1 0 1 0 1
          v128.bitselect
          v128.store32_lane align=2 0
          local.get 10
          local.get 9
          local.get 11
          i16x8.max_u
          local.get 9
          local.get 11
          i16x8.min_u
          i16x8.sub
          i32x4.extend_low_i16x8_u
          i64x2.extend_low_i32x4_u
          i64x2.add
          local.set 10
          local.get 5
          i32.const 2
          i32.add
          local.tee 5
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 10
        local.get 10
        local.get 9
        i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 4 5 6 7
        i64x2.add
        i64x2.extract_lane 0
        local.set 14
        local.get 3
        local.get 4
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 2
        local.get 4
        i32.const 1
        i32.shl
        local.tee 5
        i32.add
        local.tee 6
        local.get 0
        local.get 5
        i32.add
        i32.load16_u
        local.get 1
        local.get 5
        i32.add
        i32.load16_u
        i32.sub
        local.tee 5
        local.get 6
        i32.load16_u
        i32.add
        local.tee 6
        local.get 7
        local.get 6
        local.get 7
        i32.lt_s
        select
        i32.const 0
        local.get 6
        i32.const 0
        i32.ge_s
        select
        i32.store16
        local.get 14
        local.get 5
        local.get 5
        i32.const 31
        i32.shr_s
        local.tee 6
        i32.xor
        local.get 6
        i32.sub
        i64.extend_i32_u
        i64.add
        local.set 14
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 14)
  ;; Function 7854
  ;; Initial table slot: 305
  (func $fn_7854 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 i32)
    local.get 0
    i32.load offset=4
    local.tee 13
    i32.load
    local.get 13
    i32.load offset=4
    local.get 2
    i32.mul
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    local.get 6
    f32x4.abs
    local.tee 12
    v128.const i32x4 0x3b800000 0x3b800000 0x3b800000 0x3b800000
    f32x4.mul
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
    v128.and
    local.get 12
    i32x4.trunc_sat_f32x4_s
    i32.const 8
    i32x4.shl
    v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
    v128.and
    v128.or
    local.get 12
    v128.const i32x4 0x43800000 0x43800000 0x43800000 0x43800000
    f32x4.mul
    i32x4.trunc_sat_f32x4_s
    i32.const 16
    i32x4.shl
    v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
    v128.and
    v128.or
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 6
    v128.const i32x4 0xc3800000 0xc3800000 0xc3800000 0xc3800000
    f32x4.mul
    v128.const i32x4 0x43800000 0x43800000 0x43800000 0x43800000
    f32x4.mul
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.mul
    local.tee 12
    f32x4.add
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.lt
    v128.bitselect
    local.tee 12
    f32x4.nearest
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    local.get 12
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    i32.const 24
    i32x4.shl
    v128.or
    v128.store align=4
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
  ;; Function 7855
  ;; Public source: SharpYuvUpdateRGB_C | third_party/externals/libwebp/sharpyuv/sharpyuv_dsp.c | match: exact
  ;; Initial table slot: 5190
  (func $fn_7855 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        i32.const 16
        i32.lt_u
        br_if 0 (;@2;)
        local.get 2
        local.get 0
        local.get 3
        i32.const 1
        i32.shl
        local.tee 4
        i32.add
        i32.lt_u
        local.get 0
        local.get 2
        local.get 4
        i32.add
        local.tee 6
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 1
        local.get 6
        i32.lt_u
        local.get 2
        local.get 1
        local.get 4
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 3
        i32.const 2147483640
        i32.and
        local.set 5
        loop  ;; label = @3
          local.get 2
          local.get 7
          i32.const 1
          i32.shl
          local.tee 4
          i32.add
          local.tee 6
          local.get 0
          local.get 4
          i32.add
          v128.load align=2
          local.get 1
          local.get 4
          i32.add
          v128.load align=2
          i16x8.sub
          local.get 6
          v128.load align=2
          i16x8.add
          v128.store align=2
          local.get 7
          i32.const 8
          i32.add
          local.tee 7
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 5
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 5
      i32.const 1
      i32.or
      local.set 6
      local.get 3
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        local.get 5
        i32.const 1
        i32.shl
        local.tee 4
        i32.add
        local.tee 5
        local.get 5
        i32.load16_u
        local.get 0
        local.get 4
        i32.add
        i32.load16_u
        local.get 1
        local.get 4
        i32.add
        i32.load16_u
        i32.sub
        i32.add
        i32.store16
        local.get 6
        local.set 5
      end
      local.get 3
      local.get 6
      i32.eq
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 2
        local.get 5
        i32.const 1
        i32.shl
        local.tee 4
        i32.add
        local.tee 6
        local.get 6
        i32.load16_u
        local.get 0
        local.get 4
        i32.add
        i32.load16_u
        local.get 1
        local.get 4
        i32.add
        i32.load16_u
        i32.sub
        i32.add
        i32.store16
        local.get 2
        local.get 4
        i32.const 2
        i32.add
        local.tee 4
        i32.add
        local.tee 6
        local.get 6
        i32.load16_u
        local.get 0
        local.get 4
        i32.add
        i32.load16_u
        local.get 1
        local.get 4
        i32.add
        i32.load16_u
        i32.sub
        i32.add
        i32.store16
        local.get 5
        i32.const 2
        i32.add
        local.tee 5
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7856
  ;; Public source: MapAlpha_C | third_party/externals/libwebp/src/dsp/lossless.c | match: exact
  ;; Initial table slot: 5188
  (func $fn_7856 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 3
      local.get 4
      i32.ge_s
      br_if 0 (;@1;)
      local.get 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 5
      i32.const 2147483644
      i32.and
      local.set 7
      local.get 5
      i32.const 3
      i32.and
      local.set 6
      local.get 5
      i32.const 4
      i32.lt_u
      local.set 8
      loop  ;; label = @2
        i32.const 0
        local.set 5
        local.get 8
        i32.eqz
        if  ;; label = @3
          loop  ;; label = @4
            local.get 2
            local.get 1
            local.get 0
            i32.load8_u
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.const 8
            i32.shr_u
            i32.store8
            local.get 2
            local.get 1
            local.get 0
            i32.load8_u offset=1
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.const 8
            i32.shr_u
            i32.store8 offset=1
            local.get 2
            local.get 1
            local.get 0
            i32.load8_u offset=2
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.const 8
            i32.shr_u
            i32.store8 offset=2
            local.get 2
            local.get 1
            local.get 0
            i32.load8_u offset=3
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.const 8
            i32.shr_u
            i32.store8 offset=3
            local.get 2
            i32.const 4
            i32.add
            local.set 2
            local.get 0
            i32.const 4
            i32.add
            local.set 0
            local.get 5
            i32.const 4
            i32.add
            local.tee 5
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
        end
        i32.const 0
        local.set 5
        local.get 6
        if  ;; label = @3
          loop  ;; label = @4
            local.get 2
            local.get 1
            local.get 0
            i32.load8_u
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.const 8
            i32.shr_u
            i32.store8
            local.get 2
            i32.const 1
            i32.add
            local.set 2
            local.get 0
            i32.const 1
            i32.add
            local.set 0
            local.get 5
            i32.const 1
            i32.add
            local.tee 5
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7857
  ;; Public source: MapARGB_C | third_party/externals/libwebp/src/dsp/lossless.c | match: exact
  ;; Initial table slot: 5187
  (func $fn_7857 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 3
      local.get 4
      i32.ge_s
      br_if 0 (;@1;)
      local.get 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 5
      i32.const 2147483644
      i32.and
      local.set 7
      local.get 5
      i32.const 3
      i32.and
      local.set 6
      local.get 5
      i32.const 4
      i32.lt_u
      local.set 8
      loop  ;; label = @2
        i32.const 0
        local.set 5
        local.get 8
        i32.eqz
        if  ;; label = @3
          loop  ;; label = @4
            local.get 2
            local.get 1
            local.get 0
            i32.load8_u offset=1
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.store
            local.get 2
            local.get 1
            local.get 0
            i32.load8_u offset=5
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.store offset=4
            local.get 2
            local.get 1
            local.get 0
            i32.load8_u offset=9
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.store offset=8
            local.get 2
            local.get 1
            local.get 0
            i32.load8_u offset=13
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.store offset=12
            local.get 2
            i32.const 16
            i32.add
            local.set 2
            local.get 0
            i32.const 16
            i32.add
            local.set 0
            local.get 5
            i32.const 4
            i32.add
            local.tee 5
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
        end
        i32.const 0
        local.set 5
        local.get 6
        if  ;; label = @3
          loop  ;; label = @4
            local.get 2
            local.get 1
            local.get 0
            i32.load8_u offset=1
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.store
            local.get 2
            i32.const 4
            i32.add
            local.set 2
            local.get 0
            i32.const 4
            i32.add
            local.set 0
            local.get 5
            i32.const 1
            i32.add
            local.tee 5
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7858
  ;; Public source: PredictorAdd1_C | third_party/externals/libwebp/src/dsp/lossless.c | match: exact
  ;; Initial table slot: 5179
  (func $fn_7858 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      i32.const 4
      i32.sub
      i32.load
      local.set 1
      local.get 2
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 2
        i32.const 2147483646
        i32.and
        local.set 7
        loop  ;; label = @3
          local.get 3
          local.get 5
          i32.const 2
          i32.shl
          local.tee 4
          i32.add
          local.get 0
          local.get 4
          i32.add
          i32.load
          local.tee 8
          i32.const -16711936
          i32.and
          local.get 1
          i32.const -16711936
          i32.and
          i32.add
          i32.const -16711936
          i32.and
          local.tee 9
          local.get 8
          i32.const 16711935
          i32.and
          local.get 1
          i32.const 16711935
          i32.and
          i32.add
          i32.const 16711935
          i32.and
          local.tee 1
          i32.or
          i32.store
          local.get 3
          local.get 4
          i32.const 4
          i32.or
          local.tee 4
          i32.add
          local.get 0
          local.get 4
          i32.add
          i32.load
          local.tee 4
          i32.const -16711936
          i32.and
          local.get 9
          i32.add
          i32.const -16711936
          i32.and
          local.get 4
          i32.const 16711935
          i32.and
          local.get 1
          i32.add
          i32.const 16711935
          i32.and
          i32.or
          local.tee 1
          i32.store
          local.get 5
          i32.const 2
          i32.add
          local.set 5
          local.get 6
          i32.const 2
          i32.add
          local.tee 6
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 5
      i32.const 2
      i32.shl
      local.tee 2
      i32.add
      local.get 0
      local.get 2
      i32.add
      i32.load
      local.tee 0
      i32.const -16711936
      i32.and
      local.get 1
      i32.const -16711936
      i32.and
      i32.add
      i32.const -16711936
      i32.and
      local.get 0
      i32.const 16711935
      i32.and
      local.get 1
      i32.const 16711935
      i32.and
      i32.add
      i32.const 16711935
      i32.and
      i32.or
      i32.store
    end)
  ;; Function 7859
  ;; Public source: PredictorAdd2_C | third_party/externals/libwebp/src/dsp/lossless.c | match: exact
  ;; Initial table slot: 5178
  (func $fn_7859 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 v128 v128)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        i32.const 4
        i32.lt_u
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        i32.sub
        i32.const 16
        i32.lt_u
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        i32.sub
        i32.const 16
        i32.lt_u
        br_if 0 (;@2;)
        local.get 2
        i32.const 2147483644
        i32.and
        local.set 5
        loop  ;; label = @3
          local.get 3
          local.get 4
          i32.const 2
          i32.shl
          local.tee 6
          i32.add
          local.get 0
          local.get 6
          i32.add
          v128.load align=4
          local.tee 7
          v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
          v128.and
          local.get 1
          local.get 6
          i32.add
          v128.load align=4
          local.tee 8
          v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
          v128.and
          i32x4.add
          v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
          v128.and
          local.get 7
          v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
          v128.and
          local.get 8
          v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
          v128.and
          i32x4.add
          v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
          v128.and
          v128.or
          v128.store align=4
          local.get 4
          i32.const 4
          i32.add
          local.tee 4
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 5
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 3
        local.get 5
        i32.const 2
        i32.shl
        local.tee 4
        i32.add
        local.get 0
        local.get 4
        i32.add
        i32.load
        local.tee 6
        i32.const -16711936
        i32.and
        local.get 1
        local.get 4
        i32.add
        i32.load
        local.tee 4
        i32.const -16711936
        i32.and
        i32.add
        i32.const -16711936
        i32.and
        local.get 6
        i32.const 16711935
        i32.and
        local.get 4
        i32.const 16711935
        i32.and
        i32.add
        i32.const 16711935
        i32.and
        i32.or
        i32.store
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7860
  ;; Public source: PredictorAdd3_C | third_party/externals/libwebp/src/dsp/lossless.c | match: exact
  ;; Initial table slot: 5177
  (func $fn_7860 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 v128 v128)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.const 4
      i32.add
      local.set 6
      block  ;; label = @2
        local.get 2
        i32.const 4
        i32.lt_u
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        i32.sub
        i32.const 4
        i32.sub
        i32.const 16
        i32.lt_u
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        i32.sub
        i32.const 16
        i32.lt_u
        br_if 0 (;@2;)
        local.get 2
        i32.const 2147483644
        i32.and
        local.set 4
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 3
          local.get 1
          i32.const 2
          i32.shl
          local.tee 5
          i32.add
          local.get 0
          local.get 5
          i32.add
          v128.load align=4
          local.tee 7
          v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
          v128.and
          local.get 5
          local.get 6
          i32.add
          v128.load align=4
          local.tee 8
          v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
          v128.and
          i32x4.add
          v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
          v128.and
          local.get 7
          v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
          v128.and
          local.get 8
          v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
          v128.and
          i32x4.add
          v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
          v128.and
          v128.or
          v128.store align=4
          local.get 1
          i32.const 4
          i32.add
          local.tee 1
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 4
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 3
        local.get 4
        i32.const 2
        i32.shl
        local.tee 1
        i32.add
        local.get 0
        local.get 1
        i32.add
        i32.load
        local.tee 5
        i32.const -16711936
        i32.and
        local.get 1
        local.get 6
        i32.add
        i32.load
        local.tee 1
        i32.const -16711936
        i32.and
        i32.add
        i32.const -16711936
        i32.and
        local.get 5
        i32.const 16711935
        i32.and
        local.get 1
        i32.const 16711935
        i32.and
        i32.add
        i32.const 16711935
        i32.and
        i32.or
        i32.store
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7861
  ;; Public source: PredictorAdd4_C | third_party/externals/libwebp/src/dsp/lossless.c | match: exact
  ;; Initial table slot: 5176
  (func $fn_7861 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 v128 v128)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.const 4
      i32.sub
      local.set 6
      block  ;; label = @2
        local.get 2
        i32.const 4
        i32.lt_u
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        i32.sub
        i32.const 4
        i32.add
        i32.const 16
        i32.lt_u
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        i32.sub
        i32.const 16
        i32.lt_u
        br_if 0 (;@2;)
        local.get 2
        i32.const 2147483644
        i32.and
        local.set 4
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 3
          local.get 1
          i32.const 2
          i32.shl
          local.tee 5
          i32.add
          local.get 0
          local.get 5
          i32.add
          v128.load align=4
          local.tee 7
          v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
          v128.and
          local.get 5
          local.get 6
          i32.add
          v128.load align=4
          local.tee 8
          v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
          v128.and
          i32x4.add
          v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
          v128.and
          local.get 7
          v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
          v128.and
          local.get 8
          v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
          v128.and
          i32x4.add
          v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
          v128.and
          v128.or
          v128.store align=4
          local.get 1
          i32.const 4
          i32.add
          local.tee 1
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 4
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 3
        local.get 4
        i32.const 2
        i32.shl
        local.tee 1
        i32.add
        local.get 0
        local.get 1
        i32.add
        i32.load
        local.tee 5
        i32.const -16711936
        i32.and
        local.get 1
        local.get 6
        i32.add
        i32.load
        local.tee 1
        i32.const -16711936
        i32.and
        i32.add
        i32.const -16711936
        i32.and
        local.get 5
        i32.const 16711935
        i32.and
        local.get 1
        i32.const 16711935
        i32.and
        i32.add
        i32.const 16711935
        i32.and
        i32.or
        i32.store
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7862
  ;; Public source: PredictorAdd5_C | third_party/externals/libwebp/src/dsp/lossless.c | match: exact
  ;; Initial table slot: 5175
  (func $fn_7862 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 3
      i32.const 4
      i32.sub
      i32.load
      local.set 4
      loop  ;; label = @2
        local.get 3
        local.get 6
        i32.const 2
        i32.shl
        local.tee 5
        i32.add
        local.get 1
        local.get 5
        i32.add
        local.tee 7
        i32.load offset=4
        local.tee 8
        local.get 4
        i32.xor
        i32.const 1
        i32.shr_u
        i32.const 2139062143
        i32.and
        local.get 4
        local.get 8
        i32.and
        i32.add
        local.tee 4
        local.get 7
        i32.load
        local.tee 7
        i32.xor
        i32.const 1
        i32.shr_u
        i32.const 2139062143
        i32.and
        local.get 4
        local.get 7
        i32.and
        i32.add
        local.tee 4
        i32.const -16711936
        i32.and
        local.get 0
        local.get 5
        i32.add
        i32.load
        local.tee 5
        i32.const -16711936
        i32.and
        i32.add
        i32.const -16711936
        i32.and
        local.get 4
        i32.const 16711935
        i32.and
        local.get 5
        i32.const 16711935
        i32.and
        i32.add
        i32.const 16711935
        i32.and
        i32.or
        local.tee 4
        i32.store
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7863
  ;; Public source: PredictorAdd6_C | third_party/externals/libwebp/src/dsp/lossless.c | match: exact
  ;; Initial table slot: 5174
  (func $fn_7863 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      i32.const 4
      i32.sub
      local.set 6
      local.get 3
      i32.const 4
      i32.sub
      i32.load
      local.set 1
      loop  ;; label = @2
        local.get 3
        local.get 5
        i32.const 2
        i32.shl
        local.tee 4
        i32.add
        local.get 4
        local.get 6
        i32.add
        i32.load
        local.tee 7
        local.get 1
        i32.xor
        i32.const 1
        i32.shr_u
        i32.const 2139062143
        i32.and
        local.get 1
        local.get 7
        i32.and
        i32.add
        local.tee 1
        i32.const -16711936
        i32.and
        local.get 0
        local.get 4
        i32.add
        i32.load
        local.tee 4
        i32.const -16711936
        i32.and
        i32.add
        i32.const -16711936
        i32.and
        local.get 1
        i32.const 16711935
        i32.and
        local.get 4
        i32.const 16711935
        i32.and
        i32.add
        i32.const 16711935
        i32.and
        i32.or
        local.tee 1
        i32.store
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7864
  ;; Public source: PredictorAdd7_C | third_party/externals/libwebp/src/dsp/lossless.c | match: exact
  ;; Initial table slot: 5173
  (func $fn_7864 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 3
      i32.const 4
      i32.sub
      i32.load
      local.set 4
      loop  ;; label = @2
        local.get 3
        local.get 6
        i32.const 2
        i32.shl
        local.tee 5
        i32.add
        local.get 1
        local.get 5
        i32.add
        i32.load
        local.tee 7
        local.get 4
        i32.xor
        i32.const 1
        i32.shr_u
        i32.const 2139062143
        i32.and
        local.get 4
        local.get 7
        i32.and
        i32.add
        local.tee 4
        i32.const -16711936
        i32.and
        local.get 0
        local.get 5
        i32.add
        i32.load
        local.tee 5
        i32.const -16711936
        i32.and
        i32.add
        i32.const -16711936
        i32.and
        local.get 4
        i32.const 16711935
        i32.and
        local.get 5
        i32.const 16711935
        i32.and
        i32.add
        i32.const 16711935
        i32.and
        i32.or
        local.tee 4
        i32.store
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7865
  ;; Public source: PredictorAdd8_C | third_party/externals/libwebp/src/dsp/lossless.c | match: exact
  ;; Initial table slot: 5172
  (func $fn_7865 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 v128 v128)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        i32.const 8
        i32.lt_u
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        local.get 2
        i32.const 2
        i32.shl
        local.tee 4
        i32.add
        i32.lt_u
        local.get 3
        local.get 4
        i32.add
        local.tee 5
        local.get 1
        i32.const 4
        i32.sub
        i32.gt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 5
        i32.lt_u
        local.get 3
        local.get 0
        local.get 4
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 2
        i32.const 2147483644
        i32.and
        local.set 6
        i32.const 0
        local.set 4
        loop  ;; label = @3
          local.get 3
          local.get 4
          i32.const 2
          i32.shl
          local.tee 5
          i32.add
          local.get 1
          local.get 5
          i32.add
          local.tee 7
          v128.load align=4
          local.tee 8
          local.get 7
          i32.const 4
          i32.sub
          v128.load align=4
          local.tee 9
          v128.xor
          i32.const 1
          i32x4.shr_u
          v128.const i32x4 0x7f7f7f7f 0x7f7f7f7f 0x7f7f7f7f 0x7f7f7f7f
          v128.and
          local.get 8
          local.get 9
          v128.and
          i32x4.add
          local.tee 8
          v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
          v128.and
          local.get 0
          local.get 5
          i32.add
          v128.load align=4
          local.tee 9
          v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
          v128.and
          i32x4.add
          v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
          v128.and
          local.get 8
          v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
          v128.and
          local.get 9
          v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
          v128.and
          i32x4.add
          v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
          v128.and
          v128.or
          v128.store align=4
          local.get 4
          i32.const 4
          i32.add
          local.tee 4
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 6
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 3
        local.get 6
        i32.const 2
        i32.shl
        local.tee 4
        i32.add
        local.get 1
        local.get 4
        i32.add
        local.tee 5
        i32.load
        local.tee 7
        local.get 5
        i32.const 4
        i32.sub
        i32.load
        local.tee 5
        i32.xor
        i32.const 1
        i32.shr_u
        i32.const 2139062143
        i32.and
        local.get 5
        local.get 7
        i32.and
        i32.add
        local.tee 5
        i32.const -16711936
        i32.and
        local.get 0
        local.get 4
        i32.add
        i32.load
        local.tee 4
        i32.const -16711936
        i32.and
        i32.add
        i32.const -16711936
        i32.and
        local.get 5
        i32.const 16711935
        i32.and
        local.get 4
        i32.const 16711935
        i32.and
        i32.add
        i32.const 16711935
        i32.and
        i32.or
        i32.store
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7866
  ;; Public source: PredictorAdd9_C | third_party/externals/libwebp/src/dsp/lossless.c | match: exact
  ;; Initial table slot: 5171
  (func $fn_7866 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 v128 v128)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        i32.const 8
        i32.lt_u
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        local.get 2
        i32.const 2
        i32.shl
        local.tee 4
        i32.add
        i32.const 4
        i32.add
        i32.lt_u
        local.get 1
        local.get 3
        local.get 4
        i32.add
        local.tee 5
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 5
        i32.lt_u
        local.get 3
        local.get 0
        local.get 4
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 2
        i32.const 2147483644
        i32.and
        local.set 6
        i32.const 0
        local.set 4
        loop  ;; label = @3
          local.get 3
          local.get 4
          i32.const 2
          i32.shl
          local.tee 5
          i32.add
          local.get 1
          local.get 5
          i32.add
          local.tee 7
          v128.load offset=4 align=4
          local.tee 8
          local.get 7
          v128.load align=4
          local.tee 9
          v128.xor
          i32.const 1
          i32x4.shr_u
          v128.const i32x4 0x7f7f7f7f 0x7f7f7f7f 0x7f7f7f7f 0x7f7f7f7f
          v128.and
          local.get 8
          local.get 9
          v128.and
          i32x4.add
          local.tee 8
          v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
          v128.and
          local.get 0
          local.get 5
          i32.add
          v128.load align=4
          local.tee 9
          v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
          v128.and
          i32x4.add
          v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
          v128.and
          local.get 8
          v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
          v128.and
          local.get 9
          v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
          v128.and
          i32x4.add
          v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
          v128.and
          v128.or
          v128.store align=4
          local.get 4
          i32.const 4
          i32.add
          local.tee 4
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 6
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 3
        local.get 6
        i32.const 2
        i32.shl
        local.tee 4
        i32.add
        local.get 1
        local.get 4
        i32.add
        local.tee 5
        i32.load offset=4
        local.tee 7
        local.get 5
        i32.load
        local.tee 5
        i32.xor
        i32.const 1
        i32.shr_u
        i32.const 2139062143
        i32.and
        local.get 5
        local.get 7
        i32.and
        i32.add
        local.tee 5
        i32.const -16711936
        i32.and
        local.get 0
        local.get 4
        i32.add
        i32.load
        local.tee 4
        i32.const -16711936
        i32.and
        i32.add
        i32.const -16711936
        i32.and
        local.get 5
        i32.const 16711935
        i32.and
        local.get 4
        i32.const 16711935
        i32.and
        i32.add
        i32.const 16711935
        i32.and
        i32.or
        i32.store
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7867
  ;; Public source: PredictorAdd10_C | third_party/externals/libwebp/src/dsp/lossless.c | match: exact
  ;; Initial table slot: 5170
  (func $fn_7867 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 3
      i32.const 4
      i32.sub
      i32.load
      local.set 4
      loop  ;; label = @2
        local.get 3
        local.get 7
        i32.const 2
        i32.shl
        local.tee 5
        i32.add
        local.get 1
        local.get 5
        i32.add
        local.tee 6
        i32.load offset=4
        local.tee 8
        local.get 6
        i32.load
        local.tee 9
        i32.xor
        i32.const 1
        i32.shr_u
        i32.const 2139062143
        i32.and
        local.get 8
        local.get 9
        i32.and
        i32.add
        local.tee 8
        local.get 6
        i32.const 4
        i32.sub
        i32.load
        local.tee 6
        local.get 4
        i32.xor
        i32.const 1
        i32.shr_u
        i32.const 2139062143
        i32.and
        local.get 4
        local.get 6
        i32.and
        i32.add
        local.tee 4
        i32.xor
        i32.const 1
        i32.shr_u
        i32.const 2139062143
        i32.and
        local.get 4
        local.get 8
        i32.and
        i32.add
        local.tee 4
        i32.const -16711936
        i32.and
        local.get 0
        local.get 5
        i32.add
        i32.load
        local.tee 5
        i32.const -16711936
        i32.and
        i32.add
        i32.const -16711936
        i32.and
        local.get 4
        i32.const 16711935
        i32.and
        local.get 5
        i32.const 16711935
        i32.and
        i32.add
        i32.const 16711935
        i32.and
        i32.or
        local.tee 4
        i32.store
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7868
  ;; Public source: PredictorAdd11_C | third_party/externals/libwebp/src/dsp/lossless.c | match: exact
  ;; Initial table slot: 5169
  (func $fn_7868 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 3
      i32.const 4
      i32.sub
      i32.load
      local.set 5
      loop  ;; label = @2
        local.get 3
        local.get 10
        i32.const 2
        i32.shl
        local.tee 12
        i32.add
        local.get 1
        local.get 12
        i32.add
        local.tee 6
        i32.load
        local.tee 7
        local.get 5
        local.get 5
        i32.const 255
        i32.and
        local.get 6
        i32.const 4
        i32.sub
        i32.load
        local.tee 6
        i32.const 255
        i32.and
        local.tee 4
        i32.sub
        local.tee 8
        local.get 8
        i32.const 31
        i32.shr_s
        local.tee 8
        i32.xor
        local.get 8
        i32.sub
        local.get 5
        i32.const 24
        i32.shr_u
        local.get 6
        i32.const 24
        i32.shr_u
        local.tee 8
        i32.sub
        local.tee 9
        local.get 9
        i32.const 31
        i32.shr_s
        local.tee 9
        i32.xor
        local.get 9
        i32.sub
        i32.add
        local.get 5
        i32.const 8
        i32.shr_u
        i32.const 255
        i32.and
        local.get 6
        i32.const 8
        i32.shr_u
        i32.const 255
        i32.and
        local.tee 9
        i32.sub
        local.tee 11
        local.get 11
        i32.const 31
        i32.shr_s
        local.tee 11
        i32.xor
        local.get 11
        i32.sub
        i32.add
        local.get 7
        i32.const 255
        i32.and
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
        local.get 7
        i32.const 24
        i32.shr_u
        local.get 8
        i32.sub
        local.tee 4
        local.get 4
        i32.const 31
        i32.shr_s
        local.tee 4
        i32.xor
        local.get 4
        i32.sub
        i32.add
        local.get 7
        i32.const 8
        i32.shr_u
        i32.const 255
        i32.and
        local.get 9
        i32.sub
        local.tee 4
        local.get 4
        i32.const 31
        i32.shr_s
        local.tee 4
        i32.xor
        local.get 4
        i32.sub
        i32.add
        local.get 7
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        local.get 6
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        local.tee 7
        i32.sub
        local.tee 6
        local.get 6
        i32.const 31
        i32.shr_s
        local.tee 6
        i32.xor
        local.get 6
        i32.sub
        i32.add
        i32.sub
        local.get 5
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        local.get 7
        i32.sub
        local.tee 5
        local.get 5
        i32.const 31
        i32.shr_s
        local.tee 5
        i32.xor
        local.get 5
        i32.sub
        i32.add
        i32.const 0
        i32.le_s
        select
        local.tee 5
        i32.const -16711936
        i32.and
        local.get 0
        local.get 12
        i32.add
        i32.load
        local.tee 7
        i32.const -16711936
        i32.and
        i32.add
        i32.const -16711936
        i32.and
        local.get 5
        i32.const 16711935
        i32.and
        local.get 7
        i32.const 16711935
        i32.and
        i32.add
        i32.const 16711935
        i32.and
        i32.or
        local.tee 5
        i32.store
        local.get 10
        i32.const 1
        i32.add
        local.tee 10
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7869
  ;; Public source: PredictorAdd12_C | third_party/externals/libwebp/src/dsp/lossless.c | match: exact
  ;; Initial table slot: 5168
  (func $fn_7869 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 3
      i32.const 4
      i32.sub
      i32.load
      local.set 4
      loop  ;; label = @2
        local.get 3
        local.get 8
        i32.const 2
        i32.shl
        local.tee 9
        i32.add
        local.get 1
        local.get 9
        i32.add
        local.tee 6
        i32.load
        local.tee 7
        i32.const 24
        i32.shr_u
        local.get 4
        i32.const 24
        i32.shr_u
        i32.add
        local.get 6
        i32.const 4
        i32.sub
        i32.load
        local.tee 6
        i32.const 24
        i32.shr_u
        i32.sub
        local.tee 5
        local.get 5
        i32.const -1
        i32.xor
        i32.const 24
        i32.shr_u
        local.get 5
        i32.const 256
        i32.lt_u
        select
        i32.const 24
        i32.shl
        local.get 7
        i32.const 255
        i32.and
        local.get 4
        i32.const 255
        i32.and
        i32.add
        local.get 6
        i32.const 255
        i32.and
        i32.sub
        local.tee 5
        local.get 5
        i32.const -1
        i32.xor
        i32.const 24
        i32.shr_u
        local.get 5
        i32.const 256
        i32.lt_u
        select
        i32.add
        local.get 7
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        local.get 4
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        i32.add
        local.get 6
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        i32.sub
        local.tee 5
        local.get 5
        i32.const -1
        i32.xor
        i32.const 24
        i32.shr_u
        local.get 5
        i32.const 256
        i32.lt_u
        select
        i32.const 16
        i32.shl
        i32.add
        local.get 7
        i32.const 8
        i32.shr_u
        i32.const 255
        i32.and
        local.get 4
        i32.const 8
        i32.shr_u
        i32.const 255
        i32.and
        i32.add
        local.get 6
        i32.const 8
        i32.shr_u
        i32.const 255
        i32.and
        i32.sub
        local.tee 4
        local.get 4
        i32.const -1
        i32.xor
        i32.const 24
        i32.shr_u
        local.get 4
        i32.const 256
        i32.lt_u
        select
        i32.const 8
        i32.shl
        i32.add
        local.tee 4
        i32.const -16711936
        i32.and
        local.get 0
        local.get 9
        i32.add
        i32.load
        local.tee 7
        i32.const -16711936
        i32.and
        i32.add
        i32.const -16711936
        i32.and
        local.get 4
        i32.const 16711935
        i32.and
        local.get 7
        i32.const 16711935
        i32.and
        i32.add
        i32.const 16711935
        i32.and
        i32.or
        local.tee 4
        i32.store
        local.get 8
        i32.const 1
        i32.add
        local.tee 8
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7870
  ;; Public source: PredictorAdd13_C | third_party/externals/libwebp/src/dsp/lossless.c | match: exact
  ;; Initial table slot: 5167
  (func $fn_7870 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 3
      i32.const 4
      i32.sub
      i32.load
      local.set 5
      loop  ;; label = @2
        local.get 3
        local.get 7
        i32.const 2
        i32.shl
        local.tee 8
        i32.add
        local.get 1
        local.get 8
        i32.add
        local.tee 6
        i32.load
        local.tee 4
        local.get 5
        i32.xor
        i32.const 1
        i32.shr_u
        i32.const 2139062143
        i32.and
        local.get 4
        local.get 5
        i32.and
        i32.add
        local.tee 5
        i32.const 24
        i32.shr_u
        local.tee 4
        local.get 4
        local.get 6
        i32.const 4
        i32.sub
        i32.load
        local.tee 6
        i32.const 24
        i32.shr_u
        i32.sub
        i32.const 2
        i32.div_s
        i32.extend16_s
        i32.add
        local.tee 4
        local.get 4
        i32.const -1
        i32.xor
        i32.const 24
        i32.shr_u
        local.get 4
        i32.const 256
        i32.lt_u
        select
        i32.const 24
        i32.shl
        local.get 5
        i32.const 255
        i32.and
        local.tee 4
        local.get 4
        local.get 6
        i32.const 255
        i32.and
        i32.sub
        i32.const 2
        i32.div_s
        i32.extend16_s
        i32.add
        local.tee 4
        local.get 4
        i32.const -1
        i32.xor
        i32.const 24
        i32.shr_u
        local.get 4
        i32.const 256
        i32.lt_u
        select
        i32.add
        local.get 5
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        local.tee 4
        local.get 4
        local.get 6
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        i32.sub
        i32.const 2
        i32.div_s
        i32.extend16_s
        i32.add
        local.tee 4
        local.get 4
        i32.const -1
        i32.xor
        i32.const 24
        i32.shr_u
        local.get 4
        i32.const 256
        i32.lt_u
        select
        i32.const 16
        i32.shl
        i32.add
        local.get 5
        i32.const 8
        i32.shr_u
        i32.const 255
        i32.and
        local.tee 5
        local.get 5
        local.get 6
        i32.const 8
        i32.shr_u
        i32.const 255
        i32.and
        i32.sub
        i32.const 2
        i32.div_s
        i32.extend16_s
        i32.add
        local.tee 5
        local.get 5
        i32.const -1
        i32.xor
        i32.const 24
        i32.shr_u
        local.get 5
        i32.const 256
        i32.lt_u
        select
        i32.const 8
        i32.shl
        i32.add
        local.tee 5
        i32.const -16711936
        i32.and
        local.get 0
        local.get 8
        i32.add
        i32.load
        local.tee 6
        i32.const -16711936
        i32.and
        i32.add
        i32.const -16711936
        i32.and
        local.get 5
        i32.const 16711935
        i32.and
        local.get 6
        i32.const 16711935
        i32.and
        i32.add
        i32.const 16711935
        i32.and
        i32.or
        local.tee 5
        i32.store
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7871
  ;; Public source: PredictorAdd0_C | third_party/externals/libwebp/src/dsp/lossless.c | match: exact
  ;; Initial table slot: 5166
  (func $fn_7871 (type 6) (param i32 i32 i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 0
      local.set 1
      block  ;; label = @2
        local.get 2
        i32.const 4
        i32.lt_u
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        i32.sub
        i32.const 16
        i32.lt_u
        br_if 0 (;@2;)
        local.get 2
        i32.const 2147483644
        i32.and
        local.set 1
        loop  ;; label = @3
          local.get 3
          local.get 4
          i32.const 2
          i32.shl
          local.tee 5
          i32.add
          local.get 0
          local.get 5
          i32.add
          v128.load align=4
          v128.const i32x4 0xff000000 0xff000000 0xff000000 0xff000000
          i32x4.add
          v128.store align=4
          local.get 4
          i32.const 4
          i32.add
          local.tee 4
          local.get 1
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 1
        local.get 2
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 1
      i32.const 1
      i32.or
      local.set 4
      local.get 2
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 3
        local.get 1
        i32.const 2
        i32.shl
        local.tee 1
        i32.add
        local.get 0
        local.get 1
        i32.add
        i32.load
        i32.const 16777216
        i32.sub
        i32.store
        local.get 4
        local.set 1
      end
      local.get 2
      local.get 4
      i32.eq
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 3
        local.get 1
        i32.const 2
        i32.shl
        local.tee 4
        i32.add
        local.get 0
        local.get 4
        i32.add
        i32.load
        i32.const 16777216
        i32.sub
        i32.store
        local.get 3
        local.get 4
        i32.const 4
        i32.add
        local.tee 4
        i32.add
        local.get 0
        local.get 4
        i32.add
        i32.load
        i32.const 16777216
        i32.sub
        i32.store
        local.get 1
        i32.const 2
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7872
  ;; Public source: VP8LConvertBGRAToBGR_C | third_party/externals/libwebp/src/dsp/lossless.c | match: exact
  ;; Initial table slot: 5184
  (func $fn_7872 (type 4) (param i32 i32 i32)
    (local i32)
    local.get 1
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 2
        local.get 0
        i32.load
        local.tee 1
        i32.store8
        local.get 2
        local.get 1
        i32.const 16
        i32.shr_u
        i32.store8 offset=2
        local.get 2
        local.get 1
        i32.const 8
        i32.shr_u
        i32.store8 offset=1
        local.get 2
        i32.const 3
        i32.add
        local.set 2
        local.get 0
        i32.const 4
        i32.add
        local.tee 0
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7873
  ;; Public source: VP8LConvertBGRAToRGB565_C | third_party/externals/libwebp/src/dsp/lossless.c | match: exact
  ;; Initial table slot: 5186
  (func $fn_7873 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 v128 v128)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.const -1
          i32.xor
          local.tee 3
          local.get 0
          local.get 1
          i32.const 2
          i32.shl
          local.tee 1
          i32.add
          local.tee 7
          local.get 0
          i32.const 4
          i32.add
          local.tee 4
          local.get 4
          local.get 7
          i32.lt_u
          select
          i32.add
          local.tee 5
          i32.const 44
          i32.lt_u
          br_if 0 (;@3;)
          local.get 4
          local.get 0
          local.get 1
          i32.add
          local.tee 1
          local.get 4
          local.get 1
          local.get 4
          i32.gt_u
          select
          local.get 3
          i32.add
          local.tee 1
          i32.const -4
          i32.and
          i32.add
          local.get 2
          i32.gt_u
          if  ;; label = @4
            local.get 0
            local.get 2
            local.get 1
            i32.const 1
            i32.shr_u
            i32.const 2147483646
            i32.and
            i32.add
            i32.const 2
            i32.add
            i32.lt_u
            br_if 1 (;@3;)
          end
          local.get 2
          local.get 5
          i32.const 2
          i32.shr_u
          i32.const 1
          i32.add
          local.tee 8
          i32.const 2147483644
          i32.and
          local.tee 6
          i32.const 1
          i32.shl
          i32.add
          local.set 1
          local.get 0
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          local.set 4
          i32.const 0
          local.set 5
          loop  ;; label = @4
            local.get 2
            local.get 5
            i32.const 1
            i32.shl
            i32.add
            local.tee 3
            local.get 0
            local.get 5
            i32.const 2
            i32.shl
            i32.add
            v128.load align=4
            local.tee 9
            i32.const 5
            i32x4.shr_u
            v128.const i32x4 0x000000e0 0x000000e0 0x000000e0 0x000000e0
            v128.and
            local.get 9
            i32.const 3
            i32x4.shr_u
            v128.const i32x4 0x0000001f 0x0000001f 0x0000001f 0x0000001f
            v128.and
            v128.or
            local.tee 10
            i32x4.extract_lane 3
            i32.store8 offset=6
            local.get 3
            local.get 10
            i32x4.extract_lane 2
            i32.store8 offset=4
            local.get 3
            local.get 10
            i32x4.extract_lane 1
            i32.store8 offset=2
            local.get 3
            local.get 10
            i32x4.extract_lane 0
            i32.store8
            local.get 3
            local.get 9
            i32.const 16
            i32x4.shr_u
            v128.const i32x4 0x000000f8 0x000000f8 0x000000f8 0x000000f8
            v128.and
            local.get 9
            i32.const 13
            i32x4.shr_u
            v128.const i32x4 0x00000007 0x00000007 0x00000007 0x00000007
            v128.and
            v128.or
            local.tee 9
            i32x4.extract_lane 3
            i32.store8 offset=7
            local.get 3
            local.get 9
            i32x4.extract_lane 2
            i32.store8 offset=5
            local.get 3
            local.get 9
            i32x4.extract_lane 1
            i32.store8 offset=3
            local.get 3
            local.get 9
            i32x4.extract_lane 0
            i32.store8 offset=1
            local.get 5
            i32.const 4
            i32.add
            local.tee 5
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 6
          local.get 8
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 0
        local.set 4
        local.get 2
        local.set 1
      end
      loop  ;; label = @2
        local.get 1
        local.get 4
        i32.load
        local.tee 0
        i32.const 16
        i32.shr_u
        i32.const 248
        i32.and
        local.get 0
        i32.const 13
        i32.shr_u
        i32.const 7
        i32.and
        i32.or
        i32.store8 offset=1
        local.get 1
        local.get 0
        i32.const 5
        i32.shr_u
        i32.const 224
        i32.and
        local.get 0
        i32.const 3
        i32.shr_u
        i32.const 31
        i32.and
        i32.or
        i32.store8
        local.get 1
        i32.const 2
        i32.add
        local.set 1
        local.get 4
        i32.const 4
        i32.add
        local.tee 4
        local.get 7
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7874
  ;; Public source: VP8LConvertBGRAToRGBA4444_C | third_party/externals/libwebp/src/dsp/lossless.c | match: exact
  ;; Initial table slot: 5185
  (func $fn_7874 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 v128 v128)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.const -1
          i32.xor
          local.tee 3
          local.get 0
          local.get 1
          i32.const 2
          i32.shl
          local.tee 1
          i32.add
          local.tee 7
          local.get 0
          i32.const 4
          i32.add
          local.tee 4
          local.get 4
          local.get 7
          i32.lt_u
          select
          i32.add
          local.tee 5
          i32.const 44
          i32.lt_u
          br_if 0 (;@3;)
          local.get 4
          local.get 0
          local.get 1
          i32.add
          local.tee 1
          local.get 4
          local.get 1
          local.get 4
          i32.gt_u
          select
          local.get 3
          i32.add
          local.tee 1
          i32.const -4
          i32.and
          i32.add
          local.get 2
          i32.gt_u
          if  ;; label = @4
            local.get 0
            local.get 2
            local.get 1
            i32.const 1
            i32.shr_u
            i32.const 2147483646
            i32.and
            i32.add
            i32.const 2
            i32.add
            i32.lt_u
            br_if 1 (;@3;)
          end
          local.get 2
          local.get 5
          i32.const 2
          i32.shr_u
          i32.const 1
          i32.add
          local.tee 8
          i32.const 2147483644
          i32.and
          local.tee 6
          i32.const 1
          i32.shl
          i32.add
          local.set 1
          local.get 0
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          local.set 4
          i32.const 0
          local.set 5
          loop  ;; label = @4
            local.get 2
            local.get 5
            i32.const 1
            i32.shl
            i32.add
            local.tee 3
            local.get 0
            local.get 5
            i32.const 2
            i32.shl
            i32.add
            v128.load align=4
            local.tee 9
            v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
            v128.and
            local.get 9
            i32.const 28
            i32x4.shr_u
            v128.or
            local.tee 10
            i32x4.extract_lane 3
            i32.store8 offset=6
            local.get 3
            local.get 10
            i32x4.extract_lane 2
            i32.store8 offset=4
            local.get 3
            local.get 10
            i32x4.extract_lane 1
            i32.store8 offset=2
            local.get 3
            local.get 10
            i32x4.extract_lane 0
            i32.store8
            local.get 3
            local.get 9
            i32.const 16
            i32x4.shr_u
            v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
            v128.and
            local.get 9
            i32.const 12
            i32x4.shr_u
            v128.const i32x4 0x0000000f 0x0000000f 0x0000000f 0x0000000f
            v128.and
            v128.or
            local.tee 9
            i32x4.extract_lane 3
            i32.store8 offset=7
            local.get 3
            local.get 9
            i32x4.extract_lane 2
            i32.store8 offset=5
            local.get 3
            local.get 9
            i32x4.extract_lane 1
            i32.store8 offset=3
            local.get 3
            local.get 9
            i32x4.extract_lane 0
            i32.store8 offset=1
            local.get 5
            i32.const 4
            i32.add
            local.tee 5
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 6
          local.get 8
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 0
        local.set 4
        local.get 2
        local.set 1
      end
      loop  ;; label = @2
        local.get 1
        local.get 4
        i32.load
        local.tee 0
        i32.const 240
        i32.and
        local.get 0
        i32.const 28
        i32.shr_u
        i32.or
        i32.store8
        local.get 1
        local.get 0
        i32.const 16
        i32.shr_u
        i32.const 240
        i32.and
        local.get 0
        i32.const 12
        i32.shr_u
        i32.const 15
        i32.and
        i32.or
        i32.store8 offset=1
        local.get 1
        i32.const 2
        i32.add
        local.set 1
        local.get 4
        i32.const 4
        i32.add
        local.tee 4
        local.get 7
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7875
  ;; Public source: VP8LConvertBGRAToRGBA_C | third_party/externals/libwebp/src/dsp/lossless.c | match: exact
  ;; Initial table slot: 5182
  (func $fn_7875 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 v128 v128)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.const -1
          i32.xor
          local.tee 4
          local.get 0
          local.get 1
          i32.const 2
          i32.shl
          local.tee 1
          i32.add
          local.tee 6
          local.get 0
          i32.const 4
          i32.add
          local.tee 3
          local.get 3
          local.get 6
          i32.lt_u
          select
          i32.add
          local.tee 5
          i32.const 76
          i32.lt_u
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          local.get 1
          i32.add
          local.tee 1
          local.get 3
          local.get 1
          local.get 3
          i32.gt_u
          select
          local.get 4
          i32.add
          i32.const -4
          i32.and
          i32.const 4
          i32.add
          local.tee 1
          i32.add
          local.get 2
          i32.gt_u
          local.get 0
          local.get 1
          local.get 2
          i32.add
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 2
          local.get 5
          i32.const 2
          i32.shr_u
          i32.const 1
          i32.add
          local.tee 7
          i32.const 2147483644
          i32.and
          local.tee 5
          i32.const 2
          i32.shl
          local.tee 3
          i32.add
          local.set 1
          local.get 0
          local.get 3
          i32.add
          local.set 3
          i32.const 0
          local.set 4
          loop  ;; label = @4
            local.get 2
            local.get 4
            i32.const 2
            i32.shl
            local.tee 8
            i32.add
            local.get 0
            local.get 8
            i32.add
            v128.load align=4
            local.tee 9
            i32.const 16
            i32x4.shr_u
            local.get 9
            i32.const 8
            i32x4.shr_u
            i8x16.shuffle 0 16 0 0 4 20 0 0 8 24 0 0 12 28 0 0
            local.get 9
            i32x4.extract_lane 0
            i8x16.replace_lane 2
            local.get 9
            i32.const 24
            i32x4.shr_u
            local.tee 10
            i32x4.extract_lane 0
            i8x16.replace_lane 3
            local.get 9
            i32x4.extract_lane 1
            i8x16.replace_lane 6
            local.get 10
            i32x4.extract_lane 1
            i8x16.replace_lane 7
            local.get 9
            i32x4.extract_lane 2
            i8x16.replace_lane 10
            local.get 10
            i32x4.extract_lane 2
            i8x16.replace_lane 11
            local.get 9
            i32x4.extract_lane 3
            i8x16.replace_lane 14
            local.get 10
            i32x4.extract_lane 3
            i8x16.replace_lane 15
            v128.store align=1
            local.get 4
            i32.const 4
            i32.add
            local.tee 4
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 7
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 0
        local.set 3
        local.get 2
        local.set 1
      end
      loop  ;; label = @2
        local.get 1
        local.get 3
        i32.load
        local.tee 0
        i32.store8 offset=2
        local.get 1
        local.get 0
        i32.const 24
        i32.shr_u
        i32.store8 offset=3
        local.get 1
        local.get 0
        i32.const 8
        i32.shr_u
        i32.store8 offset=1
        local.get 1
        local.get 0
        i32.const 16
        i32.shr_u
        i32.store8
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 3
        i32.const 4
        i32.add
        local.tee 3
        local.get 6
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7876
  ;; Public source: VP8LConvertBGRAToRGB_C | third_party/externals/libwebp/src/dsp/lossless.c | match: exact
  ;; Initial table slot: 5183
  (func $fn_7876 (type 4) (param i32 i32 i32)
    (local i32)
    local.get 1
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 2
        local.get 0
        i32.load
        local.tee 1
        i32.store8 offset=2
        local.get 2
        local.get 1
        i32.const 8
        i32.shr_u
        i32.store8 offset=1
        local.get 2
        local.get 1
        i32.const 16
        i32.shr_u
        i32.store8
        local.get 2
        i32.const 3
        i32.add
        local.set 2
        local.get 0
        i32.const 4
        i32.add
        local.tee 0
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7877
  ;; Public source: VP8LTransformColorInverse_C | third_party/externals/libwebp/src/dsp/lossless.c | match: exact
  ;; Initial table slot: 5181
  (func $fn_7877 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load8_s offset=2
      local.set 6
      local.get 0
      i32.load8_s offset=1
      local.set 7
      local.get 0
      i32.load8_s
      local.set 8
      block  ;; label = @2
        local.get 2
        i32.const 4
        i32.lt_u
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        i32.sub
        i32.const 16
        i32.lt_u
        br_if 0 (;@2;)
        local.get 2
        i32.const 2147483644
        i32.and
        local.set 4
        local.get 6
        i32x4.splat
        local.set 11
        local.get 7
        i32x4.splat
        local.set 12
        local.get 8
        i32x4.splat
        local.set 13
        i32.const 0
        local.set 0
        loop  ;; label = @3
          local.get 3
          local.get 0
          i32.const 2
          i32.shl
          local.tee 5
          i32.add
          local.get 1
          local.get 5
          i32.add
          v128.load align=4
          local.tee 10
          i32.const 16
          i32x4.shl
          i32.const 24
          i32x4.shr_s
          local.tee 14
          local.get 13
          i32x4.mul
          i32.const 5
          i32x4.shr_s
          local.get 10
          i32.const 16
          i32x4.shr_u
          i32x4.add
          local.tee 15
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 10
          v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
          v128.and
          v128.or
          local.get 14
          local.get 12
          i32x4.mul
          i32.const 5
          i32x4.shr_u
          local.get 10
          i32x4.add
          local.get 15
          i32.const 24
          i32x4.shl
          i32.const 24
          i32x4.shr_s
          local.get 11
          i32x4.mul
          i32.const 5
          i32x4.shr_u
          i32x4.add
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          v128.store align=4
          local.get 0
          i32.const 4
          i32.add
          local.tee 0
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 4
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 3
        local.get 4
        i32.const 2
        i32.shl
        local.tee 0
        i32.add
        local.get 0
        local.get 1
        i32.add
        i32.load
        local.tee 0
        i32.const 16
        i32.shl
        i32.const 24
        i32.shr_s
        local.tee 5
        local.get 8
        i32.mul
        i32.const 5
        i32.shr_s
        local.get 0
        i32.const 16
        i32.shr_u
        i32.add
        local.tee 9
        i32.const 16
        i32.shl
        i32.const 16711680
        i32.and
        local.get 0
        i32.const -16711936
        i32.and
        i32.or
        local.get 5
        local.get 7
        i32.mul
        i32.const 5
        i32.shr_u
        local.get 0
        i32.add
        local.get 9
        i32.extend8_s
        local.get 6
        i32.mul
        i32.const 5
        i32.shr_u
        i32.add
        i32.const 255
        i32.and
        i32.or
        i32.store
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7878
  ;; Public source: VP8LAddGreenToBlueAndRed_C | third_party/externals/libwebp/src/dsp/lossless.c | match: exact
  ;; Initial table slot: 5180
  (func $fn_7878 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 v128 v128)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        i32.const 4
        i32.lt_u
        br_if 0 (;@2;)
        local.get 2
        local.get 0
        i32.sub
        i32.const 16
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        i32.const 2147483644
        i32.and
        local.set 3
        loop  ;; label = @3
          local.get 2
          local.get 4
          i32.const 2
          i32.shl
          local.tee 5
          i32.add
          local.get 0
          local.get 5
          i32.add
          v128.load align=4
          local.tee 7
          i32.const 8
          i32x4.shr_u
          local.tee 8
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 7
          v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
          v128.and
          i32x4.add
          local.get 8
          i32.const 16
          i32x4.shl
          i32x4.add
          v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
          v128.and
          local.get 7
          v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
          v128.and
          v128.or
          v128.store align=4
          local.get 4
          i32.const 4
          i32.add
          local.tee 4
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 1
        local.get 3
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 3
      i32.const 1
      i32.or
      local.set 5
      local.get 1
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        local.get 3
        i32.const 2
        i32.shl
        local.tee 3
        i32.add
        local.get 0
        local.get 3
        i32.add
        i32.load
        local.tee 4
        i32.const 8
        i32.shr_u
        local.tee 3
        i32.const 255
        i32.and
        local.get 4
        i32.const 16711935
        i32.and
        i32.add
        local.get 3
        i32.const 16
        i32.shl
        i32.add
        i32.const 16711935
        i32.and
        local.get 4
        i32.const -16711936
        i32.and
        i32.or
        i32.store
        local.get 5
        local.set 3
      end
      local.get 1
      local.get 5
      i32.eq
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 2
        local.get 3
        i32.const 2
        i32.shl
        local.tee 6
        i32.add
        local.get 0
        local.get 6
        i32.add
        i32.load
        local.tee 4
        i32.const 8
        i32.shr_u
        local.tee 5
        i32.const 255
        i32.and
        local.get 4
        i32.const 16711935
        i32.and
        i32.add
        local.get 5
        i32.const 16
        i32.shl
        i32.add
        i32.const 16711935
        i32.and
        local.get 4
        i32.const -16711936
        i32.and
        i32.or
        i32.store
        local.get 2
        local.get 6
        i32.const 4
        i32.add
        local.tee 5
        i32.add
        local.get 0
        local.get 5
        i32.add
        i32.load
        local.tee 4
        i32.const 8
        i32.shr_u
        local.tee 5
        i32.const 255
        i32.and
        local.get 4
        i32.const 16711935
        i32.and
        i32.add
        local.get 5
        i32.const 16
        i32.shl
        i32.add
        i32.const 16711935
        i32.and
        local.get 4
        i32.const -16711936
        i32.and
        i32.or
        i32.store
        local.get 3
        i32.const 2
        i32.add
        local.tee 3
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7879
  ;; Public source: portable::swizzle(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 300
  (func $fn_7879 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 v128 i32 i32)
    local.get 4
    local.set 12
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load offset=4
                  local.tee 15
                  i32.const 255
                  i32.and
                  local.tee 16
                  i32.const 97
                  i32.sub
                  br_table 3 (;@4;) 2 (;@5;) 6 (;@1;) 6 (;@1;) 6 (;@1;) 6 (;@1;) 1 (;@6;) 0 (;@7;)
                end
                local.get 16
                i32.const 48
                i32.sub
                br_table 3 (;@3;) 4 (;@2;) 5 (;@1;)
              end
              local.get 5
              local.set 12
              br 4 (;@1;)
            end
            local.get 6
            local.set 12
            br 3 (;@1;)
          end
          local.get 7
          local.set 12
          br 2 (;@1;)
        end
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.set 12
        br 1 (;@1;)
      end
      v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
      local.set 12
    end
    local.get 5
    local.set 13
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 15
              i32.const 8
              i32.shr_u
              i32.const 255
              i32.and
              local.tee 16
              i32.const 97
              i32.sub
              br_table 1 (;@4;) 2 (;@3;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 3 (;@2;) 0 (;@5;)
            end
            block  ;; label = @5
              block  ;; label = @6
                local.get 16
                i32.const 48
                i32.sub
                br_table 1 (;@5;) 0 (;@6;) 5 (;@1;)
              end
              v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
              local.set 13
              br 4 (;@1;)
            end
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.set 13
            br 3 (;@1;)
          end
          local.get 7
          local.set 13
          br 2 (;@1;)
        end
        local.get 6
        local.set 13
        br 1 (;@1;)
      end
      local.get 4
      local.set 13
    end
    local.get 6
    local.set 14
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 15
              i32.const 16
              i32.shr_u
              i32.const 255
              i32.and
              local.tee 16
              i32.const 97
              i32.sub
              br_table 1 (;@4;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 2 (;@3;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 3 (;@2;) 0 (;@5;)
            end
            block  ;; label = @5
              block  ;; label = @6
                local.get 16
                i32.const 48
                i32.sub
                br_table 1 (;@5;) 0 (;@6;) 5 (;@1;)
              end
              v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
              local.set 14
              br 4 (;@1;)
            end
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.set 14
            br 3 (;@1;)
          end
          local.get 7
          local.set 14
          br 2 (;@1;)
        end
        local.get 5
        local.set 14
        br 1 (;@1;)
      end
      local.get 4
      local.set 14
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 15
              i32.const 24
              i32.shr_u
              local.tee 15
              i32.const 98
              i32.sub
              br_table 1 (;@4;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 2 (;@3;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 3 (;@2;) 0 (;@5;)
            end
            block  ;; label = @5
              block  ;; label = @6
                local.get 15
                i32.const 48
                i32.sub
                br_table 1 (;@5;) 0 (;@6;) 5 (;@1;)
              end
              v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
              local.set 7
              br 4 (;@1;)
            end
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.set 7
            br 3 (;@1;)
          end
          local.get 6
          local.set 7
          br 2 (;@1;)
        end
        local.get 5
        local.set 7
        br 1 (;@1;)
      end
      local.get 4
      local.set 7
    end
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 12
    local.get 13
    local.get 14
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7880
  ;; Public source: VP8LPredictor9_C | third_party/externals/libwebp/src/dsp/lossless.c | match: exact
  ;; Initial table slot: 5157
  (func $fn_7880 (type 3) (param i32 i32) (result i32)
    local.get 1
    i32.load offset=4
    local.tee 0
    local.get 1
    i32.load
    local.tee 1
    i32.xor
    i32.const 1
    i32.shr_u
    i32.const 2139062143
    i32.and
    local.get 0
    local.get 1
    i32.and
    i32.add)
  ;; Function 7881
  ;; Public source: VP8LPredictor8_C | third_party/externals/libwebp/src/dsp/lossless.c | match: exact
  ;; Initial table slot: 5158
  (func $fn_7881 (type 3) (param i32 i32) (result i32)
    local.get 1
    i32.load
    local.tee 0
    local.get 1
    i32.const 4
    i32.sub
    i32.load
    local.tee 1
    i32.xor
    i32.const 1
    i32.shr_u
    i32.const 2139062143
    i32.and
    local.get 0
    local.get 1
    i32.and
    i32.add)
  ;; Function 7882
  ;; Public source: VP8LPredictor7_C | third_party/externals/libwebp/src/dsp/lossless.c | match: exact
  ;; Initial table slot: 5159
  (func $fn_7882 (type 3) (param i32 i32) (result i32)
    local.get 1
    i32.load
    local.tee 1
    local.get 0
    i32.load
    local.tee 0
    i32.xor
    i32.const 1
    i32.shr_u
    i32.const 2139062143
    i32.and
    local.get 0
    local.get 1
    i32.and
    i32.add)
  ;; Function 7883
  ;; Public source: VP8LPredictor6_C | third_party/externals/libwebp/src/dsp/lossless.c | match: exact
  ;; Initial table slot: 5160
  (func $fn_7883 (type 3) (param i32 i32) (result i32)
    local.get 1
    i32.const 4
    i32.sub
    i32.load
    local.tee 1
    local.get 0
    i32.load
    local.tee 0
    i32.xor
    i32.const 1
    i32.shr_u
    i32.const 2139062143
    i32.and
    local.get 0
    local.get 1
    i32.and
    i32.add)
  ;; Function 7884
  ;; Initial table slot: 5162
  (func $fn_7884 (type 3) (param i32 i32) (result i32)
    local.get 1
    i32.const 4
    i32.sub
    i32.load)
  ;; Function 7885
  ;; Initial table slot: 5163
  (func $fn_7885 (type 3) (param i32 i32) (result i32)
    local.get 1
    i32.load offset=4)
  ;; Function 7886
  ;; Initial table slot: 5164
  (func $fn_7886 (type 3) (param i32 i32) (result i32)
    local.get 1
    i32.load)
  ;; Function 7887
  ;; Public source: portable::emboss(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 299
  (func $fn_7887 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 3
    i32.load offset=8
    local.get 3
    i32.load offset=12
    local.get 2
    i32.mul
    i32.add
    local.get 1
    i32.add
    v128.load32_zero align=1
    i16x8.extend_low_i8x16_u
    i32x4.extend_low_i16x8_u
    f32x4.convert_i32x4_u
    v128.const i32x4 0x3b808081 0x3b808081 0x3b808081 0x3b808081
    f32x4.mul
    local.tee 12
    local.get 4
    local.get 3
    i32.load
    local.get 3
    i32.load offset=4
    local.get 2
    i32.mul
    i32.add
    local.get 1
    i32.add
    v128.load32_zero align=1
    i16x8.extend_low_i8x16_u
    i32x4.extend_low_i16x8_u
    f32x4.convert_i32x4_u
    v128.const i32x4 0x3b808081 0x3b808081 0x3b808081 0x3b808081
    f32x4.mul
    local.tee 4
    f32x4.mul
    f32x4.add
    local.get 12
    local.get 5
    local.get 4
    f32x4.mul
    f32x4.add
    local.get 12
    local.get 6
    local.get 4
    f32x4.mul
    f32x4.add
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7888
  ;; Initial table slot: 5165
  (func $fn_7888 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load)
  ;; Function 7889
  ;; Initial table slot: 5152
  (func $fn_7889 (type 3) (param i32 i32) (result i32)
    i32.const -16777216)
  ;; Function 7890
  ;; Initial table slot: 5149
  (func $fn_7890 (type 9) (param i32 i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 4
        i32.const 16
        i32.lt_u
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        local.get 4
        i32.add
        i32.lt_u
        local.get 0
        local.get 3
        local.get 4
        i32.const 1
        i32.shl
        i32.add
        local.tee 13
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 1
        local.get 13
        i32.lt_u
        local.get 3
        local.get 1
        local.get 4
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 2
        local.get 13
        i32.lt_u
        local.get 3
        local.get 2
        local.get 4
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 4
        i32.const 2147483632
        i32.and
        local.set 14
        i32.const 0
        local.set 13
        loop  ;; label = @3
          local.get 3
          local.get 13
          i32.const 1
          i32.shl
          i32.add
          local.tee 15
          local.get 0
          local.get 13
          i32.add
          v128.load align=1
          local.tee 7
          local.get 5
          i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.tee 6
          local.get 1
          local.get 13
          i32.add
          v128.load align=1
          local.tee 11
          local.get 5
          i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 10
          v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 2
          local.get 13
          i32.add
          v128.load align=1
          local.tee 12
          local.get 5
          i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 5
          v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          i32x4.add
          i32x4.sub
          local.tee 8
          v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
          i32x4.add
          local.tee 9
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 8
          v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
          i32x4.lt_s
          v128.bitselect
          local.get 9
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.tee 8
          i32.const 3
          i32x4.shl
          v128.const i32x4 0x000000e0 0x000000e0 0x000000e0 0x000000e0
          v128.and
          local.get 10
          v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 6
          i32x4.add
          local.tee 10
          v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
          i32x4.add
          local.tee 9
          i32.const 9
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x0000001f 0x0000001f 0x0000001f 0x0000001f
          local.get 10
          v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
          i32x4.lt_u
          v128.bitselect
          local.get 9
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.or
          local.get 5
          v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 6
          i32x4.add
          local.tee 5
          v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
          i32x4.add
          local.tee 6
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x000000f8 0x000000f8 0x000000f8 0x000000f8
          v128.and
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000f8 0x000000f8 0x000000f8 0x000000f8
          local.get 5
          v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
          i32x4.lt_u
          v128.bitselect
          local.get 6
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.get 8
          i32.const 5
          i32x4.shr_u
          v128.or
          i8x16.shuffle 0 16 4 20 8 24 12 28 0 0 0 0 0 0 0 0
          local.get 7
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.tee 6
          local.get 11
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 5
          v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 12
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 10
          v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          i32x4.add
          i32x4.sub
          local.tee 8
          v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
          i32x4.add
          local.tee 9
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 8
          v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
          i32x4.lt_s
          v128.bitselect
          local.get 9
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.tee 8
          i32.const 3
          i32x4.shl
          v128.const i32x4 0x000000e0 0x000000e0 0x000000e0 0x000000e0
          v128.and
          local.get 5
          v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 6
          i32x4.add
          local.tee 5
          v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
          i32x4.add
          local.tee 9
          i32.const 9
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x0000001f 0x0000001f 0x0000001f 0x0000001f
          local.get 5
          v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
          i32x4.lt_u
          v128.bitselect
          local.get 9
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.or
          local.tee 5
          i32x4.extract_lane 0
          i8x16.replace_lane 8
          local.get 10
          v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 6
          i32x4.add
          local.tee 6
          v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
          i32x4.add
          local.tee 10
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x000000f8 0x000000f8 0x000000f8 0x000000f8
          v128.and
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000f8 0x000000f8 0x000000f8 0x000000f8
          local.get 6
          v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
          i32x4.lt_u
          v128.bitselect
          local.get 10
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.get 8
          i32.const 5
          i32x4.shr_u
          v128.or
          local.tee 6
          i32x4.extract_lane 0
          i8x16.replace_lane 9
          local.get 5
          i32x4.extract_lane 1
          i8x16.replace_lane 10
          local.get 6
          i32x4.extract_lane 1
          i8x16.replace_lane 11
          local.get 5
          i32x4.extract_lane 2
          i8x16.replace_lane 12
          local.get 6
          i32x4.extract_lane 2
          i8x16.replace_lane 13
          local.get 5
          i32x4.extract_lane 3
          i8x16.replace_lane 14
          local.get 6
          i32x4.extract_lane 3
          i8x16.replace_lane 15
          v128.store offset=16 align=1
          local.get 15
          local.get 7
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.tee 5
          local.get 11
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 6
          v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 12
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 10
          v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          i32x4.add
          i32x4.sub
          local.tee 8
          v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
          i32x4.add
          local.tee 9
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 8
          v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
          i32x4.lt_s
          v128.bitselect
          local.get 9
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.tee 8
          i32.const 3
          i32x4.shl
          v128.const i32x4 0x000000e0 0x000000e0 0x000000e0 0x000000e0
          v128.and
          local.get 6
          v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 5
          i32x4.add
          local.tee 6
          v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
          i32x4.add
          local.tee 9
          i32.const 9
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x0000001f 0x0000001f 0x0000001f 0x0000001f
          local.get 6
          v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
          i32x4.lt_u
          v128.bitselect
          local.get 9
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.or
          local.get 10
          v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 5
          i32x4.add
          local.tee 5
          v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
          i32x4.add
          local.tee 6
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x000000f8 0x000000f8 0x000000f8 0x000000f8
          v128.and
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000f8 0x000000f8 0x000000f8 0x000000f8
          local.get 5
          v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
          i32x4.lt_u
          v128.bitselect
          local.get 6
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.get 8
          i32.const 5
          i32x4.shr_u
          v128.or
          i8x16.shuffle 0 16 4 20 8 24 12 28 0 0 0 0 0 0 0 0
          local.get 7
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.tee 5
          local.get 11
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 7
          v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 12
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 11
          v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          i32x4.add
          i32x4.sub
          local.tee 12
          v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
          i32x4.add
          local.tee 6
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 12
          v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
          i32x4.lt_s
          v128.bitselect
          local.get 6
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.tee 12
          i32.const 3
          i32x4.shl
          v128.const i32x4 0x000000e0 0x000000e0 0x000000e0 0x000000e0
          v128.and
          local.get 7
          v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 5
          i32x4.add
          local.tee 7
          v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
          i32x4.add
          local.tee 6
          i32.const 9
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x0000001f 0x0000001f 0x0000001f 0x0000001f
          local.get 7
          v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
          i32x4.lt_u
          v128.bitselect
          local.get 6
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.or
          local.tee 7
          i32x4.extract_lane 0
          i8x16.replace_lane 8
          local.get 11
          v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 5
          i32x4.add
          local.tee 5
          v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
          i32x4.add
          local.tee 11
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x000000f8 0x000000f8 0x000000f8 0x000000f8
          v128.and
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000f8 0x000000f8 0x000000f8 0x000000f8
          local.get 5
          v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
          i32x4.lt_u
          v128.bitselect
          local.get 11
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.get 12
          i32.const 5
          i32x4.shr_u
          v128.or
          local.tee 5
          i32x4.extract_lane 0
          i8x16.replace_lane 9
          local.get 7
          i32x4.extract_lane 1
          i8x16.replace_lane 10
          local.get 5
          i32x4.extract_lane 1
          i8x16.replace_lane 11
          local.get 7
          i32x4.extract_lane 2
          i8x16.replace_lane 12
          local.get 5
          i32x4.extract_lane 2
          i8x16.replace_lane 13
          local.get 7
          i32x4.extract_lane 3
          i8x16.replace_lane 14
          local.get 5
          i32x4.extract_lane 3
          i8x16.replace_lane 15
          v128.store align=1
          local.get 13
          i32.const 16
          i32.add
          local.tee 13
          local.get 14
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 4
        local.get 14
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 3
        local.get 14
        i32.const 1
        i32.shl
        i32.add
        local.tee 15
        local.get 0
        local.get 14
        i32.add
        i32.load8_u
        i32.const 19077
        i32.mul
        i32.const 8
        i32.shr_u
        local.tee 13
        local.get 2
        local.get 14
        i32.add
        i32.load8_u
        local.tee 16
        i32.const 26149
        i32.mul
        i32.const 8
        i32.shr_u
        i32.add
        local.tee 17
        i32.const 14234
        i32.sub
        local.tee 18
        i32.const 6
        i32.shr_u
        i32.const 248
        i32.and
        i32.const 248
        i32.const 0
        local.get 17
        i32.const 14234
        i32.ge_u
        select
        local.get 18
        i32.const 16384
        i32.lt_u
        select
        local.get 13
        local.get 1
        local.get 14
        i32.add
        i32.load8_u
        local.tee 17
        i32.const 6419
        i32.mul
        i32.const 8
        i32.shr_u
        local.get 16
        i32.const 13320
        i32.mul
        i32.const 8
        i32.shr_u
        i32.add
        i32.sub
        local.tee 16
        i32.const 8708
        i32.add
        local.tee 18
        i32.const 6
        i32.shr_u
        i32.const 255
        i32.const 0
        local.get 16
        i32.const -8708
        i32.ge_s
        select
        local.get 18
        i32.const 16384
        i32.lt_u
        select
        local.tee 16
        i32.const 5
        i32.shr_u
        i32.or
        i32.store8 offset=1
        local.get 15
        local.get 16
        i32.const 3
        i32.shl
        i32.const 224
        i32.and
        local.get 17
        i32.const 33050
        i32.mul
        i32.const 8
        i32.shr_u
        local.get 13
        i32.add
        local.tee 13
        i32.const 17685
        i32.sub
        local.tee 15
        i32.const 9
        i32.shr_u
        i32.const 31
        i32.const 0
        local.get 13
        i32.const 17685
        i32.ge_u
        select
        local.get 15
        i32.const 16384
        i32.lt_u
        select
        i32.or
        i32.store8
        local.get 14
        i32.const 1
        i32.add
        local.tee 14
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7891
  ;; Initial table slot: 5147
  (func $fn_7891 (type 9) (param i32 i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 4
        i32.const 16
        i32.lt_u
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        local.get 4
        i32.add
        i32.lt_u
        local.get 0
        local.get 3
        local.get 4
        i32.const 1
        i32.shl
        i32.add
        local.tee 18
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 1
        local.get 18
        i32.lt_u
        local.get 3
        local.get 1
        local.get 4
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 2
        local.get 18
        i32.lt_u
        local.get 3
        local.get 2
        local.get 4
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 4
        i32.const 2147483632
        i32.and
        local.set 19
        i32.const 0
        local.set 18
        loop  ;; label = @3
          local.get 3
          local.get 18
          i32.const 1
          i32.shl
          i32.add
          local.tee 20
          local.get 1
          local.get 18
          i32.add
          v128.load align=1
          local.tee 5
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 9
          v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 0
          local.get 18
          i32.add
          v128.load align=1
          local.tee 8
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.tee 6
          i32x4.add
          local.tee 7
          v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
          i32x4.add
          local.tee 10
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
          local.get 7
          v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
          i32x4.lt_u
          v128.bitselect
          local.get 10
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 5
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 15
          v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 8
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.tee 7
          i32x4.add
          local.tee 10
          v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
          i32x4.add
          local.tee 12
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
          local.get 10
          v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
          i32x4.lt_u
          v128.bitselect
          local.get 12
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          local.get 5
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 12
          v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 8
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.tee 10
          i32x4.add
          local.tee 13
          v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
          i32x4.add
          local.tee 11
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
          local.get 13
          v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
          i32x4.lt_u
          v128.bitselect
          local.get 11
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 5
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 13
          v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 8
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.tee 8
          i32x4.add
          local.tee 5
          v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
          i32x4.add
          local.tee 11
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
          local.get 5
          v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
          i32x4.lt_u
          v128.bitselect
          local.get 11
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          i8x16.narrow_i16x8_u
          v128.const i32x4 0x0f0f0f0f 0x0f0f0f0f 0x0f0f0f0f 0x0f0f0f0f
          v128.or
          local.tee 11
          local.get 2
          local.get 18
          i32.add
          v128.load align=1
          local.tee 5
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 14
          v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 6
          i32x4.add
          local.tee 16
          v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
          i32x4.add
          local.tee 17
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
          v128.and
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
          local.get 16
          v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
          i32x4.lt_u
          v128.bitselect
          local.get 17
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.get 6
          local.get 9
          v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 14
          v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          i32x4.add
          i32x4.sub
          local.tee 6
          v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
          i32x4.add
          local.tee 9
          i32.const 10
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x0000000f 0x0000000f 0x0000000f 0x0000000f
          local.get 6
          v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
          i32x4.lt_s
          v128.bitselect
          local.get 9
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.or
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 5
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 6
          v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 7
          i32x4.add
          local.tee 9
          v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
          i32x4.add
          local.tee 14
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
          v128.and
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
          local.get 9
          v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
          i32x4.lt_u
          v128.bitselect
          local.get 14
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.get 7
          local.get 15
          v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 6
          v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          i32x4.add
          i32x4.sub
          local.tee 6
          v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
          i32x4.add
          local.tee 7
          i32.const 10
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x0000000f 0x0000000f 0x0000000f 0x0000000f
          local.get 6
          v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
          i32x4.lt_s
          v128.bitselect
          local.get 7
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.or
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          local.get 5
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 6
          v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 10
          i32x4.add
          local.tee 7
          v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
          i32x4.add
          local.tee 9
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
          v128.and
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
          local.get 7
          v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
          i32x4.lt_u
          v128.bitselect
          local.get 9
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.get 10
          local.get 12
          v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 6
          v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          i32x4.add
          i32x4.sub
          local.tee 6
          v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
          i32x4.add
          local.tee 7
          i32.const 10
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x0000000f 0x0000000f 0x0000000f 0x0000000f
          local.get 6
          v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
          i32x4.lt_s
          v128.bitselect
          local.get 7
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.or
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 5
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 5
          v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 8
          i32x4.add
          local.tee 6
          v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
          i32x4.add
          local.tee 7
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
          v128.and
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000f0 0x000000f0 0x000000f0 0x000000f0
          local.get 6
          v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
          i32x4.lt_u
          v128.bitselect
          local.get 7
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.get 8
          local.get 13
          v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 5
          v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          i32x4.add
          i32x4.sub
          local.tee 5
          v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
          i32x4.add
          local.tee 8
          i32.const 10
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x0000000f 0x0000000f 0x0000000f 0x0000000f
          local.get 5
          v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
          i32x4.lt_s
          v128.bitselect
          local.get 8
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.or
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          i8x16.narrow_i16x8_u
          local.tee 5
          i8x16.shuffle 8 24 9 25 10 26 11 27 12 28 13 29 14 30 15 31
          v128.store offset=16 align=1
          local.get 20
          local.get 11
          local.get 5
          i8x16.shuffle 0 16 1 17 2 18 3 19 4 20 5 21 6 22 7 23
          v128.store align=1
          local.get 18
          i32.const 16
          i32.add
          local.tee 18
          local.get 19
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 4
        local.get 19
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 2
        local.get 19
        i32.add
        i32.load8_u
        local.set 18
        local.get 3
        local.get 19
        i32.const 1
        i32.shl
        i32.add
        local.tee 21
        local.get 0
        local.get 19
        i32.add
        i32.load8_u
        i32.const 19077
        i32.mul
        i32.const 8
        i32.shr_u
        local.tee 20
        local.get 1
        local.get 19
        i32.add
        i32.load8_u
        local.tee 23
        i32.const 33050
        i32.mul
        i32.const 8
        i32.shr_u
        i32.add
        local.tee 22
        i32.const 17685
        i32.sub
        local.tee 24
        i32.const 6
        i32.shr_u
        i32.const 240
        i32.const 0
        local.get 22
        i32.const 17685
        i32.ge_u
        select
        local.get 24
        i32.const 16384
        i32.lt_u
        select
        i32.const 15
        i32.or
        i32.store8
        local.get 21
        local.get 18
        i32.const 26149
        i32.mul
        i32.const 8
        i32.shr_u
        local.get 20
        i32.add
        local.tee 21
        i32.const 14234
        i32.sub
        local.tee 22
        i32.const 6
        i32.shr_u
        i32.const 240
        i32.and
        i32.const 240
        i32.const 0
        local.get 21
        i32.const 14234
        i32.ge_u
        select
        local.get 22
        i32.const 16384
        i32.lt_u
        select
        local.get 20
        local.get 23
        i32.const 6419
        i32.mul
        i32.const 8
        i32.shr_u
        local.get 18
        i32.const 13320
        i32.mul
        i32.const 8
        i32.shr_u
        i32.add
        i32.sub
        local.tee 18
        i32.const 8708
        i32.add
        local.tee 20
        i32.const 10
        i32.shr_u
        i32.const 15
        i32.const 0
        local.get 18
        i32.const -8708
        i32.ge_s
        select
        local.get 20
        i32.const 16384
        i32.lt_u
        select
        i32.or
        i32.store8 offset=1
        local.get 19
        i32.const 1
        i32.add
        local.tee 19
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7892
  ;; Initial table slot: 5148
  (func $fn_7892 (type 9) (param i32 i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 4
        i32.const 16
        i32.lt_u
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        local.get 4
        i32.add
        i32.lt_u
        local.get 0
        local.get 3
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        local.tee 20
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 1
        local.get 20
        i32.lt_u
        local.get 3
        local.get 1
        local.get 4
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 2
        local.get 20
        i32.lt_u
        local.get 3
        local.get 2
        local.get 4
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 4
        i32.const 2147483632
        i32.and
        local.set 21
        v128.const i32x4 0x0000000c 0x0000000d 0x0000000e 0x0000000f
        local.set 15
        v128.const i32x4 0x00000008 0x00000009 0x0000000a 0x0000000b
        local.set 16
        v128.const i32x4 0x00000004 0x00000005 0x00000006 0x00000007
        local.set 17
        v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
        local.set 18
        i32.const 0
        local.set 20
        loop  ;; label = @3
          local.get 1
          local.get 20
          i32.add
          v128.load align=1
          local.set 7
          local.get 2
          local.get 20
          i32.add
          v128.load align=1
          local.set 5
          local.get 0
          local.get 20
          i32.add
          v128.load align=1
          local.set 8
          local.get 3
          local.get 18
          i32.const 2
          i32x4.shl
          local.tee 6
          i32x4.extract_lane 0
          i32.add
          local.tee 22
          i32.const 255
          i32.store8
          local.get 3
          local.get 6
          i32x4.extract_lane 1
          i32.add
          local.tee 26
          i32.const 255
          i32.store8
          local.get 3
          local.get 6
          i32x4.extract_lane 2
          i32.add
          local.tee 23
          i32.const 255
          i32.store8
          local.get 3
          local.get 6
          i32x4.extract_lane 3
          i32.add
          local.tee 24
          i32.const 255
          i32.store8
          local.get 3
          local.get 17
          i32.const 2
          i32x4.shl
          local.tee 6
          i32x4.extract_lane 0
          i32.add
          local.tee 25
          i32.const 255
          i32.store8
          local.get 3
          local.get 6
          i32x4.extract_lane 1
          i32.add
          local.tee 27
          i32.const 255
          i32.store8
          local.get 3
          local.get 6
          i32x4.extract_lane 2
          i32.add
          local.tee 28
          i32.const 255
          i32.store8
          local.get 3
          local.get 6
          i32x4.extract_lane 3
          i32.add
          local.tee 29
          i32.const 255
          i32.store8
          local.get 3
          local.get 16
          i32.const 2
          i32x4.shl
          local.tee 6
          i32x4.extract_lane 0
          i32.add
          local.tee 30
          i32.const 255
          i32.store8
          local.get 3
          local.get 6
          i32x4.extract_lane 1
          i32.add
          local.tee 31
          i32.const 255
          i32.store8
          local.get 3
          local.get 6
          i32x4.extract_lane 2
          i32.add
          local.tee 32
          i32.const 255
          i32.store8
          local.get 3
          local.get 6
          i32x4.extract_lane 3
          i32.add
          local.tee 33
          i32.const 255
          i32.store8
          local.get 3
          local.get 15
          i32.const 2
          i32x4.shl
          local.tee 6
          i32x4.extract_lane 0
          i32.add
          local.tee 34
          i32.const 255
          i32.store8
          local.get 3
          local.get 6
          i32x4.extract_lane 1
          i32.add
          local.tee 35
          i32.const 255
          i32.store8
          local.get 3
          local.get 6
          i32x4.extract_lane 2
          i32.add
          local.tee 36
          i32.const 255
          i32.store8
          local.get 3
          local.get 6
          i32x4.extract_lane 3
          i32.add
          local.tee 37
          i32.const 255
          i32.store8
          local.get 22
          local.get 5
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 11
          v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 8
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.tee 6
          i32x4.add
          local.tee 14
          v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
          i32x4.add
          local.tee 10
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 14
          v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
          i32x4.lt_u
          v128.bitselect
          local.get 10
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 5
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 12
          v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 8
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.tee 14
          i32x4.add
          local.tee 10
          v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
          i32x4.add
          local.tee 9
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 10
          v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
          i32x4.lt_u
          v128.bitselect
          local.get 9
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          local.get 5
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 9
          v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 8
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.tee 10
          i32x4.add
          local.tee 19
          v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
          i32x4.add
          local.tee 13
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 19
          v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
          i32x4.lt_u
          v128.bitselect
          local.get 13
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 5
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 19
          v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 8
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.tee 8
          i32x4.add
          local.tee 5
          v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
          i32x4.add
          local.tee 13
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 5
          v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
          i32x4.lt_u
          v128.bitselect
          local.get 13
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          i8x16.narrow_i16x8_u
          local.tee 5
          v128.store8_lane offset=1 0
          local.get 26
          local.get 5
          v128.store8_lane offset=1 1
          local.get 23
          local.get 5
          v128.store8_lane offset=1 2
          local.get 24
          local.get 5
          v128.store8_lane offset=1 3
          local.get 25
          local.get 5
          v128.store8_lane offset=1 4
          local.get 27
          local.get 5
          v128.store8_lane offset=1 5
          local.get 28
          local.get 5
          v128.store8_lane offset=1 6
          local.get 29
          local.get 5
          v128.store8_lane offset=1 7
          local.get 30
          local.get 5
          v128.store8_lane offset=1 8
          local.get 31
          local.get 5
          v128.store8_lane offset=1 9
          local.get 32
          local.get 5
          v128.store8_lane offset=1 10
          local.get 33
          local.get 5
          v128.store8_lane offset=1 11
          local.get 34
          local.get 5
          v128.store8_lane offset=1 12
          local.get 35
          local.get 5
          v128.store8_lane offset=1 13
          local.get 36
          local.get 5
          v128.store8_lane offset=1 14
          local.get 37
          local.get 5
          v128.store8_lane offset=1 15
          local.get 22
          local.get 6
          local.get 7
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 13
          v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 11
          v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          i32x4.add
          i32x4.sub
          local.tee 5
          v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
          i32x4.add
          local.tee 11
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 5
          v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
          i32x4.lt_s
          v128.bitselect
          local.get 11
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 14
          local.get 7
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 11
          v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 12
          v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          i32x4.add
          i32x4.sub
          local.tee 5
          v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
          i32x4.add
          local.tee 12
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 5
          v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
          i32x4.lt_s
          v128.bitselect
          local.get 12
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          local.get 10
          local.get 7
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 12
          v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 9
          v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          i32x4.add
          i32x4.sub
          local.tee 5
          v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
          i32x4.add
          local.tee 9
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 5
          v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
          i32x4.lt_s
          v128.bitselect
          local.get 9
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 8
          local.get 7
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 7
          v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 19
          v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          i32x4.add
          i32x4.sub
          local.tee 5
          v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
          i32x4.add
          local.tee 9
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 5
          v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
          i32x4.lt_s
          v128.bitselect
          local.get 9
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          i8x16.narrow_i16x8_u
          local.tee 5
          v128.store8_lane offset=2 0
          local.get 26
          local.get 5
          v128.store8_lane offset=2 1
          local.get 23
          local.get 5
          v128.store8_lane offset=2 2
          local.get 24
          local.get 5
          v128.store8_lane offset=2 3
          local.get 25
          local.get 5
          v128.store8_lane offset=2 4
          local.get 27
          local.get 5
          v128.store8_lane offset=2 5
          local.get 28
          local.get 5
          v128.store8_lane offset=2 6
          local.get 29
          local.get 5
          v128.store8_lane offset=2 7
          local.get 30
          local.get 5
          v128.store8_lane offset=2 8
          local.get 31
          local.get 5
          v128.store8_lane offset=2 9
          local.get 32
          local.get 5
          v128.store8_lane offset=2 10
          local.get 33
          local.get 5
          v128.store8_lane offset=2 11
          local.get 34
          local.get 5
          v128.store8_lane offset=2 12
          local.get 35
          local.get 5
          v128.store8_lane offset=2 13
          local.get 36
          local.get 5
          v128.store8_lane offset=2 14
          local.get 37
          local.get 5
          v128.store8_lane offset=2 15
          local.get 22
          local.get 13
          v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 6
          i32x4.add
          local.tee 5
          v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
          i32x4.add
          local.tee 6
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 5
          v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
          i32x4.lt_u
          v128.bitselect
          local.get 6
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 11
          v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 14
          i32x4.add
          local.tee 5
          v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
          i32x4.add
          local.tee 6
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 5
          v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
          i32x4.lt_u
          v128.bitselect
          local.get 6
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          local.get 12
          v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 10
          i32x4.add
          local.tee 5
          v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
          i32x4.add
          local.tee 6
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 5
          v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
          i32x4.lt_u
          v128.bitselect
          local.get 6
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 7
          v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 8
          i32x4.add
          local.tee 5
          v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
          i32x4.add
          local.tee 7
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 5
          v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
          i32x4.lt_u
          v128.bitselect
          local.get 7
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          i8x16.narrow_i16x8_u
          local.tee 5
          v128.store8_lane offset=3 0
          local.get 26
          local.get 5
          v128.store8_lane offset=3 1
          local.get 23
          local.get 5
          v128.store8_lane offset=3 2
          local.get 24
          local.get 5
          v128.store8_lane offset=3 3
          local.get 25
          local.get 5
          v128.store8_lane offset=3 4
          local.get 27
          local.get 5
          v128.store8_lane offset=3 5
          local.get 28
          local.get 5
          v128.store8_lane offset=3 6
          local.get 29
          local.get 5
          v128.store8_lane offset=3 7
          local.get 30
          local.get 5
          v128.store8_lane offset=3 8
          local.get 31
          local.get 5
          v128.store8_lane offset=3 9
          local.get 32
          local.get 5
          v128.store8_lane offset=3 10
          local.get 33
          local.get 5
          v128.store8_lane offset=3 11
          local.get 34
          local.get 5
          v128.store8_lane offset=3 12
          local.get 35
          local.get 5
          v128.store8_lane offset=3 13
          local.get 36
          local.get 5
          v128.store8_lane offset=3 14
          local.get 37
          local.get 5
          v128.store8_lane offset=3 15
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
          local.get 15
          v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
          i32x4.add
          local.set 15
          local.get 20
          i32.const 16
          i32.add
          local.tee 20
          local.get 21
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 4
        local.get 21
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 2
        local.get 21
        i32.add
        i32.load8_u
        local.set 22
        local.get 1
        local.get 21
        i32.add
        i32.load8_u
        local.set 26
        local.get 0
        local.get 21
        i32.add
        i32.load8_u
        local.set 23
        local.get 3
        local.get 21
        i32.const 2
        i32.shl
        i32.add
        local.tee 20
        i32.const 255
        i32.store8
        local.get 20
        local.get 23
        i32.const 19077
        i32.mul
        i32.const 8
        i32.shr_u
        local.tee 23
        local.get 26
        i32.const 33050
        i32.mul
        i32.const 8
        i32.shr_u
        i32.add
        local.tee 24
        i32.const 17685
        i32.sub
        local.tee 25
        i32.const 6
        i32.shr_u
        i32.const 255
        i32.const 0
        local.get 24
        i32.const 17685
        i32.ge_u
        select
        local.get 25
        i32.const 16384
        i32.lt_u
        select
        i32.store8 offset=3
        local.get 20
        local.get 22
        i32.const 26149
        i32.mul
        i32.const 8
        i32.shr_u
        local.get 23
        i32.add
        local.tee 24
        i32.const 14234
        i32.sub
        local.tee 25
        i32.const 6
        i32.shr_u
        i32.const 255
        i32.const 0
        local.get 24
        i32.const 14234
        i32.ge_u
        select
        local.get 25
        i32.const 16384
        i32.lt_u
        select
        i32.store8 offset=1
        local.get 20
        local.get 23
        local.get 26
        i32.const 6419
        i32.mul
        i32.const 8
        i32.shr_u
        local.get 22
        i32.const 13320
        i32.mul
        i32.const 8
        i32.shr_u
        i32.add
        i32.sub
        local.tee 20
        i32.const 8708
        i32.add
        local.tee 22
        i32.const 6
        i32.shr_u
        i32.const 255
        i32.const 0
        local.get 20
        i32.const -8708
        i32.ge_s
        select
        local.get 22
        i32.const 16384
        i32.lt_u
        select
        i32.store8 offset=2
        local.get 21
        i32.const 1
        i32.add
        local.tee 21
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7893
  ;; Initial table slot: 5150
  (func $fn_7893 (type 9) (param i32 i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 4
        i32.const 16
        i32.lt_u
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        local.get 4
        i32.add
        i32.lt_u
        local.get 0
        local.get 3
        local.get 4
        i32.const 3
        i32.mul
        i32.add
        local.tee 17
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 1
        local.get 17
        i32.lt_u
        local.get 3
        local.get 1
        local.get 4
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 2
        local.get 17
        i32.lt_u
        local.get 3
        local.get 2
        local.get 4
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 4
        i32.const 2147483632
        i32.and
        local.set 18
        i32.const 0
        local.set 17
        loop  ;; label = @3
          local.get 3
          local.get 17
          i32.const 3
          i32.mul
          i32.add
          local.tee 19
          local.get 1
          local.get 17
          i32.add
          v128.load align=1
          local.tee 5
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 10
          v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 0
          local.get 17
          i32.add
          v128.load align=1
          local.tee 6
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.tee 8
          i32x4.add
          local.tee 7
          v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
          i32x4.add
          local.tee 9
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 7
          v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
          i32x4.lt_u
          v128.bitselect
          local.get 9
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.get 5
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 14
          v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 6
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.tee 9
          i32x4.add
          local.tee 7
          v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
          i32x4.add
          local.tee 12
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 7
          v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
          i32x4.lt_u
          v128.bitselect
          local.get 12
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          i8x16.shuffle 0 4 8 12 16 20 24 28 0 0 0 0 0 0 0 0
          local.get 5
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 15
          v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 6
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.tee 12
          i32x4.add
          local.tee 7
          v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
          i32x4.add
          local.tee 13
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 7
          v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
          i32x4.lt_u
          v128.bitselect
          local.get 13
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.tee 7
          i32x4.extract_lane 0
          i8x16.replace_lane 8
          local.get 7
          i32x4.extract_lane 1
          i8x16.replace_lane 9
          local.get 7
          i32x4.extract_lane 2
          i8x16.replace_lane 10
          local.get 7
          i32x4.extract_lane 3
          i8x16.replace_lane 11
          local.get 5
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 16
          v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 6
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.tee 7
          i32x4.add
          local.tee 5
          v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
          i32x4.add
          local.tee 6
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 5
          v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
          i32x4.lt_u
          v128.bitselect
          local.get 6
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.tee 5
          i32x4.extract_lane 0
          i8x16.replace_lane 12
          local.get 5
          i32x4.extract_lane 1
          i8x16.replace_lane 13
          local.get 5
          i32x4.extract_lane 2
          i8x16.replace_lane 14
          local.get 5
          i32x4.extract_lane 3
          i8x16.replace_lane 15
          local.tee 13
          local.get 8
          local.get 10
          v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 2
          local.get 17
          i32.add
          v128.load align=1
          local.tee 5
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 10
          v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          i32x4.add
          i32x4.sub
          local.tee 6
          v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
          i32x4.add
          local.tee 11
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 6
          v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
          i32x4.lt_s
          v128.bitselect
          local.get 11
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.get 9
          local.get 14
          v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 5
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 14
          v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          i32x4.add
          i32x4.sub
          local.tee 6
          v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
          i32x4.add
          local.tee 11
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 6
          v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
          i32x4.lt_s
          v128.bitselect
          local.get 11
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          i8x16.shuffle 0 4 8 12 16 20 24 28 0 0 0 0 0 0 0 0
          local.get 12
          local.get 15
          v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 5
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 15
          v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          i32x4.add
          i32x4.sub
          local.tee 6
          v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
          i32x4.add
          local.tee 11
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 6
          v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
          i32x4.lt_s
          v128.bitselect
          local.get 11
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.tee 6
          i32x4.extract_lane 0
          i8x16.replace_lane 8
          local.get 6
          i32x4.extract_lane 1
          i8x16.replace_lane 9
          local.get 6
          i32x4.extract_lane 2
          i8x16.replace_lane 10
          local.get 6
          i32x4.extract_lane 3
          i8x16.replace_lane 11
          local.get 7
          local.get 16
          v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 5
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 6
          v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          i32x4.add
          i32x4.sub
          local.tee 5
          v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
          i32x4.add
          local.tee 16
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 5
          v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
          i32x4.lt_s
          v128.bitselect
          local.get 16
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.tee 5
          i32x4.extract_lane 0
          i8x16.replace_lane 12
          local.get 5
          i32x4.extract_lane 1
          i8x16.replace_lane 13
          local.get 5
          i32x4.extract_lane 2
          i8x16.replace_lane 14
          local.get 5
          i32x4.extract_lane 3
          i8x16.replace_lane 15
          local.tee 5
          i8x16.shuffle 0 11 27 0 12 28 0 13 29 0 14 30 0 15 31 0
          local.get 10
          v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 8
          i32x4.add
          local.tee 8
          v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
          i32x4.add
          local.tee 10
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 8
          v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
          i32x4.lt_u
          v128.bitselect
          local.get 10
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 14
          v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 9
          i32x4.add
          local.tee 8
          v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
          i32x4.add
          local.tee 9
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 8
          v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
          i32x4.lt_u
          v128.bitselect
          local.get 9
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          local.get 15
          v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 12
          i32x4.add
          local.tee 8
          v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
          i32x4.add
          local.tee 9
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 8
          v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
          i32x4.lt_u
          v128.bitselect
          local.get 9
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 6
          v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 7
          i32x4.add
          local.tee 6
          v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
          i32x4.add
          local.tee 7
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 6
          v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
          i32x4.lt_u
          v128.bitselect
          local.get 7
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          i8x16.narrow_i16x8_u
          local.tee 6
          i8x16.shuffle 26 1 2 27 4 5 28 7 8 29 10 11 30 13 14 31
          v128.store offset=32 align=1
          local.get 19
          local.get 13
          local.get 5
          i8x16.shuffle 21 0 6 22 0 7 23 0 8 24 0 9 25 0 10 26
          local.get 6
          i8x16.shuffle 0 21 2 3 22 5 6 23 8 9 24 11 12 25 14 15
          v128.store offset=16 align=1
          local.get 19
          local.get 13
          local.get 5
          i8x16.shuffle 0 16 0 1 17 0 2 18 0 3 19 0 4 20 0 5
          local.get 6
          i8x16.shuffle 0 1 16 3 4 17 6 7 18 9 10 19 12 13 20 15
          v128.store align=1
          local.get 17
          i32.const 16
          i32.add
          local.tee 17
          local.get 18
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 4
        local.get 18
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 1
        local.get 18
        i32.add
        i32.load8_u
        local.set 17
        local.get 3
        local.get 18
        i32.const 3
        i32.mul
        i32.add
        local.tee 19
        local.get 0
        local.get 18
        i32.add
        i32.load8_u
        i32.const 19077
        i32.mul
        i32.const 8
        i32.shr_u
        local.tee 22
        local.get 2
        local.get 18
        i32.add
        i32.load8_u
        local.tee 23
        i32.const 26149
        i32.mul
        i32.const 8
        i32.shr_u
        i32.add
        local.tee 20
        i32.const 14234
        i32.sub
        local.tee 21
        i32.const 6
        i32.shr_u
        i32.const 255
        i32.const 0
        local.get 20
        i32.const 14234
        i32.ge_u
        select
        local.get 21
        i32.const 16384
        i32.lt_u
        select
        i32.store8 offset=2
        local.get 19
        local.get 17
        i32.const 33050
        i32.mul
        i32.const 8
        i32.shr_u
        local.get 22
        i32.add
        local.tee 20
        i32.const 17685
        i32.sub
        local.tee 21
        i32.const 6
        i32.shr_u
        i32.const 255
        i32.const 0
        local.get 20
        i32.const 17685
        i32.ge_u
        select
        local.get 21
        i32.const 16384
        i32.lt_u
        select
        i32.store8
        local.get 19
        local.get 22
        local.get 17
        i32.const 6419
        i32.mul
        i32.const 8
        i32.shr_u
        local.get 23
        i32.const 13320
        i32.mul
        i32.const 8
        i32.shr_u
        i32.add
        i32.sub
        local.tee 17
        i32.const 8708
        i32.add
        local.tee 19
        i32.const 6
        i32.shr_u
        i32.const 255
        i32.const 0
        local.get 17
        i32.const -8708
        i32.ge_s
        select
        local.get 19
        i32.const 16384
        i32.lt_u
        select
        i32.store8 offset=1
        local.get 18
        i32.const 1
        i32.add
        local.tee 18
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7894
  ;; Initial table slot: 5151
  (func $fn_7894 (type 9) (param i32 i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 4
        i32.const 16
        i32.lt_u
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        local.get 4
        i32.add
        i32.lt_u
        local.get 0
        local.get 3
        local.get 4
        i32.const 3
        i32.mul
        i32.add
        local.tee 17
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 1
        local.get 17
        i32.lt_u
        local.get 3
        local.get 1
        local.get 4
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 2
        local.get 17
        i32.lt_u
        local.get 3
        local.get 2
        local.get 4
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 4
        i32.const 2147483632
        i32.and
        local.set 18
        i32.const 0
        local.set 17
        loop  ;; label = @3
          local.get 3
          local.get 17
          i32.const 3
          i32.mul
          i32.add
          local.tee 19
          local.get 2
          local.get 17
          i32.add
          v128.load align=1
          local.tee 5
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 11
          v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 0
          local.get 17
          i32.add
          v128.load align=1
          local.tee 6
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.tee 8
          i32x4.add
          local.tee 7
          v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
          i32x4.add
          local.tee 9
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 7
          v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
          i32x4.lt_u
          v128.bitselect
          local.get 9
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.get 5
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 12
          v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 6
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.tee 9
          i32x4.add
          local.tee 7
          v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
          i32x4.add
          local.tee 13
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 7
          v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
          i32x4.lt_u
          v128.bitselect
          local.get 13
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          i8x16.shuffle 0 4 8 12 16 20 24 28 0 0 0 0 0 0 0 0
          local.get 5
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 10
          v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 6
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.tee 13
          i32x4.add
          local.tee 7
          v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
          i32x4.add
          local.tee 14
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 7
          v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
          i32x4.lt_u
          v128.bitselect
          local.get 14
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.tee 7
          i32x4.extract_lane 0
          i8x16.replace_lane 8
          local.get 7
          i32x4.extract_lane 1
          i8x16.replace_lane 9
          local.get 7
          i32x4.extract_lane 2
          i8x16.replace_lane 10
          local.get 7
          i32x4.extract_lane 3
          i8x16.replace_lane 11
          local.get 5
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 15
          v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 6
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.tee 7
          i32x4.add
          local.tee 5
          v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
          i32x4.add
          local.tee 6
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 5
          v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
          i32x4.lt_u
          v128.bitselect
          local.get 6
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.tee 5
          i32x4.extract_lane 0
          i8x16.replace_lane 12
          local.get 5
          i32x4.extract_lane 1
          i8x16.replace_lane 13
          local.get 5
          i32x4.extract_lane 2
          i8x16.replace_lane 14
          local.get 5
          i32x4.extract_lane 3
          i8x16.replace_lane 15
          local.tee 14
          local.get 8
          local.get 1
          local.get 17
          i32.add
          v128.load align=1
          local.tee 5
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 16
          v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 11
          v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          i32x4.add
          i32x4.sub
          local.tee 6
          v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
          i32x4.add
          local.tee 11
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 6
          v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
          i32x4.lt_s
          v128.bitselect
          local.get 11
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.get 9
          local.get 5
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 11
          v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 12
          v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          i32x4.add
          i32x4.sub
          local.tee 6
          v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
          i32x4.add
          local.tee 12
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 6
          v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
          i32x4.lt_s
          v128.bitselect
          local.get 12
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          i8x16.shuffle 0 4 8 12 16 20 24 28 0 0 0 0 0 0 0 0
          local.get 13
          local.get 5
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 12
          v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 10
          v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          i32x4.add
          i32x4.sub
          local.tee 6
          v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
          i32x4.add
          local.tee 10
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 6
          v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
          i32x4.lt_s
          v128.bitselect
          local.get 10
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.tee 6
          i32x4.extract_lane 0
          i8x16.replace_lane 8
          local.get 6
          i32x4.extract_lane 1
          i8x16.replace_lane 9
          local.get 6
          i32x4.extract_lane 2
          i8x16.replace_lane 10
          local.get 6
          i32x4.extract_lane 3
          i8x16.replace_lane 11
          local.get 7
          local.get 5
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 6
          v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 15
          v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          i32x4.add
          i32x4.sub
          local.tee 5
          v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
          i32x4.add
          local.tee 10
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 5
          v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
          i32x4.lt_s
          v128.bitselect
          local.get 10
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.tee 5
          i32x4.extract_lane 0
          i8x16.replace_lane 12
          local.get 5
          i32x4.extract_lane 1
          i8x16.replace_lane 13
          local.get 5
          i32x4.extract_lane 2
          i8x16.replace_lane 14
          local.get 5
          i32x4.extract_lane 3
          i8x16.replace_lane 15
          local.tee 5
          i8x16.shuffle 0 11 27 0 12 28 0 13 29 0 14 30 0 15 31 0
          local.get 16
          v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 8
          i32x4.add
          local.tee 8
          v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
          i32x4.add
          local.tee 10
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 8
          v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
          i32x4.lt_u
          v128.bitselect
          local.get 10
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 11
          v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 9
          i32x4.add
          local.tee 8
          v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
          i32x4.add
          local.tee 9
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 8
          v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
          i32x4.lt_u
          v128.bitselect
          local.get 9
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          local.get 12
          v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 13
          i32x4.add
          local.tee 8
          v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
          i32x4.add
          local.tee 9
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 8
          v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
          i32x4.lt_u
          v128.bitselect
          local.get 9
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 6
          v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 7
          i32x4.add
          local.tee 6
          v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
          i32x4.add
          local.tee 7
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 6
          v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
          i32x4.lt_u
          v128.bitselect
          local.get 7
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          i8x16.narrow_i16x8_u
          local.tee 6
          i8x16.shuffle 26 1 2 27 4 5 28 7 8 29 10 11 30 13 14 31
          v128.store offset=32 align=1
          local.get 19
          local.get 14
          local.get 5
          i8x16.shuffle 21 0 6 22 0 7 23 0 8 24 0 9 25 0 10 26
          local.get 6
          i8x16.shuffle 0 21 2 3 22 5 6 23 8 9 24 11 12 25 14 15
          v128.store offset=16 align=1
          local.get 19
          local.get 14
          local.get 5
          i8x16.shuffle 0 16 0 1 17 0 2 18 0 3 19 0 4 20 0 5
          local.get 6
          i8x16.shuffle 0 1 16 3 4 17 6 7 18 9 10 19 12 13 20 15
          v128.store align=1
          local.get 17
          i32.const 16
          i32.add
          local.tee 17
          local.get 18
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 4
        local.get 18
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 2
        local.get 18
        i32.add
        i32.load8_u
        local.set 17
        local.get 3
        local.get 18
        i32.const 3
        i32.mul
        i32.add
        local.tee 19
        local.get 0
        local.get 18
        i32.add
        i32.load8_u
        i32.const 19077
        i32.mul
        i32.const 8
        i32.shr_u
        local.tee 22
        local.get 1
        local.get 18
        i32.add
        i32.load8_u
        local.tee 23
        i32.const 33050
        i32.mul
        i32.const 8
        i32.shr_u
        i32.add
        local.tee 20
        i32.const 17685
        i32.sub
        local.tee 21
        i32.const 6
        i32.shr_u
        i32.const 255
        i32.const 0
        local.get 20
        i32.const 17685
        i32.ge_u
        select
        local.get 21
        i32.const 16384
        i32.lt_u
        select
        i32.store8 offset=2
        local.get 19
        local.get 17
        i32.const 26149
        i32.mul
        i32.const 8
        i32.shr_u
        local.get 22
        i32.add
        local.tee 20
        i32.const 14234
        i32.sub
        local.tee 21
        i32.const 6
        i32.shr_u
        i32.const 255
        i32.const 0
        local.get 20
        i32.const 14234
        i32.ge_u
        select
        local.get 21
        i32.const 16384
        i32.lt_u
        select
        i32.store8
        local.get 19
        local.get 22
        local.get 23
        i32.const 6419
        i32.mul
        i32.const 8
        i32.shr_u
        local.get 17
        i32.const 13320
        i32.mul
        i32.const 8
        i32.shr_u
        i32.add
        i32.sub
        local.tee 17
        i32.const 8708
        i32.add
        local.tee 19
        i32.const 6
        i32.shr_u
        i32.const 255
        i32.const 0
        local.get 17
        i32.const -8708
        i32.ge_s
        select
        local.get 19
        i32.const 16384
        i32.lt_u
        select
        i32.store8 offset=1
        local.get 18
        i32.const 1
        i32.add
        local.tee 18
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7895
  ;; Initial table slot: 5145
  (func $fn_7895 (type 9) (param i32 i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 4
        i32.const 16
        i32.lt_u
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        local.get 4
        i32.add
        i32.lt_u
        local.get 0
        local.get 3
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        local.tee 17
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 1
        local.get 17
        i32.lt_u
        local.get 3
        local.get 1
        local.get 4
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 2
        local.get 17
        i32.lt_u
        local.get 3
        local.get 2
        local.get 4
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 4
        i32.const 2147483632
        i32.and
        local.set 18
        i32.const 0
        local.set 17
        loop  ;; label = @3
          local.get 3
          local.get 17
          i32.const 2
          i32.shl
          i32.add
          local.tee 19
          v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
          local.get 1
          local.get 17
          i32.add
          v128.load align=1
          local.tee 7
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 10
          v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 0
          local.get 17
          i32.add
          v128.load align=1
          local.tee 6
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.tee 8
          i32x4.add
          local.tee 5
          v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
          i32x4.add
          local.tee 9
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 5
          v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
          i32x4.lt_u
          v128.bitselect
          local.get 9
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.get 7
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 14
          v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 6
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.tee 9
          i32x4.add
          local.tee 5
          v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
          i32x4.add
          local.tee 12
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 5
          v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
          i32x4.lt_u
          v128.bitselect
          local.get 12
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          i8x16.shuffle 0 4 8 12 16 20 24 28 0 0 0 0 0 0 0 0
          local.get 7
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 15
          v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 6
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.tee 12
          i32x4.add
          local.tee 5
          v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
          i32x4.add
          local.tee 13
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 5
          v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
          i32x4.lt_u
          v128.bitselect
          local.get 13
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.tee 5
          i32x4.extract_lane 0
          i8x16.replace_lane 8
          local.get 5
          i32x4.extract_lane 1
          i8x16.replace_lane 9
          local.get 5
          i32x4.extract_lane 2
          i8x16.replace_lane 10
          local.get 5
          i32x4.extract_lane 3
          i8x16.replace_lane 11
          local.get 7
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 16
          v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 6
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.tee 13
          i32x4.add
          local.tee 7
          v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
          i32x4.add
          local.tee 6
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 7
          v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
          i32x4.lt_u
          v128.bitselect
          local.get 6
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.tee 7
          i32x4.extract_lane 0
          i8x16.replace_lane 12
          local.get 7
          i32x4.extract_lane 1
          i8x16.replace_lane 13
          local.get 7
          i32x4.extract_lane 2
          i8x16.replace_lane 14
          local.get 7
          i32x4.extract_lane 3
          i8x16.replace_lane 15
          local.tee 7
          i8x16.shuffle 28 0 0 12 29 0 0 13 30 0 0 14 31 0 0 15
          local.get 8
          local.get 10
          v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 2
          local.get 17
          i32.add
          v128.load align=1
          local.tee 6
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 10
          v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          i32x4.add
          i32x4.sub
          local.tee 5
          v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
          i32x4.add
          local.tee 11
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 5
          v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
          i32x4.lt_s
          v128.bitselect
          local.get 11
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.get 9
          local.get 14
          v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 6
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 14
          v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          i32x4.add
          i32x4.sub
          local.tee 5
          v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
          i32x4.add
          local.tee 11
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 5
          v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
          i32x4.lt_s
          v128.bitselect
          local.get 11
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          i8x16.shuffle 0 4 8 12 16 20 24 28 0 0 0 0 0 0 0 0
          local.get 12
          local.get 15
          v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 6
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 15
          v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          i32x4.add
          i32x4.sub
          local.tee 5
          v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
          i32x4.add
          local.tee 11
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 5
          v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
          i32x4.lt_s
          v128.bitselect
          local.get 11
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.tee 5
          i32x4.extract_lane 0
          i8x16.replace_lane 8
          local.get 5
          i32x4.extract_lane 1
          i8x16.replace_lane 9
          local.get 5
          i32x4.extract_lane 2
          i8x16.replace_lane 10
          local.get 5
          i32x4.extract_lane 3
          i8x16.replace_lane 11
          local.get 13
          local.get 16
          v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 6
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 5
          v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          i32x4.add
          i32x4.sub
          local.tee 6
          v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
          i32x4.add
          local.tee 16
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 6
          v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
          i32x4.lt_s
          v128.bitselect
          local.get 16
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.tee 6
          i32x4.extract_lane 0
          i8x16.replace_lane 12
          local.get 6
          i32x4.extract_lane 1
          i8x16.replace_lane 13
          local.get 6
          i32x4.extract_lane 2
          i8x16.replace_lane 14
          local.get 6
          i32x4.extract_lane 3
          i8x16.replace_lane 15
          local.tee 6
          local.get 10
          v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 8
          i32x4.add
          local.tee 8
          v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
          i32x4.add
          local.tee 10
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 8
          v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
          i32x4.lt_u
          v128.bitselect
          local.get 10
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 14
          v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 9
          i32x4.add
          local.tee 8
          v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
          i32x4.add
          local.tee 9
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 8
          v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
          i32x4.lt_u
          v128.bitselect
          local.get 9
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          local.get 15
          v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 12
          i32x4.add
          local.tee 8
          v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
          i32x4.add
          local.tee 9
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 8
          v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
          i32x4.lt_u
          v128.bitselect
          local.get 9
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 5
          v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 13
          i32x4.add
          local.tee 5
          v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
          i32x4.add
          local.tee 8
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 5
          v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
          i32x4.lt_u
          v128.bitselect
          local.get 8
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          i8x16.narrow_i16x8_u
          local.tee 5
          i8x16.shuffle 0 12 28 0 0 13 29 0 0 14 30 0 0 15 31 0
          i8x16.shuffle 0 17 18 3 4 21 22 7 8 25 26 11 12 29 30 15
          v128.store offset=48 align=1
          local.get 19
          v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
          local.get 7
          i8x16.shuffle 24 0 0 8 25 0 0 9 26 0 0 10 27 0 0 11
          local.get 6
          local.get 5
          i8x16.shuffle 0 8 24 0 0 9 25 0 0 10 26 0 0 11 27 0
          i8x16.shuffle 0 17 18 3 4 21 22 7 8 25 26 11 12 29 30 15
          v128.store offset=32 align=1
          local.get 19
          v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
          local.get 7
          i8x16.shuffle 20 0 0 4 21 0 0 5 22 0 0 6 23 0 0 7
          local.get 6
          local.get 5
          i8x16.shuffle 0 4 20 0 0 5 21 0 0 6 22 0 0 7 23 0
          i8x16.shuffle 0 17 18 3 4 21 22 7 8 25 26 11 12 29 30 15
          v128.store offset=16 align=1
          local.get 19
          v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
          local.get 7
          i8x16.shuffle 16 0 0 0 17 0 0 1 18 0 0 2 19 0 0 3
          local.get 6
          local.get 5
          i8x16.shuffle 0 0 16 0 0 1 17 0 0 2 18 0 0 3 19 0
          i8x16.shuffle 0 17 18 3 4 21 22 7 8 25 26 11 12 29 30 15
          v128.store align=1
          local.get 17
          i32.const 16
          i32.add
          local.tee 17
          local.get 18
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 4
        local.get 18
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 1
        local.get 18
        i32.add
        i32.load8_u
        local.set 19
        local.get 2
        local.get 18
        i32.add
        i32.load8_u
        local.set 23
        local.get 0
        local.get 18
        i32.add
        i32.load8_u
        local.set 20
        local.get 3
        local.get 18
        i32.const 2
        i32.shl
        i32.add
        local.tee 17
        i32.const 255
        i32.store8 offset=3
        local.get 17
        local.get 20
        i32.const 19077
        i32.mul
        i32.const 8
        i32.shr_u
        local.tee 20
        local.get 23
        i32.const 26149
        i32.mul
        i32.const 8
        i32.shr_u
        i32.add
        local.tee 21
        i32.const 14234
        i32.sub
        local.tee 22
        i32.const 6
        i32.shr_u
        i32.const 255
        i32.const 0
        local.get 21
        i32.const 14234
        i32.ge_u
        select
        local.get 22
        i32.const 16384
        i32.lt_u
        select
        i32.store8 offset=2
        local.get 17
        local.get 19
        i32.const 33050
        i32.mul
        i32.const 8
        i32.shr_u
        local.get 20
        i32.add
        local.tee 21
        i32.const 17685
        i32.sub
        local.tee 22
        i32.const 6
        i32.shr_u
        i32.const 255
        i32.const 0
        local.get 21
        i32.const 17685
        i32.ge_u
        select
        local.get 22
        i32.const 16384
        i32.lt_u
        select
        i32.store8
        local.get 17
        local.get 20
        local.get 19
        i32.const 6419
        i32.mul
        i32.const 8
        i32.shr_u
        local.get 23
        i32.const 13320
        i32.mul
        i32.const 8
        i32.shr_u
        i32.add
        i32.sub
        local.tee 17
        i32.const 8708
        i32.add
        local.tee 19
        i32.const 6
        i32.shr_u
        i32.const 255
        i32.const 0
        local.get 17
        i32.const -8708
        i32.ge_s
        select
        local.get 19
        i32.const 16384
        i32.lt_u
        select
        i32.store8 offset=1
        local.get 18
        i32.const 1
        i32.add
        local.tee 18
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7896
  ;; Initial table slot: 5146
  (func $fn_7896 (type 9) (param i32 i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 4
        i32.const 16
        i32.lt_u
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        local.get 4
        i32.add
        i32.lt_u
        local.get 0
        local.get 3
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        local.tee 17
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 1
        local.get 17
        i32.lt_u
        local.get 3
        local.get 1
        local.get 4
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 2
        local.get 17
        i32.lt_u
        local.get 3
        local.get 2
        local.get 4
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 4
        i32.const 2147483632
        i32.and
        local.set 18
        i32.const 0
        local.set 17
        loop  ;; label = @3
          local.get 3
          local.get 17
          i32.const 2
          i32.shl
          i32.add
          local.tee 19
          v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
          local.get 2
          local.get 17
          i32.add
          v128.load align=1
          local.tee 7
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 11
          v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 0
          local.get 17
          i32.add
          v128.load align=1
          local.tee 6
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.tee 8
          i32x4.add
          local.tee 5
          v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
          i32x4.add
          local.tee 9
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 5
          v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
          i32x4.lt_u
          v128.bitselect
          local.get 9
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.get 7
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 12
          v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 6
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.tee 9
          i32x4.add
          local.tee 5
          v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
          i32x4.add
          local.tee 13
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 5
          v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
          i32x4.lt_u
          v128.bitselect
          local.get 13
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          i8x16.shuffle 0 4 8 12 16 20 24 28 0 0 0 0 0 0 0 0
          local.get 7
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 10
          v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 6
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.tee 13
          i32x4.add
          local.tee 5
          v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
          i32x4.add
          local.tee 14
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 5
          v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
          i32x4.lt_u
          v128.bitselect
          local.get 14
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.tee 5
          i32x4.extract_lane 0
          i8x16.replace_lane 8
          local.get 5
          i32x4.extract_lane 1
          i8x16.replace_lane 9
          local.get 5
          i32x4.extract_lane 2
          i8x16.replace_lane 10
          local.get 5
          i32x4.extract_lane 3
          i8x16.replace_lane 11
          local.get 7
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 15
          v128.const i32x4 0x00006625 0x00006625 0x00006625 0x00006625
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 6
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00004a85 0x00004a85 0x00004a85 0x00004a85
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.tee 14
          i32x4.add
          local.tee 7
          v128.const i32x4 0xffffc866 0xffffc866 0xffffc866 0xffffc866
          i32x4.add
          local.tee 6
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 7
          v128.const i32x4 0x0000379a 0x0000379a 0x0000379a 0x0000379a
          i32x4.lt_u
          v128.bitselect
          local.get 6
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.tee 7
          i32x4.extract_lane 0
          i8x16.replace_lane 12
          local.get 7
          i32x4.extract_lane 1
          i8x16.replace_lane 13
          local.get 7
          i32x4.extract_lane 2
          i8x16.replace_lane 14
          local.get 7
          i32x4.extract_lane 3
          i8x16.replace_lane 15
          local.tee 7
          i8x16.shuffle 28 0 0 12 29 0 0 13 30 0 0 14 31 0 0 15
          local.get 8
          local.get 1
          local.get 17
          i32.add
          v128.load align=1
          local.tee 6
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 16
          v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 11
          v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          i32x4.add
          i32x4.sub
          local.tee 5
          v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
          i32x4.add
          local.tee 11
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 5
          v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
          i32x4.lt_s
          v128.bitselect
          local.get 11
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.get 9
          local.get 6
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 11
          v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 12
          v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          i32x4.add
          i32x4.sub
          local.tee 5
          v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
          i32x4.add
          local.tee 12
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 5
          v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
          i32x4.lt_s
          v128.bitselect
          local.get 12
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          i8x16.shuffle 0 4 8 12 16 20 24 28 0 0 0 0 0 0 0 0
          local.get 13
          local.get 6
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 12
          v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 10
          v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          i32x4.add
          i32x4.sub
          local.tee 5
          v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
          i32x4.add
          local.tee 10
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 5
          v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
          i32x4.lt_s
          v128.bitselect
          local.get 10
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.tee 5
          i32x4.extract_lane 0
          i8x16.replace_lane 8
          local.get 5
          i32x4.extract_lane 1
          i8x16.replace_lane 9
          local.get 5
          i32x4.extract_lane 2
          i8x16.replace_lane 10
          local.get 5
          i32x4.extract_lane 3
          i8x16.replace_lane 11
          local.get 14
          local.get 6
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 5
          v128.const i32x4 0x00001913 0x00001913 0x00001913 0x00001913
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 15
          v128.const i32x4 0x00003408 0x00003408 0x00003408 0x00003408
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          i32x4.add
          i32x4.sub
          local.tee 6
          v128.const i32x4 0x00002204 0x00002204 0x00002204 0x00002204
          i32x4.add
          local.tee 10
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 6
          v128.const i32x4 0xffffddfc 0xffffddfc 0xffffddfc 0xffffddfc
          i32x4.lt_s
          v128.bitselect
          local.get 10
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          local.tee 6
          i32x4.extract_lane 0
          i8x16.replace_lane 12
          local.get 6
          i32x4.extract_lane 1
          i8x16.replace_lane 13
          local.get 6
          i32x4.extract_lane 2
          i8x16.replace_lane 14
          local.get 6
          i32x4.extract_lane 3
          i8x16.replace_lane 15
          local.tee 6
          local.get 16
          v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 8
          i32x4.add
          local.tee 8
          v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
          i32x4.add
          local.tee 10
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 8
          v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
          i32x4.lt_u
          v128.bitselect
          local.get 10
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 11
          v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 9
          i32x4.add
          local.tee 8
          v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
          i32x4.add
          local.tee 9
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 8
          v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
          i32x4.lt_u
          v128.bitselect
          local.get 9
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          local.get 12
          v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 13
          i32x4.add
          local.tee 8
          v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
          i32x4.add
          local.tee 9
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 8
          v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
          i32x4.lt_u
          v128.bitselect
          local.get 9
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 5
          v128.const i32x4 0x0000811a 0x0000811a 0x0000811a 0x0000811a
          i32x4.mul
          i32.const 8
          i32x4.shr_u
          local.get 14
          i32x4.add
          local.tee 5
          v128.const i32x4 0xffffbaeb 0xffffbaeb 0xffffbaeb 0xffffbaeb
          i32x4.add
          local.tee 8
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.get 5
          v128.const i32x4 0x00004515 0x00004515 0x00004515 0x00004515
          i32x4.lt_u
          v128.bitselect
          local.get 8
          v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
          i32x4.lt_u
          v128.bitselect
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          i8x16.narrow_i16x8_u
          local.tee 5
          i8x16.shuffle 0 12 28 0 0 13 29 0 0 14 30 0 0 15 31 0
          i8x16.shuffle 0 17 18 3 4 21 22 7 8 25 26 11 12 29 30 15
          v128.store offset=48 align=1
          local.get 19
          v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
          local.get 7
          i8x16.shuffle 24 0 0 8 25 0 0 9 26 0 0 10 27 0 0 11
          local.get 6
          local.get 5
          i8x16.shuffle 0 8 24 0 0 9 25 0 0 10 26 0 0 11 27 0
          i8x16.shuffle 0 17 18 3 4 21 22 7 8 25 26 11 12 29 30 15
          v128.store offset=32 align=1
          local.get 19
          v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
          local.get 7
          i8x16.shuffle 20 0 0 4 21 0 0 5 22 0 0 6 23 0 0 7
          local.get 6
          local.get 5
          i8x16.shuffle 0 4 20 0 0 5 21 0 0 6 22 0 0 7 23 0
          i8x16.shuffle 0 17 18 3 4 21 22 7 8 25 26 11 12 29 30 15
          v128.store offset=16 align=1
          local.get 19
          v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
          local.get 7
          i8x16.shuffle 16 0 0 0 17 0 0 1 18 0 0 2 19 0 0 3
          local.get 6
          local.get 5
          i8x16.shuffle 0 0 16 0 0 1 17 0 0 2 18 0 0 3 19 0
          i8x16.shuffle 0 17 18 3 4 21 22 7 8 25 26 11 12 29 30 15
          v128.store align=1
          local.get 17
          i32.const 16
          i32.add
          local.tee 17
          local.get 18
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 4
        local.get 18
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 2
        local.get 18
        i32.add
        i32.load8_u
        local.set 19
        local.get 1
        local.get 18
        i32.add
        i32.load8_u
        local.set 23
        local.get 0
        local.get 18
        i32.add
        i32.load8_u
        local.set 20
        local.get 3
        local.get 18
        i32.const 2
        i32.shl
        i32.add
        local.tee 17
        i32.const 255
        i32.store8 offset=3
        local.get 17
        local.get 20
        i32.const 19077
        i32.mul
        i32.const 8
        i32.shr_u
        local.tee 20
        local.get 23
        i32.const 33050
        i32.mul
        i32.const 8
        i32.shr_u
        i32.add
        local.tee 21
        i32.const 17685
        i32.sub
        local.tee 22
        i32.const 6
        i32.shr_u
        i32.const 255
        i32.const 0
        local.get 21
        i32.const 17685
        i32.ge_u
        select
        local.get 22
        i32.const 16384
        i32.lt_u
        select
        i32.store8 offset=2
        local.get 17
        local.get 19
        i32.const 26149
        i32.mul
        i32.const 8
        i32.shr_u
        local.get 20
        i32.add
        local.tee 21
        i32.const 14234
        i32.sub
        local.tee 22
        i32.const 6
        i32.shr_u
        i32.const 255
        i32.const 0
        local.get 21
        i32.const 14234
        i32.ge_u
        select
        local.get 22
        i32.const 16384
        i32.lt_u
        select
        i32.store8
        local.get 17
        local.get 20
        local.get 23
        i32.const 6419
        i32.mul
        i32.const 8
        i32.shr_u
        local.get 19
        i32.const 13320
        i32.mul
        i32.const 8
        i32.shr_u
        i32.add
        i32.sub
        local.tee 17
        i32.const 8708
        i32.add
        local.tee 19
        i32.const 6
        i32.shr_u
        i32.const 255
        i32.const 0
        local.get 17
        i32.const -8708
        i32.ge_s
        select
        local.get 19
        i32.const 16384
        i32.lt_u
        select
        i32.store8 offset=1
        local.get 18
        i32.const 1
        i32.add
        local.tee 18
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7897
  ;; Public source: portable::xy_to_radius(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 298
  (func $fn_7897 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 4
    f32x4.mul
    local.get 5
    local.get 5
    f32x4.mul
    f32x4.add
    f32x4.sqrt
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
  ;; Function 7898
  ;; Initial table slot: 5144
  (func $fn_7898 (type 21) (param i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 6
    local.get 0
    i32.load8_u
    i32.const 19077
    i32.mul
    i32.const 8
    i32.shr_u
    local.tee 14
    local.get 4
    i32.load8_u
    local.get 5
    i32.load8_u
    i32.const 16
    i32.shl
    i32.or
    local.tee 11
    local.get 2
    i32.load8_u
    local.get 3
    i32.load8_u
    i32.const 16
    i32.shl
    i32.or
    local.tee 10
    i32.const 3
    i32.mul
    i32.add
    i32.const 131074
    i32.add
    local.tee 9
    i32.const 18
    i32.shr_u
    local.tee 15
    i32.const 26149
    i32.mul
    i32.const 8
    i32.shr_u
    i32.add
    local.tee 12
    i32.const 14234
    i32.sub
    local.tee 13
    i32.const 6
    i32.shr_u
    i32.const 255
    i32.const 0
    local.get 12
    i32.const 14234
    i32.ge_u
    select
    local.get 13
    i32.const 16384
    i32.lt_u
    select
    i32.store8
    local.get 6
    local.get 9
    i32.const 2
    i32.shr_u
    i32.const 255
    i32.and
    local.tee 9
    i32.const 33050
    i32.mul
    i32.const 8
    i32.shr_u
    local.get 14
    i32.add
    local.tee 12
    i32.const 17685
    i32.sub
    local.tee 13
    i32.const 6
    i32.shr_u
    i32.const 255
    i32.const 0
    local.get 12
    i32.const 17685
    i32.ge_u
    select
    local.get 13
    i32.const 16384
    i32.lt_u
    select
    i32.store8 offset=2
    local.get 6
    local.get 14
    local.get 15
    i32.const 13320
    i32.mul
    i32.const 8
    i32.shr_u
    local.get 9
    i32.const 6419
    i32.mul
    i32.const 8
    i32.shr_u
    i32.add
    i32.sub
    local.tee 12
    i32.const 8708
    i32.add
    local.tee 13
    i32.const 6
    i32.shr_u
    i32.const 255
    i32.const 0
    local.get 12
    i32.const -8708
    i32.ge_s
    select
    local.get 13
    i32.const 16384
    i32.lt_u
    select
    i32.store8 offset=1
    i32.const 1
    local.set 16
    local.get 8
    i32.const 1
    i32.sub
    local.tee 21
    i32.const 1
    i32.shr_s
    local.set 22
    local.get 1
    if  ;; label = @1
      local.get 7
      local.get 1
      i32.load8_u
      i32.const 19077
      i32.mul
      i32.const 8
      i32.shr_u
      local.tee 14
      local.get 10
      local.get 11
      i32.const 3
      i32.mul
      i32.add
      i32.const 131074
      i32.add
      local.tee 9
      i32.const 18
      i32.shr_u
      local.tee 15
      i32.const 26149
      i32.mul
      i32.const 8
      i32.shr_u
      i32.add
      local.tee 12
      i32.const 14234
      i32.sub
      local.tee 13
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 12
      i32.const 14234
      i32.ge_u
      select
      local.get 13
      i32.const 16384
      i32.lt_u
      select
      i32.store8
      local.get 7
      local.get 14
      local.get 9
      i32.const 2
      i32.shr_u
      i32.const 255
      i32.and
      local.tee 9
      i32.const 33050
      i32.mul
      i32.const 8
      i32.shr_u
      i32.add
      local.tee 12
      i32.const 17685
      i32.sub
      local.tee 13
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 12
      i32.const 17685
      i32.ge_u
      select
      local.get 13
      i32.const 16384
      i32.lt_u
      select
      i32.store8 offset=2
      local.get 7
      local.get 14
      local.get 9
      i32.const 6419
      i32.mul
      i32.const 8
      i32.shr_u
      local.get 15
      i32.const 13320
      i32.mul
      i32.const 8
      i32.shr_u
      i32.add
      i32.sub
      local.tee 12
      i32.const 8708
      i32.add
      local.tee 13
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 12
      i32.const -8708
      i32.ge_s
      select
      local.get 13
      i32.const 16384
      i32.lt_u
      select
      i32.store8 offset=1
    end
    block  ;; label = @1
      local.get 22
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 11
        local.set 12
        local.get 10
        local.set 13
        br 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 6
        local.get 16
        i32.const 1
        i32.shl
        local.tee 23
        i32.const 1
        i32.sub
        local.tee 24
        i32.const 3
        i32.mul
        local.tee 26
        i32.add
        local.tee 18
        local.get 0
        local.get 24
        i32.add
        i32.load8_u
        i32.const 19077
        i32.mul
        i32.const 8
        i32.shr_u
        local.tee 19
        local.get 4
        local.get 16
        i32.add
        i32.load8_u
        local.get 5
        local.get 16
        i32.add
        i32.load8_u
        i32.const 16
        i32.shl
        i32.or
        local.tee 12
        local.get 2
        local.get 16
        i32.add
        i32.load8_u
        local.get 3
        local.get 16
        i32.add
        i32.load8_u
        i32.const 16
        i32.shl
        i32.or
        local.tee 13
        local.get 10
        local.get 11
        i32.add
        i32.add
        i32.add
        i32.const 524296
        i32.add
        local.tee 20
        local.get 11
        local.get 13
        i32.add
        i32.const 1
        i32.shl
        i32.add
        i32.const 3
        i32.shr_u
        local.tee 27
        local.get 10
        i32.add
        local.tee 14
        i32.const 17
        i32.shr_u
        local.tee 17
        i32.const 26149
        i32.mul
        i32.const 8
        i32.shr_u
        i32.add
        local.tee 15
        i32.const 14234
        i32.sub
        local.tee 9
        i32.const 6
        i32.shr_u
        i32.const 255
        i32.const 0
        local.get 15
        i32.const 14234
        i32.ge_u
        select
        local.get 9
        i32.const 16384
        i32.lt_u
        select
        i32.store8
        local.get 18
        local.get 14
        i32.const 1
        i32.shr_u
        i32.const 255
        i32.and
        local.tee 14
        i32.const 33050
        i32.mul
        i32.const 8
        i32.shr_u
        local.get 19
        i32.add
        local.tee 15
        i32.const 17685
        i32.sub
        local.tee 9
        i32.const 6
        i32.shr_u
        i32.const 255
        i32.const 0
        local.get 15
        i32.const 17685
        i32.ge_u
        select
        local.get 9
        i32.const 16384
        i32.lt_u
        select
        i32.store8 offset=2
        local.get 18
        local.get 19
        local.get 17
        i32.const 13320
        i32.mul
        i32.const 8
        i32.shr_u
        local.get 14
        i32.const 6419
        i32.mul
        i32.const 8
        i32.shr_u
        i32.add
        i32.sub
        local.tee 15
        i32.const 8708
        i32.add
        local.tee 9
        i32.const 6
        i32.shr_u
        i32.const 255
        i32.const 0
        local.get 15
        i32.const -8708
        i32.ge_s
        select
        local.get 9
        i32.const 16384
        i32.lt_u
        select
        i32.store8 offset=1
        local.get 6
        local.get 16
        i32.const 6
        i32.mul
        local.tee 19
        i32.add
        local.tee 25
        local.get 0
        local.get 23
        i32.add
        i32.load8_u
        i32.const 19077
        i32.mul
        i32.const 8
        i32.shr_u
        local.tee 18
        local.get 20
        local.get 10
        local.get 12
        i32.add
        i32.const 1
        i32.shl
        i32.add
        i32.const 3
        i32.shr_u
        local.tee 17
        local.get 13
        i32.add
        local.tee 15
        i32.const 1
        i32.shr_u
        i32.const 255
        i32.and
        local.tee 14
        i32.const 33050
        i32.mul
        i32.const 8
        i32.shr_u
        i32.add
        local.tee 9
        i32.const 17685
        i32.sub
        local.tee 10
        i32.const 6
        i32.shr_u
        i32.const 255
        i32.const 0
        local.get 9
        i32.const 17685
        i32.ge_u
        select
        local.get 10
        i32.const 16384
        i32.lt_u
        select
        i32.store8 offset=2
        local.get 25
        local.get 18
        local.get 15
        i32.const 17
        i32.shr_u
        local.tee 15
        i32.const 13320
        i32.mul
        i32.const 8
        i32.shr_u
        local.get 14
        i32.const 6419
        i32.mul
        i32.const 8
        i32.shr_u
        i32.add
        i32.sub
        local.tee 9
        i32.const 8708
        i32.add
        local.tee 10
        i32.const 6
        i32.shr_u
        i32.const 255
        i32.const 0
        local.get 9
        i32.const -8708
        i32.ge_s
        select
        local.get 10
        i32.const 16384
        i32.lt_u
        select
        i32.store8 offset=1
        local.get 25
        local.get 15
        i32.const 26149
        i32.mul
        i32.const 8
        i32.shr_u
        local.get 18
        i32.add
        local.tee 9
        i32.const 14234
        i32.sub
        local.tee 10
        i32.const 6
        i32.shr_u
        i32.const 255
        i32.const 0
        local.get 9
        i32.const 14234
        i32.ge_u
        select
        local.get 10
        i32.const 16384
        i32.lt_u
        select
        i32.store8
        local.get 1
        if  ;; label = @3
          local.get 7
          local.get 26
          i32.add
          local.tee 20
          local.get 1
          local.get 24
          i32.add
          i32.load8_u
          i32.const 19077
          i32.mul
          i32.const 8
          i32.shr_u
          local.tee 14
          local.get 11
          local.get 17
          i32.add
          local.tee 9
          i32.const 17
          i32.shr_u
          local.tee 15
          i32.const 26149
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          local.tee 11
          i32.const 14234
          i32.sub
          local.tee 10
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 11
          i32.const 14234
          i32.ge_u
          select
          local.get 10
          i32.const 16384
          i32.lt_u
          select
          i32.store8
          local.get 20
          local.get 14
          local.get 9
          i32.const 1
          i32.shr_u
          i32.const 255
          i32.and
          local.tee 9
          i32.const 33050
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          local.tee 11
          i32.const 17685
          i32.sub
          local.tee 10
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 11
          i32.const 17685
          i32.ge_u
          select
          local.get 10
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=2
          local.get 20
          local.get 14
          local.get 9
          i32.const 6419
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 15
          i32.const 13320
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          i32.sub
          local.tee 11
          i32.const 8708
          i32.add
          local.tee 10
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 11
          i32.const -8708
          i32.ge_s
          select
          local.get 10
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=1
          local.get 7
          local.get 19
          i32.add
          local.tee 17
          local.get 1
          local.get 23
          i32.add
          i32.load8_u
          i32.const 19077
          i32.mul
          i32.const 8
          i32.shr_u
          local.tee 14
          local.get 12
          local.get 27
          i32.add
          local.tee 15
          i32.const 1
          i32.shr_u
          i32.const 255
          i32.and
          local.tee 9
          i32.const 33050
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          local.tee 11
          i32.const 17685
          i32.sub
          local.tee 10
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 11
          i32.const 17685
          i32.ge_u
          select
          local.get 10
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=2
          local.get 17
          local.get 14
          local.get 9
          i32.const 6419
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 15
          i32.const 17
          i32.shr_u
          local.tee 9
          i32.const 13320
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          i32.sub
          local.tee 11
          i32.const 8708
          i32.add
          local.tee 10
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 11
          i32.const -8708
          i32.ge_s
          select
          local.get 10
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=1
          local.get 17
          local.get 14
          local.get 9
          i32.const 26149
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          local.tee 11
          i32.const 14234
          i32.sub
          local.tee 10
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 11
          i32.const 14234
          i32.ge_u
          select
          local.get 10
          i32.const 16384
          i32.lt_u
          select
          i32.store8
        end
        local.get 16
        local.get 22
        i32.ne
        local.get 16
        i32.const 1
        i32.add
        local.set 16
        local.get 13
        local.set 10
        local.get 12
        local.set 11
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 8
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 6
      local.get 21
      i32.const 3
      i32.mul
      local.tee 5
      i32.add
      local.tee 8
      local.get 0
      local.get 21
      i32.add
      i32.load8_u
      i32.const 19077
      i32.mul
      i32.const 8
      i32.shr_u
      local.tee 6
      local.get 12
      local.get 13
      i32.const 3
      i32.mul
      i32.add
      i32.const 131074
      i32.add
      local.tee 3
      i32.const 18
      i32.shr_u
      local.tee 4
      i32.const 26149
      i32.mul
      i32.const 8
      i32.shr_u
      i32.add
      local.tee 2
      i32.const 14234
      i32.sub
      local.tee 0
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 2
      i32.const 14234
      i32.ge_u
      select
      local.get 0
      i32.const 16384
      i32.lt_u
      select
      i32.store8
      local.get 8
      local.get 6
      local.get 3
      i32.const 2
      i32.shr_u
      i32.const 255
      i32.and
      local.tee 3
      i32.const 33050
      i32.mul
      i32.const 8
      i32.shr_u
      i32.add
      local.tee 2
      i32.const 17685
      i32.sub
      local.tee 0
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 2
      i32.const 17685
      i32.ge_u
      select
      local.get 0
      i32.const 16384
      i32.lt_u
      select
      i32.store8 offset=2
      local.get 8
      local.get 6
      local.get 3
      i32.const 6419
      i32.mul
      i32.const 8
      i32.shr_u
      local.get 4
      i32.const 13320
      i32.mul
      i32.const 8
      i32.shr_u
      i32.add
      i32.sub
      local.tee 2
      i32.const 8708
      i32.add
      local.tee 0
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 2
      i32.const -8708
      i32.ge_s
      select
      local.get 0
      i32.const 16384
      i32.lt_u
      select
      i32.store8 offset=1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      local.get 7
      i32.add
      local.tee 5
      local.get 1
      local.get 21
      i32.add
      i32.load8_u
      i32.const 19077
      i32.mul
      i32.const 8
      i32.shr_u
      local.tee 4
      local.get 13
      local.get 12
      i32.const 3
      i32.mul
      i32.add
      i32.const 131074
      i32.add
      local.tee 2
      i32.const 18
      i32.shr_u
      local.tee 3
      i32.const 26149
      i32.mul
      i32.const 8
      i32.shr_u
      i32.add
      local.tee 1
      i32.const 14234
      i32.sub
      local.tee 0
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 1
      i32.const 14234
      i32.ge_u
      select
      local.get 0
      i32.const 16384
      i32.lt_u
      select
      i32.store8
      local.get 5
      local.get 4
      local.get 2
      i32.const 2
      i32.shr_u
      i32.const 255
      i32.and
      local.tee 2
      i32.const 33050
      i32.mul
      i32.const 8
      i32.shr_u
      i32.add
      local.tee 1
      i32.const 17685
      i32.sub
      local.tee 0
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 1
      i32.const 17685
      i32.ge_u
      select
      local.get 0
      i32.const 16384
      i32.lt_u
      select
      i32.store8 offset=2
      local.get 5
      local.get 4
      local.get 2
      i32.const 6419
      i32.mul
      i32.const 8
      i32.shr_u
      local.get 3
      i32.const 13320
      i32.mul
      i32.const 8
      i32.shr_u
      i32.add
      i32.sub
      local.tee 1
      i32.const 8708
      i32.add
      local.tee 0
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 1
      i32.const -8708
      i32.ge_s
      select
      local.get 0
      i32.const 16384
      i32.lt_u
      select
      i32.store8 offset=1
    end)
  ;; Function 7899
  ;; Initial table slot: 5143
  (func $fn_7899 (type 21) (param i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 6
    local.get 0
    i32.load8_u
    i32.const 19077
    i32.mul
    i32.const 8
    i32.shr_u
    local.tee 14
    local.get 4
    i32.load8_u
    local.get 5
    i32.load8_u
    i32.const 16
    i32.shl
    i32.or
    local.tee 11
    local.get 2
    i32.load8_u
    local.get 3
    i32.load8_u
    i32.const 16
    i32.shl
    i32.or
    local.tee 10
    i32.const 3
    i32.mul
    i32.add
    i32.const 131074
    i32.add
    local.tee 9
    i32.const 18
    i32.shr_u
    local.tee 15
    i32.const 26149
    i32.mul
    i32.const 8
    i32.shr_u
    i32.add
    local.tee 12
    i32.const 14234
    i32.sub
    local.tee 13
    i32.const 6
    i32.shr_u
    i32.const 255
    i32.const 0
    local.get 12
    i32.const 14234
    i32.ge_u
    select
    local.get 13
    i32.const 16384
    i32.lt_u
    select
    i32.store8 offset=2
    local.get 6
    local.get 9
    i32.const 2
    i32.shr_u
    i32.const 255
    i32.and
    local.tee 9
    i32.const 33050
    i32.mul
    i32.const 8
    i32.shr_u
    local.get 14
    i32.add
    local.tee 12
    i32.const 17685
    i32.sub
    local.tee 13
    i32.const 6
    i32.shr_u
    i32.const 255
    i32.const 0
    local.get 12
    i32.const 17685
    i32.ge_u
    select
    local.get 13
    i32.const 16384
    i32.lt_u
    select
    i32.store8
    local.get 6
    local.get 14
    local.get 15
    i32.const 13320
    i32.mul
    i32.const 8
    i32.shr_u
    local.get 9
    i32.const 6419
    i32.mul
    i32.const 8
    i32.shr_u
    i32.add
    i32.sub
    local.tee 12
    i32.const 8708
    i32.add
    local.tee 13
    i32.const 6
    i32.shr_u
    i32.const 255
    i32.const 0
    local.get 12
    i32.const -8708
    i32.ge_s
    select
    local.get 13
    i32.const 16384
    i32.lt_u
    select
    i32.store8 offset=1
    i32.const 1
    local.set 16
    local.get 8
    i32.const 1
    i32.sub
    local.tee 21
    i32.const 1
    i32.shr_s
    local.set 22
    local.get 1
    if  ;; label = @1
      local.get 7
      local.get 1
      i32.load8_u
      i32.const 19077
      i32.mul
      i32.const 8
      i32.shr_u
      local.tee 14
      local.get 10
      local.get 11
      i32.const 3
      i32.mul
      i32.add
      i32.const 131074
      i32.add
      local.tee 9
      i32.const 18
      i32.shr_u
      local.tee 15
      i32.const 26149
      i32.mul
      i32.const 8
      i32.shr_u
      i32.add
      local.tee 12
      i32.const 14234
      i32.sub
      local.tee 13
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 12
      i32.const 14234
      i32.ge_u
      select
      local.get 13
      i32.const 16384
      i32.lt_u
      select
      i32.store8 offset=2
      local.get 7
      local.get 14
      local.get 9
      i32.const 2
      i32.shr_u
      i32.const 255
      i32.and
      local.tee 9
      i32.const 33050
      i32.mul
      i32.const 8
      i32.shr_u
      i32.add
      local.tee 12
      i32.const 17685
      i32.sub
      local.tee 13
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 12
      i32.const 17685
      i32.ge_u
      select
      local.get 13
      i32.const 16384
      i32.lt_u
      select
      i32.store8
      local.get 7
      local.get 14
      local.get 9
      i32.const 6419
      i32.mul
      i32.const 8
      i32.shr_u
      local.get 15
      i32.const 13320
      i32.mul
      i32.const 8
      i32.shr_u
      i32.add
      i32.sub
      local.tee 12
      i32.const 8708
      i32.add
      local.tee 13
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 12
      i32.const -8708
      i32.ge_s
      select
      local.get 13
      i32.const 16384
      i32.lt_u
      select
      i32.store8 offset=1
    end
    block  ;; label = @1
      local.get 22
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 11
        local.set 12
        local.get 10
        local.set 13
        br 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 6
        local.get 16
        i32.const 1
        i32.shl
        local.tee 23
        i32.const 1
        i32.sub
        local.tee 24
        i32.const 3
        i32.mul
        local.tee 26
        i32.add
        local.tee 18
        local.get 0
        local.get 24
        i32.add
        i32.load8_u
        i32.const 19077
        i32.mul
        i32.const 8
        i32.shr_u
        local.tee 19
        local.get 4
        local.get 16
        i32.add
        i32.load8_u
        local.get 5
        local.get 16
        i32.add
        i32.load8_u
        i32.const 16
        i32.shl
        i32.or
        local.tee 12
        local.get 2
        local.get 16
        i32.add
        i32.load8_u
        local.get 3
        local.get 16
        i32.add
        i32.load8_u
        i32.const 16
        i32.shl
        i32.or
        local.tee 13
        local.get 10
        local.get 11
        i32.add
        i32.add
        i32.add
        i32.const 524296
        i32.add
        local.tee 20
        local.get 11
        local.get 13
        i32.add
        i32.const 1
        i32.shl
        i32.add
        i32.const 3
        i32.shr_u
        local.tee 27
        local.get 10
        i32.add
        local.tee 14
        i32.const 17
        i32.shr_u
        local.tee 17
        i32.const 26149
        i32.mul
        i32.const 8
        i32.shr_u
        i32.add
        local.tee 15
        i32.const 14234
        i32.sub
        local.tee 9
        i32.const 6
        i32.shr_u
        i32.const 255
        i32.const 0
        local.get 15
        i32.const 14234
        i32.ge_u
        select
        local.get 9
        i32.const 16384
        i32.lt_u
        select
        i32.store8 offset=2
        local.get 18
        local.get 14
        i32.const 1
        i32.shr_u
        i32.const 255
        i32.and
        local.tee 14
        i32.const 33050
        i32.mul
        i32.const 8
        i32.shr_u
        local.get 19
        i32.add
        local.tee 15
        i32.const 17685
        i32.sub
        local.tee 9
        i32.const 6
        i32.shr_u
        i32.const 255
        i32.const 0
        local.get 15
        i32.const 17685
        i32.ge_u
        select
        local.get 9
        i32.const 16384
        i32.lt_u
        select
        i32.store8
        local.get 18
        local.get 19
        local.get 17
        i32.const 13320
        i32.mul
        i32.const 8
        i32.shr_u
        local.get 14
        i32.const 6419
        i32.mul
        i32.const 8
        i32.shr_u
        i32.add
        i32.sub
        local.tee 15
        i32.const 8708
        i32.add
        local.tee 9
        i32.const 6
        i32.shr_u
        i32.const 255
        i32.const 0
        local.get 15
        i32.const -8708
        i32.ge_s
        select
        local.get 9
        i32.const 16384
        i32.lt_u
        select
        i32.store8 offset=1
        local.get 6
        local.get 16
        i32.const 6
        i32.mul
        local.tee 19
        i32.add
        local.tee 25
        local.get 0
        local.get 23
        i32.add
        i32.load8_u
        i32.const 19077
        i32.mul
        i32.const 8
        i32.shr_u
        local.tee 18
        local.get 20
        local.get 10
        local.get 12
        i32.add
        i32.const 1
        i32.shl
        i32.add
        i32.const 3
        i32.shr_u
        local.tee 17
        local.get 13
        i32.add
        local.tee 14
        i32.const 17
        i32.shr_u
        local.tee 15
        i32.const 26149
        i32.mul
        i32.const 8
        i32.shr_u
        i32.add
        local.tee 9
        i32.const 14234
        i32.sub
        local.tee 10
        i32.const 6
        i32.shr_u
        i32.const 255
        i32.const 0
        local.get 9
        i32.const 14234
        i32.ge_u
        select
        local.get 10
        i32.const 16384
        i32.lt_u
        select
        i32.store8 offset=2
        local.get 25
        local.get 18
        local.get 15
        i32.const 13320
        i32.mul
        i32.const 8
        i32.shr_u
        local.get 14
        i32.const 1
        i32.shr_u
        i32.const 255
        i32.and
        local.tee 15
        i32.const 6419
        i32.mul
        i32.const 8
        i32.shr_u
        i32.add
        i32.sub
        local.tee 9
        i32.const 8708
        i32.add
        local.tee 10
        i32.const 6
        i32.shr_u
        i32.const 255
        i32.const 0
        local.get 9
        i32.const -8708
        i32.ge_s
        select
        local.get 10
        i32.const 16384
        i32.lt_u
        select
        i32.store8 offset=1
        local.get 25
        local.get 15
        i32.const 33050
        i32.mul
        i32.const 8
        i32.shr_u
        local.get 18
        i32.add
        local.tee 9
        i32.const 17685
        i32.sub
        local.tee 10
        i32.const 6
        i32.shr_u
        i32.const 255
        i32.const 0
        local.get 9
        i32.const 17685
        i32.ge_u
        select
        local.get 10
        i32.const 16384
        i32.lt_u
        select
        i32.store8
        local.get 1
        if  ;; label = @3
          local.get 7
          local.get 26
          i32.add
          local.tee 20
          local.get 1
          local.get 24
          i32.add
          i32.load8_u
          i32.const 19077
          i32.mul
          i32.const 8
          i32.shr_u
          local.tee 14
          local.get 11
          local.get 17
          i32.add
          local.tee 9
          i32.const 17
          i32.shr_u
          local.tee 15
          i32.const 26149
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          local.tee 11
          i32.const 14234
          i32.sub
          local.tee 10
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 11
          i32.const 14234
          i32.ge_u
          select
          local.get 10
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=2
          local.get 20
          local.get 14
          local.get 9
          i32.const 1
          i32.shr_u
          i32.const 255
          i32.and
          local.tee 9
          i32.const 33050
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          local.tee 11
          i32.const 17685
          i32.sub
          local.tee 10
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 11
          i32.const 17685
          i32.ge_u
          select
          local.get 10
          i32.const 16384
          i32.lt_u
          select
          i32.store8
          local.get 20
          local.get 14
          local.get 9
          i32.const 6419
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 15
          i32.const 13320
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          i32.sub
          local.tee 11
          i32.const 8708
          i32.add
          local.tee 10
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 11
          i32.const -8708
          i32.ge_s
          select
          local.get 10
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=1
          local.get 7
          local.get 19
          i32.add
          local.tee 17
          local.get 1
          local.get 23
          i32.add
          i32.load8_u
          i32.const 19077
          i32.mul
          i32.const 8
          i32.shr_u
          local.tee 14
          local.get 12
          local.get 27
          i32.add
          local.tee 9
          i32.const 17
          i32.shr_u
          local.tee 15
          i32.const 26149
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          local.tee 11
          i32.const 14234
          i32.sub
          local.tee 10
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 11
          i32.const 14234
          i32.ge_u
          select
          local.get 10
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=2
          local.get 17
          local.get 14
          local.get 9
          i32.const 1
          i32.shr_u
          i32.const 255
          i32.and
          local.tee 9
          i32.const 6419
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 15
          i32.const 13320
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          i32.sub
          local.tee 11
          i32.const 8708
          i32.add
          local.tee 10
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 11
          i32.const -8708
          i32.ge_s
          select
          local.get 10
          i32.const 16384
          i32.lt_u
          select
          i32.store8 offset=1
          local.get 17
          local.get 14
          local.get 9
          i32.const 33050
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          local.tee 11
          i32.const 17685
          i32.sub
          local.tee 10
          i32.const 6
          i32.shr_u
          i32.const 255
          i32.const 0
          local.get 11
          i32.const 17685
          i32.ge_u
          select
          local.get 10
          i32.const 16384
          i32.lt_u
          select
          i32.store8
        end
        local.get 16
        local.get 22
        i32.ne
        local.get 16
        i32.const 1
        i32.add
        local.set 16
        local.get 13
        local.set 10
        local.get 12
        local.set 11
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 8
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 6
      local.get 21
      i32.const 3
      i32.mul
      local.tee 5
      i32.add
      local.tee 8
      local.get 0
      local.get 21
      i32.add
      i32.load8_u
      i32.const 19077
      i32.mul
      i32.const 8
      i32.shr_u
      local.tee 6
      local.get 12
      local.get 13
      i32.const 3
      i32.mul
      i32.add
      i32.const 131074
      i32.add
      local.tee 3
      i32.const 18
      i32.shr_u
      local.tee 4
      i32.const 26149
      i32.mul
      i32.const 8
      i32.shr_u
      i32.add
      local.tee 2
      i32.const 14234
      i32.sub
      local.tee 0
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 2
      i32.const 14234
      i32.ge_u
      select
      local.get 0
      i32.const 16384
      i32.lt_u
      select
      i32.store8 offset=2
      local.get 8
      local.get 6
      local.get 3
      i32.const 2
      i32.shr_u
      i32.const 255
      i32.and
      local.tee 3
      i32.const 33050
      i32.mul
      i32.const 8
      i32.shr_u
      i32.add
      local.tee 2
      i32.const 17685
      i32.sub
      local.tee 0
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 2
      i32.const 17685
      i32.ge_u
      select
      local.get 0
      i32.const 16384
      i32.lt_u
      select
      i32.store8
      local.get 8
      local.get 6
      local.get 3
      i32.const 6419
      i32.mul
      i32.const 8
      i32.shr_u
      local.get 4
      i32.const 13320
      i32.mul
      i32.const 8
      i32.shr_u
      i32.add
      i32.sub
      local.tee 2
      i32.const 8708
      i32.add
      local.tee 0
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 2
      i32.const -8708
      i32.ge_s
      select
      local.get 0
      i32.const 16384
      i32.lt_u
      select
      i32.store8 offset=1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      local.get 7
      i32.add
      local.tee 5
      local.get 1
      local.get 21
      i32.add
      i32.load8_u
      i32.const 19077
      i32.mul
      i32.const 8
      i32.shr_u
      local.tee 4
      local.get 13
      local.get 12
      i32.const 3
      i32.mul
      i32.add
      i32.const 131074
      i32.add
      local.tee 2
      i32.const 18
      i32.shr_u
      local.tee 3
      i32.const 26149
      i32.mul
      i32.const 8
      i32.shr_u
      i32.add
      local.tee 1
      i32.const 14234
      i32.sub
      local.tee 0
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 1
      i32.const 14234
      i32.ge_u
      select
      local.get 0
      i32.const 16384
      i32.lt_u
      select
      i32.store8 offset=2
      local.get 5
      local.get 4
      local.get 2
      i32.const 2
      i32.shr_u
      i32.const 255
      i32.and
      local.tee 2
      i32.const 33050
      i32.mul
      i32.const 8
      i32.shr_u
      i32.add
      local.tee 1
      i32.const 17685
      i32.sub
      local.tee 0
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 1
      i32.const 17685
      i32.ge_u
      select
      local.get 0
      i32.const 16384
      i32.lt_u
      select
      i32.store8
      local.get 5
      local.get 4
      local.get 2
      i32.const 6419
      i32.mul
      i32.const 8
      i32.shr_u
      local.get 3
      i32.const 13320
      i32.mul
      i32.const 8
      i32.shr_u
      i32.add
      i32.sub
      local.tee 1
      i32.const 8708
      i32.add
      local.tee 0
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.const 0
      local.get 1
      i32.const -8708
      i32.ge_s
      select
      local.get 0
      i32.const 16384
      i32.lt_u
      select
      i32.store8 offset=1
    end)
