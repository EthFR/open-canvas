  ;; Function 6900
  ;; Initial table slot: 444
  (func $fn_6900 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 0
    i32.load offset=4
    v128.load align=1
    local.tee 5
    local.get 6
    local.get 5
    local.get 6
    local.get 4
    v128.and
    v128.and
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6901
  ;; Initial table slot: 6373
  (func $fn_6901 (type 3) (param i32 i32) (result i32)
    local.get 0
    f32.load offset=8
    local.get 1
    f32.load offset=8
    f32.lt)
  ;; Function 6902
  ;; Initial table slot: 6372
  (func $fn_6902 (type 3) (param i32 i32) (result i32)
    local.get 1
    f32.load offset=8
    local.get 0
    f32.load offset=8
    f32.lt)
  ;; Function 6903
  ;; Initial table slot: 6371
  (func $fn_6903 (type 3) (param i32 i32) (result i32)
    local.get 1
    f32.load offset=12
    local.get 0
    f32.load offset=12
    f32.lt)
  ;; Function 6904
  ;; Public source: portable::merge_inv_condition_mask(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 443
  (func $fn_6904 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 1
    v128.load
    local.get 1
    v128.load offset=16
    v128.andnot
    local.tee 4
    local.get 5
    local.get 6
    local.get 4
    local.get 6
    local.get 5
    v128.and
    v128.and
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6905
  ;; Initial table slot: 6370
  (func $fn_6905 (type 3) (param i32 i32) (result i32)
    local.get 0
    f32.load offset=12
    local.get 1
    f32.load offset=12
    f32.lt)
  ;; Function 6906
  ;; Public source: portable::merge_condition_mask(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 442
  (func $fn_6906 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 1
    v128.load offset=16
    local.get 1
    v128.load
    v128.and
    local.tee 4
    local.get 5
    local.get 6
    local.get 4
    local.get 6
    local.get 5
    v128.and
    v128.and
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6907
  ;; Initial table slot: 441
  (func $fn_6907 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.load offset=4
    local.get 4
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
  ;; Function 6908
  ;; Initial table slot: 440
  (func $fn_6908 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 0
    i32.load offset=4
    v128.load align=1
    local.tee 4
    local.get 5
    local.get 6
    local.get 4
    local.get 6
    local.get 5
    v128.and
    v128.and
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6909
  ;; Public source: SkTQuad::subDivide(double, double, SkTCurve*) const | src/pathops/SkPathOpsQuad.cpp | match: exact
  ;; Initial table slot: 6361
  (func $fn_6909 (type 47) (param i32 f64 f64 i32)
    (local i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    call $fn_4301
    local.get 3
    local.get 4
    v128.load offset=32 align=8
    v128.store offset=40 align=8
    local.get 3
    local.get 4
    v128.load offset=16 align=8
    v128.store offset=24 align=8
    local.get 3
    local.get 4
    v128.load align=8
    v128.store offset=8 align=8
    local.get 4
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 6910
  ;; Public source: SkTQuad::ptAtT(double) const | src/pathops/SkPathOpsQuad.cpp | match: exact
  ;; Initial table slot: 6359
  (func $fn_6910 (type 29) (param i32 i32 f64)
    (local f64 f64)
    local.get 2
    f64.const 0x0p+0 (;=0;)
    f64.eq
    if  ;; label = @1
      local.get 0
      local.get 1
      v128.load offset=8 align=8
      v128.store align=8
      return
    end
    local.get 2
    f64.const 0x1p+0 (;=1;)
    f64.eq
    if  ;; label = @1
      local.get 0
      local.get 1
      v128.load offset=40 align=8
      v128.store align=8
      return
    end
    local.get 0
    f64.const 0x1p+0 (;=1;)
    local.get 2
    f64.sub
    local.tee 3
    local.get 3
    f64.mul
    local.tee 4
    local.get 1
    f64.load offset=8
    f64.mul
    local.get 2
    local.get 3
    local.get 3
    f64.add
    f64.mul
    local.tee 3
    local.get 1
    f64.load offset=24
    f64.mul
    f64.add
    local.get 2
    local.get 2
    f64.mul
    local.tee 2
    local.get 1
    f64.load offset=40
    f64.mul
    f64.add
    f64.store
    local.get 0
    local.get 4
    local.get 1
    f64.load offset=16
    f64.mul
    local.get 3
    local.get 1
    f64.load offset=32
    f64.mul
    f64.add
    local.get 2
    local.get 1
    f64.load offset=48
    f64.mul
    f64.add
    f64.store offset=8)
  ;; Function 6911
  ;; Public source: SkTQuad::make(SkArenaAlloc&) const | src/pathops/SkPathOpsQuad.cpp | match: likely
  ;; Initial table slot: 6354
  (func $fn_6911 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 1
    i32.const 61
    i32.const 8
    call $fn_261
    local.set 0
    local.get 1
    i32.load offset=4
    local.set 2
    local.get 1
    local.get 0
    i32.const 56
    i32.add
    i32.store offset=4
    local.get 1
    i32.const 6340
    local.get 0
    local.get 2
    i32.sub
    call $fn_262
    local.get 0
    i32.const 1832852
    i32.store
    local.get 0)
  ;; Function 6912
  ;; Public source: SkTQuad::hullIntersects(SkTCurve const&, bool*) const | src/pathops/SkPathOpsQuad.cpp | match: exact
  ;; Initial table slot: 6351
  (func $fn_6912 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    local.get 0
    i32.const 8
    i32.add
    local.get 2
    local.get 1
    i32.load
    i32.load offset=32
    call_indirect (type 5))
  ;; Function 6913
  ;; Public source: SkTQuad::dxdyAtT(double) const | src/pathops/SkPathOpsQuad.cpp | match: exact
  ;; Initial table slot: 6347
  (func $fn_6913 (type 29) (param i32 i32 f64)
    (local f64 f64 f64 f64 f64 f64)
    local.get 0
    local.get 2
    f64.const -0x1p+0 (;=-1;)
    f64.add
    local.tee 3
    local.get 1
    f64.load offset=8
    local.tee 5
    f64.mul
    f64.const 0x1p+0 (;=1;)
    local.get 2
    local.get 2
    f64.add
    f64.sub
    local.tee 4
    local.get 1
    f64.load offset=24
    f64.mul
    f64.add
    local.get 2
    local.get 1
    f64.load offset=40
    local.tee 6
    f64.mul
    f64.add
    local.tee 7
    f64.store
    local.get 0
    local.get 3
    local.get 1
    f64.load offset=16
    local.tee 3
    f64.mul
    local.get 4
    local.get 1
    f64.load offset=32
    f64.mul
    f64.add
    local.get 2
    local.get 1
    f64.load offset=48
    local.tee 4
    f64.mul
    f64.add
    local.tee 8
    f64.store offset=8
    block  ;; label = @1
      local.get 7
      f64.const 0x0p+0 (;=0;)
      f64.ne
      br_if 0 (;@1;)
      local.get 8
      f64.const 0x0p+0 (;=0;)
      f64.ne
      br_if 0 (;@1;)
      local.get 2
      f64.const 0x0p+0 (;=0;)
      f64.ne
      local.get 2
      f64.const 0x1p+0 (;=1;)
      f64.ne
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 4
        local.get 3
        f64.sub
        f64.store offset=8
        local.get 0
        local.get 6
        local.get 5
        f64.sub
        f64.store
        return
      end
      i32.const 42743
      i32.const 0
      call $fn_423
    end)
  ;; Function 6914
  ;; Public source: SkTQuad::debugInit() | src/pathops/SkPathOpsQuad.cpp | match: exact
  ;; Initial table slot: 6346
  (func $fn_6914 (type 0) (param i32)
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=8 align=8
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=40 align=8
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=24 align=8)
  ;; Function 6915
  ;; Public source: SkTQuad::setBounds(SkDRect*) const | src/pathops/SkPathOpsQuad.cpp | match: exact
  ;; Initial table slot: 6360
  (func $fn_6915 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.const 8
    i32.add
    local.tee 0
    local.get 0
    call $fn_4325)
  ;; Function 6916
  ;; Public source: portable::exchange_src(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 439
  (func $fn_6916 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 v128)
    local.get 0
    i32.load offset=4
    local.tee 12
    v128.load
    local.set 13
    local.get 12
    local.get 4
    v128.store
    local.get 12
    v128.load offset=16
    local.set 4
    local.get 12
    local.get 5
    v128.store offset=16
    local.get 12
    v128.load offset=32
    local.set 5
    local.get 12
    local.get 6
    v128.store offset=32
    local.get 12
    v128.load offset=48
    local.set 6
    local.get 12
    local.get 7
    v128.store offset=48
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 13
    local.get 4
    local.get 5
    local.get 6
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6917
  ;; Public source: SkTQuad::intersectRay(SkIntersections*, SkDLine const&) const | src/pathops/SkPathOpsQuad.cpp | match: exact
  ;; Initial table slot: 6352
  (func $fn_6917 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    local.get 0
    i32.const 8
    i32.add
    local.get 2
    call $fn_2974)
  ;; Function 6918
  ;; Public source: SkTCubic::subDivide(double, double, SkTCurve*) const | src/pathops/SkPathOpsCubic.cpp | match: exact
  ;; Initial table slot: 6339
  (func $fn_6918 (type 47) (param i32 f64 f64 i32)
    (local i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    local.get 4
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    call $fn_2964
    local.get 3
    local.get 4
    v128.load offset=48 align=8
    v128.store offset=56 align=8
    local.get 3
    local.get 4
    v128.load offset=32 align=8
    v128.store offset=40 align=8
    local.get 3
    local.get 4
    v128.load offset=16 align=8
    v128.store offset=24 align=8
    local.get 3
    local.get 4
    v128.load align=8
    v128.store offset=8 align=8
    local.get 4
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 6919
  ;; Public source: portable::store_device_xy01(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 438
  (func $fn_6919 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.store offset=48
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=32
    local.get 12
    local.get 2
    i32x4.splat
    f32x4.convert_i32x4_s
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    local.get 11
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    v128.store offset=16
    local.get 12
    local.get 1
    i32x4.splat
    f32x4.convert_i32x4_s
    local.get 11
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    v128.const i32x4 0x3f000000 0x3fc00000 0x40200000 0x40600000
    f32x4.add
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
  ;; Function 6920
  ;; Public source: SkTCubic::ptAtT(double) const | src/pathops/SkPathOpsCubic.cpp | match: exact
  ;; Initial table slot: 6337
  (func $fn_6920 (type 29) (param i32 i32 f64)
    (local f64 f64 f64 f64)
    local.get 2
    f64.const 0x0p+0 (;=0;)
    f64.eq
    if  ;; label = @1
      local.get 0
      local.get 1
      v128.load offset=8 align=8
      v128.store align=8
      return
    end
    local.get 2
    f64.const 0x1p+0 (;=1;)
    f64.eq
    if  ;; label = @1
      local.get 0
      local.get 1
      v128.load offset=56 align=8
      v128.store align=8
      return
    end
    local.get 0
    f64.const 0x1p+0 (;=1;)
    local.get 2
    f64.sub
    local.tee 3
    local.get 3
    local.get 3
    f64.mul
    local.tee 4
    f64.mul
    local.tee 5
    local.get 1
    f64.load offset=8
    f64.mul
    local.get 2
    local.get 4
    f64.const 0x1.8p+1 (;=3;)
    f64.mul
    f64.mul
    local.tee 4
    local.get 1
    f64.load offset=24
    f64.mul
    f64.add
    local.get 2
    local.get 2
    f64.mul
    local.tee 6
    local.get 3
    f64.const 0x1.8p+1 (;=3;)
    f64.mul
    f64.mul
    local.tee 3
    local.get 1
    f64.load offset=40
    f64.mul
    f64.add
    local.get 2
    local.get 6
    f64.mul
    local.tee 2
    local.get 1
    f64.load offset=56
    f64.mul
    f64.add
    f64.store
    local.get 0
    local.get 5
    local.get 1
    f64.load offset=16
    f64.mul
    local.get 4
    local.get 1
    f64.load offset=32
    f64.mul
    f64.add
    local.get 3
    local.get 1
    f64.load offset=48
    f64.mul
    f64.add
    local.get 2
    local.get 1
    f64.load offset=64
    f64.mul
    f64.add
    f64.store offset=8)
  ;; Function 6921
  ;; Public source: SkTCubic::otherPts(int, SkDPoint const**) const | src/pathops/SkPathOpsCubic.cpp | match: exact
  ;; Initial table slot: 6334
  (func $fn_6921 (type 4) (param i32 i32 i32)
    (local i32)
    local.get 2
    local.get 0
    i32.const 8
    i32.add
    local.tee 0
    i32.const 16
    i32.const 32
    local.get 1
    select
    i32.add
    local.tee 3
    i32.store offset=4
    local.get 2
    local.get 3
    i32.const 16
    i32.add
    i32.store offset=8
    local.get 2
    local.get 0
    local.get 1
    i32.eqz
    i32.const 4
    i32.shl
    i32.add
    i32.store)
  ;; Function 6922
  ;; Initial table slot: 6318
  (func $fn_6922 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 77
    i32.sub
    local.tee 0
    local.get 0
    i32.load
    i32.load
    call_indirect (type 1)
    drop
    local.get 0)
  ;; Function 6923
  ;; Public source: SkTCubic::make(SkArenaAlloc&) const | src/pathops/SkPathOpsCubic.cpp | match: likely
  ;; Initial table slot: 6332
  (func $fn_6923 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 1
    i32.const 77
    i32.const 8
    call $fn_261
    local.set 0
    local.get 1
    i32.load offset=4
    local.set 2
    local.get 1
    local.get 0
    i32.const 72
    i32.add
    i32.store offset=4
    local.get 1
    i32.const 6318
    local.get 0
    local.get 2
    i32.sub
    call $fn_262
    local.get 0
    i32.const 1832756
    i32.store
    local.get 0)
  ;; Function 6924
  ;; Public source: SkTCubic::hullIntersects(SkTCurve const&, bool*) const | src/pathops/SkPathOpsCubic.cpp | match: exact
  ;; Initial table slot: 6329
  (func $fn_6924 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    local.get 0
    i32.const 8
    i32.add
    local.get 2
    local.get 1
    i32.load
    i32.load offset=40
    call_indirect (type 5))
  ;; Function 6925
  ;; Public source: SkTCubic::hullIntersects(SkDCubic const&, bool*) const | src/pathops/SkPathOpsCubic.cpp | match: exact
  ;; Initial table slot: 6328
  (func $fn_6925 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    local.get 0
    i32.const 8
    i32.add
    i32.const 4
    local.get 2
    call $fn_2967)
  ;; Function 6926
  ;; Public source: SkTCubic::dxdyAtT(double) const | src/pathops/SkPathOpsCubic.cpp | match: exact
  ;; Initial table slot: 6325
  (func $fn_6926 (type 29) (param i32 i32 f64)
    local.get 0
    local.get 1
    i32.const 8
    i32.add
    local.get 2
    call $fn_2321)
  ;; Function 6927
  ;; Public source: SkTCubic::debugInit() | src/pathops/SkPathOpsCubic.cpp | match: exact
  ;; Initial table slot: 6324
  (func $fn_6927 (type 0) (param i32)
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=8 align=8
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=56 align=8
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=40 align=8
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=24 align=8)
  ;; Function 6928
  ;; Public source: SkTCubic::controlsInside() const | src/pathops/SkPathOpsCubic.cpp | match: exact
  ;; Initial table slot: 6323
  (func $fn_6928 (type 1) (param i32) (result i32)
    (local f64 f64 f64 f64 f64 f64 f64 f64 i32)
    block  ;; label = @1
      local.get 0
      f64.load offset=8
      local.tee 1
      local.get 0
      f64.load offset=24
      local.tee 7
      f64.sub
      local.get 1
      local.get 0
      f64.load offset=56
      local.tee 5
      f64.sub
      local.tee 3
      f64.mul
      local.get 0
      f64.load offset=16
      local.tee 2
      local.get 0
      f64.load offset=32
      local.tee 8
      f64.sub
      local.get 2
      local.get 0
      f64.load offset=64
      local.tee 6
      f64.sub
      local.tee 4
      f64.mul
      f64.add
      f64.const 0x0p+0 (;=0;)
      f64.gt
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      f64.load offset=40
      local.tee 1
      f64.sub
      local.get 3
      f64.mul
      local.get 2
      local.get 0
      f64.load offset=48
      local.tee 2
      f64.sub
      local.get 4
      f64.mul
      f64.add
      f64.const 0x0p+0 (;=0;)
      f64.gt
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 7
      local.get 5
      f64.sub
      f64.mul
      local.get 4
      local.get 8
      local.get 6
      f64.sub
      f64.mul
      f64.add
      f64.const 0x0p+0 (;=0;)
      f64.gt
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 1
      local.get 5
      f64.sub
      f64.mul
      local.get 4
      local.get 2
      local.get 6
      f64.sub
      f64.mul
      f64.add
      f64.const 0x0p+0 (;=0;)
      f64.gt
      local.set 9
    end
    local.get 9)
  ;; Function 6929
  ;; Public source: SkTCubic::collapsed() const | src/pathops/SkPathOpsCubic.cpp | match: exact
  ;; Initial table slot: 6322
  (func $fn_6929 (type 1) (param i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.const 8
      i32.add
      local.tee 2
      local.get 0
      i32.const 24
      i32.add
      call $fn_503
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.const 40
      i32.add
      call $fn_503
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.const 56
      i32.add
      call $fn_503
      local.set 1
    end
    local.get 1)
  ;; Function 6930
  ;; Public source: portable::init_lane_masks(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 437
  (func $fn_6930 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 0
    i32.load offset=4
    i32.load
    i32.load8_u
    i32x4.splat
    v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
    i32x4.gt_u
    local.tee 4
    local.get 4
    local.get 4
    local.get 4
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6931
  ;; Public source: SkTCubic::setBounds(SkDRect*) const | src/pathops/SkPathOpsCubic.cpp | match: exact
  ;; Initial table slot: 6338
  (func $fn_6931 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.const 8
    i32.add
    local.tee 0
    local.get 0
    call $fn_4323)
  ;; Function 6932
  ;; Public source: SkTCubic::intersectRay(SkIntersections*, SkDLine const&) const | src/pathops/SkPathOpsCubic.cpp | match: exact
  ;; Initial table slot: 6330
  (func $fn_6932 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    local.get 0
    i32.const 8
    i32.add
    local.get 2
    call $fn_2970)
  ;; Function 6933
  ;; Initial table slot: 436
  (func $fn_6933 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=4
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
  ;; Function 6934
  ;; Public source: portable::mask_2pt_conical_degenerates(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 434
  (func $fn_6934 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.load offset=4
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.gt
    v128.store align=4
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 4
    f32x4.pmax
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
  ;; Function 6935
  ;; Public source: portable::mask_2pt_conical_nan(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 433
  (func $fn_6935 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128)
    local.get 0
    i32.load offset=4
    local.get 4
    local.get 4
    f32x4.eq
    local.tee 12
    v128.store align=4
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 12
    v128.bitselect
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
  ;; Function 6936
  ;; Initial table slot: 432
  (func $fn_6936 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 4
    f32x4.sub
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
  ;; Function 6937
  ;; Public source: SkTConic::subDivide(double, double, SkTCurve*) const | src/pathops/SkPathOpsConic.cpp | match: exact
  ;; Initial table slot: 6313
  (func $fn_6937 (type 47) (param i32 f64 f64 i32)
    (local i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    local.get 4
    i32.const 8
    i32.add
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    call $fn_4330
    local.get 3
    local.get 4
    i64.load offset=56
    i64.store offset=56
    local.get 3
    local.get 4
    v128.load offset=40 align=8
    v128.store offset=40 align=8
    local.get 3
    local.get 4
    v128.load offset=24 align=8
    v128.store offset=24 align=8
    local.get 3
    local.get 4
    v128.load offset=8 align=8
    v128.store offset=8 align=8
    local.get 4
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 6938
  ;; Public source: SkTConic::ptAtT(double) const | src/pathops/SkPathOpsConic.cpp | match: exact
  ;; Initial table slot: 6311
  (func $fn_6938 (type 29) (param i32 i32 f64)
    (local f32 v128 v128 v128 v128 f64)
    local.get 2
    f64.const 0x0p+0 (;=0;)
    f64.eq
    if  ;; label = @1
      local.get 0
      local.get 1
      v128.load offset=8 align=8
      v128.store align=8
      return
    end
    local.get 2
    f64.const 0x1p+0 (;=1;)
    f64.eq
    if  ;; label = @1
      local.get 0
      local.get 1
      v128.load offset=40 align=8
      v128.store align=8
      return
    end
    local.get 0
    local.get 1
    v128.load offset=8 align=8
    local.tee 4
    local.get 2
    f64x2.splat
    local.tee 6
    local.get 1
    v128.load offset=24 align=8
    local.get 1
    f32.load offset=56
    local.tee 3
    f64.promote_f32
    f64x2.splat
    f64x2.mul
    local.tee 5
    local.get 4
    f64x2.sub
    local.tee 7
    local.get 7
    f64x2.add
    local.get 6
    local.get 4
    local.get 1
    v128.load offset=40 align=8
    local.get 5
    local.get 5
    f64x2.add
    f64x2.sub
    f64x2.add
    f64x2.mul
    f64x2.add
    f64x2.mul
    f64x2.add
    local.get 2
    local.get 3
    f32.const -0x1p+0 (;=-1;)
    f32.add
    local.tee 3
    local.get 3
    f32.add
    f64.promote_f32
    local.tee 8
    local.get 2
    local.get 8
    f64.mul
    f64.sub
    f64.mul
    f64.const 0x1p+0 (;=1;)
    f64.add
    f64x2.splat
    f64x2.div
    v128.store align=8)
  ;; Function 6939
  ;; Public source: SkTConic::make(SkArenaAlloc&) const | src/pathops/SkPathOpsConic.cpp | match: likely
  ;; Initial table slot: 6306
  (func $fn_6939 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 1
    i32.const 69
    i32.const 8
    call $fn_261
    local.set 0
    local.get 1
    i32.load offset=4
    local.set 2
    local.get 1
    local.get 0
    i32.const -64
    i32.sub
    i32.store offset=4
    local.get 1
    i32.const 6291
    local.get 0
    local.get 2
    i32.sub
    call $fn_262
    local.get 0
    i32.const 1832640
    i32.store
    local.get 0)
  ;; Function 6940
  ;; Public source: SkTConic::hullIntersects(SkTCurve const&, bool*) const | src/pathops/SkPathOpsConic.cpp | match: exact
  ;; Initial table slot: 6303
  (func $fn_6940 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    local.get 0
    i32.const 8
    i32.add
    local.get 2
    local.get 1
    i32.load
    i32.load offset=36
    call_indirect (type 5))
  ;; Function 6941
  ;; Public source: portable::alter_2pt_conical_compensate_focal(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 431
  (func $fn_6941 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 0
    i32.load offset=4
    v128.load32_splat offset=68
    f32x4.add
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
  ;; Function 6942
  ;; Public source: SkTConic::dxdyAtT(double) const | src/pathops/SkPathOpsConic.cpp | match: exact
  ;; Initial table slot: 6299
  (func $fn_6942 (type 29) (param i32 i32 f64)
    (local v128 v128 v128 v128)
    local.get 0
    local.get 1
    v128.load offset=24 align=8
    local.get 1
    v128.load offset=8 align=8
    local.tee 4
    f64x2.sub
    local.get 1
    f32.load offset=56
    f64.promote_f32
    f64x2.splat
    local.tee 5
    f64x2.mul
    local.tee 3
    local.get 2
    f64x2.splat
    local.tee 6
    local.get 6
    local.get 1
    v128.load offset=40 align=8
    local.get 4
    f64x2.sub
    local.tee 4
    local.get 5
    f64x2.mul
    local.get 4
    f64x2.sub
    f64x2.mul
    local.get 4
    local.get 3
    local.get 3
    f64x2.add
    f64x2.sub
    f64x2.add
    f64x2.mul
    f64x2.add
    local.tee 3
    v128.store align=8
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f64x2.eq
    local.tee 3
    i64x2.extract_lane 0
    local.get 3
    i64x2.extract_lane 1
    i64.and
    i32.wrap_i64
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      f64.const 0x0p+0 (;=0;)
      f64.ne
      local.get 2
      f64.const 0x1p+0 (;=1;)
      f64.ne
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 4
        v128.store align=8
        return
      end
      i32.const 53864
      i32.const 0
      call $fn_423
    end)
  ;; Function 6943
  ;; Public source: SkTConic::debugInit() | src/pathops/SkPathOpsConic.cpp | match: exact
  ;; Initial table slot: 6298
  (func $fn_6943 (type 0) (param i32)
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=8 align=8
    local.get 0
    i32.const 0
    i32.store offset=56
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=40 align=8
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=24 align=8)
  ;; Function 6944
  ;; Public source: SkTConic::setBounds(SkDRect*) const | src/pathops/SkPathOpsConic.cpp | match: exact
  ;; Initial table slot: 6312
  (func $fn_6944 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.const 8
    i32.add
    local.tee 0
    local.get 0
    call $fn_4324)
  ;; Function 6945
  ;; Public source: SkTConic::hullIntersects(SkDQuad const&, bool*) const | src/pathops/SkPathOpsConic.cpp | match: exact
  ;; Initial table slot: 6300
  (func $fn_6945 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    call $fn_4303)
  ;; Function 6946
  ;; Public source: SkTConic::intersectRay(SkIntersections*, SkDLine const&) const | src/pathops/SkPathOpsConic.cpp | match: exact
  ;; Initial table slot: 6304
  (func $fn_6946 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    local.get 0
    i32.const 8
    i32.add
    local.get 2
    call $fn_2983)
  ;; Function 6947
  ;; Public source: portable::xy_to_2pt_conical_greater(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 430
  (func $fn_6947 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    f32x4.sub
    f32x4.sqrt
    local.get 4
    local.get 0
    i32.load offset=4
    v128.load32_splat offset=64
    f32x4.mul
    f32x4.sub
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
  ;; Function 6948
  ;; Public source: portable::xy_to_2pt_conical_smaller(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 429
  (func $fn_6948 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    f32x4.sub
    f32x4.sqrt
    f32x4.neg
    local.get 4
    local.get 0
    i32.load offset=4
    v128.load32_splat offset=64
    f32x4.mul
    f32x4.sub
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
  ;; Function 6949
  ;; Public source: portable::xy_to_2pt_conical_well_behaved(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 428
  (func $fn_6949 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    local.get 4
    local.get 0
    i32.load offset=4
    v128.load32_splat offset=64
    f32x4.mul
    f32x4.sub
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
  ;; Function 6950
  ;; Public source: portable::xy_to_2pt_conical_focal_on_circle(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 427
  (func $fn_6950 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 5
    f32x4.mul
    local.get 4
    f32x4.div
    f32x4.add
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
  ;; Function 6951
  ;; Initial table slot: 6290
  (func $fn_6951 (type 0) (param i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load offset=1116
    local.tee 3
    if  ;; label = @1
      local.get 0
      i32.load offset=1112
      local.tee 1
      local.get 3
      i32.const 276
      i32.mul
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 1
        call $fn_394
        i32.const 276
        i32.add
        local.tee 1
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 0
    i32.store offset=1116
    local.get 0
    i32.const 4
    i32.add
    call $fn_1375
    local.get 0
    i32.const 2260
    i32.add
    local.set 3
    local.get 0
    i32.load offset=2264
    local.tee 2
    if  ;; label = @1
      local.get 3
      i32.load
      local.tee 1
      local.get 2
      i32.const 284
      i32.mul
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 1
        i32.const 8
        i32.add
        call $fn_394
        drop
        local.get 1
        i32.const 284
        i32.add
        local.tee 1
        local.get 2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 0
    i32.store offset=2264
    block  ;; label = @1
      local.get 0
      i32.load offset=3556
      local.tee 2
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store offset=3948
        local.get 0
        i32.const 0
        i32.store offset=3936
        local.get 0
        i32.load offset=4
        local.set 1
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=3552
      local.tee 1
      local.get 2
      i32.const 320
      i32.mul
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 1
        i32.const 28
        i32.add
        call $fn_394
        drop
        local.get 1
        i32.const 320
        i32.add
        local.tee 1
        local.get 2
        i32.lt_u
        br_if 0 (;@2;)
      end
      local.get 0
      i32.const 0
      i32.store offset=3948
      local.get 0
      i32.const 0
      i32.store offset=3936
      local.get 0
      i32.const 0
      i32.store offset=3556
      local.get 0
      i32.load offset=4
      local.set 1
      local.get 0
      i32.load offset=2264
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load
      local.tee 5
      local.get 3
      i32.load
      local.get 2
      i32.const 284
      i32.mul
      i32.add
      local.tee 2
      i32.const 284
      i32.sub
      i32.load
      i32.eq
      if  ;; label = @2
        local.get 2
        i32.const 276
        i32.sub
        call $fn_394
        drop
        local.get 0
        local.get 0
        i32.load offset=2264
        i32.const 1
        i32.sub
        i32.store offset=2264
        local.get 0
        i32.load offset=4
        local.set 1
        br 1 (;@1;)
      end
      local.get 2
      i32.const 280
      i32.sub
      local.get 5
      i32.store
    end
    local.get 4
    local.get 1
    i32.load
    local.tee 1
    i32.store offset=12
    local.get 4
    local.get 1
    i32.store offset=8
    local.get 3
    local.get 4
    i32.const 12
    i32.add
    local.get 4
    i32.const 8
    i32.add
    local.get 0
    i32.load offset=1112
    local.get 0
    i32.load offset=1116
    local.tee 1
    i32.const 276
    i32.mul
    i32.add
    i32.const 276
    i32.sub
    local.get 0
    i32.const 3600
    i32.add
    local.get 1
    select
    call $via_paragraph_builder_make_2324
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6952
  ;; Initial table slot: 6289
  (func $fn_6952 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 3568
    i32.add)
  ;; Function 6953
  ;; Public source: skia::textlayout::ParagraphBuilderImpl::getText() | modules/skparagraph/src/ParagraphBuilderImpl.cpp | match: exact
  ;; Initial table slot: 6288
  (func $fn_6953 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=4
        i32.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 1
          i32.load offset=2264
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 1
          i32.load offset=2260
          local.get 3
          i32.const 284
          i32.mul
          i32.add
          local.tee 3
          i32.const 284
          i32.sub
          i32.load
          i32.ne
          if  ;; label = @4
            local.get 3
            i32.const 280
            i32.sub
            local.get 2
            i32.store
            br 1 (;@3;)
          end
          local.get 3
          i32.const 276
          i32.sub
          call $fn_394
          drop
          local.get 1
          local.get 1
          i32.load offset=2264
          i32.const 1
          i32.sub
          i32.store offset=2264
          local.get 1
          i32.load offset=4
          i32.load
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 1
        i32.const 4
        i32.add
        call $fn_364
        local.set 2
        local.get 1
        i32.load offset=4
        i32.load
        br 1 (;@1;)
      end
      i32.const 0
      local.set 2
      i32.const 0
    end
    i32.store offset=4
    local.get 0
    local.get 2
    i32.store)
  ;; Function 6954
  ;; Initial table slot: 6287
  (func $fn_6954 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 10
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      i32.load
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=2264
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=2260
      local.get 5
      i32.const 284
      i32.mul
      i32.add
      local.tee 5
      i32.const 284
      i32.sub
      i32.load
      i32.eq
      if  ;; label = @2
        local.get 5
        i32.const 276
        i32.sub
        call $fn_394
        drop
        local.get 0
        local.get 0
        i32.load offset=2264
        i32.const 1
        i32.sub
        i32.store offset=2264
        br 1 (;@1;)
      end
      local.get 5
      i32.const 280
      i32.sub
      local.get 3
      i32.store
    end
    local.get 10
    i32.const 0
    i32.store offset=24
    local.get 10
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=8 align=8
    local.get 0
    local.get 10
    i32.const 8
    i32.add
    i32.const 1
    call $fn_4338
    local.get 0
    i32.const 0
    i32.store offset=3948
    local.get 0
    i32.const 0
    i32.store offset=3936
    local.get 0
    i32.load offset=3924
    i32.eqz
    if  ;; label = @1
      global.get 0
      i32.const 16
      i32.sub
      local.tee 0
      global.set 0
      local.get 0
      i32.const 182
      i32.store offset=4
      local.get 0
      i32.const 62563
      i32.store offset=8
      local.get 0
      i32.const 44281
      i32.store
      i32.const 125774
      local.get 0
      call $fn_231
      unreachable
    end
    global.get 0
    i32.const 416
    i32.sub
    local.tee 2
    global.set 0
    i32.const 732
    call $allocate_or_abort_207
    local.get 2
    i32.const 36
    i32.add
    local.get 0
    i32.const 3568
    i32.add
    call $via_paragraph_builder_make_2459
    local.set 3
    local.get 0
    i32.const 1124
    i32.add
    local.tee 6
    i32.load offset=1136
    local.set 1
    local.get 6
    i32.load offset=1140
    local.set 6
    local.get 2
    i64.const 15123124
    i64.store offset=408
    local.get 2
    i32.const 284
    i32.store offset=400
    local.get 2
    i32.const 392
    i32.add
    local.get 2
    i32.const 400
    i32.add
    local.get 6
    f64.const 0x1p+0 (;=1;)
    call $fn_220
    local.get 2
    local.get 6
    i32.store offset=28
    local.get 2
    local.get 2
    i32.load offset=392
    local.tee 7
    i32.store offset=24
    local.get 2
    local.get 2
    i32.load offset=396
    i32.const 284
    i32.div_u
    i32.const 1
    i32.shl
    i32.const 1
    i32.or
    i32.store offset=32
    local.get 6
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 7
        local.get 4
        i32.const 284
        i32.mul
        local.tee 8
        i32.add
        local.tee 9
        local.get 1
        local.get 8
        i32.add
        local.tee 8
        i64.load align=4
        i64.store align=4
        local.get 9
        i32.const 8
        i32.add
        local.get 8
        i32.const 8
        i32.add
        call $fn_476
        drop
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 6
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 4
    i32.add
    local.get 0
    i32.const 3564
    i32.add
    local.get 0
    i32.const 3924
    i32.add
    local.set 9
    local.get 0
    i32.const 2272
    i32.add
    local.tee 0
    i32.load offset=1280
    local.set 11
    local.get 0
    i32.load offset=1284
    local.set 6
    local.get 2
    i64.const 13421772
    i64.store offset=408
    local.get 2
    i32.const 320
    i32.store offset=400
    local.get 2
    i32.const 392
    i32.add
    local.get 2
    i32.const 400
    i32.add
    local.get 6
    f64.const 0x1p+0 (;=1;)
    call $fn_220
    local.get 2
    local.get 6
    i32.store offset=16
    local.get 2
    local.get 2
    i32.load offset=392
    local.tee 12
    i32.store offset=12
    local.get 2
    local.get 2
    i32.load offset=396
    i32.const 320
    i32.div_u
    i32.const 1
    i32.shl
    i32.const 1
    i32.or
    i32.store offset=20
    local.get 6
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      i32.const 0
      local.set 0
      loop  ;; label = @2
        local.get 12
        local.get 0
        i32.const 320
        i32.mul
        local.tee 7
        i32.add
        local.tee 1
        local.get 7
        local.get 11
        i32.add
        local.tee 7
        v128.load align=4
        v128.store align=4
        local.get 1
        local.get 7
        i32.load offset=24
        i32.store offset=24
        local.get 1
        local.get 7
        i64.load offset=16 align=4
        i64.store offset=16 align=4
        local.get 1
        i32.const 28
        i32.add
        local.get 7
        i32.const 28
        i32.add
        call $fn_476
        drop
        local.get 1
        local.get 7
        v128.load offset=304 align=4
        v128.store offset=304 align=4
        local.get 0
        i32.const 1
        i32.add
        local.tee 0
        local.get 6
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    i32.load
    local.tee 0
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 2
    local.get 0
    i32.store offset=8
    local.get 9
    i32.load
    local.tee 0
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 2
    local.get 0
    i32.store offset=4
    local.set 6
    local.get 2
    i32.const 24
    i32.add
    local.set 9
    local.get 2
    i32.const 12
    i32.add
    local.set 11
    global.get 0
    i32.const 368
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    local.get 3
    i32.load
    i32.store offset=12
    local.get 1
    local.get 3
    i32.load offset=4
    i32.store offset=16
    local.get 1
    local.get 3
    i32.load offset=8
    i32.store offset=20
    local.get 3
    i32.const 0
    i32.store offset=8
    local.get 3
    i64.const 0
    i64.store align=4
    local.get 1
    local.get 3
    i32.load offset=28
    i32.store offset=40
    local.get 1
    local.get 3
    v128.load offset=12 align=4
    v128.store offset=24 align=4
    local.get 1
    i32.const 44
    i32.add
    local.get 3
    i32.const 32
    i32.add
    call $fn_476
    local.set 4
    local.get 1
    local.get 3
    i32.load offset=316
    i32.store offset=328
    local.get 1
    local.get 3
    i64.load offset=308 align=4
    i64.store offset=320 align=4
    local.get 1
    local.get 3
    i32.load offset=328
    i32.store offset=340
    local.get 1
    local.get 3
    i64.load offset=320 align=4
    i64.store offset=332 align=4
    local.get 3
    i64.const 0
    i64.store offset=320 align=4
    local.get 3
    i32.const 0
    i32.store offset=328
    local.get 1
    i32.const 344
    i32.add
    local.get 3
    i32.const 332
    i32.add
    call $fn_234
    local.set 7
    local.get 1
    local.get 3
    i64.load offset=342 align=2
    i64.store offset=354 align=2
    local.get 1
    local.get 3
    i64.load offset=336 align=4
    i64.store offset=348 align=4
    local.get 1
    i32.const 364
    i32.add
    local.get 3
    i32.const 352
    i32.add
    call $fn_234
    local.set 8
    local.get 2
    i32.load offset=8
    local.set 12
    local.get 2
    i32.const 0
    i32.store offset=8
    local.tee 0
    local.get 12
    i32.store offset=4
    local.get 0
    i32.const 1832016
    i32.store
    local.get 0
    local.get 1
    i32.load offset=12
    i32.store offset=8
    local.get 0
    local.get 1
    i32.load offset=16
    i32.store offset=12
    local.get 0
    local.get 1
    i32.load offset=20
    i32.store offset=16
    local.get 1
    i32.const 0
    i32.store offset=20
    local.get 1
    i64.const 0
    i64.store offset=12 align=4
    local.get 0
    local.get 1
    i32.load offset=40
    i32.store offset=36
    local.get 0
    local.get 1
    v128.load offset=24 align=4
    v128.store offset=20 align=4
    local.get 0
    i32.const 40
    i32.add
    local.get 4
    call $fn_476
    drop
    local.get 0
    local.get 1
    i32.load offset=328
    i32.store offset=324
    local.get 0
    local.get 1
    i64.load offset=320 align=4
    i64.store offset=316 align=4
    local.get 0
    local.get 1
    i64.load offset=332 align=4
    i64.store offset=328 align=4
    local.get 0
    local.get 1
    i32.load offset=340
    i32.store offset=336
    local.get 1
    i32.const 0
    i32.store offset=340
    local.get 1
    i64.const 0
    i64.store offset=332 align=4
    local.get 0
    i32.const 340
    i32.add
    local.get 7
    call $fn_234
    drop
    local.get 0
    local.get 1
    i64.load offset=354 align=2
    i64.store offset=350 align=2
    local.get 0
    local.get 1
    i64.load offset=348 align=4
    i64.store offset=344 align=4
    local.get 0
    i32.const 360
    i32.add
    local.get 8
    call $fn_234
    drop
    local.get 0
    i64.const 0
    i64.store offset=385 align=1
    local.get 0
    i64.const 0
    i64.store offset=380 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=364 align=4
    local.get 8
    call $fn_209
    drop
    local.get 7
    call $fn_209
    drop
    local.get 1
    i32.load8_s offset=343
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 1
      i32.load offset=340
      drop
      local.get 1
      i32.load offset=332
      call $free
    end
    local.get 4
    call $fn_394
    drop
    local.get 1
    i32.load offset=12
    local.tee 5
    if  ;; label = @1
      local.get 5
      local.set 4
      local.get 1
      i32.load offset=16
      local.tee 7
      local.get 5
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 5
          local.get 7
          i32.const 4
          i32.sub
          call $fn_209
          local.tee 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 1
        i32.load offset=12
        local.set 4
      end
      local.get 1
      local.get 5
      i32.store offset=16
      local.get 1
      i32.load offset=20
      drop
      local.get 4
      call $free
    end
    local.get 0
    i64.const 4294967296
    i64.store offset=460 align=4
    local.get 0
    i64.const 1
    i64.store offset=452 align=4
    local.get 0
    i64.const 0
    i64.store offset=444 align=4
    local.get 0
    i64.const 4294967296
    i64.store offset=436 align=4
    local.get 0
    i64.const 1
    i64.store offset=428 align=4
    local.get 0
    i64.const 0
    i64.store offset=420 align=4
    local.get 0
    i64.const 4294967296
    i64.store offset=412 align=4
    local.get 0
    i64.const 1
    i64.store offset=404 align=4
    local.get 0
    i64.const 0
    i64.store offset=396 align=4
    local.get 0
    i32.const 1832160
    i32.store
    local.get 0
    i32.const 468
    i32.add
    local.get 9
    call $fn_5077
    local.get 0
    i32.const 480
    i32.add
    local.get 11
    call $fn_5078
    block  ;; label = @1
      local.get 6
      i32.load
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.const 1853300
      i32.eq
      br_if 0 (;@1;)
      local.get 5
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    local.get 5
    i32.store offset=492
    local.get 0
    i32.const 1
    i32.store offset=544
    local.get 0
    i64.const 0
    i64.store offset=536 align=4
    local.get 0
    i64.const 4294967296
    i64.store offset=528 align=4
    local.get 0
    i64.const 1
    i64.store offset=520 align=4
    local.get 0
    i64.const 0
    i64.store offset=512 align=4
    local.get 0
    i64.const 4294967296
    i64.store offset=504 align=4
    local.get 0
    i64.const 0
    i64.store offset=496 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=548 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=564 align=4
    local.get 0
    i32.const 0
    i32.store8 offset=596
    local.get 0
    i64.const 4294967296
    i64.store offset=588 align=4
    local.get 0
    i64.const 1
    i64.store offset=580 align=4
    local.get 0
    i32.const 0
    i32.store offset=616
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=600 align=4
    local.get 0
    i32.const 0
    i32.store8 offset=676
    local.get 0
    i32.const 0
    i32.store8 offset=704
    local.get 0
    i64.const 4294967296
    i64.store offset=644 align=4
    local.get 0
    i64.const 0
    i64.store offset=636 align=4
    local.get 0
    i64.const 4294967296
    i64.store offset=628 align=4
    local.get 0
    i64.const 1
    i64.store offset=620 align=4
    local.get 0
    i64.const 0
    i64.store offset=708 align=4
    local.get 0
    i64.const 4286578687
    i64.store offset=696 align=4
    local.get 0
    i64.const 4286578687
    i64.store offset=668 align=4
    local.get 0
    v128.const i32x4 0x7f7fffff 0xff7fffff 0x00000000 0x7f7fffff
    v128.store offset=680 align=4
    local.get 0
    v128.const i32x4 0x7f7fffff 0xff7fffff 0x00000000 0x7f7fffff
    v128.store offset=652 align=4
    local.get 2
    i32.load offset=4
    local.set 5
    local.get 2
    i32.const 0
    i32.store offset=4
    local.get 0
    i32.const 0
    i32.store offset=728
    local.get 0
    i32.const 0
    i32.store8 offset=726
    local.get 0
    i32.const 0
    i32.store16 offset=724
    local.get 0
    local.get 5
    i32.store offset=720
    local.get 1
    i32.const 368
    i32.add
    global.set 0
    local.get 0
    block  ;; label = @1
      local.get 2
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
    block  ;; label = @1
      local.get 2
      i32.load offset=8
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
    i32.load offset=16
    local.tee 0
    if  ;; label = @1
      local.get 2
      i32.load offset=12
      local.tee 4
      local.get 0
      i32.const 320
      i32.mul
      i32.add
      local.set 0
      loop  ;; label = @2
        local.get 4
        i32.const 28
        i32.add
        call $fn_394
        drop
        local.get 4
        i32.const 320
        i32.add
        local.tee 4
        local.get 0
        i32.lt_u
        br_if 0 (;@2;)
      end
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
    local.get 2
    i32.load offset=28
    local.tee 0
    if  ;; label = @1
      local.get 2
      i32.load offset=24
      local.tee 4
      local.get 0
      i32.const 284
      i32.mul
      i32.add
      local.set 0
      loop  ;; label = @2
        local.get 4
        i32.const 8
        i32.add
        call $fn_394
        drop
        local.get 4
        i32.const 284
        i32.add
        local.tee 4
        local.get 0
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.load8_u offset=32
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      i32.load offset=24
      call $free_if_nonzero_208
    end
    local.get 3
    i32.const 352
    i32.add
    call $fn_209
    drop
    local.get 3
    i32.const 332
    i32.add
    call $fn_209
    drop
    local.get 3
    i32.load8_s offset=331
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=328
      drop
      local.get 3
      i32.load offset=320
      call $free
    end
    local.get 3
    i32.const 32
    i32.add
    call $fn_394
    drop
    local.get 3
    i32.load
    local.tee 5
    if  ;; label = @1
      local.get 5
      local.tee 0
      local.get 3
      i32.load offset=4
      local.tee 4
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 5
          local.get 4
          i32.const 4
          i32.sub
          call $fn_209
          local.tee 4
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        i32.load
        local.set 0
      end
      local.get 3
      local.get 5
      i32.store offset=4
      local.get 3
      i32.load offset=8
      drop
      local.get 0
      call $free
    end
    local.get 2
    i32.const 416
    i32.add
    global.set 0
    local.get 10
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 6955
  ;; Public source: portable::xy_to_2pt_conical_strip(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 426
  (func $fn_6955 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 0
    i32.load offset=4
    v128.load32_splat offset=64
    local.get 5
    local.get 5
    f32x4.mul
    f32x4.sub
    f32x4.sqrt
    f32x4.add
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
  ;; Function 6956
  ;; Initial table slot: 6286
  (func $fn_6956 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    i32.const 0
    call $fn_4338)
  ;; Function 6957
  ;; Initial table slot: 6285
  (func $fn_6957 (type 4) (param i32 i32 i32)
    local.get 0
    i32.const 4
    i32.add
    i32.const -1
    local.get 1
    local.get 2
    call $fn_1227)
  ;; Function 6958
  ;; Initial table slot: 6284
  (func $fn_6958 (type 2) (param i32 i32)
    local.get 0
    i32.const 4
    i32.add
    local.get 1
    call $fn_224)
  ;; Function 6959
  ;; Public source: skia::textlayout::ParagraphBuilderImpl::addText(std::__2::basic_string<char16_t, std::__2::char_traits<char16_t>, std::__2::allocator<char16_t>> const&) | modules/skparagraph/src/ParagraphBuilderImpl.cpp | match: exact
  ;; Initial table slot: 6283
  (func $fn_6959 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 12
    i32.add
    local.tee 3
    local.get 1
    call $fn_4882
    local.get 0
    i32.const 4
    i32.add
    i32.const -1
    local.get 2
    i32.load offset=12
    local.tee 0
    i32.const 8
    i32.add
    local.get 0
    i32.load
    call $fn_1227
    local.get 3
    call $fn_209
    drop
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6960
  ;; Initial table slot: 6282
  (func $fn_6960 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    i32.load offset=1112
    local.get 1
    i32.load offset=1116
    local.tee 0
    i32.const 276
    i32.mul
    i32.add
    i32.const 276
    i32.sub
    local.get 1
    i32.const 3600
    i32.add
    local.get 0
    select
    call $fn_476
    drop)
  ;; Function 6961
  ;; Initial table slot: 6281
  (func $fn_6961 (type 0) (param i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=1116
      local.tee 1
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 1
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=1112
      local.get 1
      i32.const 276
      i32.mul
      i32.add
      i32.const 276
      i32.sub
      call $fn_394
      drop
      local.get 0
      local.get 0
      i32.load offset=1116
      i32.const 1
      i32.sub
      local.tee 1
      i32.store offset=1116
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=2264
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      i32.load
      local.tee 4
      local.get 0
      i32.load offset=2260
      local.get 2
      i32.const 284
      i32.mul
      i32.add
      local.tee 2
      i32.const 284
      i32.sub
      i32.load
      i32.eq
      if  ;; label = @2
        local.get 2
        i32.const 276
        i32.sub
        call $fn_394
        drop
        local.get 0
        local.get 0
        i32.load offset=2264
        i32.const 1
        i32.sub
        i32.store offset=2264
        local.get 0
        i32.load offset=1116
        local.set 1
        br 1 (;@1;)
      end
      local.get 2
      i32.const 280
      i32.sub
      local.get 4
      i32.store
    end
    local.get 3
    local.get 0
    i32.load offset=4
    i32.load
    local.tee 2
    i32.store offset=12
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 0
    i32.const 2260
    i32.add
    local.get 3
    i32.const 12
    i32.add
    local.get 3
    i32.const 8
    i32.add
    local.get 0
    i32.load offset=1112
    local.get 1
    i32.const 276
    i32.mul
    i32.add
    i32.const 276
    i32.sub
    local.get 0
    i32.const 3600
    i32.add
    local.get 1
    select
    call $via_paragraph_builder_make_2324
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6962
  ;; Initial table slot: 6280
  (func $fn_6962 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.const 1112
      i32.add
      local.tee 2
      i32.load offset=4
      local.tee 3
      local.get 2
      i32.load offset=8
      i32.const 1
      i32.shr_u
      i32.lt_s
      if  ;; label = @2
        local.get 2
        i32.load
        local.get 3
        i32.const 276
        i32.mul
        i32.add
        local.get 1
        call $fn_476
        drop
        br 1 (;@1;)
      end
      local.get 3
      i32.const 15561475
      i32.ge_u
      if  ;; label = @2
        call $fn_230
        local.get 2
        i32.load offset=4
        local.set 3
      end
      local.get 4
      i64.const 15561475
      i64.store offset=24
      local.get 4
      i32.const 276
      i32.store offset=16
      local.get 4
      i32.const 8
      i32.add
      local.get 4
      i32.const 16
      i32.add
      local.get 3
      i32.const 1
      i32.add
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 4
      i32.load offset=8
      local.get 2
      i32.load offset=4
      i32.const 276
      i32.mul
      i32.add
      local.get 1
      call $fn_476
      drop
      local.get 4
      i64.load offset=8
      local.tee 8
      i32.wrap_i64
      local.set 6
      local.get 2
      i32.load offset=4
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 6
          local.get 3
          i32.const 276
          i32.mul
          local.tee 7
          i32.add
          local.get 2
          i32.load
          local.get 7
          i32.add
          call $fn_476
          drop
          local.get 2
          i32.load
          local.get 7
          i32.add
          call $fn_394
          drop
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 2
          i32.load offset=4
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.load8_u offset=8
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        i32.load
        call $free_if_nonzero_208
      end
      local.get 2
      local.get 6
      i32.store
      local.get 2
      local.get 8
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.const 276
      i32.div_u
      i32.const 1
      i32.shl
      i32.const 1
      i32.or
      i32.store offset=8
    end
    local.get 2
    local.get 2
    i32.load offset=4
    i32.const 1
    i32.add
    i32.store offset=4
    local.get 4
    i32.const 32
    i32.add
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=2264
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=2260
        local.get 2
        i32.const 284
        i32.mul
        i32.add
        local.tee 3
        i32.const 280
        i32.sub
        i32.load
        local.get 0
        i32.load offset=4
        i32.load
        i32.eq
        if  ;; label = @3
          local.get 3
          i32.const 276
          i32.sub
          local.get 1
          call $fn_5088
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=2264
          local.tee 2
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        i32.load offset=4
        i32.load
        local.tee 3
        local.get 0
        i32.load offset=2260
        local.get 2
        i32.const 284
        i32.mul
        i32.add
        local.tee 1
        i32.const 284
        i32.sub
        i32.load
        i32.eq
        if  ;; label = @3
          local.get 1
          i32.const 276
          i32.sub
          call $fn_394
          drop
          local.get 0
          local.get 0
          i32.load offset=2264
          i32.const 1
          i32.sub
          i32.store offset=2264
          br 1 (;@2;)
        end
        local.get 1
        i32.const 280
        i32.sub
        local.get 3
        i32.store
      end
      local.get 5
      local.get 0
      i32.load offset=4
      i32.load
      local.tee 1
      i32.store offset=12
      local.get 5
      local.get 1
      i32.store offset=8
      local.get 0
      i32.const 2260
      i32.add
      local.get 5
      i32.const 12
      i32.add
      local.get 5
      i32.const 8
      i32.add
      local.get 0
      i32.load offset=1112
      local.get 0
      i32.load offset=1116
      local.tee 1
      i32.const 276
      i32.mul
      i32.add
      i32.const 276
      i32.sub
      local.get 0
      i32.const 3600
      i32.add
      local.get 1
      select
      call $via_paragraph_builder_make_2324
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6963
  ;; Initial table slot: 6279
  (func $fn_6963 (type 0) (param i32)
    local.get 0
    call $fn_4339
    call $free)
  ;; Function 6964
  ;; Public source: portable::mipmap_linear_finish(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 425
  (func $fn_6964 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 1
    v128.load offset=128 align=1
    local.tee 12
    local.get 4
    local.get 12
    f32x4.sub
    local.get 1
    v128.load32_splat offset=392
    local.tee 4
    f32x4.mul
    f32x4.add
    local.get 1
    v128.load offset=192 align=1
    local.tee 12
    local.get 5
    local.get 12
    f32x4.sub
    local.get 4
    f32x4.mul
    f32x4.add
    local.get 1
    v128.load offset=256 align=1
    local.tee 5
    local.get 4
    local.get 6
    local.get 5
    f32x4.sub
    f32x4.mul
    f32x4.add
    local.get 1
    v128.load offset=320 align=1
    local.tee 5
    local.get 4
    local.get 7
    local.get 5
    f32x4.sub
    f32x4.mul
    f32x4.add
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6965
  ;; Initial table slot: 6197
  (func $fn_6965 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      if  ;; label = @2
        local.get 3
        local.get 1
        i64.load offset=32 align=4
        i64.store offset=40
        local.get 3
        local.get 1
        v128.load offset=16 align=4
        v128.store offset=24 align=8
        local.get 3
        local.get 1
        v128.load align=4
        v128.store offset=8 align=8
        local.get 3
        i32.const 8
        i32.add
        local.tee 4
        local.get 2
        i32.load offset=12
        local.tee 1
        f32.load
        local.get 2
        f32.load offset=4
        f32.add
        local.get 1
        f32.load offset=4
        local.get 2
        f32.load offset=8
        f32.add
        call $fn_397
        local.get 2
        i32.load
        local.get 0
        local.get 4
        i32.const 0
        call $fn_927
        br 1 (;@1;)
      end
      local.get 2
      local.get 2
      i32.load offset=16
      i32.const 1
      i32.add
      i32.store offset=16
    end
    local.get 2
    local.get 2
    i32.load offset=12
    i32.const 8
    i32.add
    i32.store offset=12
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 6966
  ;; Public source: std::__2::__function::__func<skia::textlayout::ParagraphImpl::getPath(int, SkPath*)::$_0::operator()(skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*) const::'lambda'(skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&), std::__2::allocator<skia::textlayout::ParagraphImpl::getPath(int, SkPath*)::$_0::operator()(skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*) const::'lambda'(skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&)>, void (skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&)>::operator()(skia::textlayout::SkRange<unsigned long>&&, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&) | modules/skparagraph/src/ParagraphImpl.cpp | match: likely
  ;; Initial table slot: 6277
  (func $fn_6966 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      local.get 3
      i32.load offset=8
      if  ;; label = @2
        local.get 2
        f32.load offset=60
        local.set 8
        local.get 0
        i32.load offset=4
        i32.load
        local.get 0
        i32.load offset=8
        local.tee 2
        f32.load offset=104
        local.set 9
        local.get 2
        f32.load offset=112
        local.set 10
        local.get 1
        i32.const 20
        i32.add
        local.tee 7
        local.tee 4
        local.get 2
        f32.load offset=88
        local.get 2
        f32.load offset=80
        f32.add
        f32.store
        local.get 4
        local.get 2
        f32.load offset=84
        f32.const 0x0p+0 (;=0;)
        f32.add
        f32.store offset=4
        local.get 3
        f32.load offset=12
        local.set 11
        local.get 1
        f32.load offset=20
        local.set 12
        local.get 1
        local.get 0
        i32.load offset=8
        local.tee 2
        f32.load offset=88
        local.get 2
        f32.load offset=80
        f32.add
        f32.store offset=40
        local.get 1
        local.get 2
        f32.load offset=84
        f32.const 0x0p+0 (;=0;)
        f32.add
        f32.store offset=44
        local.get 3
        f32.load offset=16
        local.set 13
        local.get 0
        i32.load offset=12
        local.set 2
        local.get 1
        local.get 1
        f32.load offset=44
        local.get 8
        local.get 10
        f32.const 0x1p-1 (;=0.5;)
        f32.mul
        local.get 9
        f32.sub
        f32.add
        f64.promote_f32
        f64.const 0x1p-1 (;=0.5;)
        f64.add
        f64.floor
        f32.demote_f64
        f32.add
        local.get 3
        f32.load offset=20
        f32.add
        f32.store offset=28
        local.get 1
        local.get 13
        local.get 12
        local.get 11
        f32.add
        f32.add
        f32.store offset=24
        local.get 1
        local.get 2
        i32.store offset=20
        local.get 3
        i32.load offset=4
        local.tee 2
        local.get 0
        i32.load offset=4
        i32.load
        i32.load offset=76
        local.tee 5
        i32.load offset=4
        local.tee 4
        i32.const 1
        i32.add
        i32.ge_u
        br_if 1 (;@1;)
        local.get 1
        i32.const 0
        i32.store offset=36
        local.get 1
        local.get 5
        i32.const 12
        i32.add
        local.tee 5
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        i32.store offset=32
        local.get 2
        local.get 4
        i32.ge_u
        br_if 1 (;@1;)
        local.get 1
        local.get 3
        i32.load offset=8
        i32.store offset=44
        local.get 1
        local.get 5
        local.get 4
        i32.const 3
        i32.shl
        i32.add
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        local.get 2
        i32.const 1
        i32.shl
        i32.add
        i32.const 12
        i32.add
        i32.store offset=40
        local.get 1
        local.get 1
        i64.load offset=40 align=4
        i64.store offset=8
        i32.const 20
        i32.add
        local.get 1
        i32.const 8
        i32.add
        i32.const 6197
        local.get 7
        call $fn_2571
        local.get 0
        i32.load offset=16
        local.tee 0
        local.get 0
        i32.load
        local.get 1
        i32.load offset=36
        i32.add
        i32.store
      end
      local.get 1
      i32.const 48
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 6967
  ;; Public source: std::__2::__function::__func<skia::textlayout::ParagraphImpl::getPath(int, SkPath*)::$_0::operator()(skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*) const::'lambda'(skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&), std::__2::allocator<skia::textlayout::ParagraphImpl::getPath(int, SkPath*)::$_0::operator()(skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*) const::'lambda'(skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&)>, void (skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&)>::__clone(std::__2::__function::__base<void (skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&)>*) const | modules/skparagraph/src/ParagraphImpl.cpp | match: likely
  ;; Initial table slot: 6274
  (func $fn_6967 (type 2) (param i32 i32)
    local.get 1
    i32.const 1832544
    i32.store
    local.get 1
    local.get 0
    v128.load offset=4 align=4
    v128.store offset=4 align=4)
  ;; Function 6968
  ;; Public source: std::__2::__function::__func<skia::textlayout::ParagraphImpl::getPath(int, SkPath*)::$_0::operator()(skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*) const::'lambda'(skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&), std::__2::allocator<skia::textlayout::ParagraphImpl::getPath(int, SkPath*)::$_0::operator()(skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*) const::'lambda'(skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&)>, void (skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&)>::__clone() const | modules/skparagraph/src/ParagraphImpl.cpp | match: likely
  ;; Initial table slot: 6273
  (func $fn_6968 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 20
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1832544
    i32.store
    local.get 1
    local.get 0
    v128.load offset=4 align=4
    v128.store offset=4 align=4
    local.get 1)
  ;; Function 6969
  ;; Public source: std::__2::__function::__func<skia::textlayout::ParagraphImpl::getPath(int, SkPath*)::$_0, std::__2::allocator<skia::textlayout::ParagraphImpl::getPath(int, SkPath*)::$_0>, bool (skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*)>::operator()(skia::textlayout::Run const*&&, float&&, skia::textlayout::SkRange<unsigned long>&&, float*&&) | modules/skparagraph/src/ParagraphImpl.cpp | match: likely
  ;; Initial table slot: 6271
  (func $fn_6969 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i64 f32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    local.get 4
    i32.load
    local.get 2
    f32.load
    local.set 8
    local.get 3
    i64.load align=4
    local.set 7
    local.get 5
    local.get 1
    i32.load
    local.tee 6
    i32.store offset=44
    local.get 0
    i32.load offset=4
    local.set 2
    local.get 5
    local.get 7
    i64.store offset=32
    local.get 0
    i64.load offset=8 align=4
    local.set 7
    i32.const 20
    local.set 3
    i32.const 20
    call $allocate_or_abort_207
    local.tee 1
    local.get 7
    i64.store offset=12 align=4
    local.get 1
    local.get 2
    i32.store offset=8
    local.get 1
    i32.const 1832544
    i32.store
    local.get 1
    local.get 5
    i32.const 44
    i32.add
    i32.store offset=4
    local.get 5
    local.get 1
    i32.store offset=24
    local.get 5
    local.get 5
    i64.load offset=32
    i64.store
    local.get 2
    i32.const 1
    local.get 6
    local.get 8
    local.get 5
    i32.const 0
    local.get 5
    i32.const 8
    i32.add
    local.tee 2
    call $fn_1182
    f32.store
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        local.get 5
        i32.load offset=24
        local.tee 1
        i32.eq
        if  ;; label = @3
          i32.const 16
          local.set 3
          br 1 (;@2;)
        end
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 1
      i32.load
      local.get 3
      i32.add
      i32.load
      call_indirect (type 0)
    end
    local.get 5
    i32.const 8
    i32.add
    local.tee 1
    local.get 0
    i32.load offset=8
    i32.const 0
    call $fn_391
    local.get 0
    i32.load offset=16
    i32.load
    local.get 1
    call $fn_533
    local.get 1
    call $fn_217
    drop
    local.get 5
    i32.const 48
    i32.add
    global.set 0
    i32.const 1)
  ;; Function 6970
  ;; Public source: std::__2::__function::__func<skia::textlayout::ParagraphImpl::getPath(int, SkPath*)::$_0, std::__2::allocator<skia::textlayout::ParagraphImpl::getPath(int, SkPath*)::$_0>, bool (skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*)>::__clone(std::__2::__function::__base<bool (skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*)>*) const | modules/skparagraph/src/ParagraphImpl.cpp | match: likely
  ;; Initial table slot: 6268
  (func $fn_6970 (type 2) (param i32 i32)
    local.get 1
    i32.const 1832508
    i32.store
    local.get 1
    local.get 0
    v128.load offset=4 align=4
    v128.store offset=4 align=4)
  ;; Function 6971
  ;; Public source: std::__2::__function::__func<skia::textlayout::ParagraphImpl::getPath(int, SkPath*)::$_0, std::__2::allocator<skia::textlayout::ParagraphImpl::getPath(int, SkPath*)::$_0>, bool (skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*)>::__clone() const | modules/skparagraph/src/ParagraphImpl.cpp | match: likely
  ;; Initial table slot: 6267
  (func $fn_6971 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 20
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1832508
    i32.store
    local.get 1
    local.get 0
    v128.load offset=4 align=4
    v128.store offset=4 align=4
    local.get 1)
  ;; Function 6972
  ;; Public source: std::__2::__function::__func<skia::textlayout::ParagraphImpl::extendedVisit(std::__2::function<void (int, skia::textlayout::Paragraph::ExtendedVisitorInfo const*)> const&)::$_0::operator()(skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*) const::'lambda'(skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&), std::__2::allocator<skia::textlayout::ParagraphImpl::extendedVisit(std::__2::function<void (int, skia::textlayout::Paragraph::ExtendedVisitorInfo const*)> const&)::$_0::operator()(skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*) const::'lambda'(skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&)>, void (skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&)>::operator()(skia::textlayout::SkRange<unsigned long>&&, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&) | modules/skparagraph/src/ParagraphImpl.cpp | match: likely
  ;; Initial table slot: 6265
  (func $fn_6972 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 880
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load offset=8
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          f32.load offset=60
          local.set 11
          local.get 0
          i32.load offset=4
          local.tee 1
          f32.load offset=104
          local.set 12
          local.get 1
          f32.load offset=112
          local.set 13
          local.get 4
          local.get 1
          f32.load offset=88
          local.get 1
          f32.load offset=80
          f32.add
          f32.store offset=72
          local.get 4
          local.get 1
          f32.load offset=84
          f32.const 0x0p+0 (;=0;)
          f32.add
          f32.store offset=76
          local.get 3
          f32.load offset=12
          local.set 14
          local.get 4
          f32.load offset=72
          local.set 15
          local.get 4
          local.get 0
          i32.load offset=4
          local.tee 1
          f32.load offset=88
          local.get 1
          f32.load offset=80
          f32.add
          f32.store offset=596
          local.get 4
          local.get 1
          f32.load offset=84
          f32.const 0x0p+0 (;=0;)
          f32.add
          f32.store offset=600
          local.get 4
          f32.load offset=600
          local.set 16
          local.get 4
          local.get 0
          i32.load offset=4
          local.tee 1
          f32.load offset=88
          local.get 1
          f32.load offset=80
          f32.add
          f32.store offset=860
          local.get 4
          local.get 1
          f32.load offset=84
          f32.const 0x0p+0 (;=0;)
          f32.add
          f32.store offset=864
          local.get 3
          f32.load offset=16
          local.set 17
          local.get 3
          f32.load offset=20
          local.set 18
          local.get 3
          f32.load offset=24
          local.set 19
          local.get 3
          f32.load offset=28
          local.set 20
          local.get 4
          f32.load offset=860
          local.set 9
          local.get 4
          f32.load offset=864
          local.set 10
          local.get 4
          i32.const 0
          i32.store offset=856
          local.get 4
          i32.const 0
          i32.store offset=596
          block (result i32)  ;; label = @4
            i32.const 0
            local.get 0
            i32.load offset=8
            i32.load
            i32.load offset=76
            i32.load offset=4
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            drop
            i32.const 0
            call $free_if_nonzero_208
            block  ;; label = @5
              local.get 1
              i32.const 17
              i32.ge_s
              if  ;; label = @6
                local.get 1
                i32.const 16
                call $fn_277
                local.set 5
                local.get 4
                local.get 1
                i32.store offset=856
                local.get 4
                local.get 5
                i32.store offset=596
                br 1 (;@5;)
              end
              local.get 4
              local.get 1
              i32.store offset=856
              local.get 4
              local.get 4
              i32.const 600
              i32.add
              local.tee 5
              i32.const 0
              local.get 1
              i32.const 0
              i32.gt_s
              local.tee 2
              select
              i32.store offset=596
              local.get 2
              br_if 0 (;@5;)
              local.get 1
              br 1 (;@4;)
            end
            local.get 5
            i32.const -1
            i32.xor
            local.get 1
            i32.const 4
            i32.shl
            local.get 5
            i32.add
            local.tee 1
            local.get 5
            i32.const 16
            i32.add
            local.tee 2
            local.get 1
            local.get 2
            i32.gt_u
            select
            i32.add
            i32.const -16
            i32.and
            i32.const 16
            i32.add
            local.tee 1
            if  ;; label = @5
              local.get 5
              i32.const 0
              local.get 1
              memory.fill
            end
            local.get 4
            i32.load offset=596
            local.set 6
            local.get 4
            i32.load offset=856
          end
          local.set 2
          local.get 0
          i32.load offset=8
          i32.load
          local.tee 5
          i32.load offset=76
          local.tee 7
          i32.load offset=4
          local.set 1
          local.get 4
          local.get 2
          i32.store offset=872
          local.get 4
          local.get 6
          i32.store offset=868
          local.get 4
          local.get 1
          i32.store offset=76
          local.get 4
          local.get 7
          local.get 1
          i32.const 3
          i32.shl
          i32.add
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          i32.const 24
          i32.add
          i32.store offset=72
          local.get 4
          i64.const 0
          i64.store offset=8
          local.get 4
          i64.const 0
          i64.store offset=24 align=4
          local.get 4
          local.get 4
          i64.load offset=868 align=4
          i64.store
          local.get 4
          local.get 4
          i64.load offset=72 align=4
          i64.store offset=16
          local.get 5
          i32.const 20
          i32.add
          local.get 4
          i32.const 16
          i32.add
          local.get 4
          i32.const 8
          i32.add
          local.get 4
          i32.const 0
          call $fn_924
          local.get 4
          i64.const 1099511627776
          i64.store offset=588 align=4
          local.get 4
          local.get 4
          i32.const 72
          i32.add
          i32.store offset=584
          local.get 3
          i32.load offset=8
          local.set 2
          block  ;; label = @4
            local.get 0
            i32.load offset=8
            i32.load
            local.tee 5
            i32.load offset=64
            i32.eqz
            if  ;; label = @5
              local.get 5
              i32.load offset=76
              local.tee 8
              local.get 8
              i32.load offset=4
              local.tee 6
              i32.const 3
              i32.shl
              i32.add
              i32.const 20
              i32.add
              local.set 7
              br 1 (;@4;)
            end
            local.get 4
            i32.const 72
            i32.add
            local.set 7
            local.get 2
            local.tee 1
            i32.const 129
            i32.ge_s
            if  ;; label = @5
              i32.const 0
              local.set 6
              local.get 1
              i32.const 1073741824
              i32.ge_u
              if  ;; label = @6
                call $fn_230
                local.get 4
                i32.load offset=588
                local.set 6
              end
              local.get 4
              i64.const 1073741823
              i64.store offset=32
              local.get 4
              i32.const 4
              i32.store offset=24
              local.get 4
              i32.const 868
              i32.add
              local.get 4
              i32.const 24
              i32.add
              local.get 2
              local.get 6
              i32.add
              f64.const 0x1p+0 (;=1;)
              call $fn_220
              local.get 4
              i32.load offset=872
              local.set 5
              local.get 4
              i32.load offset=868
              local.set 7
              block  ;; label = @6
                local.get 4
                i32.load offset=588
                i32.const 2
                i32.shl
                local.tee 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 7
                local.get 4
                i32.load offset=584
                local.get 1
                memory.copy
              end
              local.get 4
              i32.load8_u offset=592
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 4
                i32.load offset=584
                call $free_if_nonzero_208
              end
              local.get 4
              local.get 7
              i32.store offset=584
              local.get 4
              local.get 5
              i32.const 1
              i32.shr_u
              i32.const 1
              i32.or
              i32.store offset=592
              local.get 3
              i32.load offset=8
              local.set 1
            end
            local.get 4
            local.get 2
            i32.store offset=588
            local.get 1
            if (result i32)  ;; label = @5
              local.get 0
              i32.load offset=8
              local.set 5
              i32.const 0
              local.set 2
              loop  ;; label = @6
                local.get 2
                local.get 4
                i32.load offset=588
                i32.ge_s
                br_if 4 (;@2;)
                local.get 7
                local.get 2
                i32.const 2
                i32.shl
                local.tee 6
                i32.add
                local.get 5
                i32.load
                local.tee 8
                i32.load offset=64
                local.get 6
                local.get 8
                i32.load offset=76
                local.tee 8
                local.get 8
                i32.load offset=4
                i32.const 3
                i32.shl
                i32.add
                i32.add
                i32.load offset=20
                i32.add
                i32.store
                local.get 2
                i32.const 1
                i32.add
                local.tee 2
                local.get 1
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 4
              i32.load offset=588
            else
              local.get 2
            end
            i32.const 0
            i32.le_s
            br_if 2 (;@2;)
            local.get 0
            i32.load offset=8
            i32.load
            local.tee 5
            i32.load offset=76
            local.tee 8
            i32.load offset=4
            local.set 6
            local.get 1
            local.set 2
          end
          local.get 4
          local.get 16
          local.get 11
          local.get 13
          f32.const 0x1p-1 (;=0.5;)
          f32.mul
          local.get 12
          f32.sub
          f32.add
          f64.promote_f32
          f64.const 0x1p-1 (;=0.5;)
          f64.add
          f64.floor
          f32.demote_f64
          f32.add
          f32.store offset=32
          local.get 4
          local.get 15
          local.get 14
          f32.add
          f32.store offset=28
          local.get 4
          local.get 2
          i32.extend16_s
          i32.store offset=44
          local.get 4
          local.get 10
          local.get 20
          f32.add
          local.get 10
          local.get 18
          f32.add
          f32.sub
          f32.store offset=40
          local.get 4
          local.get 9
          local.get 19
          f32.add
          local.get 9
          local.get 17
          f32.add
          f32.sub
          f32.store offset=36
          local.get 4
          local.get 5
          i32.const 20
          i32.add
          i32.store offset=24
          local.get 3
          i32.load offset=4
          local.tee 1
          local.get 6
          i32.ge_u
          br_if 1 (;@2;)
          local.get 4
          local.get 8
          i32.const 12
          i32.add
          local.tee 2
          local.get 1
          i32.const 3
          i32.shl
          i32.add
          i32.store offset=52
          local.get 4
          local.get 2
          local.get 6
          i32.const 3
          i32.shl
          i32.add
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          local.get 1
          i32.const 1
          i32.shl
          i32.add
          i32.const 12
          i32.add
          i32.store offset=48
          local.get 1
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
          local.get 1
          local.get 4
          i32.load offset=856
          i32.ge_s
          br_if 1 (;@2;)
          local.get 4
          i32.const 0
          i32.store offset=64
          local.get 4
          local.get 7
          i32.store offset=60
          local.get 4
          local.get 4
          i32.load offset=596
          local.get 1
          i32.const 4
          i32.shl
          i32.add
          i32.store offset=56
          local.get 0
          i32.load offset=12
          local.get 4
          local.get 0
          i32.load offset=16
          i32.load
          i32.store offset=868
          local.get 4
          local.get 4
          i32.const 24
          i32.add
          i32.store offset=876
          i32.load offset=16
          local.tee 0
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          local.get 4
          i32.const 868
          i32.add
          local.get 4
          i32.const 876
          i32.add
          local.get 0
          i32.load
          i32.load offset=24
          call_indirect (type 4)
          local.get 4
          i32.load8_u offset=592
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 4
            i32.load offset=584
            call $free_if_nonzero_208
          end
          local.get 4
          i32.load offset=856
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.load offset=596
          local.tee 0
          local.get 4
          i32.const 600
          i32.add
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          call $free_if_nonzero_208
        end
        local.get 4
        i32.const 880
        i32.add
        global.set 0
        return
      end
      unreachable
    end
    call $fn_237
    unreachable)
  ;; Function 6973
  ;; Public source: std::__2::__function::__func<skia::textlayout::ParagraphImpl::extendedVisit(std::__2::function<void (int, skia::textlayout::Paragraph::ExtendedVisitorInfo const*)> const&)::$_0::operator()(skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*) const::'lambda'(skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&), std::__2::allocator<skia::textlayout::ParagraphImpl::extendedVisit(std::__2::function<void (int, skia::textlayout::Paragraph::ExtendedVisitorInfo const*)> const&)::$_0::operator()(skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*) const::'lambda'(skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&)>, void (skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&)>::__clone(std::__2::__function::__base<void (skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&)>*) const | modules/skparagraph/src/ParagraphImpl.cpp | match: likely
  ;; Initial table slot: 6262
  (func $fn_6973 (type 2) (param i32 i32)
    local.get 1
    i32.const 1832472
    i32.store
    local.get 1
    local.get 0
    v128.load offset=4 align=4
    v128.store offset=4 align=4)
  ;; Function 6974
  ;; Public source: portable::mipmap_linear_update(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 424
  (func $fn_6974 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 7
    v128.store offset=320 align=4
    local.get 12
    local.get 6
    v128.store offset=256 align=4
    local.get 12
    local.get 5
    v128.store offset=192 align=4
    local.get 12
    local.get 4
    v128.store offset=128 align=4
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 12
    v128.load align=1
    local.get 12
    v128.load32_splat offset=384
    f32x4.mul
    local.get 12
    v128.load offset=64 align=1
    local.get 12
    v128.load32_splat offset=388
    f32x4.mul
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6975
  ;; Public source: std::__2::__function::__func<skia::textlayout::ParagraphImpl::extendedVisit(std::__2::function<void (int, skia::textlayout::Paragraph::ExtendedVisitorInfo const*)> const&)::$_0::operator()(skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*) const::'lambda'(skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&), std::__2::allocator<skia::textlayout::ParagraphImpl::extendedVisit(std::__2::function<void (int, skia::textlayout::Paragraph::ExtendedVisitorInfo const*)> const&)::$_0::operator()(skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*) const::'lambda'(skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&)>, void (skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&)>::__clone() const | modules/skparagraph/src/ParagraphImpl.cpp | match: likely
  ;; Initial table slot: 6261
  (func $fn_6975 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 20
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1832472
    i32.store
    local.get 1
    local.get 0
    v128.load offset=4 align=4
    v128.store offset=4 align=4
    local.get 1)
  ;; Function 6976
  ;; Public source: std::__2::__function::__func<skia::textlayout::ParagraphImpl::extendedVisit(std::__2::function<void (int, skia::textlayout::Paragraph::ExtendedVisitorInfo const*)> const&)::$_0, std::__2::allocator<skia::textlayout::ParagraphImpl::extendedVisit(std::__2::function<void (int, skia::textlayout::Paragraph::ExtendedVisitorInfo const*)> const&)::$_0>, bool (skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*)>::operator()(skia::textlayout::Run const*&&, float&&, skia::textlayout::SkRange<unsigned long>&&, float*&&) | modules/skparagraph/src/ParagraphImpl.cpp | match: likely
  ;; Initial table slot: 6259
  (func $fn_6976 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i64 f32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    local.get 4
    i32.load
    local.get 2
    f32.load
    local.set 7
    local.get 3
    i64.load align=4
    local.set 6
    local.get 5
    local.get 1
    i32.load
    local.tee 3
    i32.store offset=44
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 5
    local.get 6
    i64.store offset=32
    local.get 0
    i64.load offset=8 align=4
    local.set 6
    i32.const 20
    local.set 2
    i32.const 20
    call $allocate_or_abort_207
    local.tee 0
    local.get 6
    i64.store offset=12 align=4
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.const 1832472
    i32.store
    local.get 0
    local.get 5
    i32.const 44
    i32.add
    i32.store offset=8
    local.get 5
    local.get 0
    i32.store offset=24
    local.get 5
    local.get 5
    i64.load offset=32
    i64.store
    local.get 1
    i32.const 1
    local.get 3
    local.get 7
    local.get 5
    i32.const 0
    local.get 5
    i32.const 8
    i32.add
    local.tee 1
    call $fn_1182
    f32.store
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        local.get 5
        i32.load offset=24
        local.tee 0
        i32.eq
        if  ;; label = @3
          i32.const 16
          local.set 2
          br 1 (;@2;)
        end
        local.get 0
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 0
      i32.load
      local.get 2
      i32.add
      i32.load
      call_indirect (type 0)
    end
    local.get 5
    i32.const 48
    i32.add
    global.set 0
    i32.const 1)
  ;; Function 6977
  ;; Public source: std::__2::__function::__func<skia::textlayout::ParagraphImpl::extendedVisit(std::__2::function<void (int, skia::textlayout::Paragraph::ExtendedVisitorInfo const*)> const&)::$_0, std::__2::allocator<skia::textlayout::ParagraphImpl::extendedVisit(std::__2::function<void (int, skia::textlayout::Paragraph::ExtendedVisitorInfo const*)> const&)::$_0>, bool (skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*)>::__clone(std::__2::__function::__base<bool (skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*)>*) const | modules/skparagraph/src/ParagraphImpl.cpp | match: likely
  ;; Initial table slot: 6256
  (func $fn_6977 (type 2) (param i32 i32)
    local.get 1
    i32.const 1832436
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 1
    local.get 0
    i32.load offset=12
    i32.store offset=12)
  ;; Function 6978
  ;; Public source: std::__2::__function::__func<skia::textlayout::ParagraphImpl::extendedVisit(std::__2::function<void (int, skia::textlayout::Paragraph::ExtendedVisitorInfo const*)> const&)::$_0, std::__2::allocator<skia::textlayout::ParagraphImpl::extendedVisit(std::__2::function<void (int, skia::textlayout::Paragraph::ExtendedVisitorInfo const*)> const&)::$_0>, bool (skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*)>::__clone() const | modules/skparagraph/src/ParagraphImpl.cpp | match: likely
  ;; Initial table slot: 6255
  (func $fn_6978 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 16
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1832436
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
  ;; Function 6979
  ;; Initial table slot: 6253
  (func $fn_6979 (type 79) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local f32 f32 f32 f32 i64 i64 i64 i64 i64 i64 i64)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 7
    global.set 0
    local.get 12
    i32.load8_u
    local.get 6
    f32.load
    local.set 15
    local.get 5
    i64.load align=4
    local.set 19
    local.get 4
    i64.load align=4
    local.set 20
    local.get 3
    i64.load align=4
    local.set 21
    local.get 2
    i64.load align=4
    local.set 22
    local.get 1
    i64.load align=4
    local.set 18
    local.get 10
    i64.load align=4
    local.set 23
    local.get 9
    i64.load align=4
    local.set 17
    local.get 7
    local.get 11
    i32.load offset=24
    i32.store offset=88
    local.get 7
    local.get 11
    i64.load offset=16 align=4
    i64.store offset=80
    local.get 7
    local.get 11
    v128.load align=4
    v128.store offset=64 align=8
    local.get 0
    i32.load offset=4
    local.set 5
    local.get 7
    local.get 17
    i64.store offset=8
    local.get 7
    local.get 23
    i64.store offset=16
    local.get 7
    local.get 18
    i64.store offset=24
    local.get 7
    local.get 22
    i64.store offset=32
    local.get 7
    local.get 21
    i64.store offset=40
    local.get 7
    local.get 20
    i64.store offset=48
    local.get 7
    local.get 19
    i64.store offset=56
    local.get 7
    local.get 15
    f32.store offset=108
    local.get 5
    i32.load offset=468
    local.tee 1
    local.get 5
    i32.load offset=472
    local.tee 12
    i32.const 284
    i32.mul
    i32.add
    local.set 3
    local.get 1
    local.set 11
    local.get 12
    if  ;; label = @1
      local.get 18
      i32.wrap_i64
      local.set 4
      loop  ;; label = @2
        local.get 11
        local.get 11
        local.get 12
        i32.const 1
        i32.shr_u
        local.tee 6
        i32.const 284
        i32.mul
        i32.add
        local.tee 2
        i32.const 284
        i32.add
        local.get 2
        i32.load offset=4
        local.get 4
        i32.gt_u
        local.tee 2
        select
        local.set 11
        local.get 6
        local.get 12
        local.get 6
        i32.const -1
        i32.xor
        i32.add
        local.get 2
        select
        local.tee 12
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 3
      local.get 11
      i32.eq
      br_if 0 (;@1;)
      local.get 18
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      local.set 2
      local.get 11
      local.set 12
      loop  ;; label = @2
        local.get 2
        local.get 12
        i32.load
        i32.le_u
        if  ;; label = @3
          local.get 12
          local.set 3
          br 2 (;@1;)
        end
        local.get 12
        i32.const 284
        i32.add
        local.tee 12
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 3
      local.get 11
      i32.eq
      if  ;; label = @2
        local.get 7
        i32.const 1868344
        i64.load
        i64.store offset=96
        br 1 (;@1;)
      end
      local.get 7
      local.get 3
      local.get 1
      i32.sub
      i32.const 284
      i32.div_s
      i32.store offset=100
      local.get 7
      local.get 11
      local.get 1
      i32.sub
      i32.const 284
      i32.div_s
      i32.store offset=96
    end
    local.get 7
    local.get 5
    i32.store offset=92
    local.get 5
    i32.const 612
    i32.add
    local.get 7
    i32.const 92
    i32.add
    local.get 7
    i32.const 8
    i32.add
    local.get 7
    i32.const 16
    i32.add
    local.get 7
    i32.const 96
    i32.add
    local.get 7
    i32.const 24
    i32.add
    local.get 7
    i32.const 32
    i32.add
    local.get 7
    i32.const 40
    i32.add
    local.get 7
    i32.const 48
    i32.add
    local.get 7
    i32.const 56
    i32.add
    local.get 7
    i32.const 108
    i32.add
    local.get 7
    i32.const -64
    i32.sub
    local.tee 1
    call $fn_4345
    local.set 6
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      f32.load
      local.set 14
      local.get 1
      local.set 0
      global.get 0
      i32.const 32
      i32.sub
      local.tee 3
      global.set 0
      local.get 3
      i32.const 28
      i32.add
      local.set 2
      block  ;; label = @2
        local.get 5
        i32.load offset=340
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
      local.get 2
      local.get 1
      i32.store
      block  ;; label = @2
        local.get 5
        i32.load8_s offset=339
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 3
          local.get 5
          i32.load offset=336
          i32.store offset=24
          local.get 3
          local.get 5
          i64.load offset=328 align=4
          i64.store offset=16
          br 1 (;@2;)
        end
        local.get 3
        i32.const 16
        i32.add
        local.get 5
        i32.load offset=328
        local.get 5
        i32.load offset=332
        call $via_paragraph_builder_make_3272
      end
      block  ;; label = @2
        local.get 2
        i32.load
        i32.load
        if  ;; label = @3
          local.get 0
          local.get 2
          call $fn_234
          drop
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 5
          i32.load8_s offset=339
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 3
            local.get 5
            i32.load offset=336
            i32.store offset=8
            local.get 3
            local.get 5
            i64.load offset=328 align=4
            i64.store
            br 1 (;@3;)
          end
          local.get 3
          local.get 5
          i32.load offset=328
          local.get 5
          i32.load offset=332
          call $via_paragraph_builder_make_3272
        end
        local.get 0
        local.get 3
        call $fn_4882
        local.get 3
        i32.load8_s offset=11
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=8
        drop
        local.get 3
        i32.load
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
      local.get 2
      call $fn_209
      drop
      local.get 3
      i32.const 32
      i32.add
      global.set 0
      local.get 0
      local.set 4
      i32.const 0
      local.set 1
      i32.const 0
      local.set 9
      global.get 0
      i32.const 32
      i32.sub
      local.tee 12
      global.set 0
      local.get 6
      f32.load offset=72
      local.set 13
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 6
            i32.load offset=48
            local.tee 0
            local.get 6
            i32.load offset=44
            i32.eq
            br_if 0 (;@4;)
            local.get 6
            i32.load
            local.set 3
            block  ;; label = @5
              local.get 0
              i32.const 1
              i32.sub
              local.tee 2
              i32.const 0
              i32.ge_s
              if  ;; label = @6
                local.get 2
                local.get 3
                i32.load offset=516
                i32.lt_s
                br_if 1 (;@5;)
              end
              unreachable
            end
            local.get 3
            i32.load offset=512
            local.get 2
            i32.const 36
            i32.mul
            i32.add
            i32.load8_u offset=30
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 6
            i32.load offset=48
            local.tee 8
            i32.const 1
            i32.sub
            local.tee 0
            local.get 6
            i32.load offset=40
            local.tee 2
            i32.gt_u
            if  ;; label = @5
              local.get 6
              i32.load
              local.tee 2
              i32.load offset=492
              local.tee 3
              i32.load
              block  ;; label = @6
                local.get 8
                i32.const 2
                i32.sub
                local.tee 8
                i32.const 0
                i32.ge_s
                if  ;; label = @7
                  local.get 8
                  local.get 2
                  i32.load offset=516
                  i32.lt_s
                  br_if 1 (;@6;)
                end
                unreachable
              end
              local.get 2
              i32.load offset=512
              local.get 8
              i32.const 36
              i32.mul
              i32.add
              i32.load offset=4
              local.tee 2
              i32.le_u
              br_if 2 (;@3;)
              local.get 8
              local.get 0
              local.get 2
              local.get 3
              i32.add
              i32.load8_u offset=8
              i32.const 13
              i32.eq
              select
              local.set 0
              local.get 6
              i32.load offset=40
              local.set 2
            end
            local.get 0
            local.get 2
            i32.gt_u
            if  ;; label = @5
              loop  ;; label = @6
                local.get 6
                i32.load
                local.set 3
                block  ;; label = @7
                  local.get 2
                  i32.const 0
                  i32.ge_s
                  if  ;; label = @8
                    local.get 2
                    local.get 3
                    i32.load offset=516
                    i32.lt_s
                    br_if 1 (;@7;)
                  end
                  unreachable
                end
                local.get 13
                local.get 3
                i32.load offset=512
                local.get 2
                i32.const 36
                i32.mul
                i32.add
                f32.load offset=20
                f32.add
                local.set 13
                local.get 2
                i32.const 1
                i32.add
                local.tee 2
                local.get 0
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 6
            i32.load
            local.set 8
            local.get 6
            i32.load offset=12
            local.set 2
            block  ;; label = @5
              local.get 0
              local.get 0
              local.get 6
              i32.load offset=44
              i32.gt_u
              i32.sub
              local.tee 3
              i32.const 0
              i32.ge_s
              if  ;; label = @6
                local.get 3
                local.get 8
                i32.load offset=516
                i32.lt_s
                br_if 1 (;@5;)
              end
              unreachable
            end
            local.get 12
            local.get 8
            i32.load offset=512
            local.get 3
            i32.const 36
            i32.mul
            i32.add
            i64.load32_u offset=8
            i64.store32 offset=20
            local.get 12
            local.get 2
            i32.store offset=16
            local.get 12
            local.get 12
            i64.load offset=16 align=4
            i64.store offset=8
            local.get 12
            i32.const 24
            i32.add
            local.get 8
            local.get 12
            i32.const 8
            i32.add
            call $fn_2989
            local.get 6
            local.get 12
            i64.load offset=24
            local.tee 17
            i64.store offset=4 align=4
            local.get 6
            i32.const 0
            i32.store8 offset=162
            local.get 6
            i32.const 0
            i32.store16 offset=160
            i32.const 1
            local.set 9
            local.get 17
            i32.wrap_i64
            local.tee 2
            local.get 17
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            local.tee 8
            i32.ge_u
            br_if 0 (;@4;)
            local.get 6
            i32.load
            i32.load offset=468
            local.set 3
            loop  ;; label = @5
              local.get 3
              local.get 2
              i32.const 284
              i32.mul
              i32.add
              local.tee 10
              i32.load8_u offset=96
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 6
                i32.const 1
                i32.store8 offset=160
              end
              local.get 10
              i32.load offset=8
              if  ;; label = @6
                local.get 6
                i32.const 1
                i32.store8 offset=162
              end
              local.get 10
              i32.load offset=220
              local.get 10
              i32.load offset=216
              i32.ne
              if  ;; label = @6
                local.get 6
                i32.const 1
                i32.store8 offset=161
              end
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              local.get 8
              i32.ne
              br_if 0 (;@5;)
            end
          end
          block  ;; label = @4
            local.get 0
            local.get 6
            i32.load offset=44
            i32.le_u
            br_if 0 (;@4;)
            i32.const -1
            local.set 10
            loop  ;; label = @5
              block  ;; label = @6
                local.get 6
                i32.load
                local.set 8
                block  ;; label = @7
                  local.get 0
                  i32.const 1
                  i32.sub
                  local.tee 3
                  local.tee 2
                  i32.const 0
                  i32.ge_s
                  if  ;; label = @8
                    local.get 2
                    local.get 8
                    i32.load offset=516
                    i32.lt_s
                    br_if 1 (;@7;)
                  end
                  unreachable
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 8
                    i32.load offset=512
                    local.get 2
                    i32.const 36
                    i32.mul
                    i32.add
                    local.tee 11
                    i32.load
                    local.get 10
                    i32.eq
                    if  ;; label = @9
                      local.get 1
                      f32.load offset=48
                      local.set 16
                      br 1 (;@8;)
                    end
                    local.get 6
                    local.get 4
                    local.get 11
                    call $fn_4363
                    local.set 2
                    local.get 1
                    if  ;; label = @9
                      local.get 1
                      i32.const 188
                      i32.add
                      call $fn_209
                      drop
                      local.get 1
                      i32.load8_u offset=88
                      i32.const 1
                      i32.and
                      if  ;; label = @10
                        local.get 1
                        i32.load offset=80
                        call $free_if_nonzero_208
                      end
                      block  ;; label = @10
                        local.get 1
                        i32.load offset=76
                        local.tee 8
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 8
                        i32.const -1
                        i32.atomic.rmw.add
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 8
                        call $free_if_nonzero_208
                      end
                      block  ;; label = @10
                        local.get 1
                        i32.load offset=20
                        local.tee 8
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 8
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 8
                        local.get 8
                        i32.load
                        i32.load offset=8
                        call_indirect (type 0)
                      end
                      local.get 1
                      call $free
                    end
                    i32.const -1
                    local.set 10
                    local.get 14
                    local.get 2
                    f32.load offset=48
                    local.tee 16
                    f32.lt
                    if  ;; label = @9
                      local.get 2
                      local.set 1
                      br 2 (;@7;)
                    end
                    local.get 11
                    i32.load
                    local.set 10
                    local.get 2
                    local.set 1
                  end
                  local.get 13
                  local.get 16
                  f32.add
                  local.get 14
                  f32.gt
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 13
                  local.get 11
                  f32.load offset=20
                  f32.sub
                  local.set 13
                end
                local.get 3
                local.tee 0
                local.get 6
                i32.load offset=44
                i32.gt_u
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
            end
            local.get 6
            local.get 13
            f32.store offset=72
            local.get 6
            i32.load offset=96
            local.set 2
            local.get 6
            local.get 1
            i32.store offset=96
            local.get 2
            if  ;; label = @5
              local.get 2
              i32.const 188
              i32.add
              call $fn_209
              drop
              local.get 2
              i32.load8_u offset=88
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 2
                i32.load offset=80
                call $free_if_nonzero_208
              end
              block  ;; label = @6
                local.get 2
                i32.load offset=76
                local.tee 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.const -1
                i32.atomic.rmw.add
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 1
                call $free_if_nonzero_208
              end
              block  ;; label = @6
                local.get 2
                i32.load offset=20
                local.tee 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 1
                local.get 1
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              local.get 2
              call $free
              local.get 6
              i32.load offset=96
              local.set 1
            end
            local.get 1
            local.get 6
            i32.load
            i32.store
            local.get 6
            local.get 0
            i32.store offset=48
            local.get 6
            local.get 0
            i32.store offset=40
            local.get 1
            local.get 11
            i64.load offset=4 align=4
            i64.store32 offset=64
            local.get 6
            local.get 11
            i64.load32_u offset=8
            i64.store32 offset=24
            local.get 6
            local.get 11
            i64.load32_u offset=8
            i64.store32 offset=32
            local.get 6
            local.get 11
            i64.load32_u offset=8
            i64.store32 offset=16
            i32.const 0
            local.set 1
          end
          local.get 6
          i32.load offset=96
          local.set 2
          block  ;; label = @4
            block  ;; label = @5
              local.get 9
              if  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  br_if 0 (;@7;)
                  local.get 6
                  i32.load
                  local.set 2
                  block  ;; label = @8
                    local.get 6
                    i32.load offset=44
                    local.tee 0
                    i32.const 0
                    i32.ge_s
                    if  ;; label = @9
                      local.get 0
                      local.get 2
                      i32.load offset=516
                      i32.lt_s
                      br_if 1 (;@8;)
                    end
                    unreachable
                  end
                  local.get 6
                  local.get 4
                  local.get 2
                  i32.load offset=512
                  local.get 0
                  i32.const 36
                  i32.mul
                  i32.add
                  local.tee 3
                  call $fn_4363
                  local.set 0
                  local.get 1
                  if  ;; label = @8
                    local.get 1
                    i32.const 188
                    i32.add
                    call $fn_209
                    drop
                    local.get 1
                    i32.load8_u offset=88
                    i32.const 1
                    i32.and
                    if  ;; label = @9
                      local.get 1
                      i32.load offset=80
                      call $free_if_nonzero_208
                    end
                    block  ;; label = @9
                      local.get 1
                      i32.load offset=76
                      local.tee 2
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      i32.const -1
                      i32.atomic.rmw.add
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 2
                      call $free_if_nonzero_208
                    end
                    block  ;; label = @9
                      local.get 1
                      i32.load offset=20
                      local.tee 2
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 2
                      local.get 2
                      i32.load
                      i32.load offset=8
                      call_indirect (type 0)
                    end
                    local.get 1
                    call $free
                  end
                  local.get 6
                  i32.load offset=96
                  local.set 2
                  local.get 14
                  local.get 0
                  f32.load offset=48
                  f32.ge
                  if  ;; label = @8
                    local.get 6
                    local.get 0
                    i32.store offset=96
                    i32.const 0
                    local.set 1
                    local.get 6
                    i32.const 0
                    i32.store offset=72
                    local.get 2
                    if  ;; label = @9
                      local.get 2
                      i32.const 188
                      i32.add
                      call $fn_209
                      drop
                      local.get 2
                      i32.load8_u offset=88
                      i32.const 1
                      i32.and
                      if  ;; label = @10
                        local.get 2
                        i32.load offset=80
                        call $free_if_nonzero_208
                      end
                      block  ;; label = @10
                        local.get 2
                        i32.load offset=76
                        local.tee 0
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.const -1
                        i32.atomic.rmw.add
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 0
                        call $free_if_nonzero_208
                      end
                      block  ;; label = @10
                        local.get 2
                        i32.load offset=20
                        local.tee 0
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 0
                        local.get 0
                        i32.load
                        i32.load offset=8
                        call_indirect (type 0)
                      end
                      local.get 2
                      call $free
                      local.get 6
                      i32.load offset=96
                      local.set 0
                    end
                    local.get 0
                    local.get 6
                    i32.load
                    i32.store
                    local.get 0
                    local.get 3
                    i64.load offset=4 align=4
                    i64.store32 offset=64
                    local.get 6
                    local.get 6
                    i32.load offset=36
                    local.tee 2
                    i32.store offset=48
                    local.get 6
                    local.get 2
                    i32.store offset=40
                    local.get 6
                    local.get 6
                    i32.load offset=20
                    i32.store offset=24
                    local.get 6
                    local.get 6
                    i32.load offset=28
                    i32.store offset=32
                    local.get 6
                    local.get 6
                    i32.load offset=12
                    i32.store offset=16
                    local.get 0
                    local.set 2
                    br 1 (;@7;)
                  end
                  local.get 0
                  local.set 1
                  local.get 2
                  i32.eqz
                  br_if 2 (;@5;)
                end
                local.get 6
                local.get 6
                f32.load offset=72
                local.get 2
                f32.load offset=48
                f32.add
                local.get 6
                i32.load offset=100
                local.tee 0
                if (result f32)  ;; label = @7
                  local.get 0
                  f32.load offset=48
                else
                  f32.const 0x0p+0 (;=0;)
                end
                f32.add
                f32.store offset=92
                br 2 (;@4;)
              end
              local.get 1
              local.set 0
              local.get 2
              br_if 1 (;@4;)
            end
            local.get 6
            i32.const 0
            i32.store offset=72
            local.get 6
            local.get 6
            i32.load offset=36
            local.tee 1
            i32.store offset=48
            local.get 6
            local.get 1
            i32.store offset=40
            local.get 6
            local.get 6
            i32.load offset=20
            i32.store offset=24
            local.get 6
            local.get 6
            i32.load offset=28
            i32.store offset=32
            local.get 6
            local.get 6
            i32.load offset=12
            i32.store offset=16
            local.get 0
            local.set 1
          end
          local.get 1
          if  ;; label = @4
            local.get 1
            i32.const 188
            i32.add
            call $fn_209
            drop
            local.get 1
            i32.load8_u offset=88
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 1
              i32.load offset=80
              call $free_if_nonzero_208
            end
            block  ;; label = @5
              local.get 1
              i32.load offset=76
              local.tee 0
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              call $free_if_nonzero_208
            end
            block  ;; label = @5
              local.get 1
              i32.load offset=20
              local.tee 0
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              local.get 0
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 1
            call $free
          end
          local.get 12
          i32.const 32
          i32.add
          global.set 0
          br 1 (;@2;)
        end
        unreachable
      end
      local.get 4
      call $fn_209
      drop
    end
    local.get 5
    i32.load8_u offset=357
    i32.const 1
    i32.eq
    if  ;; label = @1
      global.get 0
      i32.const 32
      i32.sub
      local.tee 3
      global.set 0
      block  ;; label = @2
        local.get 6
        i32.load offset=96
        br_if 0 (;@2;)
        local.get 6
        i32.load offset=40
        local.tee 0
        local.get 6
        i32.load offset=36
        i32.eq
        br_if 0 (;@2;)
        local.get 6
        i32.load
        local.set 1
        block  ;; label = @3
          local.get 0
          i32.const 1
          i32.sub
          local.tee 0
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.load offset=516
            i32.lt_s
            br_if 1 (;@3;)
          end
          unreachable
        end
        local.get 1
        i32.load offset=512
        local.get 0
        i32.const 36
        i32.mul
        i32.add
        local.tee 2
        i32.load8_u offset=32
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 6
        i32.load offset=40
        local.get 6
        i32.load offset=48
        i32.ne
        br_if 0 (;@2;)
        local.get 6
        i32.load offset=32
        local.get 6
        i32.load
        local.tee 0
        i32.load offset=492
        i32.load
        i32.ge_u
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=360
        i32.load
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 6
        i64.load offset=4 align=4
        local.tee 17
        i64.store offset=8
        local.get 3
        local.get 17
        i64.store offset=24
        local.get 3
        local.get 0
        local.get 3
        i32.const 8
        i32.add
        local.get 0
        i32.const 360
        i32.add
        local.get 2
        call $fn_3003
        i32.store offset=20
        local.get 3
        i32.const 20
        i32.add
        local.tee 1
        i32.load
        local.set 0
        local.get 1
        i32.const 0
        i32.store
        local.get 6
        i32.load offset=100
        local.set 4
        local.get 6
        local.get 0
        i32.store offset=100
        local.get 4
        if  ;; label = @3
          local.get 4
          i32.const 188
          i32.add
          call $fn_209
          drop
          local.get 4
          i32.load8_u offset=88
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 4
            i32.load offset=80
            call $free_if_nonzero_208
          end
          block  ;; label = @4
            local.get 4
            i32.load offset=76
            local.tee 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            call $free_if_nonzero_208
          end
          block  ;; label = @4
            local.get 4
            i32.load offset=20
            local.tee 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            local.get 0
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 4
          call $free
        end
        local.get 1
        i32.load
        local.set 4
        local.get 1
        i32.const 0
        i32.store
        local.get 4
        if  ;; label = @3
          local.get 4
          i32.const 188
          i32.add
          call $fn_209
          drop
          local.get 4
          i32.load8_u offset=88
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 4
            i32.load offset=80
            call $free_if_nonzero_208
          end
          block  ;; label = @4
            local.get 4
            i32.load offset=76
            local.tee 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            call $free_if_nonzero_208
          end
          block  ;; label = @4
            local.get 4
            i32.load offset=20
            local.tee 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            local.get 0
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 4
          call $free
        end
        local.get 6
        i32.load offset=100
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        i64.load offset=4 align=4
        i64.store32 offset=64
        local.get 0
        local.get 2
        i64.load offset=4 align=4
        i64.const -4294967295
        i64.mul
        i64.const -4294967296
        i64.and
        i64.store offset=4 align=4
      end
      local.get 3
      i32.const 32
      i32.add
      global.set 0
    end
    local.get 6
    f32.load offset=72
    local.tee 16
    local.get 6
    i32.load offset=96
    local.tee 1
    if (result f32)  ;; label = @1
      local.get 1
      f32.load offset=48
    else
      f32.const 0x0p+0 (;=0;)
    end
    f32.add
    local.get 6
    i32.load offset=100
    local.tee 0
    if (result f32)  ;; label = @1
      local.get 0
      f32.load offset=48
    else
      f32.const 0x0p+0 (;=0;)
    end
    f32.add
    local.tee 13
    local.get 13
    f32.sub
    local.tee 14
    local.get 14
    f32.eq
    local.get 13
    f32.abs
    f32.const 0x1p-12 (;=0.000244141;)
    f32.le
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 16
      local.get 1
      if (result f32)  ;; label = @2
        local.get 1
        f32.load offset=48
      else
        f32.const 0x0p+0 (;=0;)
      end
      f32.add
      local.get 0
      if (result f32)  ;; label = @2
        local.get 0
        f32.load offset=48
      else
        f32.const 0x0p+0 (;=0;)
      end
      f32.add
      local.set 15
    end
    local.get 5
    local.get 15
    local.get 5
    f32.load offset=388
    local.tee 14
    local.get 14
    local.get 15
    f32.lt
    select
    f32.store offset=388
    local.get 7
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 6980
  ;; Initial table slot: 6250
  (func $fn_6980 (type 2) (param i32 i32)
    local.get 1
    i32.const 1832400
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4)
  ;; Function 6981
  ;; Initial table slot: 6249
  (func $fn_6981 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 12
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1832400
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 1)
  ;; Function 6982
  ;; Initial table slot: 6246
  (func $fn_6982 (type 2) (param i32 i32)
    (local f32 f32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    local.get 0
    i32.load offset=4
    local.set 5
    local.get 0
    i32.load offset=8
    local.get 1
    i32.load
    local.tee 6
    local.get 0
    i32.load offset=12
    f32.load
    call $fn_4372
    local.get 6
    i32.load offset=4
    local.set 4
    local.get 5
    i32.load offset=468
    local.set 1
    loop  ;; label = @1
      local.get 1
      local.tee 7
      i32.const 284
      i32.add
      local.set 1
      local.get 7
      i64.load align=4
      local.tee 14
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      local.set 8
      local.get 4
      local.get 14
      i32.wrap_i64
      i32.lt_u
      br_if 0 (;@1;)
      local.get 4
      local.get 8
      i32.ge_u
      br_if 0 (;@1;)
    end
    block  ;; label = @1
      local.get 7
      f32.load offset=84
      f32.const 0x0p+0 (;=0;)
      f32.eq
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 6
        i32.load8_u offset=28
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 6
        local.get 5
        call $fn_1905
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=16
        i32.load8_u
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=24
        local.get 6
        i32.store
        local.get 0
        i32.load offset=20
        i32.const 1
        i32.store8
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=20
      i32.load8_u
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 7
      f32.load offset=84
      local.set 2
      block  ;; label = @2
        block  ;; label = @3
          local.get 6
          i32.load
          local.get 0
          i32.load offset=24
          i32.load
          local.tee 8
          local.tee 4
          i32.load
          i32.ne
          if  ;; label = @4
            local.get 5
            local.set 1
            block  ;; label = @5
              local.get 4
              i32.load
              local.tee 4
              i32.const 0
              i32.ge_s
              if  ;; label = @6
                local.get 4
                local.get 1
                i32.load offset=504
                i32.lt_s
                br_if 1 (;@5;)
              end
              unreachable
            end
            local.get 1
            i32.load offset=500
            local.get 4
            i32.const 192
            i32.mul
            i32.add
            local.tee 4
            local.get 2
            local.get 4
            f32.load offset=48
            f32.add
            f32.store offset=48
            local.get 8
            local.get 2
            local.get 8
            f32.load offset=20
            f32.add
            f32.store offset=20
            block  ;; label = @5
              local.get 0
              i32.load offset=24
              i32.load
              i32.load
              local.tee 1
              i32.const 0
              i32.ge_s
              if  ;; label = @6
                local.get 1
                local.get 5
                i32.load offset=504
                i32.lt_s
                br_if 1 (;@5;)
              end
              unreachable
            end
            local.get 5
            i32.load offset=500
            local.get 1
            i32.const 192
            i32.mul
            i32.add
            local.set 1
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=8
          local.tee 1
          local.get 2
          local.get 1
          f32.load offset=48
          f32.add
          f32.store offset=48
          local.get 4
          local.get 2
          local.get 4
          f32.load offset=20
          f32.add
          f32.store offset=20
          local.get 0
          i32.load offset=8
          local.set 1
          local.get 6
          i32.load offset=16
          local.tee 4
          local.get 6
          i32.load offset=12
          i32.ne
          br_if 1 (;@2;)
          local.get 4
          local.get 1
          i32.load offset=76
          i32.load offset=4
          local.tee 8
          i32.ne
          br_if 1 (;@2;)
          local.get 8
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 1
        i32.load offset=76
        local.get 0
        i32.load offset=24
        i32.load
        i32.load offset=16
        i32.const 3
        i32.shl
        i32.add
        local.tee 1
        local.get 2
        local.get 1
        f32.load offset=12
        f32.add
        f32.store offset=12
        local.get 0
        i32.load offset=8
        local.set 1
      end
      local.get 1
      local.get 6
      local.get 2
      call $fn_4372
      local.get 0
      i32.load offset=12
      local.tee 1
      local.get 2
      local.get 1
      f32.load
      f32.add
      f32.store
      local.get 0
      i32.load offset=20
      i32.const 0
      i32.store8
    end
    block  ;; label = @1
      local.get 7
      f32.load offset=80
      f32.abs
      f32.const 0x1p-12 (;=0.000244141;)
      f32.le
      br_if 0 (;@1;)
      local.get 6
      i32.load8_u offset=33
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      call $fn_3006
      if  ;; label = @2
        local.get 6
        i32.load8_u offset=28
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 5
        i32.load8_u offset=356
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 7
      f32.load offset=80
      local.set 3
      f32.const 0x0p+0 (;=0;)
      local.set 2
      local.get 0
      i32.load offset=8
      local.tee 13
      i32.load offset=76
      local.set 8
      block  ;; label = @2
        local.get 6
        i32.load offset=12
        local.tee 5
        local.get 6
        i32.load offset=16
        local.tee 7
        i32.ge_u
        br_if 0 (;@2;)
        local.get 8
        i32.const 12
        i32.add
        local.set 4
        block  ;; label = @3
          local.get 7
          local.get 5
          i32.sub
          i32.const 3
          i32.and
          local.tee 11
          i32.eqz
          if  ;; label = @4
            local.get 5
            local.set 1
            br 1 (;@3;)
          end
          local.get 5
          local.set 1
          loop  ;; label = @4
            local.get 4
            local.get 1
            i32.const 3
            i32.shl
            i32.add
            local.tee 12
            local.get 2
            local.get 12
            f32.load
            f32.add
            f32.store
            local.get 1
            i32.const 1
            i32.add
            local.set 1
            local.get 3
            local.get 2
            f32.add
            local.set 2
            local.get 10
            i32.const 1
            i32.add
            local.tee 10
            local.get 11
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 5
        local.get 7
        i32.sub
        i32.const -4
        i32.gt_u
        br_if 0 (;@2;)
        local.get 4
        i32.const 24
        i32.add
        local.set 10
        local.get 4
        i32.const 16
        i32.add
        local.set 11
        local.get 4
        i32.const 8
        i32.add
        local.set 12
        loop  ;; label = @3
          local.get 4
          local.get 1
          i32.const 3
          i32.shl
          local.tee 5
          i32.add
          local.tee 9
          local.get 2
          local.get 9
          f32.load
          f32.add
          f32.store
          local.get 5
          local.get 12
          i32.add
          local.tee 9
          local.get 3
          local.get 2
          f32.add
          local.tee 2
          local.get 9
          f32.load
          f32.add
          f32.store
          local.get 5
          local.get 11
          i32.add
          local.tee 9
          local.get 3
          local.get 2
          f32.add
          local.tee 2
          local.get 9
          f32.load
          f32.add
          f32.store
          local.get 5
          local.get 10
          i32.add
          local.tee 5
          local.get 3
          local.get 2
          f32.add
          local.tee 2
          local.get 5
          f32.load
          f32.add
          f32.store
          local.get 3
          local.get 2
          f32.add
          local.set 2
          local.get 1
          i32.const 4
          i32.add
          local.tee 1
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 7
      local.get 8
      i32.load offset=4
      i32.eq
      if  ;; label = @2
        local.get 8
        local.get 7
        i32.const 3
        i32.shl
        i32.add
        local.tee 1
        local.get 2
        local.get 1
        f32.load offset=12
        f32.add
        f32.store offset=12
      end
      local.get 13
      local.get 2
      local.get 13
      f32.load offset=48
      f32.add
      f32.store offset=48
      local.get 6
      local.get 3
      f32.const 0x1p-1 (;=0.5;)
      f32.mul
      f32.store offset=24
      local.get 6
      local.get 2
      local.get 6
      f32.load offset=20
      f32.add
      f32.store offset=20
      local.get 0
      i32.load offset=12
      local.tee 1
      local.get 2
      local.get 1
      f32.load
      f32.add
      f32.store
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 0
      i32.load8_u
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 6
      i32.load8_u offset=28
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store8
    end)
  ;; Function 6983
  ;; Initial table slot: 6243
  (func $fn_6983 (type 2) (param i32 i32)
    local.get 1
    i32.const 1832364
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 1
    local.get 0
    v128.load offset=12 align=4
    v128.store offset=12 align=4)
  ;; Function 6984
  ;; Initial table slot: 6242
  (func $fn_6984 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 28
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1832364
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 1
    local.get 0
    v128.load offset=12 align=4
    v128.store offset=12 align=4
    local.get 1)
  ;; Function 6985
  ;; Public source: portable::mipmap_linear_init(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 423
  (func $fn_6985 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 5
    v128.store offset=64 align=4
    local.get 12
    local.get 4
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
  ;; Function 6986
  ;; Public source: std::__2::__shared_ptr_emplace<std::__2::unordered_set<int, std::__2::hash<int>, std::__2::equal_to<int>, std::__2::allocator<int>>, std::__2::allocator<std::__2::unordered_set<int, std::__2::hash<int>, std::__2::equal_to<int>, std::__2::allocator<int>>>>::__on_zero_shared() | modules/skparagraph/src/ParagraphImpl.cpp | match: exact
  ;; Initial table slot: 6238
  (func $fn_6986 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.load offset=20
    local.tee 2
    if  ;; label = @1
      loop  ;; label = @2
        local.get 2
        i32.load
        local.get 2
        call $free
        local.tee 2
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=12
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 1
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      drop
      local.get 1
      call $free
    end)
  ;; Function 6987
  ;; Initial table slot: 6237
  (func $fn_6987 (type 0) (param i32)
    local.get 0
    i32.const 1832336
    i32.store
    local.get 0
    call $free)
  ;; Function 6988
  ;; Initial table slot: 6236
  (func $fn_6988 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1832336
    i32.store
    local.get 0)
  ;; Function 6989
  ;; Initial table slot: 6235
  (func $fn_6989 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1832320
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=4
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
    call $free)
  ;; Function 6990
  ;; Initial table slot: 6234
  (func $fn_6990 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1832320
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=4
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
    local.get 0)
  ;; Function 6991
  ;; Public source: skia::textlayout::ParagraphImpl::markDirty() | modules/skparagraph/src/ParagraphImpl.cpp | match: exact
  ;; Initial table slot: 6211
  (func $fn_6991 (type 0) (param i32)
    local.get 0
    i32.load offset=496
    i32.const 2
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.store offset=496
    end)
  ;; Function 6992
  ;; Initial table slot: 6210
  (func $fn_6992 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=616)
  ;; Function 6993
  ;; Initial table slot: 6196
  (func $fn_6993 (type 4) (param i32 i32 i32)
    local.get 0
    i32.eqz
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.store8
    end)
  ;; Function 6994
  ;; Initial table slot: 6222
  (func $fn_6994 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 28
    i32.add
    local.tee 2
    local.get 1
    i32.const 35
    i32.add
    i32.const -4
    i32.and
    i32.store
    local.get 0
    i32.const 0
    i32.store8 offset=27
    block  ;; label = @1
      local.get 2
      i32.load
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        local.get 1
        i32.load offset=20
        i32.store offset=20
        local.get 0
        local.get 1
        i32.const 36
        i32.add
        i32.store offset=16
        local.get 0
        local.get 0
        i64.load offset=16 align=4
        i64.store offset=8
        local.get 1
        local.get 0
        i32.const 8
        i32.add
        i32.const 6196
        local.get 0
        i32.const 27
        i32.add
        call $fn_2571
        local.get 2
        call $fn_2570
        local.get 0
        i32.load8_u offset=27
        local.set 3
        local.get 2
        i32.load
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 32
    i32.add
    global.set 0
    local.get 3
    i32.const 1
    i32.and)
  ;; Function 6995
  ;; Initial table slot: 6221
  (func $fn_6995 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 4
    i32.add
    local.tee 2
    local.get 1
    i32.const 35
    i32.add
    i32.const -4
    i32.and
    i32.store
    local.get 2
    local.tee 6
    i32.load
    local.tee 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.load offset=720
        local.tee 2
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        i32.const 0
        local.set 5
        block  ;; label = @3
          local.get 1
          i32.load offset=32
          local.tee 3
          i32.const 8
          i32.and
          if (result i32)  ;; label = @4
            local.get 1
            call $fn_2063
            local.get 1
            i32.load offset=20
            i32.const 2
            i32.shl
            i32.add
            i32.const 4
            i32.add
            local.set 5
            local.get 6
            i32.load
            local.tee 1
            i32.load offset=32
          else
            local.get 3
          end
          i32.const 8
          i32.and
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 3
            br 1 (;@3;)
          end
          local.get 1
          call $fn_2063
          i32.load
          local.set 1
          local.get 4
          local.get 5
          i32.store offset=12
          i32.const 0
          local.set 3
          local.get 1
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 1
          local.get 5
          i32.add
          local.set 5
          loop  ;; label = @4
            i32.const 65533
            local.get 4
            i32.const 12
            i32.add
            local.get 5
            call $fn_573
            local.tee 1
            local.get 1
            i32.const 0
            i32.lt_s
            select
            local.tee 7
            local.get 4
            i32.const 8
            i32.add
            call $fn_1071
            drop
            local.get 0
            i32.load offset=720
            local.tee 1
            if  ;; label = @5
              local.get 1
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 1
            local.get 7
            local.get 1
            i32.load
            i32.load offset=44
            call_indirect (type 3)
            local.set 7
            local.get 1
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 1
              local.get 1
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 3
            local.get 7
            i32.or
            local.set 3
            local.get 4
            i32.load offset=12
            local.get 5
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        block  ;; label = @3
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
        local.get 6
        call $fn_2570
        local.get 6
        i32.load
        local.tee 1
        i32.eqz
        local.get 3
        i32.or
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
      end
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 3
    i32.const 1
    i32.and)
  ;; Function 6996
  ;; Public source: portable::perlin_noise(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 422
  (func $fn_6996 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128)
    global.get 0
    i32.const -64
    i32.add
    local.tee 15
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 13
      i32.load offset=24
      local.tee 18
      i32.const 0
      i32.le_s
      if  ;; label = @2
        br 1 (;@1;)
      end
      local.get 4
      v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
      f32x4.add
      local.get 13
      v128.load32_splat offset=4
      f32x4.mul
      local.set 48
      local.get 5
      v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
      f32x4.add
      local.get 13
      v128.load32_splat offset=8
      f32x4.mul
      local.set 49
      local.get 13
      i32.load
      local.set 19
      local.get 13
      i32.load offset=32
      local.set 20
      local.get 13
      i32.load offset=28
      local.set 14
      local.get 13
      v128.load32_splat offset=12
      local.set 41
      local.get 13
      v128.load32_splat offset=16
      local.set 42
      local.get 13
      i32.load8_u offset=20
      i32.const 1
      i32.and
      local.set 21
      v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
      local.set 47
      loop  ;; label = @2
        local.get 49
        local.get 49
        f32x4.floor
        local.tee 38
        f32x4.sub
        local.set 43
        local.get 48
        local.get 48
        f32x4.floor
        local.tee 4
        f32x4.sub
        local.set 44
        local.get 38
        v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
        f32x4.add
        local.set 50
        local.get 4
        v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
        f32x4.add
        local.set 6
        local.get 21
        if  ;; label = @3
          local.get 50
          local.get 42
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 50
          local.get 42
          f32x4.ge
          v128.bitselect
          f32x4.sub
          local.set 50
          local.get 6
          local.get 41
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 6
          local.get 41
          f32x4.ge
          v128.bitselect
          f32x4.sub
          local.set 6
          local.get 38
          local.get 42
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 38
          local.get 42
          f32x4.ge
          v128.bitselect
          f32x4.sub
          local.set 38
          local.get 4
          local.get 41
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 4
          local.get 41
          f32x4.ge
          v128.bitselect
          f32x4.sub
          local.set 4
        end
        local.get 43
        v128.const i32x4 0xbf800000 0xbf800000 0xbf800000 0xbf800000
        f32x4.add
        local.set 51
        local.get 44
        v128.const i32x4 0xbf800000 0xbf800000 0xbf800000 0xbf800000
        f32x4.add
        local.set 52
        local.get 43
        local.get 43
        f32x4.mul
        v128.const i32x4 0x40400000 0x40400000 0x40400000 0x40400000
        local.get 43
        local.get 43
        f32x4.add
        f32x4.sub
        f32x4.mul
        local.set 7
        local.get 44
        local.get 44
        f32x4.mul
        v128.const i32x4 0x40400000 0x40400000 0x40400000 0x40400000
        local.get 44
        local.get 44
        f32x4.add
        f32x4.sub
        f32x4.mul
        local.set 53
        i32.const 0
        local.set 16
        local.get 38
        local.get 14
        local.get 4
        f32x4.nearest
        i32x4.trunc_sat_f32x4_s
        v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
        v128.and
        local.tee 4
        i32x4.extract_lane 3
        i32.add
        local.get 14
        local.get 4
        i32x4.extract_lane 2
        i32.add
        local.get 14
        local.get 4
        i32x4.extract_lane 1
        i32.add
        local.get 14
        local.get 4
        i32x4.extract_lane 0
        i32.add
        v128.load8_splat
        v128.load8_lane 1
        v128.load8_lane 2
        v128.load8_lane 3
        i16x8.extend_low_i8x16_u
        i32x4.extend_low_i16x8_u
        f32x4.convert_i32x4_u
        local.tee 5
        f32x4.add
        f32x4.nearest
        i32x4.trunc_sat_f32x4_s
        v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
        v128.and
        local.tee 4
        i32x4.extract_lane 1
        i32.const 2
        i32.shl
        local.set 22
        local.get 4
        i32x4.extract_lane 0
        i32.const 2
        i32.shl
        local.set 23
        local.get 4
        i32x4.extract_lane 2
        i32.const 2
        i32.shl
        local.set 24
        local.get 4
        i32x4.extract_lane 3
        i32.const 2
        i32.shl
        local.set 25
        local.get 38
        local.get 14
        local.get 6
        f32x4.nearest
        i32x4.trunc_sat_f32x4_s
        v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
        v128.and
        local.tee 4
        i32x4.extract_lane 3
        i32.add
        local.get 14
        local.get 4
        i32x4.extract_lane 2
        i32.add
        local.get 14
        local.get 4
        i32x4.extract_lane 1
        i32.add
        local.get 14
        local.get 4
        i32x4.extract_lane 0
        i32.add
        v128.load8_splat
        v128.load8_lane 1
        v128.load8_lane 2
        v128.load8_lane 3
        i16x8.extend_low_i8x16_u
        i32x4.extend_low_i16x8_u
        f32x4.convert_i32x4_u
        local.tee 4
        f32x4.add
        f32x4.nearest
        i32x4.trunc_sat_f32x4_s
        v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
        v128.and
        local.tee 6
        i32x4.extract_lane 1
        i32.const 2
        i32.shl
        local.set 26
        local.get 6
        i32x4.extract_lane 0
        i32.const 2
        i32.shl
        local.set 27
        local.get 6
        i32x4.extract_lane 2
        i32.const 2
        i32.shl
        local.set 28
        local.get 6
        i32x4.extract_lane 3
        i32.const 2
        i32.shl
        local.set 29
        local.get 50
        local.get 5
        f32x4.add
        f32x4.nearest
        i32x4.trunc_sat_f32x4_s
        v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
        v128.and
        local.tee 5
        i32x4.extract_lane 1
        i32.const 2
        i32.shl
        local.set 30
        local.get 5
        i32x4.extract_lane 0
        i32.const 2
        i32.shl
        local.set 31
        local.get 5
        i32x4.extract_lane 2
        i32.const 2
        i32.shl
        local.set 32
        local.get 5
        i32x4.extract_lane 3
        i32.const 2
        i32.shl
        local.set 33
        local.get 50
        local.get 4
        f32x4.add
        f32x4.nearest
        i32x4.trunc_sat_f32x4_s
        v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
        v128.and
        local.tee 4
        i32x4.extract_lane 1
        i32.const 2
        i32.shl
        local.set 34
        local.get 4
        i32x4.extract_lane 0
        i32.const 2
        i32.shl
        local.set 35
        local.get 4
        i32x4.extract_lane 2
        i32.const 2
        i32.shl
        local.set 36
        local.get 4
        i32x4.extract_lane 3
        i32.const 2
        i32.shl
        local.set 37
        local.get 20
        local.set 12
        loop  ;; label = @3
          local.get 15
          local.get 16
          i32.const 4
          i32.shl
          i32.add
          local.get 43
          local.get 12
          local.get 25
          i32.add
          local.get 12
          local.get 24
          i32.add
          local.get 12
          local.get 22
          i32.add
          local.get 12
          local.get 23
          i32.add
          v128.load32_zero
          v128.load32_lane 1
          v128.load32_lane 2
          v128.load32_lane 3
          local.tee 4
          i32.const 16
          i32x4.shr_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x38000080 0x38000080 0x38000080 0x38000080
          f32x4.mul
          v128.const i32x4 0xbf800000 0xbf800000 0xbf800000 0xbf800000
          f32x4.add
          f32x4.mul
          local.get 44
          local.get 4
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          f32x4.convert_i32x4_u
          v128.const i32x4 0x38000080 0x38000080 0x38000080 0x38000080
          f32x4.mul
          v128.const i32x4 0xbf800000 0xbf800000 0xbf800000 0xbf800000
          f32x4.add
          f32x4.mul
          f32x4.add
          local.tee 5
          local.get 53
          local.get 43
          local.get 12
          local.get 29
          i32.add
          local.get 12
          local.get 28
          i32.add
          local.get 12
          local.get 26
          i32.add
          local.get 12
          local.get 27
          i32.add
          v128.load32_zero
          v128.load32_lane 1
          v128.load32_lane 2
          v128.load32_lane 3
          local.tee 4
          i32.const 16
          i32x4.shr_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x38000080 0x38000080 0x38000080 0x38000080
          f32x4.mul
          v128.const i32x4 0xbf800000 0xbf800000 0xbf800000 0xbf800000
          f32x4.add
          f32x4.mul
          local.get 52
          local.get 4
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          f32x4.convert_i32x4_u
          v128.const i32x4 0x38000080 0x38000080 0x38000080 0x38000080
          f32x4.mul
          v128.const i32x4 0xbf800000 0xbf800000 0xbf800000 0xbf800000
          f32x4.add
          f32x4.mul
          f32x4.add
          local.get 5
          f32x4.sub
          f32x4.mul
          f32x4.add
          local.tee 6
          local.get 7
          local.get 51
          local.get 12
          local.get 33
          i32.add
          local.get 12
          local.get 32
          i32.add
          local.get 12
          local.get 30
          i32.add
          local.get 12
          local.get 31
          i32.add
          v128.load32_zero
          v128.load32_lane 1
          v128.load32_lane 2
          v128.load32_lane 3
          local.tee 4
          i32.const 16
          i32x4.shr_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x38000080 0x38000080 0x38000080 0x38000080
          f32x4.mul
          v128.const i32x4 0xbf800000 0xbf800000 0xbf800000 0xbf800000
          f32x4.add
          f32x4.mul
          local.get 44
          local.get 4
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          f32x4.convert_i32x4_u
          v128.const i32x4 0x38000080 0x38000080 0x38000080 0x38000080
          f32x4.mul
          v128.const i32x4 0xbf800000 0xbf800000 0xbf800000 0xbf800000
          f32x4.add
          f32x4.mul
          f32x4.add
          local.tee 5
          local.get 53
          local.get 51
          local.get 12
          local.get 37
          i32.add
          local.get 12
          local.get 36
          i32.add
          local.get 12
          local.get 34
          i32.add
          local.get 12
          local.get 35
          i32.add
          v128.load32_zero
          v128.load32_lane 1
          v128.load32_lane 2
          v128.load32_lane 3
          local.tee 4
          i32.const 16
          i32x4.shr_u
          f32x4.convert_i32x4_u
          v128.const i32x4 0x38000080 0x38000080 0x38000080 0x38000080
          f32x4.mul
          v128.const i32x4 0xbf800000 0xbf800000 0xbf800000 0xbf800000
          f32x4.add
          f32x4.mul
          local.get 52
          local.get 4
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          f32x4.convert_i32x4_u
          v128.const i32x4 0x38000080 0x38000080 0x38000080 0x38000080
          f32x4.mul
          v128.const i32x4 0xbf800000 0xbf800000 0xbf800000 0xbf800000
          f32x4.add
          f32x4.mul
          f32x4.add
          local.get 5
          f32x4.sub
          f32x4.mul
          f32x4.add
          local.get 6
          f32x4.sub
          f32x4.mul
          f32x4.add
          v128.store
          local.get 12
          i32.const 1024
          i32.add
          local.set 12
          local.get 16
          i32.const 1
          i32.add
          local.tee 16
          i32.const 4
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 15
        v128.load offset=48
        local.set 5
        local.get 15
        v128.load offset=32
        local.set 4
        local.get 15
        v128.load offset=16
        local.set 38
        local.get 15
        v128.load
        local.set 6
        local.get 19
        if  ;; label = @3
          local.get 5
          f32x4.abs
          local.set 5
          local.get 38
          f32x4.abs
          local.set 38
          local.get 6
          f32x4.abs
          local.set 6
          local.get 4
          f32x4.abs
          local.set 4
        end
        local.get 39
        local.get 47
        local.get 5
        f32x4.mul
        f32x4.add
        local.set 39
        local.get 45
        local.get 47
        local.get 4
        f32x4.mul
        f32x4.add
        local.set 45
        local.get 46
        local.get 47
        local.get 38
        f32x4.mul
        f32x4.add
        local.set 46
        local.get 40
        local.get 47
        local.get 6
        f32x4.mul
        f32x4.add
        local.set 40
        local.get 42
        local.get 42
        f32x4.add
        local.set 42
        local.get 41
        local.get 41
        f32x4.add
        local.set 41
        local.get 49
        local.get 49
        f32x4.add
        local.set 49
        local.get 48
        local.get 48
        f32x4.add
        local.set 48
        local.get 47
        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
        f32x4.mul
        local.set 47
        local.get 17
        i32.const 1
        i32.add
        local.tee 17
        local.get 18
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 13
    i32.load
    i32.eqz
    if  ;; label = @1
      local.get 39
      v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
      f32x4.mul
      v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
      f32x4.add
      local.set 39
      local.get 45
      v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
      f32x4.mul
      v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
      f32x4.add
      local.set 45
      local.get 46
      v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
      f32x4.mul
      v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
      f32x4.add
      local.set 46
      local.get 40
      v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
      f32x4.mul
      v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
      f32x4.add
      local.set 40
    end
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 39
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 40
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.pmax
    f32x4.pmin
    f32x4.mul
    local.get 39
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 46
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.pmax
    f32x4.pmin
    f32x4.mul
    local.get 39
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 45
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.pmax
    f32x4.pmin
    f32x4.mul
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 39
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.pmax
    f32x4.pmin
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7)
    local.get 15
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 6997
  ;; Public source: skia::textlayout::ParagraphImpl::getPath(int, SkPath*) | modules/skparagraph/src/ParagraphImpl.cpp | match: exact
  ;; Initial table slot: 6220
  (func $fn_6997 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 448
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 2
    i32.store offset=444
    local.get 3
    i32.const 36
    i32.add
    call $fn_399
    local.set 2
    local.get 3
    i32.const 0
    i32.store offset=32
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=616
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=612
      local.set 5
      i32.const 20
      local.set 4
      i32.const 20
      call $allocate_or_abort_207
      local.tee 0
      local.get 2
      i32.store offset=8
      local.get 0
      local.get 5
      local.get 1
      i32.const 180
      i32.mul
      i32.add
      local.tee 1
      i32.store offset=4
      local.get 0
      i32.const 1832508
      i32.store
      local.get 0
      local.get 3
      i32.const 444
      i32.add
      i32.store offset=16
      local.get 0
      local.get 3
      i32.const 32
      i32.add
      i32.store offset=12
      local.get 3
      local.get 0
      i32.store offset=24
      local.get 1
      i32.const 0
      local.get 3
      i32.const 8
      i32.add
      local.tee 1
      call $fn_1084
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          local.get 3
          i32.load offset=24
          local.tee 0
          i32.eq
          if  ;; label = @4
            i32.const 16
            local.set 4
            br 1 (;@3;)
          end
          local.get 0
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 0
        i32.load
        local.get 4
        i32.add
        i32.load
        call_indirect (type 0)
      end
      local.get 3
      i32.load offset=32
      local.get 2
      call $fn_345
      drop
      local.get 3
      i32.const 448
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 6998
  ;; Public source: skia::textlayout::ParagraphImpl::extendedVisit(std::__2::function<void (int, skia::textlayout::Paragraph::ExtendedVisitorInfo const*)> const&) | modules/skparagraph/src/ParagraphImpl.cpp | match: exact
  ;; Initial table slot: 6219
  (func $fn_6998 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store offset=24
    block  ;; label = @1
      local.get 0
      i32.load offset=616
      local.tee 3
      if  ;; label = @2
        local.get 0
        i32.load offset=612
        local.tee 0
        local.get 3
        i32.const 180
        i32.mul
        i32.add
        local.set 4
        loop  ;; label = @3
          local.get 2
          local.get 1
          i32.store offset=8
          local.get 2
          local.get 0
          i32.store offset=4
          local.get 2
          i32.const 1832436
          i32.store
          local.get 2
          local.get 2
          i32.store offset=16
          local.get 2
          local.get 2
          i32.const 24
          i32.add
          i32.store offset=12
          local.get 0
          i32.const 0
          local.get 2
          call $fn_1084
          block  ;; label = @4
            local.get 2
            local.get 2
            i32.load offset=16
            local.tee 3
            i32.eq
            if (result i32)  ;; label = @5
              i32.const 16
            else
              local.get 3
              i32.eqz
              br_if 1 (;@4;)
              i32.const 20
            end
            local.set 5
            local.get 3
            local.get 3
            i32.load
            local.get 5
            i32.add
            i32.load
            call_indirect (type 0)
          end
          local.get 2
          local.get 2
          i32.load offset=24
          i32.store
          local.get 2
          i32.const 0
          i32.store offset=28
          local.get 1
          i32.load offset=16
          local.tee 3
          i32.eqz
          br_if 2 (;@1;)
          local.get 3
          local.get 2
          local.get 2
          i32.const 28
          i32.add
          local.get 3
          i32.load
          i32.load offset=24
          call_indirect (type 4)
          local.get 2
          local.get 2
          i32.load offset=24
          i32.const 1
          i32.add
          i32.store offset=24
          local.get 0
          i32.const 180
          i32.add
          local.tee 0
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.const 32
      i32.add
      global.set 0
      return
    end
    call $fn_237
    unreachable)
  ;; Function 6999
  ;; Initial table slot: 6233
  (func $fn_6999 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 0
    i64.const 0
    i64.store align=4
    local.get 1
    i32.load offset=504
    local.tee 3
    if  ;; label = @1
      local.get 1
      i32.load offset=500
      local.tee 1
      local.get 3
      i32.const 192
      i32.mul
      i32.add
      local.set 10
      loop  ;; label = @2
        local.get 6
        local.get 1
        i64.load offset=4 align=4
        i64.store offset=8
        local.get 1
        local.set 5
        local.get 0
        block (result i32)  ;; label = @3
          local.get 0
          i32.load offset=8
          local.get 2
          i32.gt_u
          if  ;; label = @4
            local.get 2
            i32.const 1832320
            i32.store
            local.get 1
            i32.load offset=20
            local.tee 1
            if  ;; label = @5
              local.get 1
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 2
            local.get 1
            i32.store offset=4
            local.get 2
            local.get 5
            i64.load offset=24 align=4
            i64.store offset=8 align=4
            local.get 2
            local.get 5
            i64.load offset=31 align=1
            i64.store offset=15 align=1
            local.get 2
            local.get 6
            i64.load offset=8
            i64.store offset=24 align=4
            local.get 2
            i32.const 32
            i32.add
            br 1 (;@3;)
          end
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=4
              local.tee 7
              local.get 0
              i32.load
              local.tee 2
              i32.sub
              local.tee 8
              i32.const 5
              i32.shr_s
              local.tee 1
              i32.const 1
              i32.add
              local.tee 3
              i32.const 134217728
              i32.lt_u
              if  ;; label = @6
                i32.const 134217727
                local.get 0
                i32.load offset=8
                local.get 2
                i32.sub
                local.tee 4
                i32.const 4
                i32.shr_s
                local.tee 9
                local.get 3
                local.get 3
                local.get 9
                i32.lt_u
                select
                local.get 4
                i32.const 2147483616
                i32.ge_u
                select
                local.tee 3
                i32.const 134217728
                i32.ge_u
                br_if 1 (;@5;)
                local.get 3
                i32.const 5
                i32.shl
                local.tee 11
                call $allocate_or_abort_207
                local.tee 12
                local.get 8
                i32.add
                local.tee 4
                i32.const 1832320
                i32.store
                local.get 5
                i32.load offset=20
                local.tee 3
                if  ;; label = @7
                  local.get 3
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                  local.get 0
                  i32.load offset=4
                  local.tee 7
                  local.get 0
                  i32.load
                  local.tee 2
                  i32.sub
                  i32.const 5
                  i32.shr_s
                  local.set 1
                end
                local.get 4
                local.get 3
                i32.store offset=4
                local.get 4
                local.get 5
                i64.load offset=24 align=4
                i64.store offset=8 align=4
                local.get 4
                local.get 5
                i64.load offset=31 align=1
                i64.store offset=15 align=1
                local.get 4
                local.get 6
                i64.load offset=8 align=4
                i64.store offset=24 align=4
                local.get 4
                local.get 1
                i32.const 5
                i32.shl
                i32.sub
                local.set 8
                local.get 2
                local.get 7
                i32.ne
                if  ;; label = @7
                  local.get 2
                  local.set 1
                  local.get 8
                  local.set 3
                  loop  ;; label = @8
                    local.get 3
                    i32.const 1832320
                    i32.store
                    local.get 1
                    i32.load offset=4
                    local.tee 9
                    if  ;; label = @9
                      local.get 9
                      i32.const 1
                      i32.atomic.rmw.add offset=4
                      drop
                    end
                    local.get 3
                    local.get 9
                    i32.store offset=4
                    local.get 3
                    local.get 1
                    i64.load offset=8 align=4
                    i64.store offset=8 align=4
                    local.get 3
                    local.get 1
                    i64.load offset=15 align=1
                    i64.store offset=15 align=1
                    local.get 3
                    local.get 1
                    i64.load offset=24 align=4
                    i64.store offset=24 align=4
                    local.get 3
                    i32.const 32
                    i32.add
                    local.set 3
                    local.get 1
                    i32.const 32
                    i32.add
                    local.tee 1
                    local.get 7
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  loop  ;; label = @8
                    local.get 2
                    local.get 2
                    i32.load
                    i32.load
                    call_indirect (type 1)
                    drop
                    local.get 2
                    i32.const 32
                    i32.add
                    local.tee 2
                    local.get 7
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 0
                  i32.load
                  local.set 2
                end
                local.get 0
                local.get 4
                i32.const 32
                i32.add
                local.tee 1
                i32.store offset=4
                local.get 0
                local.get 8
                i32.store
                local.get 0
                i32.load offset=8
                drop
                local.get 0
                local.get 11
                local.get 12
                i32.add
                i32.store offset=8
                local.get 2
                if  ;; label = @7
                  local.get 2
                  call $free
                end
                local.get 1
                br 2 (;@4;)
              end
              call $fn_225
              unreachable
            end
            call $fn_237
            unreachable
          end
        end
        local.tee 2
        i32.store offset=4
        local.get 5
        i32.const 192
        i32.add
        local.tee 1
        local.get 10
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
