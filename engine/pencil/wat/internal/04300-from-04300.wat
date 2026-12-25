  ;; Function 4300
  ;; Public source: SkReduceOrder::reduce(SkDQuad const&) | src/pathops/SkReduceOrder.cpp | match: exact
  (func $fn_4300 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 f64 f64 f64)
    local.get 1
    local.get 1
    f64.load offset=8
    local.get 1
    f64.load offset=24
    f64.gt
    local.tee 3
    i32.const 4
    i32.shl
    i32.add
    f64.load offset=8
    local.set 8
    local.get 1
    f64.load offset=40
    local.set 9
    local.get 1
    f64.load
    local.tee 10
    f32.demote_f64
    local.get 1
    i32.const 2
    local.get 10
    local.get 1
    f64.load offset=16
    f64.gt
    local.tee 2
    local.get 1
    local.get 2
    i32.const 4
    i32.shl
    i32.add
    f64.load
    local.get 1
    f64.load offset=32
    f64.gt
    select
    i32.const 4
    i32.shl
    i32.add
    local.tee 2
    f64.load
    f32.demote_f64
    call $fn_517
    local.set 5
    local.get 1
    f64.load offset=8
    f32.demote_f64
    local.get 1
    i32.const 2
    local.get 3
    local.get 8
    local.get 9
    f64.gt
    select
    i32.const 4
    i32.shl
    i32.add
    local.tee 4
    f64.load offset=8
    f32.demote_f64
    call $fn_517
    local.get 1
    f64.load offset=16
    f32.demote_f64
    local.get 2
    f64.load
    f32.demote_f64
    call $fn_517
    local.set 7
    local.get 1
    f64.load offset=24
    f32.demote_f64
    local.get 4
    f64.load offset=8
    f32.demote_f64
    call $fn_517
    local.set 3
    local.get 1
    f64.load offset=32
    f32.demote_f64
    local.get 2
    f64.load
    f32.demote_f64
    call $fn_517
    local.set 2
    i32.const 2
    i32.const 0
    local.get 3
    select
    i32.or
    i32.const 4
    i32.const 0
    local.get 1
    f64.load offset=40
    f32.demote_f64
    local.get 4
    f64.load offset=8
    f32.demote_f64
    call $fn_517
    select
    i32.or
    local.set 3
    block  ;; label = @1
      local.get 5
      i32.const 2
      i32.const 0
      local.get 7
      select
      i32.or
      i32.const 4
      i32.const 0
      local.get 2
      select
      i32.or
      local.tee 2
      i32.const 5
      i32.and
      i32.const 5
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.const 5
      i32.and
      i32.const 5
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      v128.load align=8
      v128.store offset=16 align=8
      local.get 0
      local.get 1
      v128.load align=8
      v128.store align=8
      i32.const 1
      return
    end
    block  ;; label = @1
      local.get 2
      i32.const 7
      i32.eq
      if  ;; label = @2
        br 1 (;@1;)
      end
      local.get 3
      i32.const 7
      i32.eq
      if  ;; label = @2
        br 1 (;@1;)
      end
      local.get 1
      call $fn_4302
      if  ;; label = @2
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      v128.load align=8
      v128.store align=8
      local.get 0
      local.get 1
      v128.load offset=32 align=8
      v128.store offset=32 align=8
      local.get 0
      local.get 1
      v128.load offset=16 align=8
      v128.store offset=16 align=8
      i32.const 3
      return
    end
    local.get 0
    local.get 1
    v128.load align=8
    v128.store align=8
    local.get 0
    local.get 1
    v128.load offset=32 align=8
    v128.store offset=16 align=8
    i32.const 1
    i32.const 2
    local.get 0
    local.get 0
    i32.const 16
    i32.add
    call $fn_503
    select)
  ;; Function 4301
  ;; Public source: SkDQuad::subDivide(double, double) const | src/pathops/SkPathOpsQuad.cpp | match: exact
  (func $fn_4301 (type 114) (param i32 i32 f64 f64)
    (local v128 v128 v128 v128 v128)
    block  ;; label = @1
      local.get 2
      f64.const 0x0p+0 (;=0;)
      f64.ne
      br_if 0 (;@1;)
      local.get 3
      f64.const 0x1p+0 (;=1;)
      f64.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      v128.load align=8
      v128.store align=8
      local.get 0
      local.get 1
      v128.load offset=32 align=8
      v128.store offset=32 align=8
      local.get 0
      local.get 1
      v128.load offset=16 align=8
      v128.store offset=16 align=8
      return
    end
    block  ;; label = @1
      local.get 2
      f64.const 0x0p+0 (;=0;)
      f64.ne
      if  ;; label = @2
        local.get 2
        f64.const 0x1p+0 (;=1;)
        f64.eq
        if  ;; label = @3
          local.get 1
          v128.load offset=32 align=8
          local.set 6
          local.get 0
          local.get 1
          f64.load offset=32
          f64.store
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        v128.load align=8
        local.tee 4
        local.get 2
        f64x2.splat
        local.tee 6
        local.get 1
        v128.load offset=16 align=8
        local.tee 5
        local.get 4
        f64x2.sub
        f64x2.mul
        f64x2.add
        local.tee 4
        local.get 6
        local.get 5
        local.get 6
        local.get 1
        v128.load offset=32 align=8
        local.get 5
        f64x2.sub
        f64x2.mul
        f64x2.add
        local.get 4
        f64x2.sub
        f64x2.mul
        f64x2.add
        local.tee 6
        f64x2.extract_lane 0
        f64.store
        br 1 (;@1;)
      end
      local.get 1
      v128.load align=8
      local.set 6
      local.get 0
      local.get 1
      f64.load
      f64.store
    end
    local.get 0
    local.get 6
    f64x2.extract_lane 1
    f64.store offset=8
    block (result v128)  ;; label = @1
      local.get 2
      local.get 3
      f64.add
      f64.const 0x1p-1 (;=0.5;)
      f64.mul
      local.tee 2
      f64.const 0x0p+0 (;=0;)
      f64.ne
      if  ;; label = @2
        local.get 2
        f64.const 0x1p+0 (;=1;)
        f64.eq
        if  ;; label = @3
          local.get 1
          v128.load offset=32 align=8
          br 2 (;@1;)
        end
        local.get 1
        i32.const 8
        i32.add
        local.get 1
        v128.load align=8
        v128.load64_lane 1
        local.tee 7
        local.get 2
        f64x2.splat
        local.tee 5
        local.get 1
        v128.load offset=16 align=8
        local.tee 4
        local.get 7
        f64x2.sub
        f64x2.mul
        f64x2.add
        local.tee 7
        local.get 5
        local.get 4
        local.get 5
        local.get 1
        v128.load offset=32 align=8
        local.get 4
        f64x2.sub
        f64x2.mul
        f64x2.add
        local.get 7
        f64x2.sub
        f64x2.mul
        f64x2.add
        br 1 (;@1;)
      end
      local.get 1
      i32.const 8
      i32.add
      local.get 1
      v128.load align=8
      v128.load64_lane 1
    end
    local.set 5
    block  ;; label = @1
      local.get 3
      f64.const 0x0p+0 (;=0;)
      f64.ne
      if  ;; label = @2
        local.get 3
        f64.const 0x1p+0 (;=1;)
        f64.eq
        if  ;; label = @3
          local.get 1
          v128.load offset=32 align=8
          local.set 4
          local.get 0
          local.get 1
          f64.load offset=32
          f64.store offset=32
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        i32.const 8
        i32.add
        local.get 1
        v128.load align=8
        v128.load64_lane 1
        local.tee 8
        local.get 3
        f64x2.splat
        local.tee 4
        local.get 1
        v128.load offset=16 align=8
        local.tee 7
        local.get 8
        f64x2.sub
        f64x2.mul
        f64x2.add
        local.tee 8
        local.get 4
        local.get 7
        local.get 4
        local.get 1
        v128.load offset=32 align=8
        local.get 7
        f64x2.sub
        f64x2.mul
        f64x2.add
        local.get 8
        f64x2.sub
        f64x2.mul
        f64x2.add
        local.tee 4
        f64x2.extract_lane 0
        f64.store offset=32
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      f64.load
      local.tee 2
      f64.store offset=32
      local.get 1
      i32.const 8
      i32.add
      local.get 2
      f64x2.splat
      v128.load64_lane 1
      local.set 4
    end
    local.get 0
    local.get 4
    f64x2.extract_lane 1
    f64.store offset=40
    local.get 0
    local.get 5
    local.get 5
    f64x2.add
    local.get 6
    local.get 4
    f64x2.add
    v128.const i32x4 0x00000000 0xbfe00000 0x00000000 0xbfe00000
    f64x2.mul
    f64x2.add
    v128.store offset=16 align=8)
  ;; Function 4302
  ;; Public source: SkDQuad::isLinear(int, int) const | src/pathops/SkPathOpsQuad.cpp | match: exact
  (func $fn_4302 (type 1) (param i32) (result i32)
    (local f64 f64 f64 f64 f64 f64 f64 f64 f64 f64)
    local.get 0
    f64.load offset=8
    local.tee 3
    local.get 0
    f64.load offset=40
    local.tee 6
    f64.sub
    local.tee 1
    local.get 1
    f64.mul
    local.get 0
    f64.load offset=32
    local.tee 4
    local.get 0
    f64.load
    local.tee 7
    f64.sub
    local.tee 5
    local.get 5
    f64.mul
    f64.add
    f64.sqrt
    local.tee 2
    f64.abs
    f64.const 0x1p-23 (;=1.19209e-07;)
    f64.lt
    i32.eqz
    if  ;; label = @1
      local.get 6
      local.get 7
      f64.mul
      local.get 3
      local.get 4
      f64.mul
      f64.sub
      f64.const 0x1p+0 (;=1;)
      local.get 2
      f64.div
      local.tee 3
      f64.mul
      local.set 9
      local.get 1
      local.get 3
      f64.mul
      local.set 10
      local.get 5
      local.get 3
      f64.mul
      local.set 8
    end
    local.get 9
    local.get 10
    local.get 0
    f64.load offset=16
    local.tee 1
    f64.mul
    local.get 8
    local.get 0
    f64.load offset=24
    local.tee 5
    f64.mul
    f64.add
    f64.add
    local.tee 3
    f64.const 0x0p+0 (;=0;)
    f64.eq
    local.get 3
    f64.abs
    local.get 0
    f64.load offset=40
    local.tee 3
    local.get 0
    f64.load offset=32
    local.tee 6
    local.get 5
    local.get 1
    local.get 0
    f64.load offset=8
    local.tee 4
    local.get 0
    f64.load
    local.tee 7
    local.get 4
    local.get 7
    f64.lt
    select
    local.tee 2
    local.get 1
    local.get 2
    f64.lt
    select
    local.tee 2
    local.get 2
    local.get 5
    f64.gt
    select
    local.tee 2
    local.get 2
    local.get 6
    f64.gt
    select
    local.tee 2
    local.get 2
    local.get 3
    f64.gt
    select
    f64.neg
    local.tee 2
    local.get 3
    local.get 6
    local.get 5
    local.get 1
    local.get 4
    local.get 7
    local.get 4
    local.get 7
    f64.gt
    select
    local.tee 4
    local.get 1
    local.get 4
    f64.gt
    select
    local.tee 1
    local.get 1
    local.get 5
    f64.lt
    select
    local.tee 1
    local.get 1
    local.get 6
    f64.lt
    select
    local.tee 1
    local.get 1
    local.get 3
    f64.lt
    select
    local.tee 1
    local.get 1
    local.get 2
    f64.lt
    select
    f64.const 0x1p-23 (;=1.19209e-07;)
    f64.mul
    f64.abs
    f64.lt
    i32.or)
  ;; Function 4303
  ;; Public source: SkDQuad::hullIntersects(SkDQuad const&, bool*) const | src/pathops/SkPathOpsQuad.cpp | match: exact
  (func $fn_4303 (type 5) (param i32 i32 i32) (result i32)
    (local f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        f64.load offset=32
        local.tee 13
        local.get 0
        f64.load offset=16
        local.tee 4
        f64.sub
        local.tee 6
        local.get 0
        f64.load offset=8
        local.tee 5
        local.get 0
        f64.load offset=24
        local.tee 3
        f64.sub
        local.tee 14
        f64.mul
        local.tee 15
        local.get 0
        f64.load offset=40
        local.tee 12
        local.get 3
        f64.sub
        local.tee 8
        local.get 0
        f64.load
        local.tee 7
        local.get 4
        f64.sub
        local.tee 16
        f64.mul
        local.tee 17
        f64.sub
        local.tee 10
        f64.abs
        f64.const 0x1p-23 (;=1.19209e-07;)
        f64.lt
        local.tee 19
        br_if 0 (;@2;)
        local.get 10
        local.get 6
        local.get 1
        f64.load offset=8
        local.get 3
        f64.sub
        f64.mul
        local.get 8
        local.get 1
        f64.load
        local.get 4
        f64.sub
        f64.mul
        f64.sub
        local.tee 11
        f64.mul
        f64.const 0x0p+0 (;=0;)
        f64.gt
        local.get 11
        f64.abs
        f64.const 0x1p-50 (;=8.88178e-16;)
        f64.lt
        i32.eqz
        i32.and
        br_if 0 (;@2;)
        local.get 10
        local.get 6
        local.get 1
        f64.load offset=24
        local.get 3
        f64.sub
        f64.mul
        local.get 8
        local.get 1
        f64.load offset=16
        local.get 4
        f64.sub
        f64.mul
        f64.sub
        local.tee 11
        f64.mul
        f64.const 0x0p+0 (;=0;)
        f64.gt
        local.get 11
        f64.abs
        f64.const 0x1p-50 (;=8.88178e-16;)
        f64.lt
        i32.eqz
        i32.and
        br_if 0 (;@2;)
        i32.const 0
        local.set 0
        local.get 10
        local.get 6
        local.get 1
        f64.load offset=40
        local.get 3
        f64.sub
        f64.mul
        local.get 8
        local.get 1
        f64.load offset=32
        local.get 4
        f64.sub
        f64.mul
        f64.sub
        local.tee 6
        f64.mul
        f64.const 0x0p+0 (;=0;)
        f64.gt
        i32.eqz
        br_if 1 (;@1;)
        local.get 6
        f64.abs
        f64.const 0x1p-50 (;=8.88178e-16;)
        f64.lt
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        local.get 13
        local.get 7
        f64.sub
        local.tee 6
        local.get 3
        local.get 5
        f64.sub
        local.tee 10
        f64.mul
        local.get 12
        local.get 5
        f64.sub
        local.tee 8
        local.get 4
        local.get 7
        f64.sub
        local.tee 11
        f64.mul
        f64.sub
        local.tee 9
        f64.abs
        f64.const 0x1p-23 (;=1.19209e-07;)
        f64.lt
        br_if 0 (;@2;)
        i32.const 0
        local.set 19
        local.get 9
        local.get 6
        local.get 1
        f64.load offset=8
        local.get 5
        f64.sub
        f64.mul
        local.get 8
        local.get 1
        f64.load
        local.get 7
        f64.sub
        f64.mul
        f64.sub
        local.tee 18
        f64.mul
        f64.const 0x0p+0 (;=0;)
        f64.gt
        local.get 18
        f64.abs
        f64.const 0x1p-50 (;=8.88178e-16;)
        f64.lt
        i32.eqz
        i32.and
        br_if 0 (;@2;)
        local.get 9
        local.get 6
        local.get 1
        f64.load offset=24
        local.get 5
        f64.sub
        f64.mul
        local.get 8
        local.get 1
        f64.load offset=16
        local.get 7
        f64.sub
        f64.mul
        f64.sub
        local.tee 18
        f64.mul
        f64.const 0x0p+0 (;=0;)
        f64.gt
        local.get 18
        f64.abs
        f64.const 0x1p-50 (;=8.88178e-16;)
        f64.lt
        i32.eqz
        i32.and
        br_if 0 (;@2;)
        local.get 9
        local.get 6
        local.get 1
        f64.load offset=40
        local.get 5
        f64.sub
        f64.mul
        local.get 8
        local.get 1
        f64.load offset=32
        local.get 7
        f64.sub
        f64.mul
        f64.sub
        local.tee 9
        f64.mul
        f64.const 0x0p+0 (;=0;)
        f64.gt
        i32.eqz
        if  ;; label = @3
          i32.const 0
          return
        end
        i32.const 0
        local.set 0
        local.get 9
        f64.abs
        f64.const 0x1p-50 (;=8.88178e-16;)
        f64.lt
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        local.get 17
        local.get 15
        f64.sub
        local.tee 9
        f64.abs
        f64.const 0x1p-23 (;=1.19209e-07;)
        f64.lt
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 0
          local.get 9
          local.get 16
          local.get 1
          f64.load offset=8
          local.get 3
          f64.sub
          f64.mul
          local.get 14
          local.get 1
          f64.load
          local.get 4
          f64.sub
          f64.mul
          f64.sub
          local.tee 5
          f64.mul
          f64.const 0x0p+0 (;=0;)
          f64.gt
          local.get 5
          f64.abs
          f64.const 0x1p-50 (;=8.88178e-16;)
          f64.lt
          i32.eqz
          i32.and
          br_if 1 (;@2;)
          local.get 9
          local.get 16
          local.get 1
          f64.load offset=24
          local.get 3
          f64.sub
          f64.mul
          local.get 14
          local.get 1
          f64.load offset=16
          local.get 4
          f64.sub
          f64.mul
          f64.sub
          local.tee 5
          f64.mul
          f64.const 0x0p+0 (;=0;)
          f64.gt
          local.get 5
          f64.abs
          f64.const 0x1p-50 (;=8.88178e-16;)
          f64.lt
          i32.eqz
          i32.and
          br_if 1 (;@2;)
          local.get 9
          local.get 16
          local.get 1
          f64.load offset=40
          local.get 3
          f64.sub
          f64.mul
          local.get 14
          local.get 1
          f64.load offset=32
          local.get 4
          f64.sub
          f64.mul
          f64.sub
          local.tee 5
          f64.mul
          f64.const 0x0p+0 (;=0;)
          f64.gt
          i32.eqz
          br_if 2 (;@1;)
          local.get 5
          f64.abs
          f64.const 0x1p-50 (;=8.88178e-16;)
          f64.lt
          i32.eqz
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        i32.const 0
        local.set 0
        local.get 19
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1
        local.set 0
        local.get 1
        f64.load
        local.tee 3
        local.get 7
        f64.eq
        local.get 1
        f64.load offset=8
        local.tee 4
        local.get 5
        f64.eq
        i32.and
        br_if 0 (;@2;)
        local.get 3
        local.get 13
        f64.eq
        local.get 4
        local.get 12
        f64.eq
        i32.and
        br_if 0 (;@2;)
        local.get 1
        f64.load offset=32
        local.tee 16
        local.get 7
        f64.eq
        local.get 1
        f64.load offset=40
        local.tee 14
        local.get 5
        f64.eq
        i32.and
        br_if 0 (;@2;)
        local.get 13
        local.get 16
        f64.eq
        local.get 12
        local.get 14
        f64.eq
        i32.and
        br_if 0 (;@2;)
        local.get 3
        local.get 7
        f64.sub
        local.tee 3
        local.get 6
        f64.mul
        local.get 4
        local.get 5
        f64.sub
        local.tee 12
        local.get 8
        f64.mul
        f64.add
        local.tee 15
        local.get 11
        local.get 11
        f64.mul
        local.get 10
        local.get 10
        f64.mul
        f64.add
        local.tee 13
        f64.mul
        local.get 6
        local.get 11
        f64.mul
        local.get 8
        local.get 10
        f64.mul
        f64.add
        local.tee 4
        local.get 3
        local.get 11
        f64.mul
        local.get 12
        local.get 10
        f64.mul
        f64.add
        local.tee 3
        f64.mul
        f64.sub
        local.tee 12
        local.get 6
        local.get 6
        f64.mul
        local.get 8
        local.get 8
        f64.mul
        f64.add
        local.tee 9
        local.get 3
        f64.mul
        local.get 15
        local.get 4
        f64.mul
        f64.sub
        local.tee 15
        f64.add
        local.set 17
        block  ;; label = @3
          block  ;; label = @4
            local.get 9
            local.get 13
            f64.mul
            local.get 4
            local.get 4
            f64.mul
            f64.sub
            local.tee 3
            f64.const 0x0p+0 (;=0;)
            f64.ge
            if  ;; label = @5
              local.get 12
              f64.const 0x0p+0 (;=0;)
              f64.ge
              i32.eqz
              br_if 1 (;@4;)
              local.get 15
              f64.const 0x0p+0 (;=0;)
              f64.ge
              i32.eqz
              br_if 1 (;@4;)
              local.get 3
              local.get 17
              f64.gt
              i32.eqz
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 12
            f64.const 0x0p+0 (;=0;)
            f64.le
            i32.eqz
            br_if 0 (;@4;)
            local.get 15
            f64.const 0x0p+0 (;=0;)
            f64.le
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 17
            f64.lt
            br_if 1 (;@3;)
          end
          local.get 16
          local.get 7
          f64.sub
          local.tee 7
          local.get 6
          f64.mul
          local.get 14
          local.get 5
          f64.sub
          local.tee 5
          local.get 8
          f64.mul
          f64.add
          local.tee 6
          local.get 13
          f64.mul
          local.get 4
          local.get 7
          local.get 11
          f64.mul
          local.get 5
          local.get 10
          f64.mul
          f64.add
          local.tee 7
          f64.mul
          f64.sub
          local.tee 5
          local.get 9
          local.get 7
          f64.mul
          local.get 6
          local.get 4
          f64.mul
          f64.sub
          local.tee 7
          f64.add
          local.set 4
          local.get 3
          f64.const 0x0p+0 (;=0;)
          f64.ge
          if  ;; label = @4
            local.get 5
            f64.const 0x0p+0 (;=0;)
            f64.ge
            i32.eqz
            br_if 2 (;@2;)
            local.get 7
            f64.const 0x0p+0 (;=0;)
            f64.ge
            i32.eqz
            br_if 2 (;@2;)
            local.get 3
            local.get 4
            f64.gt
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 5
          f64.const 0x0p+0 (;=0;)
          f64.le
          i32.eqz
          br_if 1 (;@2;)
          local.get 7
          f64.const 0x0p+0 (;=0;)
          f64.le
          i32.eqz
          br_if 1 (;@2;)
          local.get 3
          local.get 4
          f64.lt
          i32.eqz
          br_if 1 (;@2;)
        end
        i32.const 0
        local.set 0
      end
      local.get 2
      local.get 0
      i32.store8
      i32.const 1
      local.set 0
    end
    local.get 0)
  ;; Function 4304
  ;; Public source: SkTCubic::hullIntersects(SkDQuad const&, bool*) const | src/pathops/SkPathOpsCubic.cpp | match: exact
  ;; Initial table slot: 6326, 6327
  (func $fn_4304 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    i32.const 3
    local.get 2
    call $fn_2967)
  ;; Function 4305
  ;; Public source: SkDCubic::monotonicInX() const | src/pathops/SkPathOpsCubic.cpp | match: exact
  (func $fn_4305 (type 1) (param i32) (result i32)
    (local f64 f64 f64 i32)
    local.get 0
    f64.load offset=16
    local.set 1
    block  ;; label = @1
      local.get 0
      f64.load
      local.tee 2
      local.get 0
      f64.load offset=48
      local.tee 3
      f64.le
      if  ;; label = @2
        local.get 2
        local.get 1
        f64.sub
        f64.const 0x1p-50 (;=8.88178e-16;)
        f64.lt
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        local.get 3
        f64.sub
        f64.const 0x1p-50 (;=8.88178e-16;)
        f64.lt
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        local.get 0
        f64.load offset=32
        local.tee 1
        f64.sub
        f64.const 0x1p-50 (;=8.88178e-16;)
        f64.lt
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        local.get 3
        f64.sub
        f64.const 0x1p-50 (;=8.88178e-16;)
        f64.lt
        return
      end
      local.get 1
      local.get 2
      f64.sub
      f64.const 0x1p-50 (;=8.88178e-16;)
      f64.lt
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 1
      f64.sub
      f64.const 0x1p-50 (;=8.88178e-16;)
      f64.lt
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f64.load offset=32
      local.tee 1
      local.get 2
      f64.sub
      f64.const 0x1p-50 (;=8.88178e-16;)
      f64.lt
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 1
      f64.sub
      f64.const 0x1p-50 (;=8.88178e-16;)
      f64.lt
      local.set 4
    end
    local.get 4)
  ;; Function 4306
  ;; Public source: SkDPoint::approximatelyDEqual(SkDPoint const&) const | src/pathops/SkOpSegment.cpp (shared by several files) | match: exact
  (func $fn_4306 (type 3) (param i32 i32) (result i32)
    (local f64 f64 f64 f64 f64 f64 i32)
    block  ;; label = @1
      local.get 0
      f64.load
      local.tee 2
      local.get 1
      f64.load
      local.tee 4
      f64.sub
      f64.abs
      f64.const 0x1p-23 (;=1.19209e-07;)
      f64.lt
      if  ;; label = @2
        i32.const 1
        local.set 8
        local.get 0
        f64.load offset=8
        local.get 1
        f64.load offset=8
        f64.sub
        f64.abs
        f64.const 0x1p-23 (;=1.19209e-07;)
        f64.lt
        br_if 1 (;@1;)
      end
      i32.const 0
      local.set 8
      local.get 2
      f32.demote_f64
      local.get 4
      f32.demote_f64
      call $fn_433
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f64.load offset=8
      f32.demote_f64
      local.get 1
      f64.load offset=8
      f32.demote_f64
      call $fn_433
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      f64.load offset=8
      local.tee 2
      local.get 0
      f64.load offset=8
      local.tee 4
      local.get 1
      f64.load
      local.tee 5
      local.get 0
      f64.load
      local.tee 7
      local.get 5
      local.get 7
      f64.lt
      select
      local.tee 3
      local.get 3
      local.get 4
      f64.gt
      select
      local.tee 3
      local.get 2
      local.get 3
      f64.lt
      select
      f64.neg
      local.tee 3
      local.get 2
      local.get 4
      local.get 5
      local.get 7
      local.get 5
      local.get 7
      f64.gt
      select
      local.tee 6
      local.get 4
      local.get 6
      f64.gt
      select
      local.tee 6
      local.get 2
      local.get 6
      f64.gt
      select
      local.tee 6
      local.get 3
      local.get 6
      f64.gt
      select
      local.tee 3
      local.get 3
      local.get 7
      local.get 5
      f64.sub
      local.tee 5
      local.get 5
      f64.mul
      local.get 4
      local.get 2
      f64.sub
      local.tee 2
      local.get 2
      f64.mul
      f64.add
      f64.sqrt
      f64.add
      call $fn_946
      local.set 8
    end
    local.get 8)
  ;; Function 4307
  ;; Public source: LineCubicIntersections::intersectRay(double*) | src/pathops/SkDCubicLineIntersection.cpp | match: exact
  (func $fn_4307 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 f64 f64 f64 f64)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 0
    i32.load offset=4
    local.tee 4
    f64.load offset=16
    local.get 4
    f64.load
    local.tee 6
    f64.sub
    local.tee 7
    local.get 0
    i32.load
    local.tee 3
    f64.load offset=8
    local.get 4
    f64.load offset=8
    local.tee 9
    f64.sub
    f64.mul
    local.get 4
    f64.load offset=24
    local.get 9
    f64.sub
    local.tee 8
    local.get 3
    f64.load
    local.get 6
    f64.sub
    f64.mul
    f64.sub
    f64.store offset=96
    local.get 2
    local.get 7
    local.get 3
    f64.load offset=24
    local.get 9
    f64.sub
    f64.mul
    local.get 8
    local.get 3
    f64.load offset=16
    local.get 6
    f64.sub
    f64.mul
    f64.sub
    f64.store offset=112
    local.get 2
    local.get 7
    local.get 3
    f64.load offset=40
    local.get 9
    f64.sub
    f64.mul
    local.get 8
    local.get 3
    f64.load offset=32
    local.get 6
    f64.sub
    f64.mul
    f64.sub
    f64.store offset=128
    local.get 2
    local.get 7
    local.get 3
    f64.load offset=56
    local.get 9
    f64.sub
    f64.mul
    local.get 8
    local.get 3
    f64.load offset=48
    local.get 6
    f64.sub
    f64.mul
    f64.sub
    f64.store offset=144
    local.get 2
    i32.const 96
    i32.add
    local.get 2
    i32.const 88
    i32.add
    local.get 2
    i32.const 80
    i32.add
    local.get 2
    i32.const 72
    i32.add
    local.get 2
    i32.const -64
    i32.sub
    call $fn_2968
    block  ;; label = @1
      local.get 2
      f64.load offset=88
      local.get 2
      f64.load offset=80
      local.get 2
      f64.load offset=72
      local.get 2
      f64.load offset=64
      local.get 1
      call $fn_2322
      local.tee 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 0
      local.set 4
      loop  ;; label = @2
        local.get 2
        i32.const 48
        i32.add
        local.get 2
        i32.const 96
        i32.add
        local.tee 5
        local.get 1
        local.get 4
        i32.const 3
        i32.shl
        i32.add
        f64.load
        call $fn_659
        local.get 2
        f64.load offset=48
        f64.abs
        f64.const 0x1p-23 (;=1.19209e-07;)
        f64.lt
        i32.eqz
        if  ;; label = @3
          local.get 2
          local.get 8
          local.get 0
          i32.load
          local.tee 3
          f64.load offset=8
          local.get 0
          i32.load offset=4
          local.tee 0
          f64.load offset=8
          f64.sub
          f64.mul
          local.get 7
          local.get 3
          f64.load
          local.get 0
          f64.load
          local.tee 6
          f64.sub
          f64.mul
          f64.add
          f64.store offset=104
          local.get 2
          local.get 8
          local.get 3
          f64.load offset=24
          local.get 0
          f64.load offset=8
          f64.sub
          f64.mul
          local.get 7
          local.get 3
          f64.load offset=16
          local.get 6
          f64.sub
          f64.mul
          f64.add
          f64.store offset=120
          local.get 2
          local.get 8
          local.get 3
          f64.load offset=40
          local.get 0
          f64.load offset=8
          f64.sub
          f64.mul
          local.get 7
          local.get 3
          f64.load offset=32
          local.get 6
          f64.sub
          f64.mul
          f64.add
          f64.store offset=136
          local.get 2
          local.get 8
          local.get 3
          f64.load offset=56
          local.get 0
          f64.load offset=8
          f64.sub
          f64.mul
          local.get 7
          local.get 3
          f64.load offset=48
          local.get 6
          f64.sub
          f64.mul
          f64.add
          f64.store offset=152
          local.get 5
          local.get 2
          local.get 5
          local.get 2
          call $fn_1653
          f64.const 0x0p+0 (;=0;)
          i32.const 0
          local.get 1
          call $fn_2966
          local.set 3
          br 2 (;@1;)
        end
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.const 160
    i32.add
    global.set 0
    local.get 3)
  ;; Function 4308
  ;; Public source: SkIntersections::intersect(SkDCubic const&, SkDLine const&) | src/pathops/SkDCubicLineIntersection.cpp | match: exact
  (func $fn_4308 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 f64 f64 f64 f64 f64 f64 f64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 0
    i32.store offset=8
    local.get 3
    local.get 2
    i32.store offset=4
    local.get 3
    local.get 1
    i32.store
    local.get 0
    i32.const 4
    i32.store8 offset=455
    local.get 3
    local.get 0
    i32.load8_u offset=456
    i32.store8 offset=12
    i32.const 0
    local.set 2
    global.get 0
    i32.const 80
    i32.sub
    local.tee 0
    global.set 0
    local.get 3
    i32.load offset=4
    local.get 3
    i32.load
    call $fn_846
    local.tee 7
    f64.const 0x0p+0 (;=0;)
    f64.lt
    i32.eqz
    if  ;; label = @1
      local.get 3
      i32.load offset=8
      f64.const 0x0p+0 (;=0;)
      local.get 7
      local.get 3
      i32.load
      call $fn_285
      drop
    end
    local.get 3
    i32.load offset=4
    local.get 3
    i32.load
    i32.const 48
    i32.add
    call $fn_846
    local.tee 7
    f64.const 0x0p+0 (;=0;)
    f64.lt
    i32.eqz
    if  ;; label = @1
      local.get 3
      i32.load offset=8
      f64.const 0x1p+0 (;=1;)
      local.get 7
      local.get 3
      i32.load
      i32.const 48
      i32.add
      call $fn_285
      drop
    end
    local.get 3
    i32.load8_u offset=12
    i32.const 1
    i32.eq
    if  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.load offset=8
        local.tee 1
        i32.load8_u offset=454
        if  ;; label = @3
          local.get 1
          f64.load offset=240
          f64.const 0x0p+0 (;=0;)
          f64.eq
          br_if 1 (;@2;)
        end
        local.get 3
        i32.load offset=4
        local.get 3
        i32.load
        i32.const 0
        call $fn_747
        local.set 7
        local.get 3
        i32.load offset=8
        local.set 1
        local.get 7
        f64.const 0x0p+0 (;=0;)
        f64.lt
        br_if 0 (;@2;)
        local.get 1
        f64.const 0x0p+0 (;=0;)
        local.get 7
        local.get 3
        i32.load
        call $fn_285
        drop
        local.get 3
        i32.load offset=8
        local.set 1
      end
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=454
        local.tee 4
        if  ;; label = @3
          local.get 4
          i32.const 3
          i32.shl
          local.get 1
          i32.add
          f64.load offset=232
          f64.const 0x1p+0 (;=1;)
          f64.eq
          br_if 1 (;@2;)
        end
        local.get 3
        i32.load offset=4
        local.get 3
        i32.load
        i32.const 48
        i32.add
        i32.const 0
        call $fn_747
        local.tee 7
        f64.const 0x0p+0 (;=0;)
        f64.lt
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=8
        f64.const 0x1p+0 (;=1;)
        local.get 7
        local.get 3
        i32.load
        i32.const 48
        i32.add
        call $fn_285
        drop
      end
      local.get 3
      call $fn_2969
    end
    local.get 3
    local.get 0
    i32.const 32
    i32.add
    call $fn_4307
    local.tee 5
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        local.get 0
        i32.const 32
        i32.add
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        f64.load
        local.tee 7
        f64.store offset=24
        local.get 0
        i32.const -64
        i32.sub
        local.get 3
        i32.load
        local.get 7
        call $fn_659
        local.get 0
        block (result f64)  ;; label = @3
          local.get 3
          i32.load offset=4
          local.tee 1
          f64.load offset=16
          local.get 1
          f64.load
          local.tee 7
          f64.sub
          local.tee 8
          f64.abs
          local.get 1
          f64.load offset=24
          local.get 1
          f64.load offset=8
          local.tee 9
          f64.sub
          local.tee 10
          f64.abs
          f64.gt
          if  ;; label = @4
            local.get 0
            f64.load offset=64
            local.get 7
            f64.sub
            local.get 8
            f64.div
            br 1 (;@3;)
          end
          local.get 0
          f64.load offset=72
          local.get 9
          f64.sub
          local.get 10
          f64.div
        end
        f64.store offset=16
        block  ;; label = @3
          local.get 3
          local.get 0
          i32.const 24
          i32.add
          local.get 0
          i32.const 16
          i32.add
          local.get 0
          i32.const 0
          call $fn_2972
          i32.eqz
          br_if 0 (;@3;)
          i32.const 0
          local.set 4
          local.get 0
          f64.load offset=24
          local.set 7
          local.get 3
          i32.load offset=8
          local.tee 1
          i32.load8_u offset=454
          if  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 1
                local.get 4
                i32.const 4
                i32.shl
                i32.add
                local.tee 6
                f64.load
                local.get 0
                f64.load
                f64.ne
                br_if 0 (;@6;)
                local.get 6
                f64.load offset=8
                local.get 0
                f64.load offset=8
                f64.ne
                br_if 0 (;@6;)
                local.get 7
                local.get 1
                local.get 4
                i32.const 3
                i32.shl
                i32.add
                f64.load offset=240
                local.tee 8
                f64.eq
                br_if 3 (;@3;)
                local.get 0
                i32.const -64
                i32.sub
                local.get 3
                i32.load
                local.get 7
                local.get 8
                f64.add
                f64.const 0x1p-1 (;=0.5;)
                f64.mul
                call $fn_659
                local.get 0
                f64.load offset=64
                local.tee 8
                local.get 0
                f64.load
                local.tee 9
                f64.sub
                f64.abs
                f64.const 0x1p-23 (;=1.19209e-07;)
                f64.lt
                if  ;; label = @7
                  local.get 0
                  f64.load offset=72
                  local.get 0
                  f64.load offset=8
                  f64.sub
                  f64.abs
                  f64.const 0x1p-23 (;=1.19209e-07;)
                  f64.lt
                  br_if 4 (;@3;)
                end
                block  ;; label = @7
                  local.get 8
                  f32.demote_f64
                  local.get 9
                  f32.demote_f64
                  call $fn_433
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  f64.load offset=72
                  f32.demote_f64
                  local.get 0
                  f64.load offset=8
                  f32.demote_f64
                  call $fn_433
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  f64.load offset=8
                  local.tee 8
                  local.get 0
                  f64.load offset=72
                  local.tee 9
                  local.get 0
                  f64.load
                  local.tee 10
                  local.get 0
                  f64.load offset=64
                  local.tee 13
                  local.get 10
                  local.get 13
                  f64.lt
                  select
                  local.tee 11
                  local.get 9
                  local.get 11
                  f64.lt
                  select
                  local.tee 11
                  local.get 8
                  local.get 11
                  f64.lt
                  select
                  f64.neg
                  local.tee 11
                  local.get 8
                  local.get 9
                  local.get 10
                  local.get 13
                  local.get 10
                  local.get 13
                  f64.gt
                  select
                  local.tee 12
                  local.get 9
                  local.get 12
                  f64.gt
                  select
                  local.tee 12
                  local.get 8
                  local.get 12
                  f64.gt
                  select
                  local.tee 12
                  local.get 11
                  local.get 12
                  f64.gt
                  select
                  local.tee 11
                  f32.demote_f64
                  local.get 13
                  local.get 10
                  f64.sub
                  local.tee 10
                  local.get 10
                  f64.mul
                  local.get 9
                  local.get 8
                  f64.sub
                  local.tee 8
                  local.get 8
                  f64.mul
                  f64.add
                  f64.sqrt
                  local.get 11
                  f64.add
                  f32.demote_f64
                  call $fn_847
                  br_if 4 (;@3;)
                end
                local.get 3
                i32.load offset=8
                local.set 1
              end
              local.get 4
              i32.const 1
              i32.add
              local.tee 4
              local.get 1
              i32.load8_u offset=454
              i32.lt_u
              br_if 0 (;@5;)
            end
            local.get 0
            f64.load offset=24
            local.set 7
          end
          local.get 1
          local.get 7
          local.get 0
          f64.load offset=16
          local.get 0
          call $fn_285
          drop
        end
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 5
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 3
    call $fn_2971
    local.get 3
    i32.load offset=8
    i32.load8_u offset=454
    local.get 0
    i32.const 80
    i32.add
    global.set 0
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 4309
  ;; Public source: LineCubicIntersections::VerticalIntersect(SkDCubic const&, double, double*) | src/pathops/SkDCubicLineIntersection.cpp | match: exact
  (func $fn_4309 (type 74) (param i32 f64 i32) (result i32)
    (local i32 i32 i32 f64)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    local.get 3
    i32.const 88
    i32.add
    local.get 3
    i32.const 80
    i32.add
    local.get 3
    i32.const 72
    i32.add
    local.get 3
    i32.const -64
    i32.sub
    call $fn_2968
    local.get 3
    local.get 3
    f64.load offset=64
    local.get 1
    f64.sub
    local.tee 6
    f64.store offset=64
    block  ;; label = @1
      local.get 3
      f64.load offset=88
      local.get 3
      f64.load offset=80
      local.get 3
      f64.load offset=72
      local.get 6
      local.get 2
      call $fn_2322
      local.tee 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 3
        i32.const 48
        i32.add
        local.get 0
        local.get 2
        local.get 5
        i32.const 3
        i32.shl
        i32.add
        f64.load
        call $fn_659
        local.get 3
        f64.load offset=48
        local.get 1
        f64.sub
        f64.abs
        f64.const 0x1p-23 (;=1.19209e-07;)
        f64.lt
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 3
          local.get 0
          local.get 3
          call $fn_1653
          local.get 1
          i32.const 0
          local.get 2
          call $fn_2966
          local.set 4
          br 2 (;@1;)
        end
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.const 96
    i32.add
    global.set 0
    local.get 4)
  ;; Function 4310
  ;; Public source: SkIntersections::vertical(SkDCubic const&, double, double, double, bool) | src/pathops/SkDCubicLineIntersection.cpp | match: exact
  (func $fn_4310 (type 64) (param i32 i32 f64 f64 f64 i32) (result i32)
    (local i32 i32 i32 i32 i32 f64 f64 f64 f64 f64 f64 f64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 3
    f64.store offset=40
    local.get 6
    local.get 4
    f64.store offset=32
    local.get 6
    local.get 2
    f64.store offset=24
    local.get 6
    local.get 4
    f64.store offset=16
    local.get 6
    i32.const 1
    i32.store8 offset=12
    local.get 6
    local.get 0
    i32.store offset=8
    local.get 6
    local.get 1
    i32.store
    local.get 6
    local.get 6
    i32.const 16
    i32.add
    i32.store offset=4
    local.get 0
    i32.const 4
    i32.store8 offset=455
    global.get 0
    i32.const 80
    i32.sub
    local.tee 0
    global.set 0
    local.get 6
    i32.load
    local.get 2
    local.get 3
    local.get 4
    call $fn_1177
    local.tee 11
    f64.const 0x0p+0 (;=0;)
    f64.lt
    i32.eqz
    if  ;; label = @1
      local.get 6
      i32.load offset=8
      f64.const 0x0p+0 (;=0;)
      local.get 11
      local.get 6
      i32.load
      call $fn_285
      drop
    end
    local.get 6
    i32.load
    i32.const 48
    i32.add
    local.get 2
    local.get 3
    local.get 4
    call $fn_1177
    local.tee 11
    f64.const 0x0p+0 (;=0;)
    f64.lt
    i32.eqz
    if  ;; label = @1
      local.get 6
      i32.load offset=8
      f64.const 0x1p+0 (;=1;)
      local.get 11
      local.get 6
      i32.load
      i32.const 48
      i32.add
      call $fn_285
      drop
    end
    local.get 6
    i32.load8_u offset=12
    i32.const 1
    i32.eq
    if  ;; label = @1
      block  ;; label = @2
        local.get 6
        i32.load offset=8
        local.tee 1
        i32.load8_u offset=454
        if  ;; label = @3
          local.get 1
          f64.load offset=240
          f64.const 0x0p+0 (;=0;)
          f64.eq
          br_if 1 (;@2;)
        end
        local.get 6
        i32.load
        local.get 2
        local.get 3
        local.get 4
        call $fn_1176
        local.set 11
        local.get 6
        i32.load offset=8
        local.set 1
        local.get 11
        f64.const 0x0p+0 (;=0;)
        f64.lt
        br_if 0 (;@2;)
        local.get 1
        f64.const 0x0p+0 (;=0;)
        local.get 11
        local.get 6
        i32.load
        call $fn_285
        drop
        local.get 6
        i32.load offset=8
        local.set 1
      end
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=454
        local.tee 7
        if  ;; label = @3
          local.get 7
          i32.const 3
          i32.shl
          local.get 1
          i32.add
          f64.load offset=232
          f64.const 0x1p+0 (;=1;)
          f64.eq
          br_if 1 (;@2;)
        end
        local.get 6
        i32.load
        i32.const 48
        i32.add
        local.get 2
        local.get 3
        local.get 4
        call $fn_1176
        local.tee 11
        f64.const 0x0p+0 (;=0;)
        f64.lt
        br_if 0 (;@2;)
        local.get 6
        i32.load offset=8
        f64.const 0x1p+0 (;=1;)
        local.get 11
        local.get 6
        i32.load
        i32.const 48
        i32.add
        call $fn_285
        drop
      end
      local.get 6
      call $fn_2969
    end
    local.get 6
    i32.load
    local.get 4
    local.get 0
    i32.const 32
    i32.add
    call $fn_4309
    local.tee 9
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 3
      local.get 2
      f64.sub
      local.set 17
      loop  ;; label = @2
        local.get 0
        local.get 0
        i32.const 32
        i32.add
        local.get 8
        i32.const 3
        i32.shl
        i32.add
        f64.load
        local.tee 3
        f64.store offset=24
        local.get 0
        local.get 4
        f64.store offset=8
        local.get 0
        i32.const -64
        i32.sub
        local.get 6
        i32.load
        local.get 3
        call $fn_659
        local.get 0
        local.get 0
        f64.load offset=72
        local.tee 3
        f64.store offset=16
        local.get 0
        local.get 3
        local.get 2
        f64.sub
        local.get 17
        f64.div
        f64.store
        block  ;; label = @3
          local.get 6
          local.get 0
          i32.const 24
          i32.add
          local.get 0
          local.get 0
          i32.const 8
          i32.add
          i32.const 1
          call $fn_2972
          i32.eqz
          br_if 0 (;@3;)
          i32.const 0
          local.set 7
          local.get 0
          f64.load offset=24
          local.set 3
          local.get 6
          i32.load offset=8
          local.tee 1
          i32.load8_u offset=454
          if  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 1
                local.get 7
                i32.const 4
                i32.shl
                i32.add
                local.tee 10
                f64.load
                local.get 0
                f64.load offset=8
                f64.ne
                br_if 0 (;@6;)
                local.get 10
                f64.load offset=8
                local.get 0
                f64.load offset=16
                f64.ne
                br_if 0 (;@6;)
                local.get 3
                local.get 1
                local.get 7
                i32.const 3
                i32.shl
                i32.add
                f64.load offset=240
                local.tee 11
                f64.eq
                br_if 3 (;@3;)
                local.get 0
                i32.const -64
                i32.sub
                local.get 6
                i32.load
                local.get 3
                local.get 11
                f64.add
                f64.const 0x1p-1 (;=0.5;)
                f64.mul
                call $fn_659
                local.get 0
                f64.load offset=64
                local.tee 11
                local.get 0
                f64.load offset=8
                local.tee 13
                f64.sub
                f64.abs
                f64.const 0x1p-23 (;=1.19209e-07;)
                f64.lt
                if  ;; label = @7
                  local.get 0
                  f64.load offset=72
                  local.get 0
                  f64.load offset=16
                  f64.sub
                  f64.abs
                  f64.const 0x1p-23 (;=1.19209e-07;)
                  f64.lt
                  br_if 4 (;@3;)
                end
                block  ;; label = @7
                  local.get 11
                  f32.demote_f64
                  local.get 13
                  f32.demote_f64
                  call $fn_433
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  f64.load offset=72
                  f32.demote_f64
                  local.get 0
                  f64.load offset=16
                  f32.demote_f64
                  call $fn_433
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  f64.load offset=16
                  local.tee 11
                  local.get 0
                  f64.load offset=72
                  local.tee 13
                  local.get 0
                  f64.load offset=8
                  local.tee 14
                  local.get 0
                  f64.load offset=64
                  local.tee 16
                  local.get 14
                  local.get 16
                  f64.lt
                  select
                  local.tee 12
                  local.get 12
                  local.get 13
                  f64.gt
                  select
                  local.tee 12
                  local.get 11
                  local.get 12
                  f64.lt
                  select
                  f64.neg
                  local.tee 12
                  local.get 11
                  local.get 13
                  local.get 14
                  local.get 16
                  local.get 14
                  local.get 16
                  f64.gt
                  select
                  local.tee 15
                  local.get 13
                  local.get 15
                  f64.gt
                  select
                  local.tee 15
                  local.get 11
                  local.get 15
                  f64.gt
                  select
                  local.tee 15
                  local.get 12
                  local.get 15
                  f64.gt
                  select
                  local.tee 12
                  f32.demote_f64
                  local.get 16
                  local.get 14
                  f64.sub
                  local.tee 14
                  local.get 14
                  f64.mul
                  local.get 13
                  local.get 11
                  f64.sub
                  local.tee 11
                  local.get 11
                  f64.mul
                  f64.add
                  f64.sqrt
                  local.get 12
                  f64.add
                  f32.demote_f64
                  call $fn_847
                  br_if 4 (;@3;)
                end
                local.get 6
                i32.load offset=8
                local.set 1
              end
              local.get 7
              i32.const 1
              i32.add
              local.tee 7
              local.get 1
              i32.load8_u offset=454
              i32.lt_u
              br_if 0 (;@5;)
            end
            local.get 0
            f64.load offset=24
            local.set 3
          end
          local.get 1
          local.get 3
          local.get 0
          f64.load
          local.get 0
          i32.const 8
          i32.add
          call $fn_285
          drop
        end
        local.get 8
        i32.const 1
        i32.add
        local.tee 8
        local.get 9
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 5
    if  ;; label = @1
      local.get 6
      i32.load offset=8
      call $fn_1657
    end
    local.get 6
    call $fn_2971
    local.get 6
    i32.load offset=8
    i32.load8_u offset=454
    local.get 0
    i32.const 80
    i32.add
    global.set 0
    local.get 6
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 4311
  ;; Public source: LineCubicIntersections::HorizontalIntersect(SkDCubic const&, double, double*) | src/pathops/SkDCubicLineIntersection.cpp | match: exact
  (func $fn_4311 (type 74) (param i32 f64 i32) (result i32)
    (local i32 i32 i32 i32 f64)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.const 8
    i32.add
    local.tee 6
    local.get 3
    i32.const 88
    i32.add
    local.get 3
    i32.const 80
    i32.add
    local.get 3
    i32.const 72
    i32.add
    local.get 3
    i32.const -64
    i32.sub
    call $fn_2968
    local.get 3
    local.get 3
    f64.load offset=64
    local.get 1
    f64.sub
    local.tee 7
    f64.store offset=64
    block  ;; label = @1
      local.get 3
      f64.load offset=88
      local.get 3
      f64.load offset=80
      local.get 3
      f64.load offset=72
      local.get 7
      local.get 2
      call $fn_2322
      local.tee 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 3
        i32.const 48
        i32.add
        local.get 0
        local.get 2
        local.get 5
        i32.const 3
        i32.shl
        i32.add
        f64.load
        call $fn_659
        local.get 3
        f64.load offset=56
        local.get 1
        f64.sub
        f64.abs
        f64.const 0x1p-23 (;=1.19209e-07;)
        f64.lt
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 3
          local.get 6
          local.get 3
          call $fn_1653
          local.get 1
          i32.const 1
          local.get 2
          call $fn_2966
          local.set 4
          br 2 (;@1;)
        end
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.const 96
    i32.add
    global.set 0
    local.get 4)
  ;; Function 4312
  ;; Public source: SkIntersections::horizontal(SkDCubic const&, double, double, double, bool) | src/pathops/SkDCubicLineIntersection.cpp | match: exact
  (func $fn_4312 (type 64) (param i32 i32 f64 f64 f64 i32) (result i32)
    (local i32 i32 i32 i32 i32 f64 f64 f64 f64 f64 f64 f64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 4
    f64.store offset=40
    local.get 6
    local.get 3
    f64.store offset=32
    local.get 6
    local.get 4
    f64.store offset=24
    local.get 6
    local.get 2
    f64.store offset=16
    local.get 6
    i32.const 1
    i32.store8 offset=12
    local.get 6
    local.get 0
    i32.store offset=8
    local.get 6
    local.get 1
    i32.store
    local.get 6
    local.get 6
    i32.const 16
    i32.add
    i32.store offset=4
    local.get 0
    i32.const 4
    i32.store8 offset=455
    global.get 0
    i32.const 80
    i32.sub
    local.tee 0
    global.set 0
    local.get 6
    i32.load
    local.get 2
    local.get 3
    local.get 4
    call $fn_1179
    local.tee 11
    f64.const 0x0p+0 (;=0;)
    f64.lt
    i32.eqz
    if  ;; label = @1
      local.get 6
      i32.load offset=8
      f64.const 0x0p+0 (;=0;)
      local.get 11
      local.get 6
      i32.load
      call $fn_285
      drop
    end
    local.get 6
    i32.load
    i32.const 48
    i32.add
    local.get 2
    local.get 3
    local.get 4
    call $fn_1179
    local.tee 11
    f64.const 0x0p+0 (;=0;)
    f64.lt
    i32.eqz
    if  ;; label = @1
      local.get 6
      i32.load offset=8
      f64.const 0x1p+0 (;=1;)
      local.get 11
      local.get 6
      i32.load
      i32.const 48
      i32.add
      call $fn_285
      drop
    end
    local.get 6
    i32.load8_u offset=12
    i32.const 1
    i32.eq
    if  ;; label = @1
      block  ;; label = @2
        local.get 6
        i32.load offset=8
        local.tee 1
        i32.load8_u offset=454
        if  ;; label = @3
          local.get 1
          f64.load offset=240
          f64.const 0x0p+0 (;=0;)
          f64.eq
          br_if 1 (;@2;)
        end
        local.get 6
        i32.load
        local.get 2
        local.get 3
        local.get 4
        call $fn_1178
        local.set 11
        local.get 6
        i32.load offset=8
        local.set 1
        local.get 11
        f64.const 0x0p+0 (;=0;)
        f64.lt
        br_if 0 (;@2;)
        local.get 1
        f64.const 0x0p+0 (;=0;)
        local.get 11
        local.get 6
        i32.load
        call $fn_285
        drop
        local.get 6
        i32.load offset=8
        local.set 1
      end
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=454
        local.tee 7
        if  ;; label = @3
          local.get 7
          i32.const 3
          i32.shl
          local.get 1
          i32.add
          f64.load offset=232
          f64.const 0x1p+0 (;=1;)
          f64.eq
          br_if 1 (;@2;)
        end
        local.get 6
        i32.load
        i32.const 48
        i32.add
        local.get 2
        local.get 3
        local.get 4
        call $fn_1178
        local.tee 11
        f64.const 0x0p+0 (;=0;)
        f64.lt
        br_if 0 (;@2;)
        local.get 6
        i32.load offset=8
        f64.const 0x1p+0 (;=1;)
        local.get 11
        local.get 6
        i32.load
        i32.const 48
        i32.add
        call $fn_285
        drop
      end
      local.get 6
      call $fn_2969
    end
    local.get 6
    i32.load
    local.get 4
    local.get 0
    i32.const 32
    i32.add
    call $fn_4311
    local.tee 9
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 3
      local.get 2
      f64.sub
      local.set 17
      loop  ;; label = @2
        local.get 0
        local.get 0
        i32.const 32
        i32.add
        local.get 8
        i32.const 3
        i32.shl
        i32.add
        f64.load
        local.tee 3
        f64.store offset=24
        local.get 0
        i32.const -64
        i32.sub
        local.get 6
        i32.load
        local.get 3
        call $fn_659
        local.get 0
        local.get 4
        f64.store offset=16
        local.get 0
        local.get 0
        f64.load offset=64
        local.tee 3
        f64.store offset=8
        local.get 0
        local.get 3
        local.get 2
        f64.sub
        local.get 17
        f64.div
        f64.store
        block  ;; label = @3
          local.get 6
          local.get 0
          i32.const 24
          i32.add
          local.get 0
          local.get 0
          i32.const 8
          i32.add
          i32.const 1
          call $fn_2972
          i32.eqz
          br_if 0 (;@3;)
          i32.const 0
          local.set 7
          local.get 0
          f64.load offset=24
          local.set 3
          local.get 6
          i32.load offset=8
          local.tee 1
          i32.load8_u offset=454
          if  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 1
                local.get 7
                i32.const 4
                i32.shl
                i32.add
                local.tee 10
                f64.load
                local.get 0
                f64.load offset=8
                f64.ne
                br_if 0 (;@6;)
                local.get 10
                f64.load offset=8
                local.get 0
                f64.load offset=16
                f64.ne
                br_if 0 (;@6;)
                local.get 3
                local.get 1
                local.get 7
                i32.const 3
                i32.shl
                i32.add
                f64.load offset=240
                local.tee 11
                f64.eq
                br_if 3 (;@3;)
                local.get 0
                i32.const -64
                i32.sub
                local.get 6
                i32.load
                local.get 3
                local.get 11
                f64.add
                f64.const 0x1p-1 (;=0.5;)
                f64.mul
                call $fn_659
                local.get 0
                f64.load offset=64
                local.tee 11
                local.get 0
                f64.load offset=8
                local.tee 13
                f64.sub
                f64.abs
                f64.const 0x1p-23 (;=1.19209e-07;)
                f64.lt
                if  ;; label = @7
                  local.get 0
                  f64.load offset=72
                  local.get 0
                  f64.load offset=16
                  f64.sub
                  f64.abs
                  f64.const 0x1p-23 (;=1.19209e-07;)
                  f64.lt
                  br_if 4 (;@3;)
                end
                block  ;; label = @7
                  local.get 11
                  f32.demote_f64
                  local.get 13
                  f32.demote_f64
                  call $fn_433
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  f64.load offset=72
                  f32.demote_f64
                  local.get 0
                  f64.load offset=16
                  f32.demote_f64
                  call $fn_433
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  f64.load offset=16
                  local.tee 11
                  local.get 0
                  f64.load offset=72
                  local.tee 13
                  local.get 0
                  f64.load offset=8
                  local.tee 14
                  local.get 0
                  f64.load offset=64
                  local.tee 16
                  local.get 14
                  local.get 16
                  f64.lt
                  select
                  local.tee 12
                  local.get 12
                  local.get 13
                  f64.gt
                  select
                  local.tee 12
                  local.get 11
                  local.get 12
                  f64.lt
                  select
                  f64.neg
                  local.tee 12
                  local.get 11
                  local.get 13
                  local.get 14
                  local.get 16
                  local.get 14
                  local.get 16
                  f64.gt
                  select
                  local.tee 15
                  local.get 13
                  local.get 15
                  f64.gt
                  select
                  local.tee 15
                  local.get 11
                  local.get 15
                  f64.gt
                  select
                  local.tee 15
                  local.get 12
                  local.get 15
                  f64.gt
                  select
                  local.tee 12
                  f32.demote_f64
                  local.get 16
                  local.get 14
                  f64.sub
                  local.tee 14
                  local.get 14
                  f64.mul
                  local.get 13
                  local.get 11
                  f64.sub
                  local.tee 11
                  local.get 11
                  f64.mul
                  f64.add
                  f64.sqrt
                  local.get 12
                  f64.add
                  f32.demote_f64
                  call $fn_847
                  br_if 4 (;@3;)
                end
                local.get 6
                i32.load offset=8
                local.set 1
              end
              local.get 7
              i32.const 1
              i32.add
              local.tee 7
              local.get 1
              i32.load8_u offset=454
              i32.lt_u
              br_if 0 (;@5;)
            end
            local.get 0
            f64.load offset=24
            local.set 3
          end
          local.get 1
          local.get 3
          local.get 0
          f64.load
          local.get 0
          i32.const 8
          i32.add
          call $fn_285
          drop
        end
        local.get 8
        i32.const 1
        i32.add
        local.tee 8
        local.get 9
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 5
    if  ;; label = @1
      local.get 6
      i32.load offset=8
      call $fn_1657
    end
    local.get 6
    call $fn_2971
    local.get 6
    i32.load offset=8
    i32.load8_u offset=454
    local.get 0
    i32.const 80
    i32.add
    global.set 0
    local.get 6
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 4313
  ;; Public source: dcubic_intersect_ray(SkDCurve const&, SkDLine const&, SkIntersections*) | src/pathops/SkOpSegment.cpp (shared by several files) | match: exact
  ;; Initial table slot: 6317, 6421
  (func $fn_4313 (type 4) (param i32 i32 i32)
    local.get 2
    local.get 0
    local.get 1
    call $fn_2970
    drop)
  ;; Function 4314
  ;; Public source: dconic_intersect_ray(SkDCurve const&, SkDLine const&, SkIntersections*) | src/pathops/SkOpSegment.cpp (shared by several files) | match: exact
  ;; Initial table slot: 6316, 6420
  (func $fn_4314 (type 4) (param i32 i32 i32)
    local.get 2
    local.get 0
    local.get 1
    call $fn_2983
    drop)
  ;; Function 4315
  ;; Public source: dquad_intersect_ray(SkDCurve const&, SkDLine const&, SkIntersections*) | src/pathops/SkOpSegment.cpp (shared by several files) | match: exact
  ;; Initial table slot: 6315, 6419
  (func $fn_4315 (type 4) (param i32 i32 i32)
    local.get 2
    local.get 0
    local.get 1
    call $fn_2974
    drop)
  ;; Function 4316
  ;; Public source: dline_intersect_ray(SkDCurve const&, SkDLine const&, SkIntersections*) | src/pathops/SkOpSegment.cpp (shared by several files) | match: exact
  ;; Initial table slot: 6314, 6418
  (func $fn_4316 (type 4) (param i32 i32 i32)
    local.get 2
    local.get 0
    local.get 1
    call $fn_2977)
  ;; Function 4317
  ;; Public source: SkDCurveSweep::setCurveHullSweep(SkPath::Verb) | src/pathops/SkPathOpsCurve.cpp | match: exact
  (func $fn_4317 (type 2) (param i32 i32)
    (local f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 v128 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 1
    i32.store8 offset=97
    local.get 0
    local.get 0
    f64.load offset=24
    local.get 0
    f64.load offset=8
    local.tee 9
    f64.sub
    local.tee 3
    f64.store offset=72
    local.get 0
    local.get 0
    f64.load offset=16
    local.get 0
    f64.load
    local.tee 10
    f64.sub
    local.tee 7
    f64.store offset=64
    local.get 0
    i32.const -64
    i32.sub
    local.set 15
    local.get 1
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      local.get 15
      v128.load align=8
      v128.store offset=80 align=8
      local.get 0
      i32.const 0
      i32.store8 offset=96
      return
    end
    local.get 0
    local.get 0
    f64.load offset=40
    local.get 9
    f64.sub
    local.tee 4
    f64.store offset=88
    local.get 0
    local.get 0
    f64.load offset=32
    local.get 10
    f64.sub
    local.tee 5
    f64.store offset=80
    local.get 1
    i32.const 1
    i32.add
    local.tee 14
    i32.const 2
    i32.shr_s
    local.tee 13
    local.get 1
    i32.le_s
    if  ;; label = @1
      local.get 14
      local.get 13
      i32.sub
      local.tee 14
      i32.const 1
      i32.and
      block  ;; label = @2
        local.get 1
        local.get 13
        i32.eq
        if  ;; label = @3
          i32.const 0
          local.set 13
          br 1 (;@2;)
        end
        local.get 14
        i32.const -2
        i32.and
        local.set 17
        i32.const 0
        local.set 13
        i32.const 0
        local.set 14
        loop  ;; label = @3
          local.get 0
          local.get 13
          i32.const 4
          i32.shl
          i32.add
          local.tee 18
          v128.load offset=16 align=8
          local.tee 12
          f64x2.neg
          local.get 12
          local.get 12
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          f64x2.lt
          v128.bitselect
          local.tee 12
          f64x2.extract_lane 1
          local.tee 6
          local.get 12
          f64x2.extract_lane 0
          local.tee 8
          local.get 6
          local.get 8
          f64.gt
          select
          local.tee 6
          local.get 18
          v128.load align=8
          local.tee 12
          f64x2.neg
          local.get 12
          local.get 12
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          f64x2.lt
          v128.bitselect
          local.tee 12
          f64x2.extract_lane 1
          local.tee 8
          local.get 12
          f64x2.extract_lane 0
          local.tee 11
          local.get 8
          local.get 11
          f64.gt
          select
          local.tee 8
          local.get 2
          local.get 2
          local.get 8
          f64.lt
          select
          local.tee 2
          local.get 2
          local.get 6
          f64.lt
          select
          local.set 2
          local.get 13
          i32.const 2
          i32.add
          local.set 13
          local.get 14
          i32.const 2
          i32.add
          local.tee 14
          local.get 17
          i32.ne
          br_if 0 (;@3;)
        end
      end
      if (result f64)  ;; label = @2
        local.get 0
        local.get 13
        i32.const 4
        i32.shl
        i32.add
        v128.load align=8
        local.tee 12
        f64x2.neg
        local.get 12
        local.get 12
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        f64x2.lt
        v128.bitselect
        local.tee 12
        f64x2.extract_lane 1
        local.tee 6
        local.get 12
        f64x2.extract_lane 0
        local.tee 8
        local.get 6
        local.get 8
        f64.gt
        select
        local.tee 6
        local.get 2
        local.get 2
        local.get 6
        f64.lt
        select
      else
        local.get 2
      end
      f64.const 0x1p-17 (;=7.62939e-06;)
      f64.mul
      local.set 2
    end
    block  ;; label = @1
      local.get 1
      i32.const 4
      i32.ne
      if  ;; label = @2
        local.get 2
        f64.abs
        local.tee 2
        local.get 7
        f64.abs
        f64.gt
        i32.eqz
        local.get 7
        f64.const 0x0p+0 (;=0;)
        f64.ne
        i32.and
        br_if 1 (;@1;)
        local.get 3
        f64.abs
        local.get 2
        f64.lt
        i32.eqz
        local.get 3
        f64.const 0x0p+0 (;=0;)
        f64.ne
        i32.and
        br_if 1 (;@1;)
        local.get 15
        local.get 0
        v128.load offset=80 align=8
        v128.store align=8
        br 1 (;@1;)
      end
      local.get 0
      f64.load offset=56
      local.get 9
      f64.sub
      local.set 4
      local.get 0
      f64.load offset=48
      local.get 10
      f64.sub
      local.set 5
      block  ;; label = @2
        local.get 7
        f64.const 0x0p+0 (;=0;)
        f64.ne
        br_if 0 (;@2;)
        local.get 3
        f64.const 0x0p+0 (;=0;)
        f64.ne
        br_if 0 (;@2;)
        local.get 15
        local.get 0
        v128.load offset=80 align=8
        v128.store align=8
        local.get 0
        local.get 4
        f64.store offset=88
        local.get 0
        local.get 5
        f64.store offset=80
        local.get 0
        f64.load offset=64
        local.tee 3
        f64.const 0x0p+0 (;=0;)
        f64.ne
        local.get 2
        f64.abs
        local.tee 2
        local.get 3
        f64.abs
        f64.gt
        i32.eqz
        i32.and
        br_if 1 (;@1;)
        local.get 0
        f64.load offset=72
        local.tee 3
        f64.const 0x0p+0 (;=0;)
        f64.ne
        local.get 3
        f64.abs
        local.get 2
        f64.lt
        i32.eqz
        i32.and
        br_if 1 (;@1;)
        local.get 15
        local.get 0
        v128.load offset=80 align=8
        v128.store align=8
        local.get 0
        local.get 0
        v128.load offset=48 align=8
        v128.store offset=16 align=8
        br 1 (;@1;)
      end
      local.get 7
      local.get 4
      f64.mul
      local.tee 7
      f32.demote_f64
      local.get 3
      local.get 5
      f64.mul
      local.tee 9
      f32.demote_f64
      call $fn_517
      local.set 1
      local.get 5
      local.get 0
      f64.load offset=88
      f64.mul
      local.tee 10
      f32.demote_f64
      local.get 4
      local.get 0
      f64.load offset=80
      f64.mul
      local.tee 6
      f32.demote_f64
      call $fn_517
      local.set 13
      local.get 0
      f64.load offset=80
      local.set 2
      local.get 0
      f64.load offset=88
      local.set 3
      f64.const 0x0p+0 (;=0;)
      local.get 7
      local.get 9
      f64.sub
      local.get 1
      select
      f64.const 0x0p+0 (;=0;)
      local.get 10
      local.get 6
      f64.sub
      local.get 13
      select
      local.tee 7
      f64.mul
      f64.const 0x0p+0 (;=0;)
      f64.ge
      if  ;; label = @2
        local.get 2
        local.set 5
        local.get 3
        local.set 4
        br 1 (;@1;)
      end
      local.get 7
      f64.const 0x0p+0 (;=0;)
      local.get 2
      local.get 0
      f64.load offset=72
      f64.mul
      local.tee 2
      local.get 3
      local.get 0
      f64.load offset=64
      f64.mul
      local.tee 3
      f64.sub
      local.get 2
      f32.demote_f64
      local.get 3
      f32.demote_f64
      call $fn_517
      select
      f64.mul
      f64.const 0x0p+0 (;=0;)
      f64.lt
      if  ;; label = @2
        local.get 15
        local.get 0
        v128.load offset=80 align=8
        v128.store align=8
        local.get 0
        i32.const 0
        i32.store8 offset=97
      end
      local.get 0
      local.get 4
      f64.store offset=88
      local.get 0
      local.get 5
      f64.store offset=80
    end
    local.get 0
    local.get 0
    f64.load offset=64
    local.get 4
    f64.mul
    local.tee 4
    local.get 0
    f64.load offset=72
    local.get 5
    f64.mul
    local.tee 5
    f64.sub
    f64.const 0x0p+0 (;=0;)
    f64.ne
    local.get 4
    f32.demote_f64
    local.get 5
    f32.demote_f64
    call $fn_517
    i32.const 1
    i32.xor
    i32.and
    i32.store8 offset=96)
  ;; Function 4318
  ;; Public source: SkIntersections::intersect(SkDQuad const&, SkDLine const&) | src/pathops/SkDQuadLineIntersection.cpp | match: exact
  (func $fn_4318 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 f64 f64 f64 f64 f64 f64 f64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 0
    i32.store offset=8
    local.get 3
    local.get 2
    i32.store offset=4
    local.get 3
    local.get 1
    i32.store
    local.get 0
    i32.const 5
    i32.store8 offset=455
    local.get 3
    local.get 0
    i32.load8_u offset=456
    i32.store8 offset=12
    i32.const 0
    local.set 2
    global.get 0
    i32.const -64
    i32.add
    local.tee 0
    global.set 0
    local.get 3
    i32.load offset=4
    local.get 3
    i32.load
    call $fn_846
    local.tee 7
    f64.const 0x0p+0 (;=0;)
    f64.lt
    i32.eqz
    if  ;; label = @1
      local.get 3
      i32.load offset=8
      f64.const 0x0p+0 (;=0;)
      local.get 7
      local.get 3
      i32.load
      call $fn_285
      drop
    end
    local.get 3
    i32.load offset=4
    local.get 3
    i32.load
    i32.const 32
    i32.add
    call $fn_846
    local.tee 7
    f64.const 0x0p+0 (;=0;)
    f64.lt
    i32.eqz
    if  ;; label = @1
      local.get 3
      i32.load offset=8
      f64.const 0x1p+0 (;=1;)
      local.get 7
      local.get 3
      i32.load
      i32.const 32
      i32.add
      call $fn_285
      drop
    end
    local.get 3
    i32.load8_u offset=12
    i32.const 1
    i32.eq
    if  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.load offset=8
        local.tee 1
        i32.load8_u offset=454
        if  ;; label = @3
          local.get 1
          f64.load offset=240
          f64.const 0x0p+0 (;=0;)
          f64.eq
          br_if 1 (;@2;)
        end
        local.get 3
        i32.load offset=4
        local.get 3
        i32.load
        i32.const 0
        call $fn_747
        local.set 7
        local.get 3
        i32.load offset=8
        local.set 1
        local.get 7
        f64.const 0x0p+0 (;=0;)
        f64.lt
        br_if 0 (;@2;)
        local.get 1
        f64.const 0x0p+0 (;=0;)
        local.get 7
        local.get 3
        i32.load
        call $fn_285
        drop
        local.get 3
        i32.load offset=8
        local.set 1
      end
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=454
        local.tee 4
        if  ;; label = @3
          local.get 4
          i32.const 3
          i32.shl
          local.get 1
          i32.add
          f64.load offset=232
          f64.const 0x1p+0 (;=1;)
          f64.eq
          br_if 1 (;@2;)
        end
        local.get 3
        i32.load offset=4
        local.get 3
        i32.load
        i32.const 32
        i32.add
        i32.const 0
        call $fn_747
        local.tee 7
        f64.const 0x0p+0 (;=0;)
        f64.lt
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=8
        f64.const 0x1p+0 (;=1;)
        local.get 7
        local.get 3
        i32.load
        i32.const 32
        i32.add
        call $fn_285
        drop
      end
      local.get 3
      call $fn_2973
    end
    local.get 3
    i32.load offset=4
    local.tee 4
    f64.load offset=16
    local.get 4
    f64.load
    local.tee 7
    f64.sub
    local.tee 9
    local.get 3
    i32.load
    local.tee 1
    f64.load offset=40
    local.get 4
    f64.load offset=8
    local.tee 8
    f64.sub
    f64.mul
    local.get 4
    f64.load offset=24
    local.get 8
    f64.sub
    local.tee 10
    local.get 1
    f64.load offset=32
    local.get 7
    f64.sub
    f64.mul
    f64.sub
    local.get 9
    local.get 1
    f64.load offset=8
    local.get 8
    f64.sub
    f64.mul
    local.get 10
    local.get 1
    f64.load
    local.get 7
    f64.sub
    f64.mul
    f64.sub
    local.tee 11
    local.get 9
    local.get 1
    f64.load offset=24
    local.get 8
    f64.sub
    f64.mul
    local.get 10
    local.get 1
    f64.load offset=16
    local.get 7
    f64.sub
    f64.mul
    f64.sub
    local.tee 7
    local.get 7
    f64.add
    f64.sub
    f64.add
    local.get 7
    local.get 11
    f64.sub
    local.tee 7
    local.get 7
    f64.add
    local.get 11
    local.get 0
    i32.const 32
    i32.add
    call $fn_746
    local.tee 5
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        local.get 0
        i32.const 32
        i32.add
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        f64.load
        local.tee 7
        f64.store offset=24
        local.get 0
        i32.const 48
        i32.add
        local.get 3
        i32.load
        local.get 7
        call $fn_844
        local.get 0
        block (result f64)  ;; label = @3
          local.get 3
          i32.load offset=4
          local.tee 1
          f64.load offset=16
          local.get 1
          f64.load
          local.tee 7
          f64.sub
          local.tee 8
          f64.abs
          local.get 1
          f64.load offset=24
          local.get 1
          f64.load offset=8
          local.tee 9
          f64.sub
          local.tee 10
          f64.abs
          f64.gt
          if  ;; label = @4
            local.get 0
            f64.load offset=48
            local.get 7
            f64.sub
            local.get 8
            f64.div
            br 1 (;@3;)
          end
          local.get 0
          f64.load offset=56
          local.get 9
          f64.sub
          local.get 10
          f64.div
        end
        f64.store offset=16
        block  ;; label = @3
          local.get 3
          local.get 0
          i32.const 24
          i32.add
          local.get 0
          i32.const 16
          i32.add
          local.get 0
          i32.const 0
          call $fn_2976
          i32.eqz
          br_if 0 (;@3;)
          i32.const 0
          local.set 4
          local.get 0
          f64.load offset=24
          local.set 7
          local.get 3
          i32.load offset=8
          local.tee 1
          i32.load8_u offset=454
          if  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 1
                local.get 4
                i32.const 4
                i32.shl
                i32.add
                local.tee 6
                f64.load
                local.get 0
                f64.load
                f64.ne
                br_if 0 (;@6;)
                local.get 6
                f64.load offset=8
                local.get 0
                f64.load offset=8
                f64.ne
                br_if 0 (;@6;)
                local.get 7
                local.get 1
                local.get 4
                i32.const 3
                i32.shl
                i32.add
                f64.load offset=240
                local.tee 8
                f64.eq
                br_if 3 (;@3;)
                local.get 0
                i32.const 48
                i32.add
                local.get 3
                i32.load
                local.get 7
                local.get 8
                f64.add
                f64.const 0x1p-1 (;=0.5;)
                f64.mul
                call $fn_844
                local.get 0
                f64.load offset=48
                local.tee 8
                local.get 0
                f64.load
                local.tee 9
                f64.sub
                f64.abs
                f64.const 0x1p-23 (;=1.19209e-07;)
                f64.lt
                if  ;; label = @7
                  local.get 0
                  f64.load offset=56
                  local.get 0
                  f64.load offset=8
                  f64.sub
                  f64.abs
                  f64.const 0x1p-23 (;=1.19209e-07;)
                  f64.lt
                  br_if 4 (;@3;)
                end
                block  ;; label = @7
                  local.get 8
                  f32.demote_f64
                  local.get 9
                  f32.demote_f64
                  call $fn_433
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  f64.load offset=56
                  f32.demote_f64
                  local.get 0
                  f64.load offset=8
                  f32.demote_f64
                  call $fn_433
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  f64.load offset=8
                  local.tee 8
                  local.get 0
                  f64.load offset=56
                  local.tee 9
                  local.get 0
                  f64.load
                  local.tee 10
                  local.get 0
                  f64.load offset=48
                  local.tee 11
                  local.get 10
                  local.get 11
                  f64.lt
                  select
                  local.tee 12
                  local.get 9
                  local.get 12
                  f64.lt
                  select
                  local.tee 12
                  local.get 8
                  local.get 12
                  f64.lt
                  select
                  f64.neg
                  local.tee 12
                  local.get 8
                  local.get 9
                  local.get 10
                  local.get 11
                  local.get 10
                  local.get 11
                  f64.gt
                  select
                  local.tee 13
                  local.get 9
                  local.get 13
                  f64.gt
                  select
                  local.tee 13
                  local.get 8
                  local.get 13
                  f64.gt
                  select
                  local.tee 13
                  local.get 12
                  local.get 13
                  f64.gt
                  select
                  local.tee 12
                  f32.demote_f64
                  local.get 11
                  local.get 10
                  f64.sub
                  local.tee 10
                  local.get 10
                  f64.mul
                  local.get 9
                  local.get 8
                  f64.sub
                  local.tee 8
                  local.get 8
                  f64.mul
                  f64.add
                  f64.sqrt
                  local.get 12
                  f64.add
                  f32.demote_f64
                  call $fn_847
                  br_if 4 (;@3;)
                end
                local.get 3
                i32.load offset=8
                local.set 1
              end
              local.get 4
              i32.const 1
              i32.add
              local.tee 4
              local.get 1
              i32.load8_u offset=454
              i32.lt_u
              br_if 0 (;@5;)
            end
            local.get 0
            f64.load offset=24
            local.set 7
          end
          local.get 1
          local.get 7
          local.get 0
          f64.load offset=16
          local.get 0
          call $fn_285
          drop
        end
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 5
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 3
    call $fn_2975
    local.get 3
    i32.load offset=8
    i32.load8_u offset=454
    local.get 0
    i32.const -64
    i32.sub
    global.set 0
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 4319
  ;; Public source: SkIntersections::vertical(SkDQuad const&, double, double, double, bool) | src/pathops/SkDQuadLineIntersection.cpp | match: exact
  (func $fn_4319 (type 64) (param i32 i32 f64 f64 f64 i32) (result i32)
    (local i32 i32 i32 i32 i32 f64 f64 f64 f64 f64 f64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 3
    f64.store offset=40
    local.get 6
    local.get 4
    f64.store offset=32
    local.get 6
    local.get 2
    f64.store offset=24
    local.get 6
    local.get 4
    f64.store offset=16
    local.get 6
    i32.const 1
    i32.store8 offset=12
    local.get 6
    local.get 0
    i32.store offset=8
    local.get 6
    local.get 1
    i32.store
    local.get 6
    local.get 6
    i32.const 16
    i32.add
    i32.store offset=4
    local.get 0
    i32.const 5
    i32.store8 offset=455
    global.get 0
    i32.const -64
    i32.add
    local.tee 0
    global.set 0
    local.get 6
    i32.load
    local.get 2
    local.get 3
    local.get 4
    call $fn_1177
    local.tee 11
    f64.const 0x0p+0 (;=0;)
    f64.lt
    i32.eqz
    if  ;; label = @1
      local.get 6
      i32.load offset=8
      f64.const 0x0p+0 (;=0;)
      local.get 11
      local.get 6
      i32.load
      call $fn_285
      drop
    end
    local.get 6
    i32.load
    i32.const 32
    i32.add
    local.get 2
    local.get 3
    local.get 4
    call $fn_1177
    local.tee 11
    f64.const 0x0p+0 (;=0;)
    f64.lt
    i32.eqz
    if  ;; label = @1
      local.get 6
      i32.load offset=8
      f64.const 0x1p+0 (;=1;)
      local.get 11
      local.get 6
      i32.load
      i32.const 32
      i32.add
      call $fn_285
      drop
    end
    local.get 6
    i32.load8_u offset=12
    i32.const 1
    i32.eq
    if  ;; label = @1
      block  ;; label = @2
        local.get 6
        i32.load offset=8
        local.tee 1
        i32.load8_u offset=454
        if  ;; label = @3
          local.get 1
          f64.load offset=240
          f64.const 0x0p+0 (;=0;)
          f64.eq
          br_if 1 (;@2;)
        end
        local.get 6
        i32.load
        local.get 2
        local.get 3
        local.get 4
        call $fn_1176
        local.set 11
        local.get 6
        i32.load offset=8
        local.set 1
        local.get 11
        f64.const 0x0p+0 (;=0;)
        f64.lt
        br_if 0 (;@2;)
        local.get 1
        f64.const 0x0p+0 (;=0;)
        local.get 11
        local.get 6
        i32.load
        call $fn_285
        drop
        local.get 6
        i32.load offset=8
        local.set 1
      end
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=454
        local.tee 7
        if  ;; label = @3
          local.get 7
          i32.const 3
          i32.shl
          local.get 1
          i32.add
          f64.load offset=232
          f64.const 0x1p+0 (;=1;)
          f64.eq
          br_if 1 (;@2;)
        end
        local.get 6
        i32.load
        i32.const 32
        i32.add
        local.get 2
        local.get 3
        local.get 4
        call $fn_1176
        local.tee 11
        f64.const 0x0p+0 (;=0;)
        f64.lt
        br_if 0 (;@2;)
        local.get 6
        i32.load offset=8
        f64.const 0x1p+0 (;=1;)
        local.get 11
        local.get 6
        i32.load
        i32.const 32
        i32.add
        call $fn_285
        drop
      end
      local.get 6
      call $fn_2973
    end
    local.get 6
    i32.load
    local.tee 1
    f64.load offset=32
    local.get 1
    f64.load
    local.tee 11
    local.get 1
    f64.load offset=16
    local.tee 12
    local.get 12
    f64.add
    f64.sub
    f64.add
    local.get 12
    local.get 11
    f64.sub
    local.tee 12
    local.get 12
    f64.add
    local.get 11
    local.get 4
    f64.sub
    local.get 0
    i32.const 32
    i32.add
    call $fn_746
    local.tee 9
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 3
      local.get 2
      f64.sub
      local.set 16
      loop  ;; label = @2
        local.get 0
        local.get 0
        i32.const 32
        i32.add
        local.get 8
        i32.const 3
        i32.shl
        i32.add
        f64.load
        local.tee 3
        f64.store offset=24
        local.get 0
        i32.const 8
        i32.add
        local.tee 1
        local.get 6
        i32.load
        local.get 3
        call $fn_844
        local.get 0
        local.get 0
        f64.load offset=16
        local.get 2
        f64.sub
        local.get 16
        f64.div
        f64.store
        block  ;; label = @3
          local.get 6
          local.get 0
          i32.const 24
          i32.add
          local.get 0
          local.get 1
          i32.const 1
          call $fn_2976
          i32.eqz
          br_if 0 (;@3;)
          i32.const 0
          local.set 7
          local.get 0
          f64.load offset=24
          local.set 3
          local.get 6
          i32.load offset=8
          local.tee 1
          i32.load8_u offset=454
          if  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 1
                local.get 7
                i32.const 4
                i32.shl
                i32.add
                local.tee 10
                f64.load
                local.get 0
                f64.load offset=8
                f64.ne
                br_if 0 (;@6;)
                local.get 10
                f64.load offset=8
                local.get 0
                f64.load offset=16
                f64.ne
                br_if 0 (;@6;)
                local.get 3
                local.get 1
                local.get 7
                i32.const 3
                i32.shl
                i32.add
                f64.load offset=240
                local.tee 4
                f64.eq
                br_if 3 (;@3;)
                local.get 0
                i32.const 48
                i32.add
                local.get 6
                i32.load
                local.get 3
                local.get 4
                f64.add
                f64.const 0x1p-1 (;=0.5;)
                f64.mul
                call $fn_844
                local.get 0
                f64.load offset=48
                local.tee 4
                local.get 0
                f64.load offset=8
                local.tee 11
                f64.sub
                f64.abs
                f64.const 0x1p-23 (;=1.19209e-07;)
                f64.lt
                if  ;; label = @7
                  local.get 0
                  f64.load offset=56
                  local.get 0
                  f64.load offset=16
                  f64.sub
                  f64.abs
                  f64.const 0x1p-23 (;=1.19209e-07;)
                  f64.lt
                  br_if 4 (;@3;)
                end
                block  ;; label = @7
                  local.get 4
                  f32.demote_f64
                  local.get 11
                  f32.demote_f64
                  call $fn_433
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  f64.load offset=56
                  f32.demote_f64
                  local.get 0
                  f64.load offset=16
                  f32.demote_f64
                  call $fn_433
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  f64.load offset=16
                  local.tee 4
                  local.get 0
                  f64.load offset=56
                  local.tee 11
                  local.get 0
                  f64.load offset=8
                  local.tee 12
                  local.get 0
                  f64.load offset=48
                  local.tee 15
                  local.get 12
                  local.get 15
                  f64.lt
                  select
                  local.tee 13
                  local.get 11
                  local.get 13
                  f64.lt
                  select
                  local.tee 13
                  local.get 4
                  local.get 13
                  f64.lt
                  select
                  f64.neg
                  local.tee 13
                  local.get 4
                  local.get 11
                  local.get 12
                  local.get 15
                  local.get 12
                  local.get 15
                  f64.gt
                  select
                  local.tee 14
                  local.get 11
                  local.get 14
                  f64.gt
                  select
                  local.tee 14
                  local.get 4
                  local.get 14
                  f64.gt
                  select
                  local.tee 14
                  local.get 13
                  local.get 14
                  f64.gt
                  select
                  local.tee 13
                  f32.demote_f64
                  local.get 15
                  local.get 12
                  f64.sub
                  local.tee 12
                  local.get 12
                  f64.mul
                  local.get 11
                  local.get 4
                  f64.sub
                  local.tee 4
                  local.get 4
                  f64.mul
                  f64.add
                  f64.sqrt
                  local.get 13
                  f64.add
                  f32.demote_f64
                  call $fn_847
                  br_if 4 (;@3;)
                end
                local.get 6
                i32.load offset=8
                local.set 1
              end
              local.get 7
              i32.const 1
              i32.add
              local.tee 7
              local.get 1
              i32.load8_u offset=454
              i32.lt_u
              br_if 0 (;@5;)
            end
            local.get 0
            f64.load offset=24
            local.set 3
          end
          local.get 1
          local.get 3
          local.get 0
          f64.load
          local.get 0
          i32.const 8
          i32.add
          call $fn_285
          drop
        end
        local.get 8
        i32.const 1
        i32.add
        local.tee 8
        local.get 9
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 5
    if  ;; label = @1
      local.get 6
      i32.load offset=8
      call $fn_1657
    end
    local.get 6
    call $fn_2975
    local.get 6
    i32.load offset=8
    i32.load8_u offset=454
    local.get 0
    i32.const -64
    i32.sub
    global.set 0
    local.get 6
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 4320
  ;; Public source: SkIntersections::horizontal(SkDQuad const&, double, double, double, bool) | src/pathops/SkDQuadLineIntersection.cpp | match: exact
  (func $fn_4320 (type 64) (param i32 i32 f64 f64 f64 i32) (result i32)
    (local i32 i32 i32 i32 i32 f64 f64 f64 f64 f64 f64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 4
    f64.store offset=40
    local.get 6
    local.get 3
    f64.store offset=32
    local.get 6
    local.get 4
    f64.store offset=24
    local.get 6
    local.get 2
    f64.store offset=16
    local.get 6
    i32.const 1
    i32.store8 offset=12
    local.get 6
    local.get 0
    i32.store offset=8
    local.get 6
    local.get 1
    i32.store
    local.get 6
    local.get 6
    i32.const 16
    i32.add
    i32.store offset=4
    local.get 0
    i32.const 5
    i32.store8 offset=455
    global.get 0
    i32.const -64
    i32.add
    local.tee 0
    global.set 0
    local.get 6
    i32.load
    local.get 2
    local.get 3
    local.get 4
    call $fn_1179
    local.tee 11
    f64.const 0x0p+0 (;=0;)
    f64.lt
    i32.eqz
    if  ;; label = @1
      local.get 6
      i32.load offset=8
      f64.const 0x0p+0 (;=0;)
      local.get 11
      local.get 6
      i32.load
      call $fn_285
      drop
    end
    local.get 6
    i32.load
    i32.const 32
    i32.add
    local.get 2
    local.get 3
    local.get 4
    call $fn_1179
    local.tee 11
    f64.const 0x0p+0 (;=0;)
    f64.lt
    i32.eqz
    if  ;; label = @1
      local.get 6
      i32.load offset=8
      f64.const 0x1p+0 (;=1;)
      local.get 11
      local.get 6
      i32.load
      i32.const 32
      i32.add
      call $fn_285
      drop
    end
    local.get 6
    i32.load8_u offset=12
    i32.const 1
    i32.eq
    if  ;; label = @1
      block  ;; label = @2
        local.get 6
        i32.load offset=8
        local.tee 1
        i32.load8_u offset=454
        if  ;; label = @3
          local.get 1
          f64.load offset=240
          f64.const 0x0p+0 (;=0;)
          f64.eq
          br_if 1 (;@2;)
        end
        local.get 6
        i32.load
        local.get 2
        local.get 3
        local.get 4
        call $fn_1178
        local.set 11
        local.get 6
        i32.load offset=8
        local.set 1
        local.get 11
        f64.const 0x0p+0 (;=0;)
        f64.lt
        br_if 0 (;@2;)
        local.get 1
        f64.const 0x0p+0 (;=0;)
        local.get 11
        local.get 6
        i32.load
        call $fn_285
        drop
        local.get 6
        i32.load offset=8
        local.set 1
      end
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=454
        local.tee 7
        if  ;; label = @3
          local.get 7
          i32.const 3
          i32.shl
          local.get 1
          i32.add
          f64.load offset=232
          f64.const 0x1p+0 (;=1;)
          f64.eq
          br_if 1 (;@2;)
        end
        local.get 6
        i32.load
        i32.const 32
        i32.add
        local.get 2
        local.get 3
        local.get 4
        call $fn_1178
        local.tee 11
        f64.const 0x0p+0 (;=0;)
        f64.lt
        br_if 0 (;@2;)
        local.get 6
        i32.load offset=8
        f64.const 0x1p+0 (;=1;)
        local.get 11
        local.get 6
        i32.load
        i32.const 32
        i32.add
        call $fn_285
        drop
      end
      local.get 6
      call $fn_2973
    end
    local.get 6
    i32.load
    local.tee 1
    f64.load offset=40
    local.get 1
    f64.load offset=8
    local.tee 11
    local.get 1
    f64.load offset=24
    local.tee 12
    local.get 12
    f64.add
    f64.sub
    f64.add
    local.get 12
    local.get 11
    f64.sub
    local.tee 12
    local.get 12
    f64.add
    local.get 11
    local.get 4
    f64.sub
    local.get 0
    i32.const 32
    i32.add
    call $fn_746
    local.tee 9
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 3
      local.get 2
      f64.sub
      local.set 16
      loop  ;; label = @2
        local.get 0
        local.get 0
        i32.const 32
        i32.add
        local.get 8
        i32.const 3
        i32.shl
        i32.add
        f64.load
        local.tee 3
        f64.store offset=24
        local.get 0
        i32.const 8
        i32.add
        local.tee 1
        local.get 6
        i32.load
        local.get 3
        call $fn_844
        local.get 0
        local.get 0
        f64.load offset=8
        local.get 2
        f64.sub
        local.get 16
        f64.div
        f64.store
        block  ;; label = @3
          local.get 6
          local.get 0
          i32.const 24
          i32.add
          local.get 0
          local.get 1
          i32.const 1
          call $fn_2976
          i32.eqz
          br_if 0 (;@3;)
          i32.const 0
          local.set 7
          local.get 0
          f64.load offset=24
          local.set 3
          local.get 6
          i32.load offset=8
          local.tee 1
          i32.load8_u offset=454
          if  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 1
                local.get 7
                i32.const 4
                i32.shl
                i32.add
                local.tee 10
                f64.load
                local.get 0
                f64.load offset=8
                f64.ne
                br_if 0 (;@6;)
                local.get 10
                f64.load offset=8
                local.get 0
                f64.load offset=16
                f64.ne
                br_if 0 (;@6;)
                local.get 3
                local.get 1
                local.get 7
                i32.const 3
                i32.shl
                i32.add
                f64.load offset=240
                local.tee 4
                f64.eq
                br_if 3 (;@3;)
                local.get 0
                i32.const 48
                i32.add
                local.get 6
                i32.load
                local.get 3
                local.get 4
                f64.add
                f64.const 0x1p-1 (;=0.5;)
                f64.mul
                call $fn_844
                local.get 0
                f64.load offset=48
                local.tee 4
                local.get 0
                f64.load offset=8
                local.tee 11
                f64.sub
                f64.abs
                f64.const 0x1p-23 (;=1.19209e-07;)
                f64.lt
                if  ;; label = @7
                  local.get 0
                  f64.load offset=56
                  local.get 0
                  f64.load offset=16
                  f64.sub
                  f64.abs
                  f64.const 0x1p-23 (;=1.19209e-07;)
                  f64.lt
                  br_if 4 (;@3;)
                end
                block  ;; label = @7
                  local.get 4
                  f32.demote_f64
                  local.get 11
                  f32.demote_f64
                  call $fn_433
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  f64.load offset=56
                  f32.demote_f64
                  local.get 0
                  f64.load offset=16
                  f32.demote_f64
                  call $fn_433
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  f64.load offset=16
                  local.tee 4
                  local.get 0
                  f64.load offset=56
                  local.tee 11
                  local.get 0
                  f64.load offset=8
                  local.tee 12
                  local.get 0
                  f64.load offset=48
                  local.tee 15
                  local.get 12
                  local.get 15
                  f64.lt
                  select
                  local.tee 13
                  local.get 11
                  local.get 13
                  f64.lt
                  select
                  local.tee 13
                  local.get 4
                  local.get 13
                  f64.lt
                  select
                  f64.neg
                  local.tee 13
                  local.get 4
                  local.get 11
                  local.get 12
                  local.get 15
                  local.get 12
                  local.get 15
                  f64.gt
                  select
                  local.tee 14
                  local.get 11
                  local.get 14
                  f64.gt
                  select
                  local.tee 14
                  local.get 4
                  local.get 14
                  f64.gt
                  select
                  local.tee 14
                  local.get 13
                  local.get 14
                  f64.gt
                  select
                  local.tee 13
                  f32.demote_f64
                  local.get 15
                  local.get 12
                  f64.sub
                  local.tee 12
                  local.get 12
                  f64.mul
                  local.get 11
                  local.get 4
                  f64.sub
                  local.tee 4
                  local.get 4
                  f64.mul
                  f64.add
                  f64.sqrt
                  local.get 13
                  f64.add
                  f32.demote_f64
                  call $fn_847
                  br_if 4 (;@3;)
                end
                local.get 6
                i32.load offset=8
                local.set 1
              end
              local.get 7
              i32.const 1
              i32.add
              local.tee 7
              local.get 1
              i32.load8_u offset=454
              i32.lt_u
              br_if 0 (;@5;)
            end
            local.get 0
            f64.load offset=24
            local.set 3
          end
          local.get 1
          local.get 3
          local.get 0
          f64.load
          local.get 0
          i32.const 8
          i32.add
          call $fn_285
          drop
        end
        local.get 8
        i32.const 1
        i32.add
        local.tee 8
        local.get 9
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 5
    if  ;; label = @1
      local.get 6
      i32.load offset=8
      call $fn_1657
    end
    local.get 6
    call $fn_2975
    local.get 6
    i32.load offset=8
    i32.load8_u offset=454
    local.get 0
    i32.const -64
    i32.sub
    global.set 0
    local.get 6
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 4321
  ;; Public source: SkIntersections::vertical(SkDLine const&, double, double, double, bool) | src/pathops/SkDLineIntersection.cpp | match: exact
  (func $fn_4321 (type 64) (param i32 i32 f64 f64 f64 i32) (result i32)
    (local f64 f64 f64 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 9
    global.set 0
    local.get 0
    i32.const 3
    i32.store8 offset=455
    local.get 9
    local.get 2
    f64.store offset=24
    local.get 9
    local.get 4
    f64.store offset=16
    local.get 1
    local.get 9
    i32.const 16
    i32.add
    local.tee 10
    call $fn_846
    local.tee 6
    f64.const 0x0p+0 (;=0;)
    f64.ge
    if  ;; label = @1
      local.get 0
      local.get 6
      local.get 5
      f64.convert_i32_u
      local.get 10
      call $fn_285
      drop
    end
    block  ;; label = @1
      local.get 2
      local.get 3
      f64.eq
      local.tee 11
      br_if 0 (;@1;)
      local.get 9
      local.get 3
      f64.store offset=8
      local.get 9
      local.get 4
      f64.store
      local.get 1
      local.get 9
      call $fn_846
      local.tee 6
      f64.const 0x0p+0 (;=0;)
      f64.ge
      if  ;; label = @2
        local.get 0
        local.get 6
        local.get 5
        i32.const 1
        i32.xor
        f64.convert_i32_u
        local.get 9
        call $fn_285
        drop
      end
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      call $fn_1177
      local.set 6
      local.get 5
      i32.eqz
      if  ;; label = @2
        local.get 6
        f64.const 0x0p+0 (;=0;)
        f64.ge
        if  ;; label = @3
          local.get 0
          f64.const 0x0p+0 (;=0;)
          local.get 6
          local.get 1
          call $fn_285
          drop
        end
        local.get 1
        i32.const 16
        i32.add
        local.tee 10
        local.get 2
        local.get 3
        local.get 4
        call $fn_1177
        local.tee 6
        f64.const 0x0p+0 (;=0;)
        f64.ge
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        f64.const 0x1p+0 (;=1;)
        local.get 6
        local.get 10
        call $fn_285
        drop
        br 1 (;@1;)
      end
      local.get 6
      f64.const 0x0p+0 (;=0;)
      f64.ge
      if  ;; label = @2
        local.get 0
        f64.const 0x0p+0 (;=0;)
        f64.const 0x1p+0 (;=1;)
        local.get 6
        f64.sub
        local.get 1
        call $fn_285
        drop
      end
      local.get 1
      i32.const 16
      i32.add
      local.tee 10
      local.get 2
      local.get 3
      local.get 4
      call $fn_1177
      local.tee 6
      f64.const 0x0p+0 (;=0;)
      f64.ge
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f64.const 0x1p+0 (;=1;)
      f64.const 0x1p+0 (;=1;)
      local.get 6
      f64.sub
      local.get 10
      call $fn_285
      drop
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            f64.load offset=16
            local.tee 7
            local.get 1
            f64.load
            local.tee 8
            local.get 7
            local.get 8
            f64.lt
            local.tee 10
            select
            local.tee 6
            local.get 8
            local.get 7
            local.get 10
            select
            local.tee 7
            f64.le
            if  ;; label = @5
              local.get 6
              local.get 4
              f64.sub
              f64.const 0x1p-50 (;=8.88178e-16;)
              f64.lt
              i32.eqz
              br_if 2 (;@3;)
              local.get 4
              local.get 7
              f64.sub
              f64.const 0x1p-50 (;=8.88178e-16;)
              f64.lt
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 4
            local.get 6
            f64.sub
            f64.const 0x1p-50 (;=8.88178e-16;)
            f64.lt
            i32.eqz
            br_if 1 (;@3;)
            local.get 7
            local.get 4
            f64.sub
            f64.const 0x1p-50 (;=8.88178e-16;)
            f64.lt
            i32.eqz
            br_if 1 (;@3;)
          end
          i32.const 1
          local.set 10
          local.get 6
          f32.demote_f64
          local.get 7
          f32.demote_f64
          call $fn_517
          br_if 1 (;@2;)
          local.get 0
          i32.load8_u offset=454
          br_if 0 (;@3;)
          local.get 0
          f64.const 0x0p+0 (;=0;)
          f64.const 0x1p+0 (;=1;)
          local.get 4
          local.get 1
          f64.load
          local.tee 6
          f64.sub
          local.get 1
          f64.load offset=16
          local.get 6
          f64.sub
          f64.div
          local.tee 6
          local.get 6
          f64.const 0x1.ffffffffffff8p-1 (;=1;)
          f64.gt
          select
          local.get 6
          f64.const 0x1p-50 (;=8.88178e-16;)
          f64.lt
          select
          local.tee 6
          f64.store offset=240
          local.get 2
          local.get 1
          f64.load offset=8
          local.tee 7
          local.get 1
          f64.load offset=24
          local.get 7
          f64.sub
          local.get 6
          f64.mul
          f64.add
          local.tee 6
          f64.sub
          local.get 3
          local.get 6
          f64.sub
          f64.mul
          f64.const 0x0p+0 (;=0;)
          f64.le
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const 1
          i32.store8 offset=454
          local.get 0
          local.get 6
          f64.store offset=8
          local.get 0
          local.get 4
          f64.store
          local.get 0
          f64.const 0x1p+0 (;=1;)
          local.get 6
          local.get 2
          f64.sub
          local.get 3
          local.get 2
          f64.sub
          f64.div
          local.tee 6
          f64.sub
          local.get 6
          local.get 5
          select
          f64.store offset=344
        end
        i32.const 0
        local.set 10
        local.get 0
        i32.load8_u offset=456
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 9
      i32.const 16
      i32.add
      local.tee 12
      i32.const 0
      call $fn_747
      local.tee 6
      f64.const 0x0p+0 (;=0;)
      f64.ge
      if  ;; label = @2
        local.get 0
        local.get 6
        local.get 5
        f64.convert_i32_u
        local.get 12
        call $fn_285
        drop
      end
      local.get 11
      br_if 0 (;@1;)
      local.get 9
      local.get 3
      f64.store offset=8
      local.get 9
      local.get 4
      f64.store
      local.get 1
      local.get 9
      i32.const 0
      call $fn_747
      local.tee 6
      f64.const 0x0p+0 (;=0;)
      f64.ge
      if  ;; label = @2
        local.get 0
        local.get 6
        local.get 5
        i32.const 1
        i32.xor
        f64.convert_i32_u
        local.get 9
        call $fn_285
        drop
      end
      local.get 1
      i32.const 16
      i32.add
      local.set 11
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      call $fn_1176
      local.set 6
      block  ;; label = @2
        local.get 5
        i32.eqz
        if  ;; label = @3
          local.get 6
          f64.const 0x0p+0 (;=0;)
          f64.ge
          if  ;; label = @4
            local.get 0
            f64.const 0x0p+0 (;=0;)
            local.get 6
            local.get 1
            call $fn_285
            drop
          end
          local.get 11
          local.get 2
          local.get 3
          local.get 4
          call $fn_1176
          local.tee 4
          f64.const 0x0p+0 (;=0;)
          f64.ge
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 6
        f64.const 0x0p+0 (;=0;)
        f64.ge
        if  ;; label = @3
          local.get 0
          f64.const 0x0p+0 (;=0;)
          f64.const 0x1p+0 (;=1;)
          local.get 6
          f64.sub
          local.get 1
          call $fn_285
          drop
        end
        local.get 11
        local.get 2
        local.get 3
        local.get 4
        call $fn_1176
        local.tee 2
        f64.const 0x0p+0 (;=0;)
        f64.ge
        i32.eqz
        br_if 1 (;@1;)
        f64.const 0x1p+0 (;=1;)
        local.get 2
        f64.sub
        local.set 4
      end
      local.get 0
      f64.const 0x1p+0 (;=1;)
      local.get 4
      local.get 11
      call $fn_285
      drop
    end
    local.get 0
    local.get 10
    call $fn_2978
    local.get 0
    i32.load8_u offset=454
    local.get 9
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 4322
  ;; Public source: SkIntersections::horizontal(SkDLine const&, double, double, double, bool) | src/pathops/SkDLineIntersection.cpp | match: exact
  (func $fn_4322 (type 64) (param i32 i32 f64 f64 f64 i32) (result i32)
    (local f64 f64 f64 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 9
    global.set 0
    local.get 0
    i32.const 3
    i32.store8 offset=455
    local.get 9
    local.get 4
    f64.store offset=24
    local.get 9
    local.get 2
    f64.store offset=16
    local.get 1
    local.get 9
    i32.const 16
    i32.add
    local.tee 10
    call $fn_846
    local.tee 6
    f64.const 0x0p+0 (;=0;)
    f64.ge
    if  ;; label = @1
      local.get 0
      local.get 6
      local.get 5
      f64.convert_i32_u
      local.get 10
      call $fn_285
      drop
    end
    block  ;; label = @1
      local.get 2
      local.get 3
      f64.eq
      local.tee 11
      br_if 0 (;@1;)
      local.get 9
      local.get 4
      f64.store offset=8
      local.get 9
      local.get 3
      f64.store
      local.get 1
      local.get 9
      call $fn_846
      local.tee 6
      f64.const 0x0p+0 (;=0;)
      f64.ge
      if  ;; label = @2
        local.get 0
        local.get 6
        local.get 5
        i32.const 1
        i32.xor
        f64.convert_i32_u
        local.get 9
        call $fn_285
        drop
      end
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      call $fn_1179
      local.set 6
      local.get 5
      i32.eqz
      if  ;; label = @2
        local.get 6
        f64.const 0x0p+0 (;=0;)
        f64.ge
        if  ;; label = @3
          local.get 0
          f64.const 0x0p+0 (;=0;)
          local.get 6
          local.get 1
          call $fn_285
          drop
        end
        local.get 1
        i32.const 16
        i32.add
        local.tee 10
        local.get 2
        local.get 3
        local.get 4
        call $fn_1179
        local.tee 6
        f64.const 0x0p+0 (;=0;)
        f64.ge
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        f64.const 0x1p+0 (;=1;)
        local.get 6
        local.get 10
        call $fn_285
        drop
        br 1 (;@1;)
      end
      local.get 6
      f64.const 0x0p+0 (;=0;)
      f64.ge
      if  ;; label = @2
        local.get 0
        f64.const 0x0p+0 (;=0;)
        f64.const 0x1p+0 (;=1;)
        local.get 6
        f64.sub
        local.get 1
        call $fn_285
        drop
      end
      local.get 1
      i32.const 16
      i32.add
      local.tee 10
      local.get 2
      local.get 3
      local.get 4
      call $fn_1179
      local.tee 6
      f64.const 0x0p+0 (;=0;)
      f64.ge
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f64.const 0x1p+0 (;=1;)
      f64.const 0x1p+0 (;=1;)
      local.get 6
      f64.sub
      local.get 10
      call $fn_285
      drop
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          f64.load offset=24
          local.tee 6
          local.get 1
          f64.load offset=8
          local.tee 7
          local.get 6
          local.get 7
          f64.lt
          local.tee 10
          select
          local.tee 8
          local.get 4
          f64.gt
          br_if 0 (;@3;)
          local.get 7
          local.get 6
          local.get 10
          select
          local.tee 6
          local.get 4
          f64.lt
          br_if 0 (;@3;)
          local.get 8
          f32.demote_f64
          local.get 6
          f32.demote_f64
          call $fn_517
          if  ;; label = @4
            i32.const 1
            local.set 10
            local.get 1
            f64.load
            local.get 1
            f64.load offset=16
            f64.sub
            f64.abs
            local.get 6
            local.get 8
            f64.sub
            f64.gt
            br_if 2 (;@2;)
          end
          local.get 0
          i32.load8_u offset=454
          br_if 0 (;@3;)
          local.get 0
          f64.const 0x0p+0 (;=0;)
          f64.const 0x1p+0 (;=1;)
          local.get 4
          local.get 1
          f64.load offset=8
          local.tee 6
          f64.sub
          local.get 1
          f64.load offset=24
          local.get 6
          f64.sub
          f64.div
          local.tee 6
          local.get 6
          f64.const 0x1.ffffffffffff8p-1 (;=1;)
          f64.gt
          select
          local.get 6
          f64.const 0x1p-50 (;=8.88178e-16;)
          f64.lt
          select
          local.tee 6
          f64.store offset=240
          local.get 2
          local.get 1
          f64.load
          local.tee 7
          local.get 1
          f64.load offset=16
          local.get 7
          f64.sub
          local.get 6
          f64.mul
          f64.add
          local.tee 6
          f64.sub
          local.get 3
          local.get 6
          f64.sub
          f64.mul
          f64.const 0x0p+0 (;=0;)
          f64.le
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const 1
          i32.store8 offset=454
          local.get 0
          local.get 4
          f64.store offset=8
          local.get 0
          local.get 6
          f64.store
          local.get 0
          f64.const 0x1p+0 (;=1;)
          local.get 6
          local.get 2
          f64.sub
          local.get 3
          local.get 2
          f64.sub
          f64.div
          local.tee 6
          f64.sub
          local.get 6
          local.get 5
          select
          f64.store offset=344
        end
        i32.const 0
        local.set 10
        local.get 0
        i32.load8_u offset=456
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 9
      i32.const 16
      i32.add
      local.tee 12
      i32.const 0
      call $fn_747
      local.tee 6
      f64.const 0x0p+0 (;=0;)
      f64.ge
      if  ;; label = @2
        local.get 0
        local.get 6
        local.get 5
        f64.convert_i32_u
        local.get 12
        call $fn_285
        drop
      end
      local.get 11
      br_if 0 (;@1;)
      local.get 9
      local.get 4
      f64.store offset=8
      local.get 9
      local.get 3
      f64.store
      local.get 1
      local.get 9
      i32.const 0
      call $fn_747
      local.tee 6
      f64.const 0x0p+0 (;=0;)
      f64.ge
      if  ;; label = @2
        local.get 0
        local.get 6
        local.get 5
        i32.const 1
        i32.xor
        f64.convert_i32_u
        local.get 9
        call $fn_285
        drop
      end
      local.get 1
      i32.const 16
      i32.add
      local.set 11
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      call $fn_1178
      local.set 6
      block  ;; label = @2
        local.get 5
        i32.eqz
        if  ;; label = @3
          local.get 6
          f64.const 0x0p+0 (;=0;)
          f64.ge
          if  ;; label = @4
            local.get 0
            f64.const 0x0p+0 (;=0;)
            local.get 6
            local.get 1
            call $fn_285
            drop
          end
          local.get 11
          local.get 2
          local.get 3
          local.get 4
          call $fn_1178
          local.tee 4
          f64.const 0x0p+0 (;=0;)
          f64.ge
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 6
        f64.const 0x0p+0 (;=0;)
        f64.ge
        if  ;; label = @3
          local.get 0
          f64.const 0x0p+0 (;=0;)
          f64.const 0x1p+0 (;=1;)
          local.get 6
          f64.sub
          local.get 1
          call $fn_285
          drop
        end
        local.get 11
        local.get 2
        local.get 3
        local.get 4
        call $fn_1178
        local.tee 2
        f64.const 0x0p+0 (;=0;)
        f64.ge
        i32.eqz
        br_if 1 (;@1;)
        f64.const 0x1p+0 (;=1;)
        local.get 2
        f64.sub
        local.set 4
      end
      local.get 0
      f64.const 0x1p+0 (;=1;)
      local.get 4
      local.get 11
      call $fn_285
      drop
    end
    local.get 0
    local.get 10
    call $fn_2978
    local.get 0
    i32.load8_u offset=454
    local.get 9
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 4323
  ;; Public source: SkDRect::setBounds(SkDCubic const&, SkDCubic const&, double, double) | src/pathops/SkPathOpsRect.cpp | match: likely
  (func $fn_4323 (type 4) (param i32 i32 i32)
    (local f64 f64 f64 i32 i32 i32 v128)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    local.get 2
    f64.load
    local.tee 3
    f64.store
    local.get 0
    local.get 3
    f64.store offset=16
    local.get 0
    local.get 2
    f64.load offset=8
    local.tee 4
    f64.store offset=8
    local.get 0
    local.get 4
    f64.store offset=24
    local.get 0
    local.get 2
    f64.load offset=48
    local.tee 5
    local.get 3
    local.get 3
    local.get 5
    f64.gt
    select
    f64.store
    local.get 0
    local.get 2
    f64.load offset=56
    local.tee 5
    local.get 4
    local.get 4
    local.get 5
    f64.gt
    select
    f64.store offset=8
    local.get 0
    local.get 2
    f64.load offset=48
    local.tee 5
    local.get 3
    local.get 3
    local.get 5
    f64.lt
    select
    f64.store offset=16
    local.get 0
    local.get 2
    f64.load offset=56
    local.tee 3
    local.get 4
    local.get 3
    local.get 4
    f64.gt
    select
    f64.store offset=24
    local.get 2
    call $fn_4305
    i32.eqz
    if  ;; label = @1
      local.get 2
      local.get 6
      i32.const 16
      i32.add
      call $fn_1653
      local.set 7
    end
    block (result i32)  ;; label = @1
      local.get 2
      f64.load offset=24
      local.set 3
      block  ;; label = @2
        local.get 2
        f64.load offset=8
        local.tee 4
        local.get 2
        f64.load offset=56
        local.tee 5
        f64.le
        if  ;; label = @3
          local.get 4
          local.get 3
          f64.sub
          f64.const 0x1p-50 (;=8.88178e-16;)
          f64.lt
          i32.eqz
          br_if 1 (;@2;)
          local.get 3
          local.get 5
          f64.sub
          f64.const 0x1p-50 (;=8.88178e-16;)
          f64.lt
          i32.eqz
          br_if 1 (;@2;)
          local.get 4
          local.get 2
          f64.load offset=40
          local.tee 3
          f64.sub
          f64.const 0x1p-50 (;=8.88178e-16;)
          f64.lt
          i32.eqz
          br_if 1 (;@2;)
          local.get 3
          local.get 5
          f64.sub
          f64.const 0x1p-50 (;=8.88178e-16;)
          f64.lt
          br 2 (;@1;)
        end
        local.get 3
        local.get 4
        f64.sub
        f64.const 0x1p-50 (;=8.88178e-16;)
        f64.lt
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        local.get 3
        f64.sub
        f64.const 0x1p-50 (;=8.88178e-16;)
        f64.lt
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        f64.load offset=40
        local.tee 3
        local.get 4
        f64.sub
        f64.const 0x1p-50 (;=8.88178e-16;)
        f64.lt
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        local.get 3
        f64.sub
        f64.const 0x1p-50 (;=8.88178e-16;)
        f64.lt
        local.set 8
      end
      local.get 8
    end
    i32.eqz
    if  ;; label = @1
      local.get 2
      i32.const 8
      i32.add
      local.get 6
      i32.const 16
      i32.add
      local.get 7
      i32.const 3
      i32.shl
      i32.add
      call $fn_1653
      local.get 7
      i32.add
      local.set 7
    end
    local.get 7
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      i32.const 0
      local.set 2
      loop  ;; label = @2
        local.get 6
        local.get 1
        local.get 6
        i32.const 16
        i32.add
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        f64.load
        f64.const 0x1p+0 (;=1;)
        f64.mul
        f64.const 0x0p+0 (;=0;)
        f64.add
        call $fn_659
        local.get 0
        local.get 0
        v128.load align=8
        local.get 6
        v128.load
        local.tee 9
        f64x2.pmin
        v128.store align=8
        local.get 0
        local.get 0
        v128.load offset=16 align=8
        local.get 9
        f64x2.pmax
        v128.store offset=16 align=8
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 7
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 6
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 4324
  ;; Public source: SkDRect::setBounds(SkDConic const&, SkDConic const&, double, double) | src/pathops/SkPathOpsRect.cpp | match: exact
  (func $fn_4324 (type 4) (param i32 i32 i32)
    (local f64 f64 f64 i32 i32 v128)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    local.get 2
    f64.load
    local.tee 3
    f64.store
    local.get 0
    local.get 3
    f64.store offset=16
    local.get 0
    local.get 2
    f64.load offset=8
    local.tee 4
    f64.store offset=8
    local.get 0
    local.get 4
    f64.store offset=24
    local.get 0
    local.get 2
    f64.load offset=32
    local.tee 5
    local.get 3
    local.get 3
    local.get 5
    f64.gt
    select
    f64.store
    local.get 0
    local.get 2
    f64.load offset=40
    local.tee 5
    local.get 4
    local.get 4
    local.get 5
    f64.gt
    select
    f64.store offset=8
    local.get 0
    local.get 2
    f64.load offset=32
    local.tee 5
    local.get 3
    local.get 3
    local.get 5
    f64.lt
    select
    f64.store offset=16
    local.get 0
    local.get 2
    f64.load offset=40
    local.tee 3
    local.get 4
    local.get 3
    local.get 4
    f64.gt
    select
    f64.store offset=24
    local.get 2
    f64.load
    local.get 2
    f64.load offset=16
    local.tee 3
    f64.sub
    local.get 2
    f64.load offset=32
    local.get 3
    f64.sub
    f64.mul
    f64.const 0x0p+0 (;=0;)
    f64.le
    i32.eqz
    if  ;; label = @1
      local.get 2
      local.get 2
      f32.load offset=48
      local.get 6
      i32.const 16
      i32.add
      call $fn_2981
      local.set 7
    end
    local.get 2
    f64.load offset=8
    local.get 2
    f64.load offset=24
    local.tee 3
    f64.sub
    local.get 2
    f64.load offset=40
    local.get 3
    f64.sub
    f64.mul
    f64.const 0x0p+0 (;=0;)
    f64.le
    i32.eqz
    if  ;; label = @1
      local.get 2
      i32.const 8
      i32.add
      local.get 2
      f32.load offset=48
      local.get 6
      i32.const 16
      i32.add
      local.get 7
      i32.const 3
      i32.shl
      i32.add
      call $fn_2981
      local.get 7
      i32.add
      local.set 7
    end
    local.get 7
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      i32.const 0
      local.set 2
      loop  ;; label = @2
        local.get 6
        local.get 1
        local.get 6
        i32.const 16
        i32.add
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        f64.load
        f64.const 0x1p+0 (;=1;)
        f64.mul
        f64.const 0x0p+0 (;=0;)
        f64.add
        call $fn_845
        local.get 0
        local.get 0
        v128.load align=8
        local.get 6
        v128.load
        local.tee 8
        f64x2.pmin
        v128.store align=8
        local.get 0
        local.get 0
        v128.load offset=16 align=8
        local.get 8
        f64x2.pmax
        v128.store offset=16 align=8
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 7
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 6
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 4325
  ;; Public source: SkDRect::setBounds(SkDQuad const&, SkDQuad const&, double, double) | src/pathops/SkPathOpsRect.cpp | match: exact
  (func $fn_4325 (type 4) (param i32 i32 i32)
    (local f64 f64 f64 i32 i32 v128)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    local.get 2
    f64.load
    local.tee 3
    f64.store
    local.get 0
    local.get 3
    f64.store offset=16
    local.get 0
    local.get 2
    f64.load offset=8
    local.tee 4
    f64.store offset=8
    local.get 0
    local.get 4
    f64.store offset=24
    local.get 0
    local.get 2
    f64.load offset=32
    local.tee 5
    local.get 3
    local.get 3
    local.get 5
    f64.gt
    select
    f64.store
    local.get 0
    local.get 2
    f64.load offset=40
    local.tee 5
    local.get 4
    local.get 4
    local.get 5
    f64.gt
    select
    f64.store offset=8
    local.get 0
    local.get 2
    f64.load offset=32
    local.tee 5
    local.get 3
    local.get 3
    local.get 5
    f64.lt
    select
    f64.store offset=16
    local.get 0
    local.get 2
    f64.load offset=40
    local.tee 3
    local.get 4
    local.get 3
    local.get 4
    f64.gt
    select
    f64.store offset=24
    local.get 2
    f64.load
    local.get 2
    f64.load offset=16
    local.tee 3
    f64.sub
    local.get 2
    f64.load offset=32
    local.get 3
    f64.sub
    f64.mul
    f64.const 0x0p+0 (;=0;)
    f64.le
    i32.eqz
    if  ;; label = @1
      local.get 2
      local.get 6
      i32.const 16
      i32.add
      call $fn_2961
      local.set 7
    end
    local.get 2
    f64.load offset=8
    local.get 2
    f64.load offset=24
    local.tee 3
    f64.sub
    local.get 2
    f64.load offset=40
    local.get 3
    f64.sub
    f64.mul
    f64.const 0x0p+0 (;=0;)
    f64.le
    i32.eqz
    if  ;; label = @1
      local.get 2
      i32.const 8
      i32.add
      local.get 6
      i32.const 16
      i32.add
      local.get 7
      i32.const 3
      i32.shl
      i32.add
      call $fn_2961
      local.get 7
      i32.add
      local.set 7
    end
    local.get 7
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      i32.const 0
      local.set 2
      loop  ;; label = @2
        local.get 6
        local.get 1
        local.get 6
        i32.const 16
        i32.add
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        f64.load
        f64.const 0x1p+0 (;=1;)
        f64.mul
        f64.const 0x0p+0 (;=0;)
        f64.add
        call $fn_844
        local.get 0
        local.get 0
        v128.load align=8
        local.get 6
        v128.load
        local.tee 8
        f64x2.pmin
        v128.store align=8
        local.get 0
        local.get 0
        v128.load offset=16 align=8
        local.get 8
        f64x2.pmax
        v128.store offset=16 align=8
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 7
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 6
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 4326
  ;; Public source: SkTConic::otherPts(int, SkDPoint const**) const | src/pathops/SkPathOpsConic.cpp | match: likely
  ;; Initial table slot: 6308, 6356
  (func $fn_4326 (type 4) (param i32 i32 i32)
    (local i32)
    local.get 2
    local.get 0
    i32.const 8
    i32.add
    local.tee 0
    local.get 1
    i32.const 2
    i32.xor
    local.get 1
    i32.sub
    local.tee 3
    local.get 3
    i32.const -1
    i32.xor
    i32.const 2
    i32.shr_u
    i32.and
    i32.const 4
    i32.shl
    i32.add
    i32.store offset=4
    local.get 2
    local.get 0
    local.get 1
    i32.const 1
    i32.xor
    local.get 1
    i32.sub
    local.tee 1
    local.get 1
    i32.const -1
    i32.xor
    i32.const 2
    i32.shr_u
    i32.and
    i32.const 4
    i32.shl
    i32.add
    i32.store)
  ;; Function 4327
  ;; Public source: SkTConic::controlsInside() const | src/pathops/SkPathOpsConic.cpp | match: exact
  ;; Initial table slot: 6297, 6345
  (func $fn_4327 (type 1) (param i32) (result i32)
    (local f64 f64 f64 f64 f64 f64)
    local.get 0
    f64.load offset=8
    local.tee 1
    local.get 0
    f64.load offset=24
    local.tee 3
    f64.sub
    local.get 1
    local.get 0
    f64.load offset=40
    local.tee 1
    f64.sub
    local.tee 4
    f64.mul
    local.get 0
    f64.load offset=16
    local.tee 2
    local.get 0
    f64.load offset=32
    local.tee 5
    f64.sub
    local.get 2
    local.get 0
    f64.load offset=48
    local.tee 2
    f64.sub
    local.tee 6
    f64.mul
    f64.add
    f64.const 0x0p+0 (;=0;)
    f64.gt
    if (result i32)  ;; label = @1
      local.get 4
      local.get 3
      local.get 1
      f64.sub
      f64.mul
      local.get 6
      local.get 5
      local.get 2
      f64.sub
      f64.mul
      f64.add
      f64.const 0x0p+0 (;=0;)
      f64.gt
    else
      i32.const 0
    end)
  ;; Function 4328
  ;; Public source: SkTConic::collapsed() const | src/pathops/SkPathOpsConic.cpp | match: exact
  ;; Initial table slot: 6296, 6344
  (func $fn_4328 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 8
    i32.add
    local.tee 2
    local.get 0
    i32.const 24
    i32.add
    call $fn_503
    if (result i32)  ;; label = @1
      local.get 2
      local.get 0
      i32.const 40
      i32.add
      call $fn_503
    else
      i32.const 0
    end)
  ;; Function 4329
  ;; Public source: SkTConic::hullIntersects(SkDCubic const&, bool*) const | src/pathops/SkPathOpsConic.cpp | match: exact
  ;; Initial table slot: 6302, 6350
  (func $fn_4329 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    local.get 0
    i32.const 8
    i32.add
    i32.const 3
    local.get 2
    call $fn_2967)
  ;; Function 4330
  ;; Public source: SkDConic::subDivide(double, double) const | src/pathops/SkPathOpsConic.cpp | match: exact
  (func $fn_4330 (type 114) (param i32 i32 f64 f64)
    (local v128 v128 v128 v128 v128 f64 f64 f64 f32 f32)
    block  ;; label = @1
      local.get 2
      f64.const 0x0p+0 (;=0;)
      f64.eq
      if  ;; label = @2
        local.get 1
        v128.load offset=32 align=8
        local.set 5
        f64.const 0x1p+0 (;=1;)
        local.set 10
        local.get 1
        v128.load align=8
        local.tee 8
        local.set 4
        br 1 (;@1;)
      end
      f64.const 0x1p+0 (;=1;)
      local.set 10
      local.get 2
      f64.const 0x1p+0 (;=1;)
      f64.ne
      if  ;; label = @2
        local.get 2
        local.get 1
        f32.load offset=48
        local.tee 13
        f32.const -0x1p+0 (;=-1;)
        f32.add
        local.tee 12
        local.get 12
        f32.add
        f64.promote_f32
        local.tee 9
        local.get 2
        local.get 9
        f64.mul
        f64.sub
        f64.mul
        f64.const 0x1p+0 (;=1;)
        f64.add
        local.set 10
        local.get 1
        v128.load align=8
        local.tee 4
        local.get 2
        f64x2.splat
        local.tee 6
        local.get 1
        v128.load offset=16 align=8
        local.get 13
        f64.promote_f32
        f64x2.splat
        f64x2.mul
        local.tee 7
        local.get 4
        f64x2.sub
        local.tee 5
        local.get 5
        f64x2.add
        local.get 6
        local.get 4
        local.get 1
        v128.load offset=32 align=8
        local.tee 5
        local.get 7
        local.get 7
        f64x2.add
        f64x2.sub
        f64x2.add
        f64x2.mul
        f64x2.add
        f64x2.mul
        f64x2.add
        local.set 8
        br 1 (;@1;)
      end
      local.get 1
      v128.load align=8
      local.set 4
      local.get 1
      v128.load offset=32 align=8
      local.tee 8
      local.set 5
    end
    local.get 4
    local.get 5
    local.get 1
    v128.load offset=16 align=8
    local.get 1
    f32.load offset=48
    local.tee 12
    f64.promote_f32
    f64x2.splat
    f64x2.mul
    local.tee 6
    local.get 6
    f64x2.add
    f64x2.sub
    f64x2.add
    local.set 7
    local.get 12
    f32.const -0x1p+0 (;=-1;)
    f32.add
    local.tee 12
    local.get 12
    f32.add
    f64.promote_f32
    local.set 9
    local.get 6
    local.get 4
    f64x2.sub
    local.tee 6
    local.get 6
    f64x2.add
    local.set 6
    block (result f64)  ;; label = @1
      f64.const 0x1p+0 (;=1;)
      local.get 3
      f64.const 0x1p+0 (;=1;)
      f64.eq
      br_if 0 (;@1;)
      drop
      local.get 4
      local.set 5
      f64.const 0x1p+0 (;=1;)
      local.get 3
      f64.const 0x0p+0 (;=0;)
      f64.eq
      br_if 0 (;@1;)
      drop
      local.get 4
      local.get 3
      f64x2.splat
      local.tee 5
      local.get 6
      local.get 5
      local.get 7
      f64x2.mul
      f64x2.add
      f64x2.mul
      f64x2.add
      local.set 5
      local.get 3
      local.get 9
      local.get 3
      local.get 9
      f64.mul
      f64.sub
      f64.mul
      f64.const 0x1p+0 (;=1;)
      f64.add
    end
    local.set 11
    local.get 0
    local.get 5
    local.get 11
    f64x2.splat
    f64x2.div
    v128.store offset=32 align=8
    local.get 0
    local.get 8
    local.get 10
    f64x2.splat
    f64x2.div
    v128.store align=8
    local.get 0
    local.get 2
    local.get 3
    f64.add
    f64.const 0x1p-1 (;=0.5;)
    f64.mul
    local.tee 3
    local.get 9
    local.get 3
    local.get 9
    f64.mul
    f64.sub
    f64.mul
    f64.const 0x1p+0 (;=1;)
    f64.add
    local.tee 2
    local.get 2
    f64.add
    local.get 10
    local.get 11
    f64.add
    f64.const -0x1p-1 (;=-0.5;)
    f64.mul
    f64.add
    local.tee 2
    f64.const 0x1p+0 (;=1;)
    local.get 2
    f64.const 0x0p+0 (;=0;)
    f64.ne
    select
    local.tee 2
    local.get 10
    local.get 11
    f64.mul
    f64.sqrt
    f64.div
    f32.demote_f64
    f32.store offset=48
    local.get 0
    local.get 4
    local.get 3
    f64x2.splat
    local.tee 4
    local.get 6
    local.get 4
    local.get 7
    f64x2.mul
    f64x2.add
    f64x2.mul
    f64x2.add
    local.tee 4
    local.get 4
    f64x2.add
    local.get 8
    local.get 5
    f64x2.add
    v128.const i32x4 0x00000000 0xbfe00000 0x00000000 0xbfe00000
    f64x2.mul
    f64x2.add
    local.get 2
    f64x2.splat
    f64x2.div
    v128.store offset=16 align=8)
  ;; Function 4331
  ;; Public source: SkIntersections::intersect(SkDConic const&, SkDLine const&) | src/pathops/SkDConicLineIntersection.cpp | match: exact
  (func $fn_4331 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 f64 f64 f64 f64 f64 f64 f64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 0
    i32.store offset=8
    local.get 3
    local.get 2
    i32.store offset=4
    local.get 3
    local.get 1
    i32.store
    local.get 0
    i32.const 4
    i32.store8 offset=455
    local.get 3
    local.get 0
    i32.load8_u offset=456
    i32.store8 offset=12
    i32.const 0
    local.set 2
    global.get 0
    i32.const -64
    i32.add
    local.tee 0
    global.set 0
    local.get 3
    i32.load offset=4
    local.get 3
    i32.load
    call $fn_846
    local.tee 7
    f64.const 0x0p+0 (;=0;)
    f64.lt
    i32.eqz
    if  ;; label = @1
      local.get 3
      i32.load offset=8
      f64.const 0x0p+0 (;=0;)
      local.get 7
      local.get 3
      i32.load
      call $fn_285
      drop
    end
    local.get 3
    i32.load offset=4
    local.get 3
    i32.load
    i32.const 32
    i32.add
    call $fn_846
    local.tee 7
    f64.const 0x0p+0 (;=0;)
    f64.lt
    i32.eqz
    if  ;; label = @1
      local.get 3
      i32.load offset=8
      f64.const 0x1p+0 (;=1;)
      local.get 7
      local.get 3
      i32.load
      i32.const 32
      i32.add
      call $fn_285
      drop
    end
    local.get 3
    i32.load8_u offset=12
    i32.const 1
    i32.eq
    if  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.load offset=8
        local.tee 1
        i32.load8_u offset=454
        if  ;; label = @3
          local.get 1
          f64.load offset=240
          f64.const 0x0p+0 (;=0;)
          f64.eq
          br_if 1 (;@2;)
        end
        local.get 3
        i32.load offset=4
        local.get 3
        i32.load
        i32.const 0
        call $fn_747
        local.set 7
        local.get 3
        i32.load offset=8
        local.set 1
        local.get 7
        f64.const 0x0p+0 (;=0;)
        f64.lt
        br_if 0 (;@2;)
        local.get 1
        f64.const 0x0p+0 (;=0;)
        local.get 7
        local.get 3
        i32.load
        call $fn_285
        drop
        local.get 3
        i32.load offset=8
        local.set 1
      end
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=454
        local.tee 4
        if  ;; label = @3
          local.get 4
          i32.const 3
          i32.shl
          local.get 1
          i32.add
          f64.load offset=232
          f64.const 0x1p+0 (;=1;)
          f64.eq
          br_if 1 (;@2;)
        end
        local.get 3
        i32.load offset=4
        local.get 3
        i32.load
        i32.const 32
        i32.add
        i32.const 0
        call $fn_747
        local.tee 7
        f64.const 0x0p+0 (;=0;)
        f64.lt
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=8
        f64.const 0x1p+0 (;=1;)
        local.get 7
        local.get 3
        i32.load
        i32.const 32
        i32.add
        call $fn_285
        drop
      end
      local.get 3
      call $fn_2982
    end
    local.get 3
    i32.load offset=4
    local.tee 4
    f64.load offset=16
    local.get 4
    f64.load
    local.tee 7
    f64.sub
    local.tee 9
    local.get 3
    i32.load
    local.tee 1
    f64.load offset=40
    local.get 4
    f64.load offset=8
    local.tee 8
    f64.sub
    f64.mul
    local.get 4
    f64.load offset=24
    local.get 8
    f64.sub
    local.tee 10
    local.get 1
    f64.load offset=32
    local.get 7
    f64.sub
    f64.mul
    f64.sub
    local.get 9
    local.get 1
    f64.load offset=8
    local.get 8
    f64.sub
    f64.mul
    local.get 10
    local.get 1
    f64.load
    local.get 7
    f64.sub
    f64.mul
    f64.sub
    local.tee 11
    local.get 9
    local.get 1
    f64.load offset=24
    local.get 8
    f64.sub
    f64.mul
    local.get 10
    local.get 1
    f64.load offset=16
    local.get 7
    f64.sub
    f64.mul
    f64.sub
    local.get 1
    f32.load offset=48
    f64.promote_f32
    local.tee 7
    f64.mul
    local.get 7
    f64.const 0x0p+0 (;=0;)
    f64.mul
    f64.sub
    f64.const 0x0p+0 (;=0;)
    f64.add
    local.tee 7
    local.get 7
    f64.add
    f64.sub
    f64.add
    local.get 7
    local.get 11
    f64.sub
    local.tee 7
    local.get 7
    f64.add
    local.get 11
    local.get 0
    i32.const 32
    i32.add
    call $fn_746
    local.tee 5
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        local.get 0
        i32.const 32
        i32.add
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        f64.load
        local.tee 7
        f64.store offset=24
        local.get 0
        i32.const 48
        i32.add
        local.get 3
        i32.load
        local.get 7
        call $fn_845
        local.get 0
        block (result f64)  ;; label = @3
          local.get 3
          i32.load offset=4
          local.tee 1
          f64.load offset=16
          local.get 1
          f64.load
          local.tee 7
          f64.sub
          local.tee 8
          f64.abs
          local.get 1
          f64.load offset=24
          local.get 1
          f64.load offset=8
          local.tee 9
          f64.sub
          local.tee 10
          f64.abs
          f64.gt
          if  ;; label = @4
            local.get 0
            f64.load offset=48
            local.get 7
            f64.sub
            local.get 8
            f64.div
            br 1 (;@3;)
          end
          local.get 0
          f64.load offset=56
          local.get 9
          f64.sub
          local.get 10
          f64.div
        end
        f64.store offset=16
        block  ;; label = @3
          local.get 3
          local.get 0
          i32.const 24
          i32.add
          local.get 0
          i32.const 16
          i32.add
          local.get 0
          i32.const 0
          call $fn_2985
          i32.eqz
          br_if 0 (;@3;)
          i32.const 0
          local.set 4
          local.get 0
          f64.load offset=24
          local.set 7
          local.get 3
          i32.load offset=8
          local.tee 1
          i32.load8_u offset=454
          if  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 1
                local.get 4
                i32.const 4
                i32.shl
                i32.add
                local.tee 6
                f64.load
                local.get 0
                f64.load
                f64.ne
                br_if 0 (;@6;)
                local.get 6
                f64.load offset=8
                local.get 0
                f64.load offset=8
                f64.ne
                br_if 0 (;@6;)
                local.get 7
                local.get 1
                local.get 4
                i32.const 3
                i32.shl
                i32.add
                f64.load offset=240
                local.tee 8
                f64.eq
                br_if 3 (;@3;)
                local.get 0
                i32.const 48
                i32.add
                local.get 3
                i32.load
                local.get 7
                local.get 8
                f64.add
                f64.const 0x1p-1 (;=0.5;)
                f64.mul
                call $fn_845
                local.get 0
                f64.load offset=48
                local.tee 8
                local.get 0
                f64.load
                local.tee 9
                f64.sub
                f64.abs
                f64.const 0x1p-23 (;=1.19209e-07;)
                f64.lt
                if  ;; label = @7
                  local.get 0
                  f64.load offset=56
                  local.get 0
                  f64.load offset=8
                  f64.sub
                  f64.abs
                  f64.const 0x1p-23 (;=1.19209e-07;)
                  f64.lt
                  br_if 4 (;@3;)
                end
                block  ;; label = @7
                  local.get 8
                  f32.demote_f64
                  local.get 9
                  f32.demote_f64
                  call $fn_433
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  f64.load offset=56
                  f32.demote_f64
                  local.get 0
                  f64.load offset=8
                  f32.demote_f64
                  call $fn_433
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  f64.load offset=8
                  local.tee 8
                  local.get 0
                  f64.load offset=56
                  local.tee 9
                  local.get 0
                  f64.load
                  local.tee 10
                  local.get 0
                  f64.load offset=48
                  local.tee 11
                  local.get 10
                  local.get 11
                  f64.lt
                  select
                  local.tee 12
                  local.get 9
                  local.get 12
                  f64.lt
                  select
                  local.tee 12
                  local.get 8
                  local.get 12
                  f64.lt
                  select
                  f64.neg
                  local.tee 12
                  local.get 8
                  local.get 9
                  local.get 10
                  local.get 11
                  local.get 10
                  local.get 11
                  f64.gt
                  select
                  local.tee 13
                  local.get 9
                  local.get 13
                  f64.gt
                  select
                  local.tee 13
                  local.get 8
                  local.get 13
                  f64.gt
                  select
                  local.tee 13
                  local.get 12
                  local.get 13
                  f64.gt
                  select
                  local.tee 12
                  f32.demote_f64
                  local.get 11
                  local.get 10
                  f64.sub
                  local.tee 10
                  local.get 10
                  f64.mul
                  local.get 9
                  local.get 8
                  f64.sub
                  local.tee 8
                  local.get 8
                  f64.mul
                  f64.add
                  f64.sqrt
                  local.get 12
                  f64.add
                  f32.demote_f64
                  call $fn_847
                  br_if 4 (;@3;)
                end
                local.get 3
                i32.load offset=8
                local.set 1
              end
              local.get 4
              i32.const 1
              i32.add
              local.tee 4
              local.get 1
              i32.load8_u offset=454
              i32.lt_u
              br_if 0 (;@5;)
            end
            local.get 0
            f64.load offset=24
            local.set 7
          end
          local.get 1
          local.get 7
          local.get 0
          f64.load offset=16
          local.get 0
          call $fn_285
          drop
        end
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 5
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 3
    call $fn_2984
    local.get 3
    i32.load offset=8
    i32.load8_u offset=454
    local.get 0
    i32.const -64
    i32.sub
    global.set 0
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 4332
  ;; Public source: SkIntersections::vertical(SkDConic const&, double, double, double, bool) | src/pathops/SkDConicLineIntersection.cpp | match: exact
  (func $fn_4332 (type 64) (param i32 i32 f64 f64 f64 i32) (result i32)
    (local i32 i32 i32 i32 i32 f64 f64 f64 f64 f64 f64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 3
    f64.store offset=40
    local.get 6
    local.get 4
    f64.store offset=32
    local.get 6
    local.get 2
    f64.store offset=24
    local.get 6
    local.get 4
    f64.store offset=16
    local.get 6
    i32.const 1
    i32.store8 offset=12
    local.get 6
    local.get 0
    i32.store offset=8
    local.get 6
    local.get 1
    i32.store
    local.get 6
    local.get 6
    i32.const 16
    i32.add
    i32.store offset=4
    local.get 0
    i32.const 4
    i32.store8 offset=455
    global.get 0
    i32.const -64
    i32.add
    local.tee 0
    global.set 0
    local.get 6
    i32.load
    local.get 2
    local.get 3
    local.get 4
    call $fn_1177
    local.tee 11
    f64.const 0x0p+0 (;=0;)
    f64.lt
    i32.eqz
    if  ;; label = @1
      local.get 6
      i32.load offset=8
      f64.const 0x0p+0 (;=0;)
      local.get 11
      local.get 6
      i32.load
      call $fn_285
      drop
    end
    local.get 6
    i32.load
    i32.const 32
    i32.add
    local.get 2
    local.get 3
    local.get 4
    call $fn_1177
    local.tee 11
    f64.const 0x0p+0 (;=0;)
    f64.lt
    i32.eqz
    if  ;; label = @1
      local.get 6
      i32.load offset=8
      f64.const 0x1p+0 (;=1;)
      local.get 11
      local.get 6
      i32.load
      i32.const 32
      i32.add
      call $fn_285
      drop
    end
    local.get 6
    i32.load8_u offset=12
    i32.const 1
    i32.eq
    if  ;; label = @1
      block  ;; label = @2
        local.get 6
        i32.load offset=8
        local.tee 1
        i32.load8_u offset=454
        if  ;; label = @3
          local.get 1
          f64.load offset=240
          f64.const 0x0p+0 (;=0;)
          f64.eq
          br_if 1 (;@2;)
        end
        local.get 6
        i32.load
        local.get 2
        local.get 3
        local.get 4
        call $fn_1176
        local.set 11
        local.get 6
        i32.load offset=8
        local.set 1
        local.get 11
        f64.const 0x0p+0 (;=0;)
        f64.lt
        br_if 0 (;@2;)
        local.get 1
        f64.const 0x0p+0 (;=0;)
        local.get 11
        local.get 6
        i32.load
        call $fn_285
        drop
        local.get 6
        i32.load offset=8
        local.set 1
      end
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=454
        local.tee 7
        if  ;; label = @3
          local.get 7
          i32.const 3
          i32.shl
          local.get 1
          i32.add
          f64.load offset=232
          f64.const 0x1p+0 (;=1;)
          f64.eq
          br_if 1 (;@2;)
        end
        local.get 6
        i32.load
        i32.const 32
        i32.add
        local.get 2
        local.get 3
        local.get 4
        call $fn_1176
        local.tee 11
        f64.const 0x0p+0 (;=0;)
        f64.lt
        br_if 0 (;@2;)
        local.get 6
        i32.load offset=8
        f64.const 0x1p+0 (;=1;)
        local.get 11
        local.get 6
        i32.load
        i32.const 32
        i32.add
        call $fn_285
        drop
      end
      local.get 6
      call $fn_2982
    end
    local.get 6
    i32.load
    local.tee 1
    f64.load offset=32
    local.get 1
    f64.load
    local.tee 11
    local.get 4
    local.get 1
    f64.load offset=16
    local.get 1
    f32.load offset=48
    f64.promote_f32
    local.tee 12
    f64.mul
    local.get 4
    local.get 12
    f64.mul
    f64.sub
    f64.add
    local.tee 12
    local.get 12
    f64.add
    f64.sub
    f64.add
    local.get 12
    local.get 11
    f64.sub
    local.tee 12
    local.get 12
    f64.add
    local.get 11
    local.get 4
    f64.sub
    local.get 0
    i32.const 32
    i32.add
    call $fn_746
    local.tee 9
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 3
      local.get 2
      f64.sub
      local.set 16
      loop  ;; label = @2
        local.get 0
        local.get 0
        i32.const 32
        i32.add
        local.get 8
        i32.const 3
        i32.shl
        i32.add
        f64.load
        local.tee 3
        f64.store offset=24
        local.get 0
        i32.const 8
        i32.add
        local.tee 1
        local.get 6
        i32.load
        local.get 3
        call $fn_845
        local.get 0
        local.get 0
        f64.load offset=16
        local.get 2
        f64.sub
        local.get 16
        f64.div
        f64.store
        block  ;; label = @3
          local.get 6
          local.get 0
          i32.const 24
          i32.add
          local.get 0
          local.get 1
          i32.const 1
          call $fn_2985
          i32.eqz
          br_if 0 (;@3;)
          i32.const 0
          local.set 7
          local.get 0
          f64.load offset=24
          local.set 3
          local.get 6
          i32.load offset=8
          local.tee 1
          i32.load8_u offset=454
          if  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 1
                local.get 7
                i32.const 4
                i32.shl
                i32.add
                local.tee 10
                f64.load
                local.get 0
                f64.load offset=8
                f64.ne
                br_if 0 (;@6;)
                local.get 10
                f64.load offset=8
                local.get 0
                f64.load offset=16
                f64.ne
                br_if 0 (;@6;)
                local.get 3
                local.get 1
                local.get 7
                i32.const 3
                i32.shl
                i32.add
                f64.load offset=240
                local.tee 4
                f64.eq
                br_if 3 (;@3;)
                local.get 0
                i32.const 48
                i32.add
                local.get 6
                i32.load
                local.get 3
                local.get 4
                f64.add
                f64.const 0x1p-1 (;=0.5;)
                f64.mul
                call $fn_845
                local.get 0
                f64.load offset=48
                local.tee 4
                local.get 0
                f64.load offset=8
                local.tee 11
                f64.sub
                f64.abs
                f64.const 0x1p-23 (;=1.19209e-07;)
                f64.lt
                if  ;; label = @7
                  local.get 0
                  f64.load offset=56
                  local.get 0
                  f64.load offset=16
                  f64.sub
                  f64.abs
                  f64.const 0x1p-23 (;=1.19209e-07;)
                  f64.lt
                  br_if 4 (;@3;)
                end
                block  ;; label = @7
                  local.get 4
                  f32.demote_f64
                  local.get 11
                  f32.demote_f64
                  call $fn_433
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  f64.load offset=56
                  f32.demote_f64
                  local.get 0
                  f64.load offset=16
                  f32.demote_f64
                  call $fn_433
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  f64.load offset=16
                  local.tee 4
                  local.get 0
                  f64.load offset=56
                  local.tee 11
                  local.get 0
                  f64.load offset=8
                  local.tee 12
                  local.get 0
                  f64.load offset=48
                  local.tee 15
                  local.get 12
                  local.get 15
                  f64.lt
                  select
                  local.tee 13
                  local.get 11
                  local.get 13
                  f64.lt
                  select
                  local.tee 13
                  local.get 4
                  local.get 13
                  f64.lt
                  select
                  f64.neg
                  local.tee 13
                  local.get 4
                  local.get 11
                  local.get 12
                  local.get 15
                  local.get 12
                  local.get 15
                  f64.gt
                  select
                  local.tee 14
                  local.get 11
                  local.get 14
                  f64.gt
                  select
                  local.tee 14
                  local.get 4
                  local.get 14
                  f64.gt
                  select
                  local.tee 14
                  local.get 13
                  local.get 14
                  f64.gt
                  select
                  local.tee 13
                  f32.demote_f64
                  local.get 15
                  local.get 12
                  f64.sub
                  local.tee 12
                  local.get 12
                  f64.mul
                  local.get 11
                  local.get 4
                  f64.sub
                  local.tee 4
                  local.get 4
                  f64.mul
                  f64.add
                  f64.sqrt
                  local.get 13
                  f64.add
                  f32.demote_f64
                  call $fn_847
                  br_if 4 (;@3;)
                end
                local.get 6
                i32.load offset=8
                local.set 1
              end
              local.get 7
              i32.const 1
              i32.add
              local.tee 7
              local.get 1
              i32.load8_u offset=454
              i32.lt_u
              br_if 0 (;@5;)
            end
            local.get 0
            f64.load offset=24
            local.set 3
          end
          local.get 1
          local.get 3
          local.get 0
          f64.load
          local.get 0
          i32.const 8
          i32.add
          call $fn_285
          drop
        end
        local.get 8
        i32.const 1
        i32.add
        local.tee 8
        local.get 9
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 5
    if  ;; label = @1
      local.get 6
      i32.load offset=8
      call $fn_1657
    end
    local.get 6
    call $fn_2984
    local.get 6
    i32.load offset=8
    i32.load8_u offset=454
    local.get 0
    i32.const -64
    i32.sub
    global.set 0
    local.get 6
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 4333
  ;; Public source: SkIntersections::horizontal(SkDConic const&, double, double, double, bool) | src/pathops/SkDConicLineIntersection.cpp | match: exact
  (func $fn_4333 (type 64) (param i32 i32 f64 f64 f64 i32) (result i32)
    (local i32 i32 i32 i32 i32 f64 f64 f64 f64 f64 f64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 4
    f64.store offset=40
    local.get 6
    local.get 3
    f64.store offset=32
    local.get 6
    local.get 4
    f64.store offset=24
    local.get 6
    local.get 2
    f64.store offset=16
    local.get 6
    i32.const 1
    i32.store8 offset=12
    local.get 6
    local.get 0
    i32.store offset=8
    local.get 6
    local.get 1
    i32.store
    local.get 6
    local.get 6
    i32.const 16
    i32.add
    i32.store offset=4
    local.get 0
    i32.const 4
    i32.store8 offset=455
    global.get 0
    i32.const -64
    i32.add
    local.tee 0
    global.set 0
    local.get 6
    i32.load
    local.get 2
    local.get 3
    local.get 4
    call $fn_1179
    local.tee 11
    f64.const 0x0p+0 (;=0;)
    f64.lt
    i32.eqz
    if  ;; label = @1
      local.get 6
      i32.load offset=8
      f64.const 0x0p+0 (;=0;)
      local.get 11
      local.get 6
      i32.load
      call $fn_285
      drop
    end
    local.get 6
    i32.load
    i32.const 32
    i32.add
    local.get 2
    local.get 3
    local.get 4
    call $fn_1179
    local.tee 11
    f64.const 0x0p+0 (;=0;)
    f64.lt
    i32.eqz
    if  ;; label = @1
      local.get 6
      i32.load offset=8
      f64.const 0x1p+0 (;=1;)
      local.get 11
      local.get 6
      i32.load
      i32.const 32
      i32.add
      call $fn_285
      drop
    end
    local.get 6
    i32.load8_u offset=12
    i32.const 1
    i32.eq
    if  ;; label = @1
      block  ;; label = @2
        local.get 6
        i32.load offset=8
        local.tee 1
        i32.load8_u offset=454
        if  ;; label = @3
          local.get 1
          f64.load offset=240
          f64.const 0x0p+0 (;=0;)
          f64.eq
          br_if 1 (;@2;)
        end
        local.get 6
        i32.load
        local.get 2
        local.get 3
        local.get 4
        call $fn_1178
        local.set 11
        local.get 6
        i32.load offset=8
        local.set 1
        local.get 11
        f64.const 0x0p+0 (;=0;)
        f64.lt
        br_if 0 (;@2;)
        local.get 1
        f64.const 0x0p+0 (;=0;)
        local.get 11
        local.get 6
        i32.load
        call $fn_285
        drop
        local.get 6
        i32.load offset=8
        local.set 1
      end
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=454
        local.tee 7
        if  ;; label = @3
          local.get 7
          i32.const 3
          i32.shl
          local.get 1
          i32.add
          f64.load offset=232
          f64.const 0x1p+0 (;=1;)
          f64.eq
          br_if 1 (;@2;)
        end
        local.get 6
        i32.load
        i32.const 32
        i32.add
        local.get 2
        local.get 3
        local.get 4
        call $fn_1178
        local.tee 11
        f64.const 0x0p+0 (;=0;)
        f64.lt
        br_if 0 (;@2;)
        local.get 6
        i32.load offset=8
        f64.const 0x1p+0 (;=1;)
        local.get 11
        local.get 6
        i32.load
        i32.const 32
        i32.add
        call $fn_285
        drop
      end
      local.get 6
      call $fn_2982
    end
    local.get 6
    i32.load
    local.tee 1
    f64.load offset=40
    local.get 1
    f64.load offset=8
    local.tee 11
    local.get 4
    local.get 1
    f64.load offset=24
    local.get 1
    f32.load offset=48
    f64.promote_f32
    local.tee 12
    f64.mul
    local.get 4
    local.get 12
    f64.mul
    f64.sub
    f64.add
    local.tee 12
    local.get 12
    f64.add
    f64.sub
    f64.add
    local.get 12
    local.get 11
    f64.sub
    local.tee 12
    local.get 12
    f64.add
    local.get 11
    local.get 4
    f64.sub
    local.get 0
    i32.const 32
    i32.add
    call $fn_746
    local.tee 9
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 3
      local.get 2
      f64.sub
      local.set 16
      loop  ;; label = @2
        local.get 0
        local.get 0
        i32.const 32
        i32.add
        local.get 8
        i32.const 3
        i32.shl
        i32.add
        f64.load
        local.tee 3
        f64.store offset=24
        local.get 0
        i32.const 8
        i32.add
        local.tee 1
        local.get 6
        i32.load
        local.get 3
        call $fn_845
        local.get 0
        local.get 0
        f64.load offset=8
        local.get 2
        f64.sub
        local.get 16
        f64.div
        f64.store
        block  ;; label = @3
          local.get 6
          local.get 0
          i32.const 24
          i32.add
          local.get 0
          local.get 1
          i32.const 1
          call $fn_2985
          i32.eqz
          br_if 0 (;@3;)
          i32.const 0
          local.set 7
          local.get 0
          f64.load offset=24
          local.set 3
          local.get 6
          i32.load offset=8
          local.tee 1
          i32.load8_u offset=454
          if  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 1
                local.get 7
                i32.const 4
                i32.shl
                i32.add
                local.tee 10
                f64.load
                local.get 0
                f64.load offset=8
                f64.ne
                br_if 0 (;@6;)
                local.get 10
                f64.load offset=8
                local.get 0
                f64.load offset=16
                f64.ne
                br_if 0 (;@6;)
                local.get 3
                local.get 1
                local.get 7
                i32.const 3
                i32.shl
                i32.add
                f64.load offset=240
                local.tee 4
                f64.eq
                br_if 3 (;@3;)
                local.get 0
                i32.const 48
                i32.add
                local.get 6
                i32.load
                local.get 3
                local.get 4
                f64.add
                f64.const 0x1p-1 (;=0.5;)
                f64.mul
                call $fn_845
                local.get 0
                f64.load offset=48
                local.tee 4
                local.get 0
                f64.load offset=8
                local.tee 11
                f64.sub
                f64.abs
                f64.const 0x1p-23 (;=1.19209e-07;)
                f64.lt
                if  ;; label = @7
                  local.get 0
                  f64.load offset=56
                  local.get 0
                  f64.load offset=16
                  f64.sub
                  f64.abs
                  f64.const 0x1p-23 (;=1.19209e-07;)
                  f64.lt
                  br_if 4 (;@3;)
                end
                block  ;; label = @7
                  local.get 4
                  f32.demote_f64
                  local.get 11
                  f32.demote_f64
                  call $fn_433
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  f64.load offset=56
                  f32.demote_f64
                  local.get 0
                  f64.load offset=16
                  f32.demote_f64
                  call $fn_433
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  f64.load offset=16
                  local.tee 4
                  local.get 0
                  f64.load offset=56
                  local.tee 11
                  local.get 0
                  f64.load offset=8
                  local.tee 12
                  local.get 0
                  f64.load offset=48
                  local.tee 15
                  local.get 12
                  local.get 15
                  f64.lt
                  select
                  local.tee 13
                  local.get 11
                  local.get 13
                  f64.lt
                  select
                  local.tee 13
                  local.get 4
                  local.get 13
                  f64.lt
                  select
                  f64.neg
                  local.tee 13
                  local.get 4
                  local.get 11
                  local.get 12
                  local.get 15
                  local.get 12
                  local.get 15
                  f64.gt
                  select
                  local.tee 14
                  local.get 11
                  local.get 14
                  f64.gt
                  select
                  local.tee 14
                  local.get 4
                  local.get 14
                  f64.gt
                  select
                  local.tee 14
                  local.get 13
                  local.get 14
                  f64.gt
                  select
                  local.tee 13
                  f32.demote_f64
                  local.get 15
                  local.get 12
                  f64.sub
                  local.tee 12
                  local.get 12
                  f64.mul
                  local.get 11
                  local.get 4
                  f64.sub
                  local.tee 4
                  local.get 4
                  f64.mul
                  f64.add
                  f64.sqrt
                  local.get 13
                  f64.add
                  f32.demote_f64
                  call $fn_847
                  br_if 4 (;@3;)
                end
                local.get 6
                i32.load offset=8
                local.set 1
              end
              local.get 7
              i32.const 1
              i32.add
              local.tee 7
              local.get 1
              i32.load8_u offset=454
              i32.lt_u
              br_if 0 (;@5;)
            end
            local.get 0
            f64.load offset=24
            local.set 3
          end
          local.get 1
          local.get 3
          local.get 0
          f64.load
          local.get 0
          i32.const 8
          i32.add
          call $fn_285
          drop
        end
        local.get 8
        i32.const 1
        i32.add
        local.tee 8
        local.get 9
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 5
    if  ;; label = @1
      local.get 6
      i32.load offset=8
      call $fn_1657
    end
    local.get 6
    call $fn_2984
    local.get 6
    i32.load offset=8
    i32.load8_u offset=454
    local.get 0
    i32.const -64
    i32.sub
    global.set 0
    local.get 6
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 4334
  ;; Public source: SkFindQuadExtrema(float, float, float, float*) | src/core/SkGeometry.cpp | match: exact
  ;; Direct call path from pencil_path_compute_tight_bounds
  (func $via_path_compute_tight_bounds_4334 (type 102) (param f32 f32 f32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      local.get 1
      f32.sub
      local.tee 0
      f32.const 0x0p+0 (;=0;)
      f32.eq
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      local.get 1
      f32.sub
      f32.add
      local.tee 1
      f32.const 0x0p+0 (;=0;)
      f32.eq
      br_if 0 (;@1;)
      local.get 0
      f32.neg
      local.get 0
      local.get 0
      f32.const 0x0p+0 (;=0;)
      f32.lt
      local.tee 5
      select
      local.tee 0
      local.get 1
      f32.neg
      local.get 1
      local.get 5
      select
      local.tee 1
      f32.ge
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      f32.div
      local.tee 0
      f32.const 0x0p+0 (;=0;)
      f32.gt
      local.get 0
      f32.const 0x0p+0 (;=0;)
      f32.lt
      i32.or
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      f32.store
      i32.const 1
      local.set 4
    end
    local.get 4)
  ;; Function 4335
  ;; Public source: SkIntersections::mostOutside(double, double, SkDPoint const&) const | src/pathops/SkIntersections.cpp | match: exact
  (func $fn_4335 (type 100) (param i32 f64 f64 i32) (result i32)
    (local i32 i32 i32 i32 i32 f64 f64 f64)
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=454
      local.tee 7
      i32.eqz
      if  ;; label = @2
        i32.const -1
        local.set 4
        br 1 (;@1;)
      end
      local.get 0
      i32.const 240
      i32.add
      local.set 8
      i32.const -1
      local.set 4
      loop  ;; label = @2
        local.get 4
        local.set 6
        block  ;; label = @3
          local.get 1
          local.get 8
          local.get 5
          i32.const 3
          i32.shl
          i32.add
          f64.load
          local.tee 9
          f64.sub
          local.get 2
          local.get 9
          f64.sub
          f64.mul
          f64.const 0x0p+0 (;=0;)
          f64.le
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          local.set 4
          local.get 6
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          local.get 6
          local.get 5
          local.get 6
          local.get 0
          local.get 6
          i32.const 4
          i32.shl
          i32.add
          local.tee 4
          f64.load offset=8
          local.get 3
          f64.load offset=8
          local.tee 9
          f64.sub
          local.get 0
          local.get 5
          i32.const 4
          i32.shl
          i32.add
          local.tee 6
          f64.load
          local.get 3
          f64.load
          local.tee 10
          f64.sub
          f64.mul
          local.tee 11
          local.get 4
          f64.load
          local.get 10
          f64.sub
          local.get 6
          f64.load offset=8
          local.get 9
          f64.sub
          f64.mul
          local.tee 9
          f64.lt
          select
          local.get 11
          f32.demote_f64
          local.get 9
          f32.demote_f64
          call $fn_517
          select
          local.set 4
          local.get 0
          i32.load8_u offset=454
          local.set 7
        end
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 7
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 4)
  ;; Function 4336
  ;; Public source: SkIntersections::insertCoincident(double, double, SkDPoint const&) | src/pathops/SkIntersections.cpp | match: exact
  (func $fn_4336 (type 100) (param i32 f64 f64 i32) (result i32)
    (local i32)
    block (result i32)  ;; label = @1
      local.get 0
      i32.load8_u offset=457
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 2
        local.get 1
        local.get 3
        call $fn_285
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      call $fn_285
    end
    local.tee 3
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.const 1
      local.get 3
      i32.shl
      local.tee 4
      local.get 0
      i32.load16_u offset=448
      i32.or
      i32.store16 offset=448
      local.get 0
      local.get 0
      i32.load16_u offset=450
      local.get 4
      i32.or
      i32.store16 offset=450
    end
    local.get 3)
  ;; Function 4337
  ;; Public source: NotAlmostEqualUlps(float, float) | src/pathops/SkPathOpsTypes.cpp | match: exact
  (func $fn_4337 (type 65) (param f32 f32) (result i32)
    (local i32 i32 f32 f32)
    local.get 1
    f32.abs
    local.set 4
    block (result i32)  ;; label = @1
      local.get 0
      f32.abs
      local.tee 5
      f32.const 0x1p-20 (;=9.53674e-07;)
      f32.le
      if  ;; label = @2
        i32.const 0
        local.get 4
        f32.const 0x1p-20 (;=9.53674e-07;)
        f32.le
        br_if 1 (;@1;)
        drop
      end
      i32.const 0
      local.get 5
      i32.reinterpret_f32
      i32.sub
      local.get 0
      i32.reinterpret_f32
      local.tee 2
      local.get 2
      i32.const 0
      i32.lt_s
      select
      local.tee 2
      i32.const 0
      local.get 4
      i32.reinterpret_f32
      i32.sub
      local.get 1
      i32.reinterpret_f32
      local.tee 3
      local.get 3
      i32.const 0
      i32.lt_s
      select
      local.tee 3
      i32.const 16
      i32.add
      i32.ge_s
      local.get 3
      local.get 2
      i32.const 16
      i32.add
      i32.ge_s
      i32.or
    end)
  ;; Function 4338
  (func $fn_4338 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 576
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 2
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      i32.load
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=2264
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      local.get 0
      i32.load offset=2260
      local.get 3
      i32.const 284
      i32.mul
      i32.add
      local.tee 3
      i32.const 284
      i32.sub
      i32.load
      i32.eq
      if  ;; label = @2
        local.get 3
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
      local.get 3
      i32.const 280
      i32.sub
      local.get 4
      i32.store
    end
    local.get 5
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=3556
      local.tee 4
      i32.eqz
      if  ;; label = @2
        local.get 5
        local.get 0
        i32.load offset=2264
        i32.store offset=572
        i32.const 0
        local.set 4
        i32.const 0
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=3552
      local.get 4
      i32.const 320
      i32.mul
      i32.add
      local.tee 4
      i32.const 12
      i32.sub
      i32.load
      local.get 5
      local.get 0
      i32.load offset=2264
      i32.store offset=572
      local.get 4
      i32.const 316
      i32.sub
      i32.load
      local.set 4
      i32.const 1
      i32.add
    end
    i32.store offset=568
    local.get 5
    local.get 0
    i32.load offset=4
    i32.load
    local.tee 3
    i32.store offset=564
    local.get 5
    local.get 4
    i32.store offset=560
    local.get 5
    local.get 3
    i32.store offset=556
    local.get 5
    i32.const 280
    i32.add
    local.get 0
    i32.load offset=1112
    local.get 0
    i32.load offset=1116
    local.tee 4
    i32.const 276
    i32.mul
    i32.add
    i32.const 276
    i32.sub
    local.get 0
    i32.const 3600
    i32.add
    local.get 4
    select
    call $fn_476
    local.set 4
    local.get 2
    i32.eqz
    if  ;; label = @1
      global.get 0
      i32.const 16
      i32.sub
      local.tee 3
      global.set 0
      local.get 5
      i32.const 4
      i32.add
      local.tee 8
      call $fn_2010
      local.tee 2
      local.get 4
      i32.load offset=84
      i32.store offset=84
      local.get 2
      local.get 4
      f32.load offset=36
      f32.store offset=36
      local.get 2
      local.get 4
      i32.eq
      local.tee 10
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 24
        i32.add
        local.get 4
        i32.load offset=24
        local.tee 6
        local.get 4
        i32.load offset=28
        local.tee 7
        local.get 7
        local.get 6
        i32.sub
        i32.const 2
        i32.shr_s
        call $via_paragraph_style_set_text_style_4585
      end
      local.get 2
      local.get 4
      v128.load align=4
      v128.store align=4
      local.get 2
      local.get 4
      i32.load offset=16
      i32.store offset=16
      local.get 2
      local.get 4
      i32.load8_u offset=88
      i32.store8 offset=88
      local.get 2
      local.get 4
      i32.load8_u offset=148
      i32.store8 offset=148
      local.get 2
      i32.const 92
      i32.add
      local.set 6
      local.get 4
      i32.load8_u offset=144
      local.set 7
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load8_u offset=144
          local.tee 9
          i32.const 255
          i32.eq
          if  ;; label = @4
            local.get 7
            i32.const 255
            i32.eq
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
          local.get 7
          i32.const 255
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          i32.const 943408
          i64.load
          i64.store offset=8
          local.get 3
          i32.const 4
          i32.add
          local.get 6
          local.get 3
          i32.const 8
          i32.add
          local.get 9
          i32.const 2
          i32.shl
          i32.add
          i32.load
          call_indirect (type 2)
          local.get 2
          i32.const 255
          i32.store8 offset=144
          br 1 (;@2;)
        end
        local.get 3
        local.get 6
        i32.store offset=4
        local.get 3
        i32.const 943416
        i64.load
        i64.store offset=8
        local.get 3
        i32.const 4
        i32.add
        local.get 6
        local.get 4
        i32.const 92
        i32.add
        local.get 3
        i32.const 8
        i32.add
        local.get 7
        i32.const 2
        i32.shl
        i32.add
        i32.load
        call_indirect (type 4)
      end
      local.get 2
      i32.const 152
      i32.add
      local.set 6
      local.get 4
      i32.load8_u offset=204
      local.set 7
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load8_u offset=204
          local.tee 9
          i32.const 255
          i32.eq
          if  ;; label = @4
            local.get 7
            i32.const 255
            i32.eq
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
          local.get 7
          i32.const 255
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          i32.const 943408
          i64.load
          i64.store offset=8
          local.get 3
          i32.const 4
          i32.add
          local.get 6
          local.get 3
          i32.const 8
          i32.add
          local.get 9
          i32.const 2
          i32.shl
          i32.add
          i32.load
          call_indirect (type 2)
          local.get 2
          i32.const 255
          i32.store8 offset=204
          br 1 (;@2;)
        end
        local.get 3
        local.get 6
        i32.store offset=4
        local.get 3
        i32.const 943416
        i64.load
        i64.store offset=8
        local.get 3
        i32.const 4
        i32.add
        local.get 6
        local.get 4
        i32.const 152
        i32.add
        local.get 3
        i32.const 8
        i32.add
        local.get 7
        i32.const 2
        i32.shl
        i32.add
        i32.load
        call_indirect (type 4)
      end
      local.get 4
      i32.load8_u offset=56
      local.set 6
      local.get 2
      i32.const 1
      i32.store8 offset=224
      local.get 2
      local.get 6
      i32.store8 offset=56
      local.get 10
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 228
        i32.add
        local.get 4
        i32.load offset=228
        local.tee 6
        local.get 4
        i32.load offset=232
        local.tee 7
        local.get 7
        local.get 6
        i32.sub
        i32.const 3
        i32.shr_s
        call $via_paragraph_style_set_text_style_5090
      end
      local.get 2
      local.get 4
      i32.load8_u offset=64
      i32.store8 offset=64
      local.get 2
      local.get 4
      f32.load offset=60
      f32.store offset=60
      local.get 2
      i32.const 240
      i32.add
      local.get 4
      i32.const 240
      i32.add
      call $via_paragraph_style_set_text_style_5089
      local.get 3
      i32.const 16
      i32.add
      global.set 0
      local.get 0
      local.get 8
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 2)
      local.get 8
      call $fn_394
      drop
      local.get 5
      i32.const 65532
      i32.store offset=4
      local.get 5
      i32.const 1
      i32.store8 offset=15
      local.get 0
      local.get 8
      local.get 0
      i32.load
      i32.load offset=20
      call_indirect (type 2)
      local.get 5
      i32.load8_s offset=15
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 5
        i32.load offset=12
        drop
        local.get 5
        i32.load offset=4
        call $free
      end
      local.get 0
      local.get 0
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 5
    local.get 0
    i32.load offset=4
    i32.load
    i32.store offset=4
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.const 3552
      i32.add
      local.tee 0
      i32.load offset=4
      local.tee 3
      local.get 0
      i32.load offset=8
      i32.const 1
      i32.shr_u
      i32.lt_s
      if  ;; label = @2
        local.get 5
        i64.load offset=568 align=4
        local.set 11
        local.get 5
        i64.load offset=560 align=4
        local.set 12
        local.get 5
        i32.load offset=556
        local.set 8
        local.get 0
        i32.load
        local.get 3
        i32.const 320
        i32.mul
        i32.add
        local.tee 3
        local.get 5
        i32.load offset=4
        i32.store offset=4
        local.get 3
        local.get 8
        i32.store
        local.get 3
        local.get 1
        v128.load align=4
        v128.store offset=8 align=4
        local.get 3
        local.get 1
        i32.load offset=16
        i32.store offset=24
        local.get 3
        i32.const 28
        i32.add
        local.get 4
        call $fn_476
        drop
        local.get 3
        local.get 12
        i64.store offset=312 align=4
        local.get 3
        local.get 11
        i64.store offset=304 align=4
        br 1 (;@1;)
      end
      local.get 3
      i32.const 13421772
      i32.ge_u
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=4
        local.set 3
      end
      local.get 2
      i64.const 13421772
      i64.store offset=24
      local.get 2
      i32.const 320
      i32.store offset=16
      local.get 2
      i32.const 8
      i32.add
      local.get 2
      i32.const 16
      i32.add
      local.get 3
      i32.const 1
      i32.add
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 5
      i64.load offset=568 align=4
      local.set 11
      local.get 5
      i64.load offset=560 align=4
      local.set 12
      local.get 5
      i32.load offset=556
      local.set 8
      local.get 2
      i32.load offset=8
      local.get 0
      i32.load offset=4
      i32.const 320
      i32.mul
      i32.add
      local.tee 3
      local.get 5
      i32.load offset=4
      i32.store offset=4
      local.get 3
      local.get 8
      i32.store
      local.get 3
      local.get 1
      v128.load align=4
      v128.store offset=8 align=4
      local.get 3
      local.get 1
      i32.load offset=16
      i32.store offset=24
      local.get 3
      i32.const 28
      i32.add
      local.get 4
      call $fn_476
      drop
      local.get 3
      local.get 12
      i64.store offset=312 align=4
      local.get 3
      local.get 11
      i64.store offset=304 align=4
      local.get 2
      i64.load offset=8
      local.tee 11
      i32.wrap_i64
      local.set 6
      local.get 0
      i32.load offset=4
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        i32.const 0
        local.set 8
        loop  ;; label = @3
          local.get 6
          local.get 8
          i32.const 320
          i32.mul
          local.tee 7
          i32.add
          local.tee 1
          local.get 0
          i32.load
          local.get 7
          i32.add
          local.tee 3
          v128.load align=4
          v128.store align=4
          local.get 1
          local.get 3
          i32.load offset=24
          i32.store offset=24
          local.get 1
          local.get 3
          i64.load offset=16 align=4
          i64.store offset=16 align=4
          local.get 1
          i32.const 28
          i32.add
          local.get 3
          i32.const 28
          i32.add
          call $fn_476
          drop
          local.get 1
          local.get 3
          v128.load offset=304 align=4
          v128.store offset=304 align=4
          local.get 0
          i32.load
          local.get 7
          i32.add
          i32.const 28
          i32.add
          call $fn_394
          drop
          local.get 8
          i32.const 1
          i32.add
          local.tee 8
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
      local.get 6
      i32.store
      local.get 0
      local.get 11
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.const 320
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
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 4
    call $fn_394
    drop
    local.get 5
    i32.const 576
    i32.add
    global.set 0)
  ;; Function 4339
  ;; Initial table slot: 6278
  (func $fn_4339 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 1832580
    i32.store
    local.get 0
    i32.load8_u offset=3952
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=3944
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load8_u offset=3940
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=3932
      call $free_if_nonzero_208
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=3924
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
    i32.const 3920
    i32.add
    call $fn_209
    drop
    local.get 0
    i32.const 3900
    i32.add
    call $fn_209
    drop
    local.get 0
    i32.load8_s offset=3899
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=3896
      drop
      local.get 0
      i32.load offset=3888
      call $free
    end
    local.get 0
    i32.const 3600
    i32.add
    call $fn_394
    drop
    local.get 0
    i32.load offset=3568
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.set 3
      local.get 0
      i32.load offset=3572
      local.tee 2
      local.get 1
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 1
          local.get 2
          i32.const 4
          i32.sub
          call $fn_209
          local.tee 2
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=3568
        local.set 3
      end
      local.get 0
      local.get 1
      i32.store offset=3572
      local.get 0
      i32.load offset=3576
      drop
      local.get 3
      call $free
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=3564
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
    i32.load offset=3556
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=3552
      local.tee 2
      local.get 1
      i32.const 320
      i32.mul
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 2
        i32.const 28
        i32.add
        call $fn_394
        drop
        local.get 2
        i32.const 320
        i32.add
        local.tee 2
        local.get 1
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=3560
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=3552
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=2264
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=2260
      local.tee 2
      local.get 1
      i32.const 284
      i32.mul
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 2
        i32.const 8
        i32.add
        call $fn_394
        drop
        local.get 2
        i32.const 284
        i32.add
        local.tee 2
        local.get 1
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=2268
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=2260
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=1116
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=1112
      local.tee 2
      local.get 1
      i32.const 276
      i32.mul
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 2
        call $fn_394
        i32.const 276
        i32.add
        local.tee 2
        local.get 1
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=1120
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=1112
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 4
    i32.add
    call $fn_209
    drop
    local.get 0)
  ;; Function 4340
  ;; Public source: skia::textlayout::ParagraphImpl::getGlyphInfoAtUTF16Offset(unsigned long, skia::textlayout::Paragraph::GlyphInfo*) | modules/skparagraph/src/ParagraphImpl.cpp | match: exact
  ;; Initial table slot: 6229
  (func $fn_4340 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    call $fn_1180
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=576
        local.tee 3
        local.get 1
        i32.le_u
        if  ;; label = @3
          i32.const 0
          local.set 3
          br 1 (;@2;)
        end
        local.get 1
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 1
        local.get 3
        i32.ge_s
        br_if 1 (;@1;)
        i32.const 0
        local.set 3
        local.get 0
        i32.load offset=572
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 5
        local.get 0
        i32.load offset=492
        i32.load
        local.tee 8
        i32.ge_u
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=616
        local.tee 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 5
        local.get 0
        i32.load offset=612
        local.tee 9
        local.get 7
        i32.const 180
        i32.mul
        i32.add
        i32.const 148
        i32.sub
        i32.load
        i32.ge_u
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 7
            i32.const 1
            i32.sub
            local.tee 6
            if  ;; label = @5
              loop  ;; label = @6
                local.get 3
                local.get 6
                i32.add
                i32.const 1
                i32.shr_u
                local.tee 1
                local.get 7
                i32.ge_u
                br_if 5 (;@1;)
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 9
                    local.get 1
                    i32.const 180
                    i32.mul
                    i32.add
                    i64.load offset=28 align=4
                    local.tee 11
                    i32.wrap_i64
                    local.get 5
                    i32.gt_u
                    if  ;; label = @9
                      local.get 1
                      i32.const 1
                      i32.sub
                      local.set 6
                      br 1 (;@8;)
                    end
                    local.get 11
                    i64.const 32
                    i64.shr_u
                    i32.wrap_i64
                    local.get 5
                    i32.gt_u
                    if  ;; label = @9
                      local.get 1
                      local.set 3
                      br 2 (;@7;)
                    end
                    local.get 1
                    i32.const 1
                    i32.add
                    local.set 3
                  end
                  local.get 3
                  local.get 6
                  i32.lt_u
                  br_if 1 (;@6;)
                end
              end
              local.get 2
              i32.eqz
              br_if 2 (;@3;)
              local.get 3
              local.get 7
              i32.lt_u
              br_if 1 (;@4;)
              br 4 (;@1;)
            end
            local.get 2
            i32.eqz
            br_if 1 (;@3;)
          end
          i32.const 0
          local.set 7
          block  ;; label = @4
            local.get 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            local.get 0
            i32.load offset=528
            i32.ge_s
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=524
            local.set 6
            local.get 5
            local.set 1
            loop  ;; label = @5
              local.get 1
              i32.const 0
              i32.lt_s
              br_if 4 (;@1;)
              local.get 6
              local.get 1
              i32.const 2
              i32.shl
              i32.add
              i32.load8_u
              i32.const 2
              i32.and
              if  ;; label = @6
                local.get 1
                local.set 7
                br 2 (;@4;)
              end
              local.get 1
              i32.const 1
              i32.sub
              local.tee 1
              br_if 0 (;@5;)
            end
          end
          block  ;; label = @4
            local.get 5
            i32.const 1
            i32.add
            local.tee 1
            local.get 8
            i32.ge_u
            br_if 0 (;@4;)
            local.get 1
            i32.const 0
            i32.lt_s
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=524
            local.set 6
            local.get 0
            i32.load offset=528
            local.set 10
            loop  ;; label = @5
              local.get 1
              local.get 10
              i32.ge_s
              br_if 4 (;@1;)
              local.get 6
              local.get 1
              i32.const 2
              i32.shl
              i32.add
              i32.load8_u
              i32.const 2
              i32.and
              br_if 1 (;@4;)
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              local.get 8
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 8
            local.set 1
          end
          local.get 5
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 5
          local.get 0
          i32.load offset=540
          i32.ge_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=536
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 5
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 5
          local.get 0
          i32.load offset=516
          i32.ge_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=512
          local.set 8
          local.get 4
          local.get 1
          i32.store offset=32
          local.get 4
          local.get 7
          i32.store offset=28
          local.get 4
          i32.const 0
          i32.store offset=44
          local.get 4
          i64.const 0
          i64.store offset=36 align=4
          local.get 4
          local.get 4
          i64.load offset=28 align=4
          i64.store
          local.get 9
          local.get 3
          i32.const 180
          i32.mul
          i32.add
          local.get 4
          i32.const 0
          i32.const 0
          local.get 4
          i32.const 36
          i32.add
          call $fn_2999
          local.get 4
          i32.load offset=36
          local.tee 3
          local.get 4
          i32.load offset=40
          i32.ne
          if  ;; label = @4
            local.get 4
            local.get 3
            v128.load align=4
            v128.store offset=8 align=8
            local.get 7
            local.get 0
            i32.load offset=588
            local.tee 6
            i32.ge_s
            br_if 3 (;@1;)
            local.get 1
            i32.const 0
            i32.lt_s
            br_if 3 (;@1;)
            local.get 1
            local.get 6
            i32.ge_s
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=584
            local.tee 6
            local.get 7
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 7
            local.get 6
            local.get 1
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 6
            local.get 3
            i32.load offset=16
            local.set 3
            block  ;; label = @5
              local.get 8
              local.get 5
              i32.const 36
              i32.mul
              i32.add
              i32.load
              local.tee 1
              i32.const 0
              i32.ge_s
              if  ;; label = @6
                local.get 1
                local.get 0
                i32.load offset=504
                i32.lt_s
                br_if 1 (;@5;)
              end
              unreachable
            end
            local.get 0
            i32.load offset=500
            local.get 1
            i32.const 192
            i32.mul
            i32.add
            i32.load8_u offset=180
            local.set 0
            local.get 2
            local.get 4
            v128.load offset=8 align=8
            v128.store align=4
            local.get 2
            local.get 0
            i32.store8 offset=28
            local.get 2
            local.get 3
            i32.store offset=24
            local.get 2
            local.get 6
            i32.store offset=20
            local.get 2
            local.get 7
            i32.store offset=16
            local.get 4
            i32.load offset=36
            local.set 3
          end
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          local.get 3
          i32.store offset=40
          local.get 4
          i32.load offset=44
          drop
          local.get 3
          call $free
        end
        i32.const 1
        local.set 3
      end
      local.get 4
      i32.const 48
      i32.add
      global.set 0
      local.get 3
      return
    end
    unreachable)
  ;; Function 4341
  ;; Public source: skia::textlayout::ParagraphImpl::getGlyphClusterAt(unsigned long, skia::textlayout::Paragraph::GlyphClusterInfo*) | modules/skparagraph/src/ParagraphImpl.cpp | match: exact
  ;; Initial table slot: 6227
  (func $fn_4341 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        local.get 0
        i32.load offset=492
        i32.load
        i32.ge_u
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=616
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 1
        local.get 0
        i32.load offset=612
        local.tee 8
        local.get 3
        i32.const 180
        i32.mul
        i32.add
        i32.const 148
        i32.sub
        i32.load
        i32.ge_u
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 3
          i32.const 1
          i32.sub
          local.tee 6
          i32.eqz
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 4
            local.get 6
            i32.add
            i32.const 1
            i32.shr_u
            local.tee 7
            local.get 3
            i32.ge_u
            br_if 3 (;@1;)
            block  ;; label = @5
              local.get 8
              local.get 7
              i32.const 180
              i32.mul
              i32.add
              i64.load offset=28 align=4
              local.tee 9
              i32.wrap_i64
              local.get 1
              i32.gt_u
              if  ;; label = @6
                local.get 7
                i32.const 1
                i32.sub
                local.set 6
                br 1 (;@5;)
              end
              local.get 9
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              local.get 1
              i32.gt_u
              if  ;; label = @6
                local.get 7
                local.set 4
                br 3 (;@3;)
              end
              local.get 7
              i32.const 1
              i32.add
              local.set 4
            end
            local.get 4
            local.get 6
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 3
        local.get 4
        i32.le_u
        br_if 1 (;@1;)
        local.get 8
        local.get 4
        i32.const 180
        i32.mul
        i32.add
        local.tee 8
        i64.load offset=44 align=4
        local.tee 9
        i32.wrap_i64
        local.tee 4
        local.get 9
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.lt_u
        if  ;; label = @3
          local.get 4
          i32.const 0
          i32.lt_s
          local.set 7
          loop  ;; label = @4
            local.get 7
            br_if 3 (;@1;)
            local.get 4
            local.get 0
            i32.load offset=516
            i32.ge_s
            br_if 3 (;@1;)
            block  ;; label = @5
              local.get 1
              local.get 0
              i32.load offset=512
              local.get 4
              i32.const 36
              i32.mul
              i32.add
              local.tee 6
              i32.load offset=4
              i32.lt_u
              br_if 0 (;@5;)
              local.get 1
              local.get 6
              i32.load offset=8
              i32.ge_u
              br_if 0 (;@5;)
              local.get 5
              i32.const 0
              i32.store offset=28
              local.get 5
              i64.const 0
              i64.store offset=20 align=4
              local.get 5
              local.get 6
              i64.load offset=4 align=4
              local.tee 9
              i64.store
              local.get 5
              local.get 9
              i64.store offset=8
              local.get 8
              local.get 5
              i32.const 0
              i32.const 0
              local.get 5
              i32.const 20
              i32.add
              call $fn_2999
              local.get 5
              i32.load offset=20
              local.tee 3
              local.get 5
              i32.load offset=24
              i32.ne
              if  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    if  ;; label = @9
                      local.get 6
                      i64.load offset=4 align=4
                      local.set 9
                      local.get 3
                      i32.load offset=16
                      local.set 0
                      local.get 2
                      local.get 3
                      v128.load align=4
                      v128.store align=4
                      local.get 2
                      local.get 0
                      i32.store offset=24
                      local.get 2
                      local.get 9
                      i64.store offset=16 align=4
                      br 1 (;@8;)
                    end
                    local.get 3
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  local.get 5
                  local.get 3
                  i32.store offset=24
                  local.get 5
                  i32.load offset=28
                  drop
                  local.get 3
                  call $free
                end
                i32.const 1
                local.set 4
                br 4 (;@2;)
              end
              local.get 3
              if  ;; label = @6
                local.get 5
                local.get 3
                i32.store offset=24
                local.get 5
                i32.load offset=28
                drop
                local.get 3
                call $free
              end
              local.get 8
              i64.load offset=44 align=4
              local.set 9
            end
            local.get 4
            i32.const 1
            i32.add
            local.tee 4
            local.get 9
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        i32.const 0
        local.set 4
      end
      local.get 5
      i32.const 32
      i32.add
      global.set 0
      local.get 4
      return
    end
    unreachable)
  ;; Function 4342
  ;; Public source: skia::textlayout::ParagraphImpl::clusters(skia::textlayout::SkRange<unsigned long>) | modules/skparagraph/src/ParagraphImpl.cpp | match: exact
  (func $fn_4342 (type 4) (param i32 i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 2
      i32.load
      local.tee 3
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 3
        local.get 1
        i32.load offset=516
        i32.lt_s
        br_if 1 (;@1;)
      end
      unreachable
    end
    local.get 1
    i32.load offset=512
    local.set 1
    local.get 0
    local.get 2
    i32.load offset=4
    local.get 3
    i32.sub
    i32.store offset=4
    local.get 0
    local.get 1
    local.get 3
    i32.const 36
    i32.mul
    i32.add
    i32.store)
  ;; Function 4343
  ;; Public source: skia::textlayout::ParagraphImpl::findPreviousGraphemeBoundary(unsigned long) const | modules/skparagraph/src/ParagraphImpl.cpp | match: exact
  (func $fn_4343 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        if  ;; label = @3
          local.get 0
          i32.load offset=524
          local.set 2
          local.get 1
          local.get 0
          i32.load offset=528
          i32.lt_s
          local.set 0
          loop  ;; label = @4
            local.get 1
            i32.const 0
            i32.lt_s
            br_if 3 (;@1;)
            local.get 0
            i32.eqz
            br_if 3 (;@1;)
            local.get 2
            local.get 1
            i32.const 2
            i32.shl
            i32.add
            i32.load8_u
            i32.const 2
            i32.and
            br_if 2 (;@2;)
            local.get 1
            i32.const 1
            i32.sub
            local.tee 1
            br_if 0 (;@4;)
          end
        end
        i32.const 0
        local.set 1
      end
      local.get 1
      return
    end
    unreachable)
  ;; Function 4344
  ;; Public source: SkChopQuadAtHalf(SkPoint const*, SkPoint*) | src/core/SkGeometry.cpp | match: exact
  ;; Direct call path from pencil_contour_measure_iter_next
  (func $via_contour_measure_iter_next_4344 (type 2) (param i32 i32)
    (local f32 f32 f32 f32 i32 i32 i32)
    local.get 0
    f32.load offset=8 align=1
    local.set 2
    local.get 0
    f32.load offset=12 align=1
    local.set 3
    local.get 0
    i32.load align=1
    local.set 6
    local.get 0
    i32.load offset=4 align=1
    local.set 7
    local.get 1
    local.get 0
    i32.load offset=16 align=1
    local.tee 8
    i64.extend_i32_u
    local.get 0
    i32.load offset=20 align=1
    local.tee 0
    i64.extend_i32_u
    i64.const 32
    i64.shl
    i64.or
    i64.store offset=32 align=4
    local.get 1
    local.get 6
    i64.extend_i32_u
    local.get 7
    i64.extend_i32_u
    i64.const 32
    i64.shl
    i64.or
    i64.store align=4
    local.get 1
    local.get 2
    local.get 8
    f32.reinterpret_i32
    local.get 2
    f32.sub
    f32.const 0x1p-1 (;=0.5;)
    f32.mul
    f32.add
    local.tee 4
    i32.reinterpret_f32
    i64.extend_i32_u
    local.get 3
    local.get 0
    f32.reinterpret_i32
    local.get 3
    f32.sub
    f32.const 0x1p-1 (;=0.5;)
    f32.mul
    f32.add
    local.tee 5
    i32.reinterpret_f32
    i64.extend_i32_u
    i64.const 32
    i64.shl
    i64.or
    i64.store offset=24 align=4
    local.get 1
    local.get 3
    local.get 7
    f32.reinterpret_i32
    local.tee 3
    f32.sub
    f32.const 0x1p-1 (;=0.5;)
    f32.mul
    local.get 3
    f32.add
    local.tee 3
    f32x4.splat
    local.get 3
    local.get 5
    local.get 3
    f32.sub
    f32.const 0x1p-1 (;=0.5;)
    f32.mul
    f32.add
    f32x4.replace_lane 2
    i32.const 32
    i64x2.shl
    local.get 2
    local.get 6
    f32.reinterpret_i32
    local.tee 2
    f32.sub
    f32.const 0x1p-1 (;=0.5;)
    f32.mul
    local.get 2
    f32.add
    local.tee 2
    f32x4.splat
    local.get 2
    local.get 4
    local.get 2
    f32.sub
    f32.const 0x1p-1 (;=0.5;)
    f32.mul
    f32.add
    f32x4.replace_lane 1
    i64x2.extend_low_i32x4_u
    v128.or
    v128.store offset=8 align=4)
  ;; Function 4345
  ;; Public source: skia::textlayout::TextLine& skia_private::TArray<skia::textlayout::TextLine, false>::emplace_back<skia::textlayout::ParagraphImpl*, SkPoint&, SkPoint&, skia::textlayout::SkRange<unsigned long>&, skia::textlayout::SkRange<unsigned long>&, skia::textlayout::SkRange<unsigned long>&, skia::textlayout::SkRange<unsigned long>&, skia::textlayout::SkRange<unsigned long>&, skia::textlayout::SkRange<unsigned long>&, float&, skia::textlayout::InternalLineMetrics&>(skia::textlayout::ParagraphImpl*&&, SkPoint&, SkPoint&, skia::textlayout::SkRange<unsigned long>&, skia::textlayout::SkRange<unsigned long>&, skia::textlayout::SkRange<unsigned long>&, skia::textlayout::SkRange<unsigned long>&, skia::textlayout::SkRange<unsigned long>&, skia::textlayout::SkRange<unsigned long>&, float&, skia::textlayout::InternalLineMetrics&) | modules/skparagraph/src/ParagraphImpl.cpp | match: exact
  (func $fn_4345 (type 66) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i64 i64 i64 i64 i64 i64 i64 i64 f32 v128 v128 v128)
    global.get 0
    i32.const 352
    i32.sub
    local.tee 12
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 13
      local.get 0
      i32.load offset=8
      i32.const 1
      i32.shr_u
      i32.lt_s
      if  ;; label = @2
        local.get 1
        i32.load
        local.set 1
        local.get 0
        i32.load
        local.get 12
        local.get 2
        i64.load align=4
        local.tee 15
        i64.store offset=256
        local.get 12
        local.get 3
        i64.load align=4
        local.tee 16
        i64.store offset=248
        local.get 12
        local.get 4
        i64.load align=4
        local.tee 17
        i64.store offset=240
        local.get 12
        local.get 5
        i64.load align=4
        local.tee 18
        i64.store offset=232
        local.get 12
        local.get 6
        i64.load align=4
        local.tee 19
        i64.store offset=224
        local.get 12
        local.get 7
        i64.load align=4
        local.tee 20
        i64.store offset=216
        local.get 12
        local.get 8
        i64.load align=4
        local.tee 21
        i64.store offset=208
        local.get 12
        local.get 9
        i64.load align=4
        local.tee 22
        i64.store offset=200
        local.get 10
        f32.load
        local.set 23
        local.get 12
        local.get 16
        i64.store offset=80
        local.get 12
        local.get 15
        i64.store offset=88
        local.get 12
        local.get 17
        i64.store offset=72
        local.get 12
        local.get 18
        i64.store offset=64
        local.get 12
        local.get 19
        i64.store offset=56
        local.get 12
        local.get 20
        i64.store offset=48
        local.get 12
        local.get 21
        i64.store offset=40
        local.get 12
        local.get 22
        i64.store offset=32
        local.get 12
        local.get 11
        i64.load offset=16 align=4
        i64.store offset=16
        local.get 12
        local.get 11
        i32.load offset=24
        i32.store offset=24
        local.get 12
        local.get 11
        v128.load align=4
        v128.store align=8
        local.get 13
        i32.const 180
        i32.mul
        i32.add
        local.get 1
        local.get 12
        i32.const 88
        i32.add
        local.get 12
        i32.const 80
        i32.add
        local.get 12
        i32.const 72
        i32.add
        local.get 12
        i32.const -64
        i32.sub
        local.get 12
        i32.const 56
        i32.add
        local.get 12
        i32.const 48
        i32.add
        local.get 12
        i32.const 40
        i32.add
        local.get 12
        i32.const 32
        i32.add
        local.get 23
        local.get 12
        call $fn_4369
        local.set 11
        br 1 (;@1;)
      end
      local.get 13
      i32.const 23860929
      i32.ge_u
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=4
        local.set 13
      end
      local.get 12
      i64.const 23860929
      i64.store offset=344
      local.get 12
      i32.const 180
      i32.store offset=336
      local.get 12
      i32.const 328
      i32.add
      local.get 12
      i32.const 336
      i32.add
      local.get 13
      i32.const 1
      i32.add
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 1
      i32.load
      local.set 1
      local.get 0
      i32.load offset=4
      local.set 13
      local.get 12
      local.get 2
      i64.load align=4
      local.tee 15
      i64.store offset=336
      local.get 12
      local.get 3
      i64.load align=4
      local.tee 16
      i64.store offset=320
      local.get 12
      local.get 4
      i64.load align=4
      local.tee 17
      i64.store offset=312
      local.get 12
      local.get 5
      i64.load align=4
      local.tee 18
      i64.store offset=304
      local.get 12
      local.get 6
      i64.load align=4
      local.tee 19
      i64.store offset=296
      local.get 12
      local.get 7
      i64.load align=4
      local.tee 20
      i64.store offset=288
      local.get 12
      local.get 8
      i64.load align=4
      local.tee 21
      i64.store offset=280
      local.get 12
      local.get 9
      i64.load align=4
      local.tee 22
      i64.store offset=272
      local.get 10
      f32.load
      local.set 23
      local.get 12
      local.get 15
      i64.store offset=192
      local.get 12
      local.get 21
      i64.store offset=144
      local.get 12
      local.get 20
      i64.store offset=152
      local.get 12
      local.get 19
      i64.store offset=160
      local.get 12
      local.get 22
      i64.store offset=136
      local.get 12
      local.get 18
      i64.store offset=168
      local.get 12
      local.get 17
      i64.store offset=176
      local.get 12
      local.get 16
      i64.store offset=184
      local.get 12
      local.get 11
      i64.load offset=16 align=4
      i64.store offset=120
      local.get 12
      local.get 11
      i32.load offset=24
      i32.store offset=128
      local.get 12
      local.get 11
      v128.load align=4
      v128.store offset=104 align=8
      local.get 12
      i32.load offset=328
      local.get 13
      i32.const 180
      i32.mul
      i32.add
      local.get 1
      local.get 12
      i32.const 192
      i32.add
      local.get 12
      i32.const 184
      i32.add
      local.get 12
      i32.const 176
      i32.add
      local.get 12
      i32.const 168
      i32.add
      local.get 12
      i32.const 160
      i32.add
      local.get 12
      i32.const 152
      i32.add
      local.get 12
      i32.const 144
      i32.add
      local.get 12
      i32.const 136
      i32.add
      local.get 23
      local.get 12
      i32.const 104
      i32.add
      call $fn_4369
      local.set 11
      local.get 12
      local.get 12
      i64.load offset=328
      local.tee 15
      i64.store offset=264
      local.get 12
      local.get 15
      i64.store offset=96
      i32.const 0
      local.set 3
      local.get 0
      i32.load offset=4
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 12
        i32.load offset=96
        local.set 5
        loop  ;; label = @3
          local.get 5
          local.get 3
          i32.const 180
          i32.mul
          local.tee 4
          i32.add
          local.tee 1
          local.get 0
          i32.load
          local.get 4
          i32.add
          local.tee 2
          v128.load align=4
          v128.store align=4
          local.get 1
          local.get 2
          i32.load offset=48
          i32.store offset=48
          local.get 1
          local.get 2
          v128.load offset=32 align=4
          v128.store offset=32 align=4
          local.get 1
          local.get 2
          v128.load offset=16 align=4
          v128.store offset=16 align=4
          local.get 1
          local.get 1
          i32.const 52
          i32.add
          i32.store offset=60
          local.get 1
          i64.const 17179869184
          i64.store offset=64 align=4
          local.get 1
          i32.const 60
          i32.add
          local.get 2
          i32.const 60
          i32.add
          call $fn_2084
          local.get 1
          local.get 2
          i64.load offset=88 align=4
          i64.store offset=88 align=4
          local.get 1
          local.get 2
          v128.load offset=72 align=4
          v128.store offset=72 align=4
          local.get 2
          i32.load offset=96
          local.set 6
          local.get 2
          i32.const 0
          i32.store offset=96
          local.get 1
          local.get 6
          i32.store offset=96
          local.get 2
          i32.load offset=100
          local.set 6
          local.get 2
          i32.const 0
          i32.store offset=100
          local.get 1
          local.get 6
          i32.store offset=100
          local.get 1
          local.get 2
          i64.load offset=104 align=4
          i64.store offset=104 align=4
          local.get 2
          i64.load offset=158 align=2
          local.set 15
          local.get 2
          v128.load offset=144 align=4
          local.set 24
          local.get 2
          v128.load offset=128 align=4
          local.set 25
          local.get 2
          v128.load offset=112 align=4
          local.set 26
          local.get 1
          i32.const 0
          i32.store offset=176
          local.get 1
          i64.const 0
          i64.store offset=168 align=4
          local.get 1
          local.get 26
          v128.store offset=112 align=4
          local.get 1
          local.get 25
          v128.store offset=128 align=4
          local.get 1
          local.get 24
          v128.store offset=144 align=4
          local.get 1
          local.get 15
          i64.store offset=158 align=2
          local.get 1
          local.get 2
          i32.load offset=168
          i32.store offset=168
          local.get 1
          local.get 2
          i32.load offset=172
          i32.store offset=172
          local.get 1
          local.get 2
          i32.load offset=176
          i32.store offset=176
          local.get 2
          i32.const 0
          i32.store offset=176
          local.get 2
          i64.const 0
          i64.store offset=168 align=4
          local.get 0
          i32.load
          local.get 4
          i32.add
          call $fn_1902
          drop
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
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
      local.get 12
      i64.load offset=96 align=4
      local.tee 15
      i64.store32
      local.get 0
      local.get 15
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.const 180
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
    local.get 12
    i32.const 352
    i32.add
    global.set 0
    local.get 11)
  ;; Function 4346
  (func $fn_4346 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 384
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load offset=504
    local.set 5
    local.get 2
    i32.const 44
    i32.add
    local.get 0
    i32.const 40
    i32.add
    call $fn_476
    local.set 3
    block  ;; label = @1
      local.get 5
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=472
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=468
      local.get 1
      i32.const 284
      i32.mul
      i32.add
      i32.const 276
      i32.sub
      call $via_paragraph_style_set_text_style_1659
    end
    local.get 0
    i32.load offset=4
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 2
    i32.const 32
    i32.add
    local.get 1
    local.get 3
    i32.const 24
    i32.add
    local.get 3
    i32.load offset=20
    local.get 3
    i32.const 240
    i32.add
    call $fn_1942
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
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.load offset=32
        local.tee 1
        local.get 2
        i32.load offset=36
        i32.ne
        if  ;; label = @3
          local.get 1
          i32.load
          local.tee 1
          br_if 1 (;@2;)
        end
        i32.const 0
        local.set 1
        i32.const 1
        br 1 (;@1;)
      end
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
      i32.const 0
    end
    local.set 7
    local.get 2
    local.get 1
    i32.store offset=8
    local.get 2
    i32.const 12
    i32.add
    local.get 2
    i32.const 8
    i32.add
    local.get 3
    f32.load offset=36
    call $via_font_make_1538
    local.set 6
    block  ;; label = @1
      local.get 2
      i32.load offset=8
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      local.get 4
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    i32.load8_u offset=36
    local.set 4
    local.get 6
    local.get 2
    i32.const 320
    i32.add
    call $fn_2064
    local.get 2
    f32.load offset=328
    local.set 12
    local.get 2
    f32.load offset=332
    local.set 13
    local.get 2
    f32.load offset=340
    local.set 10
    local.get 0
    local.get 4
    i32.store8 offset=676
    local.get 0
    local.get 10
    f32.store offset=672
    local.get 0
    local.get 13
    f32.store offset=668
    local.get 0
    local.get 12
    f32.store offset=664
    local.get 0
    local.get 10
    f32.store offset=660
    local.get 0
    local.get 13
    f32.store offset=656
    local.get 0
    local.get 12
    f32.store offset=652
    local.get 13
    local.set 9
    local.get 12
    local.set 11
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=36
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=56
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      f32.load offset=52
      local.get 3
      f32.load offset=36
      f32.mul
      local.set 11
      local.get 3
      i32.load8_u offset=64
      local.set 8
      local.get 9
      f64.promote_f32
      local.get 12
      f64.promote_f32
      f64.sub
      local.get 10
      f64.promote_f32
      f64.add
      call $fn_429
      f32.demote_f64
      local.set 9
      block (result f32)  ;; label = @2
        local.get 8
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 10
          local.get 11
          f32.add
          local.get 9
          f32.sub
          local.set 10
          local.get 12
          local.set 11
          local.get 13
          br 1 (;@2;)
        end
        local.get 0
        local.get 12
        local.get 11
        local.get 9
        f32.div
        local.tee 9
        f32.mul
        local.tee 11
        f32.store offset=652
        local.get 10
        local.get 9
        f32.mul
        local.set 10
        local.get 13
        local.get 9
        f32.mul
      end
      local.set 9
      local.get 0
      local.get 10
      f32.store offset=660
      local.get 0
      local.get 9
      f32.store offset=656
    end
    local.get 5
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 13
      local.get 9
      local.get 0
      i32.load offset=348
      local.tee 5
      i32.const 2
      i32.and
      select
      local.tee 9
      f32.store offset=656
      local.get 0
      local.get 12
      local.get 11
      local.get 5
      i32.const 1
      i32.and
      select
      local.tee 11
      f32.store offset=652
    end
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=37
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=680
      local.set 10
      local.get 4
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 10
        f32.store offset=652
        local.get 0
        local.get 0
        v128.load offset=684 align=4
        v128.store offset=656 align=4
        local.get 0
        local.get 0
        f32.load offset=700
        f32.store offset=672
        br 1 (;@1;)
      end
      local.get 0
      local.get 10
      local.get 0
      f32.load offset=688
      f32.const 0x1p-1 (;=0.5;)
      f32.mul
      local.tee 10
      f32.sub
      local.tee 14
      local.get 11
      local.get 11
      local.get 14
      f32.gt
      select
      f32.store offset=652
      local.get 0
      local.get 10
      local.get 0
      f32.load offset=684
      f32.add
      local.tee 11
      local.get 9
      local.get 9
      local.get 11
      f32.lt
      select
      f32.store offset=656
      local.get 0
      local.get 0
      f32.load offset=692
      local.get 0
      f32.load offset=700
      f32.const 0x1p-1 (;=0.5;)
      f32.mul
      local.tee 11
      f32.sub
      local.tee 9
      local.get 12
      local.get 9
      local.get 12
      f32.lt
      select
      f32.store offset=664
      local.get 0
      local.get 11
      local.get 0
      f32.load offset=696
      f32.add
      local.tee 12
      local.get 13
      local.get 12
      local.get 13
      f32.gt
      select
      f32.store offset=668
    end
    block  ;; label = @1
      local.get 6
      i32.load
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
      local.get 7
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
    local.get 2
    i32.load offset=32
    local.tee 4
    if  ;; label = @1
      local.get 4
      local.tee 1
      local.get 2
      i32.load offset=36
      local.tee 0
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.const 4
            i32.sub
            local.tee 0
            i32.load
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            local.get 1
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 0
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        i32.load offset=32
        local.set 1
      end
      local.get 2
      local.get 4
      i32.store offset=36
      local.get 2
      i32.load offset=40
      drop
      local.get 1
      call $free
    end
    local.get 3
    call $fn_394
    drop
    local.get 2
    i32.const 384
    i32.add
    global.set 0)
  ;; Function 4347
  (func $fn_4347 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i32.const 0
    i32.store offset=120
    local.get 1
    i64.const 0
    i64.store offset=112 align=4
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 6
      local.get 0
      i32.load offset=8
      local.tee 4
      i32.ne
      if  ;; label = @2
        local.get 6
        local.get 4
        i32.sub
        local.tee 3
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 1
        local.get 3
        call $allocate_or_abort_207
        local.tee 2
        i32.store offset=112
        local.get 1
        local.get 2
        local.get 3
        i32.add
        i32.store offset=120
        local.get 2
        local.set 3
        loop  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.load
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.const 1853300
            i32.eq
            br_if 0 (;@4;)
            local.get 5
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 3
          local.get 5
          i32.store
          local.get 3
          i32.const 4
          i32.add
          local.set 3
          local.get 4
          i32.const 4
          i32.add
          local.tee 4
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 1
        local.get 3
        i32.store offset=116
      end
      local.get 1
      local.get 0
      i32.load offset=36
      i32.store offset=140
      local.get 1
      local.get 0
      v128.load offset=20 align=4
      v128.store offset=124 align=4
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=141
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        f32.load offset=128
        f32.const 0x0p+0 (;=0;)
        f32.lt
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=4
        local.set 2
        local.get 1
        i32.load offset=124
        local.set 3
        local.get 1
        i32.const 0
        i32.store8 offset=44
        local.get 1
        i32.const 0
        i32.store8 offset=12
        local.get 1
        i32.const 100
        i32.add
        local.get 2
        local.get 1
        i32.const 112
        i32.add
        local.get 3
        local.get 1
        i32.const 12
        i32.add
        call $fn_1942
        block  ;; label = @3
          local.get 1
          i32.load8_u offset=44
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=32
          local.tee 2
          if  ;; label = @4
            local.get 1
            local.get 2
            i32.store offset=36
            local.get 1
            i32.load offset=40
            drop
            local.get 2
            call $free
          end
          local.get 1
          i32.load offset=16
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 2
          i32.store offset=20
          local.get 1
          i32.load offset=24
          drop
          local.get 2
          call $free
        end
        local.get 1
        i32.load offset=100
        local.tee 2
        local.get 1
        i32.load offset=104
        i32.ne
        if  ;; label = @3
          local.get 2
          i32.load
          local.tee 2
          if  ;; label = @4
            local.get 2
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 1
          local.get 2
          i32.store offset=76
          local.get 1
          i32.const 80
          i32.add
          local.get 1
          i32.const 76
          i32.add
          local.get 1
          f32.load offset=128
          call $via_font_make_1538
          local.set 3
          block  ;; label = @4
            local.get 1
            i32.load offset=76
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
          local.get 3
          local.get 1
          i32.const 12
          i32.add
          call $fn_2064
          f32.const 0x0p+0 (;=0;)
          local.get 1
          f32.load offset=136
          local.tee 7
          local.get 1
          f32.load offset=128
          local.tee 9
          f32.mul
          local.get 7
          f32.const 0x0p+0 (;=0;)
          f32.lt
          select
          local.set 12
          block  ;; label = @4
            local.get 1
            i32.load8_u offset=142
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 1
              f32.load offset=24
              local.tee 10
              local.get 1
              f32.load offset=20
              local.tee 11
              f32.sub
              local.set 7
              local.get 1
              i32.load8_u offset=143
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 10
                local.get 1
                f32.load offset=132
                local.get 9
                f32.mul
                local.get 7
                f32.sub
                f32.const 0x1p-1 (;=0.5;)
                f32.mul
                local.tee 7
                f32.add
                local.set 9
                local.get 11
                local.get 7
                f32.sub
                local.set 8
                local.get 1
                f32.load offset=32
                local.set 7
                br 2 (;@4;)
              end
              local.get 1
              f32.load offset=132
              local.set 8
              local.get 7
              local.get 1
              f32.load offset=32
              local.tee 7
              f32.add
              local.tee 13
              f32.const 0x0p+0 (;=0;)
              f32.ne
              if  ;; label = @6
                local.get 8
                local.get 9
                f32.mul
                local.get 13
                f32.div
                local.set 8
              end
              local.get 10
              local.get 8
              f32.mul
              local.set 9
              local.get 11
              local.get 8
              f32.mul
              local.set 8
              br 1 (;@4;)
            end
            local.get 1
            f32.load offset=20
            local.tee 8
            local.set 11
            local.get 1
            f32.load offset=24
            local.tee 9
            local.set 10
            local.get 12
            local.set 7
          end
          local.get 0
          local.get 7
          f32.store offset=700
          local.get 0
          local.get 10
          f32.store offset=696
          local.get 0
          local.get 11
          f32.store offset=692
          local.get 0
          local.get 12
          f32.store offset=688
          local.get 0
          local.get 9
          f32.store offset=684
          local.get 0
          local.get 8
          f32.store offset=680
          local.get 0
          local.get 0
          i32.load8_u offset=36
          i32.store8 offset=704
          block  ;; label = @4
            local.get 3
            i32.load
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
          local.get 1
          i32.load offset=100
          local.set 2
        end
        local.get 2
        if  ;; label = @3
          local.get 2
          local.tee 3
          local.get 1
          i32.load offset=104
          local.tee 4
          i32.ne
          if  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 4
                i32.const 4
                i32.sub
                local.tee 4
                i32.load
                local.tee 0
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                local.get 0
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              local.get 2
              local.get 4
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 1
            i32.load offset=100
            local.set 3
          end
          local.get 1
          local.get 2
          i32.store offset=104
          local.get 1
          i32.load offset=108
          drop
          local.get 3
          call $free
        end
        local.get 1
        i32.load offset=112
        local.set 2
      end
      local.get 2
      if  ;; label = @2
        local.get 2
        local.tee 3
        local.get 1
        i32.load offset=116
        local.tee 4
        i32.ne
        if  ;; label = @3
          loop  ;; label = @4
            local.get 2
            local.get 4
            i32.const 4
            i32.sub
            call $fn_209
            local.tee 4
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 1
          i32.load offset=112
          local.set 3
        end
        local.get 1
        local.get 2
        i32.store offset=116
        local.get 1
        i32.load offset=120
        drop
        local.get 3
        call $free
      end
      local.get 1
      i32.const 144
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 4348
  ;; Public source: std::__2::pair<std::__2::__hash_iterator<std::__2::__hash_node<int, void*>*>, bool> std::__2::__hash_table<int, std::__2::hash<int>, std::__2::equal_to<int>, std::__2::allocator<int>>::__emplace_unique_key_args<int, int const&>(int const&, int const&) | modules/skparagraph/src/ParagraphImpl.cpp (shared by several files) | match: exact
  (func $fn_4348 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 f32 f32)
    local.get 2
    i32.load
    local.set 6
    local.get 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=4
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load
        block (result i32)  ;; label = @3
          local.get 4
          i32.const 1
          i32.sub
          local.get 6
          i32.and
          local.get 4
          i32.popcnt
          local.tee 7
          i32.const 1
          i32.le_u
          br_if 0 (;@3;)
          drop
          local.get 6
          local.get 4
          local.get 6
          i32.gt_u
          br_if 0 (;@3;)
          drop
          local.get 6
          local.get 4
          i32.rem_u
        end
        local.tee 5
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        i32.const 1
        i32.le_u
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.sub
          local.set 7
          loop  ;; label = @4
            block  ;; label = @5
              local.get 6
              local.get 2
              i32.load offset=4
              local.tee 8
              i32.ne
              if  ;; label = @6
                local.get 7
                local.get 8
                i32.and
                local.get 5
                i32.ne
                br_if 4 (;@2;)
                br 1 (;@5;)
              end
              local.get 2
              i32.load offset=8
              local.get 6
              i32.ne
              br_if 0 (;@5;)
              i32.const 0
              br 4 (;@1;)
            end
            local.get 2
            i32.load
            local.tee 2
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        loop  ;; label = @3
          block  ;; label = @4
            local.get 6
            local.get 2
            i32.load offset=4
            local.tee 7
            i32.ne
            if  ;; label = @5
              local.get 4
              local.get 7
              i32.le_u
              if (result i32)  ;; label = @6
                local.get 7
                local.get 4
                i32.rem_u
              else
                local.get 7
              end
              local.get 5
              i32.ne
              br_if 3 (;@2;)
              br 1 (;@4;)
            end
            local.get 2
            i32.load offset=8
            local.get 6
            i32.ne
            br_if 0 (;@4;)
            i32.const 0
            br 3 (;@1;)
          end
          local.get 2
          i32.load
          local.tee 2
          br_if 0 (;@3;)
        end
      end
      i32.const 12
      call $allocate_or_abort_207
      local.tee 2
      local.get 6
      i32.store offset=4
      local.get 2
      i32.const 0
      i32.store
      local.get 2
      local.get 3
      i32.load
      i32.store offset=8
      local.get 1
      f32.load offset=16
      local.set 9
      local.get 1
      i32.load offset=12
      i32.const 1
      i32.add
      f32.convert_i32_u
      local.set 10
      block  ;; label = @2
        local.get 4
        if  ;; label = @3
          local.get 9
          local.get 4
          f32.convert_i32_u
          f32.mul
          local.get 10
          f32.lt
          i32.eqz
          br_if 1 (;@2;)
        end
        i32.const 2
        local.set 5
        block  ;; label = @3
          local.get 4
          local.get 4
          i32.const 1
          i32.sub
          i32.and
          i32.const 0
          i32.ne
          local.get 4
          i32.const 3
          i32.lt_u
          i32.or
          local.get 4
          i32.const 1
          i32.shl
          i32.or
          local.tee 3
          local.get 10
          local.get 9
          f32.div
          f32.ceil
          i32.trunc_sat_f32_u
          local.tee 7
          local.get 3
          local.get 7
          i32.gt_u
          select
          local.tee 3
          i32.const 1
          i32.eq
          br_if 0 (;@3;)
          local.get 3
          local.get 3
          i32.const 1
          i32.sub
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 3
            local.set 5
            br 1 (;@3;)
          end
          local.get 3
          call $via_typeface_provider_register_font_795
          local.set 5
          local.get 1
          i32.load offset=4
          local.set 4
        end
        block  ;; label = @3
          local.get 4
          local.get 5
          i32.ge_u
          if  ;; label = @4
            local.get 4
            local.get 5
            i32.le_u
            br_if 1 (;@3;)
            local.get 1
            i32.load offset=12
            f32.convert_i32_u
            local.get 1
            f32.load offset=16
            f32.div
            f32.ceil
            i32.trunc_sat_f32_u
            local.set 3
            local.get 5
            block (result i32)  ;; label = @5
              block  ;; label = @6
                local.get 4
                i32.const 3
                i32.lt_u
                br_if 0 (;@6;)
                local.get 4
                i32.popcnt
                i32.const 1
                i32.gt_u
                br_if 0 (;@6;)
                local.get 3
                i32.const 1
                i32.const 32
                local.get 3
                i32.const 1
                i32.sub
                i32.clz
                i32.sub
                i32.shl
                local.get 3
                i32.const 2
                i32.lt_u
                select
                br 1 (;@5;)
              end
              local.get 3
              call $via_typeface_provider_register_font_795
            end
            local.tee 7
            local.get 5
            local.get 7
            i32.gt_u
            select
            local.tee 5
            local.get 4
            i32.ge_u
            br_if 1 (;@3;)
          end
          local.get 1
          local.get 5
          call $via_typeface_provider_register_font_1301
        end
        local.get 1
        i32.load offset=4
        local.tee 4
        local.get 4
        i32.const 1
        i32.sub
        local.tee 3
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 3
          local.get 6
          i32.and
          local.set 5
          br 1 (;@2;)
        end
        local.get 4
        local.get 6
        i32.gt_u
        if  ;; label = @3
          local.get 6
          local.set 5
          br 1 (;@2;)
        end
        local.get 6
        local.get 4
        i32.rem_u
        local.set 5
      end
      block  ;; label = @2
        local.get 1
        i32.load
        local.tee 6
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        local.tee 5
        i32.load
        local.tee 3
        i32.eqz
        if  ;; label = @3
          local.get 2
          local.get 1
          i32.const 8
          i32.add
          local.tee 3
          i32.load
          i32.store
          local.get 1
          local.get 2
          i32.store offset=8
          local.get 5
          local.get 3
          i32.store
          local.get 2
          i32.load
          local.tee 3
          i32.eqz
          br_if 1 (;@2;)
          local.get 3
          i32.load offset=4
          local.set 3
          block  ;; label = @4
            local.get 4
            local.get 4
            i32.const 1
            i32.sub
            local.tee 5
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 3
              local.get 5
              i32.and
              local.set 3
              br 1 (;@4;)
            end
            local.get 3
            local.get 4
            i32.lt_u
            br_if 0 (;@4;)
            local.get 3
            local.get 4
            i32.rem_u
            local.set 3
          end
          local.get 6
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.get 2
          i32.store
          br 1 (;@2;)
        end
        local.get 2
        local.get 3
        i32.load
        i32.store
        local.get 3
        local.get 2
        i32.store
      end
      local.get 1
      local.get 1
      i32.load offset=12
      i32.const 1
      i32.add
      i32.store offset=12
      i32.const 1
    end
    i32.store8 offset=4
    local.get 0
    local.get 2
    i32.store)
  ;; Function 4349
  ;; Initial table slot: 6198
  (func $fn_4349 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 1832016
    i32.store
    local.get 0
    i32.const 360
    i32.add
    call $fn_209
    drop
    local.get 0
    i32.const 340
    i32.add
    call $fn_209
    drop
    local.get 0
    i32.load8_s offset=339
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=336
      drop
      local.get 0
      i32.load offset=328
      call $free
    end
    local.get 0
    i32.const 40
    i32.add
    call $fn_394
    drop
    local.get 0
    i32.load offset=8
    local.tee 2
    if  ;; label = @1
      local.get 2
      local.tee 1
      local.get 0
      i32.load offset=12
      local.tee 3
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          local.get 3
          i32.const 4
          i32.sub
          call $fn_209
          local.tee 3
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=8
        local.set 1
      end
      local.get 0
      local.get 2
      i32.store offset=12
      local.get 0
      i32.load offset=16
      drop
      local.get 1
      call $free
    end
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
  ;; Function 4350
  ;; Initial table slot: 6200
  (func $fn_4350 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=720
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
    i32.load offset=644
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=640
      local.tee 1
      local.get 2
      i32.const 24
      i32.mul
      i32.add
      local.set 3
      loop  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load
          local.tee 2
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
        i32.const 24
        i32.add
        local.tee 1
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=648
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=640
      call $free_if_nonzero_208
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=636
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
    i32.load offset=628
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=624
      local.tee 1
      local.get 2
      i32.const 200
      i32.mul
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 1
        i32.const 196
        i32.add
        call $fn_209
        drop
        local.get 1
        i32.load8_u offset=96
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 1
          i32.load offset=88
          call $free_if_nonzero_208
        end
        block  ;; label = @3
          local.get 1
          i32.load offset=84
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          call $free_if_nonzero_208
        end
        block  ;; label = @3
          local.get 1
          i32.load offset=28
          local.tee 2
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
        i32.const 200
        i32.add
        local.tee 1
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=632
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=624
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=616
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=612
      local.tee 1
      local.get 2
      i32.const 180
      i32.mul
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 1
        call $fn_1902
        i32.const 180
        i32.add
        local.tee 1
        local.get 2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=620
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=612
      call $free_if_nonzero_208
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=608
      local.tee 1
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
    local.get 0
    i32.load8_u offset=592
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=584
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load8_u offset=580
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=572
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=560
    local.tee 1
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.store offset=564
      local.get 0
      i32.load offset=568
      drop
      local.get 1
      call $free
    end
    local.get 0
    i32.load offset=548
    local.tee 1
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.store offset=552
      local.get 0
      i32.load offset=556
      drop
      local.get 1
      call $free
    end
    local.get 0
    i32.load8_u offset=544
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=536
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load8_u offset=532
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=524
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load8_u offset=520
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=512
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 500
    i32.add
    call $fn_5073
    local.get 0
    i32.const 492
    i32.add
    call $fn_209
    drop
    local.get 0
    i32.load offset=484
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=480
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
    end
    local.get 0
    i32.load8_u offset=488
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=480
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=472
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=468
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
    i32.load8_u offset=476
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=468
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load8_u offset=464
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=456
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=448
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=444
      local.tee 1
      local.get 2
      i32.const 20
      i32.mul
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 1
        i32.load offset=8
        local.tee 2
        if  ;; label = @3
          local.get 1
          local.get 2
          i32.store offset=12
          local.get 1
          i32.load offset=16
          drop
          local.get 2
          call $free
        end
        local.get 1
        i32.const 20
        i32.add
        local.tee 1
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=452
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=444
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=436
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=432
      local.tee 1
      local.get 2
      i32.const 60
      i32.mul
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 1
        i32.const 8
        i32.add
        call $fn_249
        drop
        local.get 1
        i32.const 60
        i32.add
        local.tee 1
        local.get 2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=440
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=432
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=424
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=420
      local.tee 1
      local.get 2
      i32.const 60
      i32.mul
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 1
        i32.const 8
        i32.add
        call $fn_249
        drop
        local.get 1
        i32.const 60
        i32.add
        local.tee 1
        local.get 2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=428
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=420
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load8_u offset=416
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=408
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load8_u offset=404
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=396
      call $free_if_nonzero_208
    end
    local.get 0
    call $fn_4349)
  ;; Function 4351
  ;; Public source: std::__2::__split_buffer<skia::textlayout::OneLineShaper::RunBlock*, std::__2::allocator<skia::textlayout::OneLineShaper::RunBlock*>>::push_back(skia::textlayout::OneLineShaper::RunBlock*&&) | modules/skparagraph/src/OneLineShaper.cpp | match: likely
  (func $fn_4351 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 2
      local.get 0
      i32.load offset=12
      i32.ne
      if  ;; label = @2
        local.get 2
        local.set 3
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=4
      local.tee 4
      local.get 0
      i32.load
      local.tee 7
      i32.gt_u
      if  ;; label = @2
        local.get 2
        local.get 4
        i32.sub
        local.set 3
        local.get 4
        local.get 4
        local.get 7
        i32.sub
        i32.const 2
        i32.shr_s
        i32.const 1
        i32.add
        i32.const -2
        i32.div_s
        i32.const 2
        i32.shl
        local.tee 5
        i32.add
        local.set 6
        local.get 0
        local.get 2
        local.get 4
        i32.ne
        if (result i32)  ;; label = @3
          local.get 3
          if  ;; label = @4
            local.get 6
            local.get 4
            local.get 3
            memory.copy
          end
          local.get 0
          i32.load offset=4
        else
          local.get 4
        end
        local.get 5
        i32.add
        i32.store offset=4
        local.get 3
        local.get 6
        i32.add
        local.set 3
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            i32.const 1
            local.get 2
            local.get 7
            i32.sub
            i32.const 1
            i32.shr_s
            local.get 2
            local.get 7
            i32.eq
            select
            local.tee 5
            i32.const 1073741824
            i32.lt_u
            if  ;; label = @5
              local.get 5
              i32.const 2
              i32.shl
              local.tee 3
              call $allocate_or_abort_207
              local.tee 8
              local.get 3
              i32.add
              local.set 11
              local.get 8
              local.get 5
              i32.const -4
              i32.and
              i32.add
              local.tee 6
              local.set 3
              local.get 2
              local.get 4
              i32.eq
              br_if 3 (;@2;)
              local.get 6
              local.get 2
              local.get 4
              i32.sub
              local.tee 2
              i32.add
              local.set 3
              local.get 2
              i32.const 4
              i32.sub
              local.tee 2
              i32.const 28
              i32.lt_u
              br_if 1 (;@4;)
              local.get 5
              i32.const 1073741820
              i32.and
              local.get 8
              i32.add
              local.get 4
              i32.sub
              i32.const 16
              i32.lt_u
              br_if 1 (;@4;)
              local.get 4
              local.get 2
              i32.const 2
              i32.shr_u
              i32.const 1
              i32.add
              local.tee 12
              i32.const 2147483644
              i32.and
              local.tee 9
              i32.const 2
              i32.shl
              local.tee 5
              i32.add
              local.set 2
              local.get 5
              local.get 6
              i32.add
              local.set 5
              loop  ;; label = @6
                local.get 6
                local.get 10
                i32.const 2
                i32.shl
                local.tee 13
                i32.add
                local.get 4
                local.get 13
                i32.add
                v128.load align=4
                v128.store align=4
                local.get 10
                i32.const 4
                i32.add
                local.tee 10
                local.get 9
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 9
              local.get 12
              i32.eq
              br_if 3 (;@2;)
              br 2 (;@3;)
            end
            call $fn_237
            unreachable
          end
          local.get 6
          local.set 5
          local.get 4
          local.set 2
        end
        loop  ;; label = @3
          local.get 5
          local.get 2
          i32.load
          i32.store
          local.get 2
          i32.const 4
          i32.add
          local.set 2
          local.get 5
          i32.const 4
          i32.add
          local.tee 5
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 11
      i32.store offset=12
      local.get 0
      local.get 3
      i32.store offset=8
      local.get 0
      local.get 6
      i32.store offset=4
      local.get 0
      local.get 8
      i32.store
      local.get 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      call $free
      local.get 0
      i32.load offset=8
      local.set 3
    end
    local.get 3
    local.get 1
    i32.load
    i32.store
    local.get 0
    local.get 3
    i32.const 4
    i32.add
    i32.store offset=8)
  ;; Function 4352
  (func $fn_4352 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    i32.const 1
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                local.get 0
                i32.sub
                i32.const 24
                i32.div_s
                br_table 5 (;@1;) 5 (;@1;) 0 (;@6;) 1 (;@5;) 2 (;@4;) 3 (;@3;) 4 (;@2;)
              end
              local.get 1
              i32.const 16
              i32.sub
              local.tee 6
              i32.load
              local.get 0
              i32.load offset=8
              i32.ge_u
              br_if 4 (;@1;)
              local.get 0
              i32.load offset=4
              local.set 4
              local.get 0
              i32.load
              local.set 7
              local.get 0
              i64.const 0
              i64.store align=4
              local.get 5
              local.get 0
              v128.load offset=8 align=4
              v128.store align=8
              local.get 1
              i32.const 20
              i32.sub
              local.tee 8
              i32.load
              local.set 2
              local.get 1
              i32.const 24
              i32.sub
              local.tee 9
              i32.load
              local.set 1
              local.get 9
              i32.const 0
              i32.store
              local.get 8
              i32.const 0
              i32.store
              local.get 0
              local.get 1
              i32.store
              local.get 0
              i32.load offset=4
              local.set 1
              local.get 0
              local.get 2
              i32.store offset=4
              block  ;; label = @6
                local.get 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.const -1
                i32.atomic.rmw.add offset=4
                br_if 0 (;@6;)
                local.get 1
                local.get 1
                i32.load
                i32.load offset=8
                call_indirect (type 0)
                block  ;; label = @7
                  local.get 1
                  i32.load offset=8
                  local.tee 2
                  if  ;; label = @8
                    local.get 1
                    local.get 2
                    i32.const 1
                    i32.sub
                    i32.store offset=8
                    local.get 2
                    br_if 1 (;@7;)
                  end
                  local.get 1
                  local.get 1
                  i32.load
                  i32.load offset=16
                  call_indirect (type 0)
                end
              end
              local.get 0
              local.get 6
              v128.load align=4
              v128.store offset=8 align=4
              local.get 9
              local.get 7
              i32.store
              local.get 8
              i32.load
              local.set 0
              local.get 8
              local.get 4
              i32.store
              block  ;; label = @6
                local.get 0
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.const -1
                i32.atomic.rmw.add offset=4
                br_if 0 (;@6;)
                local.get 0
                local.get 0
                i32.load
                i32.load offset=8
                call_indirect (type 0)
                block  ;; label = @7
                  local.get 0
                  i32.load offset=8
                  local.tee 1
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    i32.const 1
                    i32.sub
                    i32.store offset=8
                    local.get 1
                    br_if 1 (;@7;)
                  end
                  local.get 0
                  local.get 0
                  i32.load
                  i32.load offset=16
                  call_indirect (type 0)
                end
              end
              local.get 6
              local.get 5
              v128.load align=8
              v128.store align=4
              br 4 (;@1;)
            end
            local.get 0
            local.get 0
            i32.const 24
            i32.add
            local.get 1
            i32.const 24
            i32.sub
            call $fn_1181
            br 3 (;@1;)
          end
          local.get 0
          local.get 0
          i32.const 24
          i32.add
          local.get 0
          i32.const 48
          i32.add
          local.get 1
          i32.const 24
          i32.sub
          call $fn_2996
          br 2 (;@1;)
        end
        local.get 0
        local.get 0
        i32.const 24
        i32.add
        local.get 0
        i32.const 48
        i32.add
        local.get 0
        i32.const 72
        i32.add
        local.get 1
        i32.const 24
        i32.sub
        call $fn_4353
        br 1 (;@1;)
      end
      local.get 0
      local.get 0
      i32.const 24
      i32.add
      local.get 0
      i32.const 48
      i32.add
      local.tee 2
      call $fn_1181
      local.get 0
      i32.const 72
      i32.add
      local.tee 4
      local.get 1
      i32.eq
      br_if 0 (;@1;)
      loop  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.load offset=8
          local.tee 10
          local.get 2
          i32.load offset=8
          i32.ge_u
          br_if 0 (;@3;)
          local.get 4
          i32.load offset=4
          local.set 8
          local.get 4
          i32.load
          local.set 6
          local.get 4
          i64.const 0
          i64.store align=4
          local.get 5
          local.get 4
          i32.load offset=20
          i32.store offset=8
          local.get 5
          local.get 4
          i64.load offset=12 align=4
          i64.store
          local.get 4
          local.set 3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 2
              local.tee 7
              i64.load align=4
              local.set 12
              local.get 2
              i64.const 0
              i64.store align=4
              local.get 3
              i32.load offset=4
              local.set 2
              local.get 3
              local.get 12
              i64.store align=4
              block  ;; label = @6
                local.get 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                i32.const -1
                i32.atomic.rmw.add offset=4
                br_if 0 (;@6;)
                local.get 2
                local.get 2
                i32.load
                i32.load offset=8
                call_indirect (type 0)
                block  ;; label = @7
                  local.get 2
                  i32.load offset=8
                  local.tee 11
                  if  ;; label = @8
                    local.get 2
                    local.get 11
                    i32.const 1
                    i32.sub
                    i32.store offset=8
                    local.get 11
                    br_if 1 (;@7;)
                  end
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=16
                  call_indirect (type 0)
                end
              end
              local.get 3
              local.get 7
              v128.load offset=8 align=4
              v128.store offset=8 align=4
              local.get 0
              local.get 7
              i32.eq
              if  ;; label = @6
                local.get 0
                local.set 3
                br 1 (;@5;)
              end
              local.get 7
              i32.const 24
              i32.sub
              local.set 2
              local.get 10
              local.get 7
              local.tee 3
              i32.const 16
              i32.sub
              i32.load
              i32.lt_u
              br_if 1 (;@4;)
            end
          end
          local.get 3
          local.get 6
          i32.store
          local.get 3
          i32.load offset=4
          local.set 2
          local.get 3
          local.get 8
          i32.store offset=4
          block  ;; label = @4
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const -1
            i32.atomic.rmw.add offset=4
            br_if 0 (;@4;)
            local.get 2
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 0)
            block  ;; label = @5
              local.get 2
              i32.load offset=8
              local.tee 6
              if  ;; label = @6
                local.get 2
                local.get 6
                i32.const 1
                i32.sub
                i32.store offset=8
                local.get 6
                br_if 1 (;@5;)
              end
              local.get 2
              local.get 2
              i32.load
              i32.load offset=16
              call_indirect (type 0)
            end
          end
          local.get 7
          local.get 10
          i32.store offset=8
          local.get 3
          local.get 5
          i32.load offset=8
          i32.store offset=20
          local.get 3
          local.get 5
          i64.load
          i64.store offset=12 align=4
          local.get 9
          i32.const 1
          i32.add
          local.tee 9
          i32.const 8
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          i32.const 24
          i32.add
          local.get 1
          i32.eq
          local.set 3
          br 2 (;@1;)
        end
        local.get 4
        local.tee 2
        i32.const 24
        i32.add
        local.tee 3
        local.set 4
        local.get 1
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
      i32.const 1
      local.set 3
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 4353
  (func $fn_4353 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    call $fn_2996
    block  ;; label = @1
      local.get 4
      i32.load offset=8
      local.get 3
      i32.load offset=8
      i32.ge_u
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=4
      local.set 8
      local.get 3
      i32.load
      local.set 9
      local.get 3
      i64.const 0
      i64.store align=4
      local.get 6
      local.get 3
      v128.load offset=8 align=4
      v128.store align=8
      local.get 4
      i64.load align=4
      local.set 10
      local.get 4
      i64.const 0
      i64.store align=4
      local.get 3
      i32.load offset=4
      local.set 5
      local.get 3
      local.get 10
      i64.store align=4
      block  ;; label = @2
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const -1
        i32.atomic.rmw.add offset=4
        br_if 0 (;@2;)
        local.get 5
        local.get 5
        i32.load
        i32.load offset=8
        call_indirect (type 0)
        block  ;; label = @3
          local.get 5
          i32.load offset=8
          local.tee 7
          if  ;; label = @4
            local.get 5
            local.get 7
            i32.const 1
            i32.sub
            i32.store offset=8
            local.get 7
            br_if 1 (;@3;)
          end
          local.get 5
          local.get 5
          i32.load
          i32.load offset=16
          call_indirect (type 0)
        end
      end
      local.get 3
      local.get 4
      v128.load offset=8 align=4
      v128.store offset=8 align=4
      local.get 4
      local.get 9
      i32.store
      local.get 4
      i32.load offset=4
      local.set 5
      local.get 4
      local.get 8
      i32.store offset=4
      block  ;; label = @2
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const -1
        i32.atomic.rmw.add offset=4
        br_if 0 (;@2;)
        local.get 5
        local.get 5
        i32.load
        i32.load offset=8
        call_indirect (type 0)
        block  ;; label = @3
          local.get 5
          i32.load offset=8
          local.tee 7
          if  ;; label = @4
            local.get 5
            local.get 7
            i32.const 1
            i32.sub
            i32.store offset=8
            local.get 7
            br_if 1 (;@3;)
          end
          local.get 5
          local.get 5
          i32.load
          i32.load offset=16
          call_indirect (type 0)
        end
      end
      local.get 4
      local.get 6
      v128.load align=8
      v128.store offset=8 align=4
      local.get 3
      i32.load offset=8
      local.get 2
      i32.load offset=8
      i32.ge_u
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=4
      local.set 7
      local.get 2
      i32.load
      local.set 8
      local.get 2
      i64.const 0
      i64.store align=4
      local.get 6
      local.get 2
      v128.load offset=8 align=4
      v128.store align=8
      local.get 3
      i64.load align=4
      local.set 10
      local.get 3
      i64.const 0
      i64.store align=4
      local.get 2
      i32.load offset=4
      local.set 4
      local.get 2
      local.get 10
      i64.store align=4
      block  ;; label = @2
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const -1
        i32.atomic.rmw.add offset=4
        br_if 0 (;@2;)
        local.get 4
        local.get 4
        i32.load
        i32.load offset=8
        call_indirect (type 0)
        block  ;; label = @3
          local.get 4
          i32.load offset=8
          local.tee 5
          if  ;; label = @4
            local.get 4
            local.get 5
            i32.const 1
            i32.sub
            i32.store offset=8
            local.get 5
            br_if 1 (;@3;)
          end
          local.get 4
          local.get 4
          i32.load
          i32.load offset=16
          call_indirect (type 0)
        end
      end
      local.get 2
      local.get 3
      v128.load offset=8 align=4
      v128.store offset=8 align=4
      local.get 3
      local.get 8
      i32.store
      local.get 3
      i32.load offset=4
      local.set 4
      local.get 3
      local.get 7
      i32.store offset=4
      block  ;; label = @2
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const -1
        i32.atomic.rmw.add offset=4
        br_if 0 (;@2;)
        local.get 4
        local.get 4
        i32.load
        i32.load offset=8
        call_indirect (type 0)
        block  ;; label = @3
          local.get 4
          i32.load offset=8
          local.tee 5
          if  ;; label = @4
            local.get 4
            local.get 5
            i32.const 1
            i32.sub
            i32.store offset=8
            local.get 5
            br_if 1 (;@3;)
          end
          local.get 4
          local.get 4
          i32.load
          i32.load offset=16
          call_indirect (type 0)
        end
      end
      local.get 3
      local.get 6
      v128.load align=8
      v128.store offset=8 align=4
      local.get 2
      i32.load offset=8
      local.get 1
      i32.load offset=8
      i32.ge_u
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      local.set 5
      local.get 1
      i32.load
      local.set 7
      local.get 1
      i64.const 0
      i64.store align=4
      local.get 6
      local.get 1
      v128.load offset=8 align=4
      v128.store align=8
      local.get 2
      i64.load align=4
      local.set 10
      local.get 2
      i64.const 0
      i64.store align=4
      local.get 1
      i32.load offset=4
      local.set 3
      local.get 1
      local.get 10
      i64.store align=4
      block  ;; label = @2
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const -1
        i32.atomic.rmw.add offset=4
        br_if 0 (;@2;)
        local.get 3
        local.get 3
        i32.load
        i32.load offset=8
        call_indirect (type 0)
        block  ;; label = @3
          local.get 3
          i32.load offset=8
          local.tee 4
          if  ;; label = @4
            local.get 3
            local.get 4
            i32.const 1
            i32.sub
            i32.store offset=8
            local.get 4
            br_if 1 (;@3;)
          end
          local.get 3
          local.get 3
          i32.load
          i32.load offset=16
          call_indirect (type 0)
        end
      end
      local.get 1
      local.get 2
      v128.load offset=8 align=4
      v128.store offset=8 align=4
      local.get 2
      local.get 7
      i32.store
      local.get 2
      i32.load offset=4
      local.set 3
      local.get 2
      local.get 5
      i32.store offset=4
      block  ;; label = @2
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const -1
        i32.atomic.rmw.add offset=4
        br_if 0 (;@2;)
        local.get 3
        local.get 3
        i32.load
        i32.load offset=8
        call_indirect (type 0)
        block  ;; label = @3
          local.get 3
          i32.load offset=8
          local.tee 4
          if  ;; label = @4
            local.get 3
            local.get 4
            i32.const 1
            i32.sub
            i32.store offset=8
            local.get 4
            br_if 1 (;@3;)
          end
          local.get 3
          local.get 3
          i32.load
          i32.load offset=16
          call_indirect (type 0)
        end
      end
      local.get 2
      local.get 6
      v128.load align=8
      v128.store offset=8 align=4
      local.get 1
      i32.load offset=8
      local.get 0
      i32.load offset=8
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.set 4
      local.get 0
      i32.load
      local.set 5
      local.get 0
      i64.const 0
      i64.store align=4
      local.get 6
      local.get 0
      v128.load offset=8 align=4
      v128.store align=8
      local.get 1
      i64.load align=4
      local.set 10
      local.get 1
      i64.const 0
      i64.store align=4
      local.get 0
      i32.load offset=4
      local.set 2
      local.get 0
      local.get 10
      i64.store align=4
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const -1
        i32.atomic.rmw.add offset=4
        br_if 0 (;@2;)
        local.get 2
        local.get 2
        i32.load
        i32.load offset=8
        call_indirect (type 0)
        block  ;; label = @3
          local.get 2
          i32.load offset=8
          local.tee 3
          if  ;; label = @4
            local.get 2
            local.get 3
            i32.const 1
            i32.sub
            i32.store offset=8
            local.get 3
            br_if 1 (;@3;)
          end
          local.get 2
          local.get 2
          i32.load
          i32.load offset=16
          call_indirect (type 0)
        end
      end
      local.get 0
      local.get 1
      v128.load offset=8 align=4
      v128.store offset=8 align=4
      local.get 1
      local.get 5
      i32.store
      local.get 1
      i32.load offset=4
      local.set 0
      local.get 1
      local.get 4
      i32.store offset=4
      block  ;; label = @2
        local.get 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add offset=4
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 0)
        block  ;; label = @3
          local.get 0
          i32.load offset=8
          local.tee 2
          if  ;; label = @4
            local.get 0
            local.get 2
            i32.const 1
            i32.sub
            i32.store offset=8
            local.get 2
            br_if 1 (;@3;)
          end
          local.get 0
          local.get 0
          i32.load
          i32.load offset=16
          call_indirect (type 0)
        end
      end
      local.get 1
      local.get 6
      v128.load align=8
      v128.store offset=8 align=4
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 4354
  (func $fn_4354 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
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
                      block (result v128)  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 0
                            i32.load offset=16
                            local.tee 1
                            i32.const 170
                            i32.ge_u
                            if  ;; label = @13
                              local.get 0
                              local.get 1
                              i32.const 170
                              i32.sub
                              i32.store offset=16
                              local.get 0
                              i32.load offset=4
                              local.tee 4
                              i32.load
                              local.set 11
                              local.get 0
                              local.get 4
                              i32.const 4
                              i32.add
                              local.tee 2
                              i32.store offset=4
                              local.get 0
                              i32.load offset=8
                              local.tee 1
                              local.get 0
                              i32.load offset=12
                              i32.ne
                              br_if 11 (;@2;)
                              local.get 0
                              i32.load
                              local.tee 7
                              local.get 2
                              i32.lt_u
                              if  ;; label = @14
                                local.get 1
                                local.get 2
                                i32.sub
                                local.set 4
                                local.get 2
                                local.get 2
                                local.get 7
                                i32.sub
                                i32.const 2
                                i32.shr_s
                                i32.const 1
                                i32.add
                                i32.const -2
                                i32.div_s
                                i32.const 2
                                i32.shl
                                local.tee 5
                                i32.add
                                local.set 3
                                local.get 0
                                local.get 1
                                local.get 2
                                i32.ne
                                if (result i32)  ;; label = @15
                                  local.get 4
                                  if  ;; label = @16
                                    local.get 3
                                    local.get 2
                                    local.get 4
                                    memory.copy
                                  end
                                  local.get 0
                                  i32.load offset=4
                                else
                                  local.get 2
                                end
                                local.get 5
                                i32.add
                                i32.store offset=4
                                local.get 3
                                local.get 4
                                i32.add
                                local.set 1
                                br 12 (;@2;)
                              end
                              i32.const 1
                              local.get 1
                              local.get 7
                              i32.sub
                              i32.const 1
                              i32.shr_s
                              local.get 1
                              local.get 7
                              i32.eq
                              select
                              local.tee 3
                              i32.const 1073741824
                              i32.ge_u
                              br_if 1 (;@12;)
                              local.get 3
                              i32.const 2
                              i32.shl
                              local.tee 5
                              call $allocate_or_abort_207
                              local.tee 9
                              local.get 5
                              i32.add
                              local.set 12
                              local.get 9
                              local.get 3
                              i32.const -4
                              i32.and
                              i32.add
                              local.tee 5
                              local.set 8
                              local.get 1
                              local.get 2
                              i32.eq
                              br_if 10 (;@3;)
                              local.get 5
                              local.get 1
                              local.get 2
                              i32.sub
                              i32.add
                              local.set 8
                              local.get 1
                              local.get 4
                              i32.sub
                              i32.const 8
                              i32.sub
                              local.tee 1
                              i32.const 44
                              i32.lt_u
                              br_if 8 (;@5;)
                              local.get 3
                              i32.const 1073741820
                              i32.and
                              local.get 9
                              i32.add
                              local.get 4
                              i32.sub
                              i32.const 4
                              i32.sub
                              i32.const 16
                              i32.lt_u
                              br_if 8 (;@5;)
                              local.get 2
                              local.get 1
                              i32.const 2
                              i32.shr_u
                              i32.const 1
                              i32.add
                              local.tee 13
                              i32.const 2147483644
                              i32.and
                              local.tee 10
                              i32.const 2
                              i32.shl
                              local.tee 1
                              i32.add
                              local.set 4
                              local.get 1
                              local.get 5
                              i32.add
                              local.set 1
                              i32.const 0
                              local.set 3
                              loop  ;; label = @14
                                local.get 5
                                local.get 3
                                i32.const 2
                                i32.shl
                                local.tee 14
                                i32.add
                                local.get 2
                                local.get 14
                                i32.add
                                v128.load align=4
                                v128.store align=4
                                local.get 3
                                i32.const 4
                                i32.add
                                local.tee 3
                                local.get 10
                                i32.ne
                                br_if 0 (;@14;)
                              end
                              local.get 10
                              local.get 13
                              i32.eq
                              br_if 10 (;@3;)
                              br 9 (;@4;)
                            end
                            local.get 0
                            i32.load offset=8
                            local.tee 1
                            local.get 0
                            i32.load offset=4
                            local.tee 4
                            i32.sub
                            local.tee 5
                            local.get 0
                            i32.load offset=12
                            local.tee 3
                            local.get 0
                            i32.load
                            local.tee 2
                            i32.sub
                            local.tee 8
                            i32.lt_u
                            if  ;; label = @13
                              local.get 1
                              local.get 3
                              i32.ne
                              if  ;; label = @14
                                local.get 6
                                i32.const 4080
                                call $allocate_or_abort_207
                                i32.store
                                local.get 0
                                local.get 6
                                call $fn_4351
                                br 13 (;@1;)
                              end
                              local.get 6
                              i32.const 4080
                              call $allocate_or_abort_207
                              i32.store
                              local.get 0
                              local.get 6
                              call $fn_1904
                              local.get 0
                              i32.load offset=4
                              local.tee 4
                              i32.load
                              local.set 11
                              local.get 0
                              local.get 4
                              i32.const 4
                              i32.add
                              local.tee 2
                              i32.store offset=4
                              local.get 0
                              i32.load offset=8
                              local.tee 1
                              local.get 0
                              i32.load offset=12
                              i32.ne
                              br_if 7 (;@6;)
                              local.get 0
                              i32.load
                              local.tee 7
                              local.get 2
                              i32.lt_u
                              if  ;; label = @14
                                local.get 1
                                local.get 2
                                i32.sub
                                local.set 4
                                local.get 2
                                local.get 2
                                local.get 7
                                i32.sub
                                i32.const 2
                                i32.shr_s
                                i32.const 1
                                i32.add
                                i32.const -2
                                i32.div_s
                                i32.const 2
                                i32.shl
                                local.tee 5
                                i32.add
                                local.set 3
                                local.get 0
                                local.get 1
                                local.get 2
                                i32.ne
                                if (result i32)  ;; label = @15
                                  local.get 4
                                  if  ;; label = @16
                                    local.get 3
                                    local.get 2
                                    local.get 4
                                    memory.copy
                                  end
                                  local.get 0
                                  i32.load offset=4
                                else
                                  local.get 2
                                end
                                local.get 5
                                i32.add
                                i32.store offset=4
                                local.get 3
                                local.get 4
                                i32.add
                                local.set 1
                                br 8 (;@6;)
                              end
                              i32.const 1
                              local.get 1
                              local.get 7
                              i32.sub
                              i32.const 1
                              i32.shr_s
                              local.get 1
                              local.get 7
                              i32.eq
                              select
                              local.tee 3
                              i32.const 1073741824
                              i32.ge_u
                              br_if 1 (;@12;)
                              local.get 3
                              i32.const 2
                              i32.shl
                              local.tee 5
                              call $allocate_or_abort_207
                              local.tee 9
                              local.get 5
                              i32.add
                              local.set 12
                              local.get 9
                              local.get 3
                              i32.const -4
                              i32.and
                              i32.add
                              local.tee 5
                              local.set 8
                              local.get 1
                              local.get 2
                              i32.eq
                              br_if 6 (;@7;)
                              local.get 5
                              local.get 1
                              local.get 2
                              i32.sub
                              i32.add
                              local.set 8
                              local.get 1
                              local.get 4
                              i32.sub
                              i32.const 8
                              i32.sub
                              local.tee 1
                              i32.const 44
                              i32.lt_u
                              br_if 4 (;@9;)
                              local.get 3
                              i32.const 1073741820
                              i32.and
                              local.get 9
                              i32.add
                              local.get 4
                              i32.sub
                              i32.const 4
                              i32.sub
                              i32.const 16
                              i32.lt_u
                              br_if 4 (;@9;)
                              local.get 2
                              local.get 1
                              i32.const 2
                              i32.shr_u
                              i32.const 1
                              i32.add
                              local.tee 13
                              i32.const 2147483644
                              i32.and
                              local.tee 10
                              i32.const 2
                              i32.shl
                              local.tee 1
                              i32.add
                              local.set 4
                              local.get 1
                              local.get 5
                              i32.add
                              local.set 1
                              i32.const 0
                              local.set 3
                              loop  ;; label = @14
                                local.get 5
                                local.get 3
                                i32.const 2
                                i32.shl
                                local.tee 14
                                i32.add
                                local.get 2
                                local.get 14
                                i32.add
                                v128.load align=4
                                v128.store align=4
                                local.get 3
                                i32.const 4
                                i32.add
                                local.tee 3
                                local.get 10
                                i32.ne
                                br_if 0 (;@14;)
                              end
                              local.get 10
                              local.get 13
                              i32.eq
                              br_if 6 (;@7;)
                              br 5 (;@8;)
                            end
                            local.get 6
                            local.get 0
                            i32.const 12
                            i32.add
                            i32.store offset=16
                            i32.const 1
                            local.get 8
                            i32.const 1
                            i32.shr_s
                            local.get 2
                            local.get 3
                            i32.eq
                            select
                            local.tee 3
                            i32.const 1073741824
                            i32.ge_u
                            br_if 0 (;@12;)
                            local.get 6
                            local.get 3
                            i32.const 2
                            i32.shl
                            local.tee 8
                            call $allocate_or_abort_207
                            local.tee 3
                            i32.store
                            local.get 6
                            local.get 3
                            local.get 8
                            i32.add
                            local.tee 7
                            i32.store offset=12
                            local.get 6
                            local.get 3
                            local.get 5
                            i32.add
                            local.tee 2
                            i32.store offset=4
                            i32.const 4080
                            call $allocate_or_abort_207
                            local.set 9
                            block  ;; label = @13
                              local.get 5
                              local.get 8
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 1
                              local.get 4
                              i32.ne
                              if  ;; label = @14
                                local.get 6
                                local.get 2
                                local.get 5
                                i32.const 2
                                i32.shr_s
                                i32.const 1
                                i32.add
                                i32.const -2
                                i32.div_s
                                i32.const 2
                                i32.shl
                                i32.add
                                local.tee 2
                                i32.store offset=4
                                br 1 (;@13;)
                              end
                              local.get 6
                              i32.const 4
                              call $allocate_or_abort_207
                              local.tee 2
                              i32.store offset=4
                              local.get 6
                              local.get 2
                              i32.store
                              local.get 6
                              local.get 2
                              i32.const 4
                              i32.add
                              local.tee 7
                              i32.store offset=12
                              local.get 3
                              call $free
                              local.get 0
                              i32.load offset=4
                              local.set 4
                              local.get 0
                              i32.load offset=8
                              local.set 1
                              local.get 2
                              local.set 3
                            end
                            local.get 2
                            local.get 9
                            i32.store
                            local.get 6
                            local.get 2
                            i32.const 4
                            i32.add
                            local.tee 5
                            i32.store offset=8
                            local.get 3
                            i32x4.splat
                            local.get 2
                            i32x4.replace_lane 1
                            local.get 5
                            i32x4.replace_lane 2
                            local.get 7
                            i32x4.replace_lane 3
                            local.get 1
                            local.get 4
                            i32.eq
                            br_if 2 (;@10;)
                            drop
                            loop  ;; label = @13
                              local.get 6
                              local.get 1
                              i32.const 4
                              i32.sub
                              local.tee 1
                              call $fn_1904
                              local.get 1
                              local.get 0
                              i32.load offset=4
                              local.tee 4
                              i32.ne
                              br_if 0 (;@13;)
                            end
                            br 1 (;@11;)
                          end
                          call $fn_237
                          unreachable
                        end
                        local.get 0
                        i32.load offset=8
                        local.set 1
                        local.get 6
                        v128.load
                      end
                      local.set 15
                      local.get 6
                      local.get 0
                      i32.load
                      local.tee 3
                      i32.store
                      local.get 6
                      local.get 1
                      i32.store offset=8
                      local.get 6
                      local.get 4
                      i32.store offset=4
                      local.get 0
                      i32.load offset=12
                      local.set 2
                      local.get 0
                      local.get 15
                      v128.store align=4
                      local.get 6
                      local.get 2
                      i32.store offset=12
                      local.get 1
                      local.get 4
                      i32.ne
                      if  ;; label = @10
                        local.get 6
                        local.get 1
                        local.get 4
                        local.get 1
                        i32.sub
                        i32.const 3
                        i32.add
                        i32.const -4
                        i32.and
                        i32.add
                        i32.store offset=8
                      end
                      local.get 3
                      i32.eqz
                      br_if 8 (;@1;)
                      local.get 3
                      call $free
                      br 8 (;@1;)
                    end
                    local.get 5
                    local.set 1
                    local.get 2
                    local.set 4
                  end
                  loop  ;; label = @8
                    local.get 1
                    local.get 4
                    i32.load
                    i32.store
                    local.get 4
                    i32.const 4
                    i32.add
                    local.set 4
                    local.get 1
                    i32.const 4
                    i32.add
                    local.tee 1
                    local.get 8
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 0
                local.get 12
                i32.store offset=12
                local.get 0
                local.get 8
                i32.store offset=8
                local.get 0
                local.get 5
                i32.store offset=4
                local.get 0
                local.get 9
                i32.store
                local.get 7
                call $free
                local.get 0
                i32.load offset=8
                local.set 1
              end
              local.get 1
              local.get 11
              i32.store
              local.get 0
              local.get 1
              i32.const 4
              i32.add
              i32.store offset=8
              br 4 (;@1;)
            end
            local.get 5
            local.set 1
            local.get 2
            local.set 4
          end
          loop  ;; label = @4
            local.get 1
            local.get 4
            i32.load
            i32.store
            local.get 4
            i32.const 4
            i32.add
            local.set 4
            local.get 1
            i32.const 4
            i32.add
            local.tee 1
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        local.get 12
        i32.store offset=12
        local.get 0
        local.get 8
        i32.store offset=8
        local.get 0
        local.get 5
        i32.store offset=4
        local.get 0
        local.get 9
        i32.store
        local.get 7
        call $free
        local.get 0
        i32.load offset=8
        local.set 1
      end
      local.get 1
      local.get 11
      i32.store
      local.get 0
      local.get 1
      i32.const 4
      i32.add
      i32.store offset=8
    end
    local.get 6
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 4355
  ;; Public source: skia::textlayout::OneLineShaper::clusteredText(skia::textlayout::SkRange<unsigned long>&) | modules/skparagraph/src/OneLineShaper.cpp | match: exact
  (func $fn_4355 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    local.get 1
    i32.load offset=44
    local.tee 12
    i32.load offset=76
    local.tee 8
    local.get 8
    i32.load offset=4
    local.tee 10
    i32.const 3
    i32.shl
    i32.add
    i32.const 20
    i32.add
    local.set 9
    local.get 2
    i64.load align=4
    local.tee 17
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    local.set 6
    local.get 1
    i32.load offset=8
    local.set 7
    local.get 17
    i32.wrap_i64
    local.set 4
    block (result i32)  ;; label = @1
      local.get 12
      i32.load8_u offset=181
      i32.const 1
      i32.and
      local.tee 15
      i32.eqz
      if  ;; label = @2
        local.get 9
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.set 3
        local.get 9
        local.get 6
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.get 7
        i32.add
        br 1 (;@1;)
      end
      local.get 9
      local.get 6
      i32.const 2
      i32.shl
      i32.add
      i32.const 4
      i32.sub
      i32.load
      local.set 3
      local.get 4
      if  ;; label = @2
        local.get 9
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.const 4
        i32.sub
        i32.load
        local.get 7
        i32.add
        br 1 (;@1;)
      end
      local.get 12
      i32.load offset=8
    end
    local.set 5
    local.get 3
    local.get 7
    i32.add
    local.set 3
    local.get 8
    local.get 10
    i32.const 3
    i32.shl
    i32.add
    local.tee 8
    i32.const 16
    i32.add
    local.set 13
    local.get 8
    i32.const 20
    i32.add
    local.set 11
    local.get 1
    i32.load offset=4
    local.set 14
    block  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 3
          local.get 12
          i32.load offset=4
          local.tee 7
          i32.le_u
          br_if 0 (;@3;)
          local.get 3
          local.get 14
          i32.load offset=528
          i32.ge_s
          br_if 2 (;@1;)
          loop  ;; label = @4
            local.get 3
            i32.const 0
            i32.lt_s
            br_if 3 (;@1;)
            local.get 14
            i32.load offset=524
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            i32.load8_u
            i32.const 2
            i32.and
            if  ;; label = @5
              local.get 3
              local.set 7
              br 2 (;@3;)
            end
            local.get 3
            i32.const 1
            i32.sub
            local.tee 3
            local.get 7
            i32.gt_u
            br_if 0 (;@4;)
          end
        end
        block  ;; label = @3
          local.get 5
          local.get 12
          i32.load offset=8
          local.tee 8
          i32.ge_u
          br_if 0 (;@3;)
          local.get 5
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 5
          local.get 14
          i32.load offset=528
          local.tee 3
          local.get 3
          local.get 5
          i32.lt_s
          select
          local.set 3
          loop  ;; label = @4
            local.get 3
            local.get 5
            i32.eq
            br_if 3 (;@1;)
            local.get 14
            i32.load offset=524
            local.get 5
            i32.const 2
            i32.shl
            i32.add
            i32.load8_u
            i32.const 2
            i32.and
            if  ;; label = @5
              local.get 5
              local.set 8
              br 2 (;@3;)
            end
            local.get 5
            i32.const 1
            i32.add
            local.tee 5
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
        end
        block  ;; label = @3
          local.get 15
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 3
            block  ;; label = @5
              local.get 4
              i32.eqz
              br_if 0 (;@5;)
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i32.load offset=8
                  local.tee 9
                  local.get 11
                  local.get 4
                  i32.const 2
                  i32.shl
                  local.tee 5
                  i32.add
                  i32.load
                  i32.add
                  local.get 7
                  i32.gt_u
                  br_if 0 (;@7;)
                  local.get 5
                  local.get 13
                  i32.add
                  i32.load
                  local.get 9
                  i32.add
                  local.get 7
                  i32.ge_u
                  br_if 0 (;@7;)
                  local.get 4
                  local.set 3
                  br 2 (;@5;)
                end
                local.get 2
                local.get 4
                i32.const 1
                i32.sub
                local.tee 4
                i32.store
                local.get 4
                br_if 0 (;@6;)
              end
            end
            local.get 6
            local.get 10
            i32.ge_u
            if  ;; label = @5
              local.get 3
              local.set 4
              br 2 (;@3;)
            end
            local.get 1
            i32.load offset=8
            local.set 4
            loop  ;; label = @5
              local.get 8
              local.get 11
              local.get 6
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.get 4
              i32.add
              i32.le_u
              if  ;; label = @6
                local.get 3
                local.set 4
                br 3 (;@3;)
              end
              local.get 2
              local.get 6
              i32.const 1
              i32.add
              local.tee 6
              i32.store offset=4
              local.get 6
              local.get 10
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 10
            local.set 6
            local.get 3
            local.set 4
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 4
            if  ;; label = @5
              loop  ;; label = @6
                local.get 11
                local.get 4
                i32.const 1
                i32.sub
                local.tee 3
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.get 1
                i32.load offset=8
                i32.add
                local.get 8
                i32.ge_u
                br_if 2 (;@4;)
                local.get 2
                local.get 3
                i32.store
                local.get 3
                local.tee 4
                br_if 0 (;@6;)
              end
            end
            i32.const 0
            local.set 4
          end
          local.get 6
          local.get 10
          i32.ge_u
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=8
          local.set 5
          loop  ;; label = @4
            local.get 7
            local.get 13
            local.get 6
            i32.const 2
            i32.shl
            local.tee 3
            i32.add
            i32.load
            local.get 5
            i32.add
            i32.ge_u
            if  ;; label = @5
              local.get 3
              local.get 11
              i32.add
              i32.load
              local.get 5
              i32.add
              local.get 7
              i32.lt_u
              br_if 2 (;@3;)
            end
            local.get 2
            local.get 6
            i32.const 1
            i32.add
            local.tee 6
            i32.store offset=4
            local.get 6
            local.get 10
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 10
          local.set 6
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            local.get 17
            i32.wrap_i64
            i32.ne
            br_if 0 (;@4;)
            local.get 6
            local.get 17
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            i32.ne
            br_if 0 (;@4;)
            local.get 7
            local.set 3
            local.get 8
            local.set 5
            br 1 (;@3;)
          end
          local.get 2
          i64.load align=4
          local.tee 17
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          local.set 6
          local.get 1
          i32.load offset=8
          local.set 9
          local.get 17
          i32.wrap_i64
          local.set 4
          block (result i32)  ;; label = @4
            local.get 15
            i32.eqz
            if  ;; label = @5
              local.get 11
              local.get 4
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.set 3
              local.get 11
              local.get 6
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.get 9
              i32.add
              br 1 (;@4;)
            end
            local.get 13
            local.get 6
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 3
            local.get 4
            if  ;; label = @5
              local.get 13
              local.get 4
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.get 9
              i32.add
              br 1 (;@4;)
            end
            local.get 12
            i32.load offset=8
          end
          local.set 5
          local.get 3
          local.get 9
          i32.add
          local.tee 3
          local.get 7
          local.get 3
          local.get 7
          i32.lt_u
          select
          local.set 3
          local.get 8
          local.get 5
          local.get 5
          local.get 8
          i32.lt_u
          select
          local.set 5
          local.get 16
          i32.const 1
          i32.add
          local.tee 16
          local.get 10
          i32.le_u
          br_if 1 (;@2;)
        end
      end
      local.get 0
      local.get 5
      i32.store offset=4
      local.get 0
      local.get 3
      i32.store
      return
    end
    unreachable)
  ;; Function 4356
  (func $fn_4356 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 8
    global.set 0
    loop  ;; label = @1
      local.get 1
      i32.const 16
      i32.sub
      local.set 13
      local.get 1
      i32.const 72
      i32.sub
      local.set 14
      local.get 1
      i32.const 48
      i32.sub
      local.set 17
      local.get 1
      i32.const 24
      i32.sub
      local.set 12
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 1
                      local.get 0
                      local.tee 5
                      i32.sub
                      local.tee 11
                      i32.const 24
                      i32.div_s
                      local.tee 9
                      br_table 6 (;@3;) 6 (;@3;) 0 (;@9;) 4 (;@5;) 1 (;@8;) 2 (;@7;) 3 (;@6;)
                    end
                    local.get 1
                    i32.const 16
                    i32.sub
                    local.tee 3
                    i32.load
                    local.get 5
                    i32.load offset=8
                    i32.ge_u
                    br_if 5 (;@3;)
                    local.get 5
                    i32.load offset=4
                    local.set 6
                    local.get 5
                    i32.load
                    local.set 9
                    local.get 5
                    i64.const 0
                    i64.store align=4
                    local.get 8
                    local.get 5
                    v128.load offset=8 align=4
                    v128.store offset=16 align=8
                    local.get 1
                    i32.const 20
                    i32.sub
                    local.tee 2
                    i32.load
                    local.set 4
                    local.get 1
                    i32.const 24
                    i32.sub
                    local.tee 1
                    i32.load
                    local.set 0
                    local.get 1
                    i32.const 0
                    i32.store
                    local.get 2
                    i32.const 0
                    i32.store
                    local.get 5
                    local.get 0
                    i32.store
                    local.get 5
                    i32.load offset=4
                    local.set 0
                    local.get 5
                    local.get 4
                    i32.store offset=4
                    block  ;; label = @9
                      local.get 0
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      br_if 0 (;@9;)
                      local.get 0
                      local.get 0
                      i32.load
                      i32.load offset=8
                      call_indirect (type 0)
                      block  ;; label = @10
                        local.get 0
                        i32.load offset=8
                        local.tee 4
                        if  ;; label = @11
                          local.get 0
                          local.get 4
                          i32.const 1
                          i32.sub
                          i32.store offset=8
                          local.get 4
                          br_if 1 (;@10;)
                        end
                        local.get 0
                        local.get 0
                        i32.load
                        i32.load offset=16
                        call_indirect (type 0)
                      end
                    end
                    local.get 5
                    local.get 3
                    v128.load align=4
                    v128.store offset=8 align=4
                    local.get 1
                    local.get 9
                    i32.store
                    local.get 2
                    i32.load
                    local.set 0
                    local.get 2
                    local.get 6
                    i32.store
                    block  ;; label = @9
                      local.get 0
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      br_if 0 (;@9;)
                      local.get 0
                      local.get 0
                      i32.load
                      i32.load offset=8
                      call_indirect (type 0)
                      block  ;; label = @10
                        local.get 0
                        i32.load offset=8
                        local.tee 1
                        if  ;; label = @11
                          local.get 0
                          local.get 1
                          i32.const 1
                          i32.sub
                          i32.store offset=8
                          local.get 1
                          br_if 1 (;@10;)
                        end
                        local.get 0
                        local.get 0
                        i32.load
                        i32.load offset=16
                        call_indirect (type 0)
                      end
                    end
                    local.get 3
                    local.get 8
                    v128.load offset=16 align=8
                    v128.store align=4
                    br 5 (;@3;)
                  end
                  local.get 5
                  local.get 5
                  i32.const 24
                  i32.add
                  local.get 5
                  i32.const 48
                  i32.add
                  local.get 1
                  i32.const 24
                  i32.sub
                  call $fn_2996
                  br 4 (;@3;)
                end
                local.get 5
                local.get 5
                i32.const 24
                i32.add
                local.get 5
                i32.const 48
                i32.add
                local.get 5
                i32.const 72
                i32.add
                local.get 1
                i32.const 24
                i32.sub
                call $fn_4353
                br 3 (;@3;)
              end
              local.get 11
              i32.const 575
              i32.le_s
              if  ;; label = @6
                local.get 1
                local.get 5
                i32.eq
                local.get 5
                i32.const 24
                i32.add
                local.tee 0
                local.get 1
                i32.eq
                i32.or
                local.set 2
                local.get 3
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 2
                  br_if 4 (;@3;)
                  local.get 5
                  local.set 4
                  loop  ;; label = @8
                    local.get 4
                    i32.load offset=32
                    local.tee 9
                    local.get 4
                    i32.load offset=8
                    i32.lt_u
                    if  ;; label = @9
                      local.get 4
                      i32.load offset=28
                      local.set 11
                      local.get 0
                      i32.load
                      local.set 7
                      local.get 0
                      i32.const 0
                      i32.store
                      local.get 4
                      i32.const 0
                      i32.store offset=28
                      local.get 8
                      local.get 4
                      i32.load offset=44
                      i32.store offset=24
                      local.get 8
                      local.get 4
                      i64.load offset=36 align=4
                      i64.store offset=16
                      local.get 0
                      local.set 6
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 4
                          local.tee 2
                          i64.load align=4
                          local.set 21
                          local.get 4
                          i64.const 0
                          i64.store align=4
                          local.get 6
                          i32.load offset=4
                          local.set 3
                          local.get 6
                          local.get 21
                          i64.store align=4
                          block  ;; label = @12
                            local.get 3
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 3
                            i32.const -1
                            i32.atomic.rmw.add offset=4
                            br_if 0 (;@12;)
                            local.get 3
                            local.get 3
                            i32.load
                            i32.load offset=8
                            call_indirect (type 0)
                            block  ;; label = @13
                              local.get 3
                              i32.load offset=8
                              local.tee 4
                              if  ;; label = @14
                                local.get 3
                                local.get 4
                                i32.const 1
                                i32.sub
                                i32.store offset=8
                                local.get 4
                                br_if 1 (;@13;)
                              end
                              local.get 3
                              local.get 3
                              i32.load
                              i32.load offset=16
                              call_indirect (type 0)
                            end
                          end
                          local.get 6
                          local.get 2
                          v128.load offset=8 align=4
                          v128.store offset=8 align=4
                          local.get 2
                          local.get 5
                          i32.eq
                          if  ;; label = @12
                            local.get 5
                            local.set 6
                            br 1 (;@11;)
                          end
                          local.get 2
                          i32.const 24
                          i32.sub
                          local.set 4
                          local.get 9
                          local.get 2
                          local.tee 6
                          i32.const 16
                          i32.sub
                          i32.load
                          i32.lt_u
                          br_if 1 (;@10;)
                        end
                      end
                      local.get 6
                      local.get 7
                      i32.store
                      local.get 6
                      i32.load offset=4
                      local.set 3
                      local.get 6
                      local.get 11
                      i32.store offset=4
                      block  ;; label = @10
                        local.get 3
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 3
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        br_if 0 (;@10;)
                        local.get 3
                        local.get 3
                        i32.load
                        i32.load offset=8
                        call_indirect (type 0)
                        block  ;; label = @11
                          local.get 3
                          i32.load offset=8
                          local.tee 4
                          if  ;; label = @12
                            local.get 3
                            local.get 4
                            i32.const 1
                            i32.sub
                            i32.store offset=8
                            local.get 4
                            br_if 1 (;@11;)
                          end
                          local.get 3
                          local.get 3
                          i32.load
                          i32.load offset=16
                          call_indirect (type 0)
                        end
                      end
                      local.get 2
                      local.get 9
                      i32.store offset=8
                      local.get 6
                      local.get 8
                      i32.load offset=24
                      i32.store offset=20
                      local.get 6
                      local.get 8
                      i64.load offset=16
                      i64.store offset=12 align=4
                    end
                    local.get 0
                    local.tee 4
                    i32.const 24
                    i32.add
                    local.tee 0
                    local.get 1
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  br 4 (;@3;)
                end
                local.get 2
                br_if 3 (;@3;)
                loop  ;; label = @7
                  local.get 0
                  local.get 5
                  i32.load offset=32
                  local.tee 6
                  local.get 5
                  i32.load offset=8
                  i32.lt_u
                  if  ;; label = @8
                    local.get 5
                    i32.load offset=28
                    local.set 9
                    local.get 0
                    i32.load
                    local.set 11
                    local.get 0
                    i32.const 0
                    i32.store
                    local.get 5
                    i32.const 0
                    i32.store offset=28
                    local.get 8
                    local.get 5
                    i32.load offset=44
                    i32.store offset=24
                    local.get 8
                    local.get 5
                    i64.load offset=36 align=4
                    i64.store offset=16
                    loop  ;; label = @9
                      local.get 0
                      local.set 4
                      local.get 5
                      local.tee 0
                      i64.load align=4
                      local.set 21
                      local.get 0
                      i64.const 0
                      i64.store align=4
                      local.get 4
                      i32.load offset=4
                      local.set 3
                      local.get 4
                      local.get 21
                      i64.store align=4
                      block  ;; label = @10
                        local.get 3
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 3
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        br_if 0 (;@10;)
                        local.get 3
                        local.get 3
                        i32.load
                        i32.load offset=8
                        call_indirect (type 0)
                        block  ;; label = @11
                          local.get 3
                          i32.load offset=8
                          local.tee 5
                          if  ;; label = @12
                            local.get 3
                            local.get 5
                            i32.const 1
                            i32.sub
                            i32.store offset=8
                            local.get 5
                            br_if 1 (;@11;)
                          end
                          local.get 3
                          local.get 3
                          i32.load
                          i32.load offset=16
                          call_indirect (type 0)
                        end
                      end
                      local.get 4
                      local.get 0
                      v128.load offset=8 align=4
                      v128.store offset=8 align=4
                      local.get 0
                      i32.const 24
                      i32.sub
                      local.set 5
                      local.get 6
                      local.get 0
                      i32.const 16
                      i32.sub
                      i32.load
                      i32.lt_u
                      br_if 0 (;@9;)
                    end
                    local.get 0
                    local.get 11
                    i32.store
                    local.get 0
                    i32.load offset=4
                    local.set 3
                    local.get 0
                    local.get 9
                    i32.store offset=4
                    block  ;; label = @9
                      local.get 3
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 3
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      br_if 0 (;@9;)
                      local.get 3
                      local.get 3
                      i32.load
                      i32.load offset=8
                      call_indirect (type 0)
                      block  ;; label = @10
                        local.get 3
                        i32.load offset=8
                        local.tee 4
                        if  ;; label = @11
                          local.get 3
                          local.get 4
                          i32.const 1
                          i32.sub
                          i32.store offset=8
                          local.get 4
                          br_if 1 (;@10;)
                        end
                        local.get 3
                        local.get 3
                        i32.load
                        i32.load offset=16
                        call_indirect (type 0)
                      end
                    end
                    local.get 0
                    local.get 6
                    i32.store offset=8
                    local.get 0
                    local.get 8
                    i64.load offset=16
                    i64.store offset=12 align=4
                    local.get 0
                    local.get 8
                    i32.load offset=24
                    i32.store offset=20
                  end
                  local.tee 5
                  i32.const 24
                  i32.add
                  local.tee 0
                  local.get 1
                  i32.ne
                  br_if 0 (;@7;)
                end
                br 3 (;@3;)
              end
              local.get 2
              i32.eqz
              if  ;; label = @6
                local.get 1
                local.get 5
                i32.eq
                br_if 3 (;@3;)
                local.get 9
                i32.const 2
                i32.sub
                i32.const 1
                i32.shr_u
                local.tee 7
                local.set 0
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 7
                    local.get 0
                    local.tee 3
                    i32.lt_s
                    br_if 0 (;@8;)
                    local.get 5
                    local.get 0
                    i32.const 1
                    i32.shl
                    local.tee 2
                    i32.const 1
                    i32.or
                    local.tee 4
                    i32.const 24
                    i32.mul
                    i32.add
                    local.set 0
                    local.get 9
                    local.get 2
                    i32.const 2
                    i32.add
                    local.tee 2
                    i32.gt_s
                    if  ;; label = @9
                      local.get 2
                      local.get 4
                      local.get 0
                      i32.load offset=8
                      local.get 0
                      i32.load offset=32
                      i32.lt_u
                      local.tee 2
                      select
                      local.set 4
                      local.get 0
                      i32.const 24
                      i32.const 0
                      local.get 2
                      select
                      i32.add
                      local.set 0
                    end
                    local.get 5
                    local.get 3
                    i32.const 24
                    i32.mul
                    i32.add
                    local.tee 6
                    i32.load offset=8
                    local.tee 10
                    local.get 0
                    i32.load offset=8
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 6
                    i32.load offset=4
                    local.set 13
                    local.get 6
                    i32.load
                    local.set 14
                    local.get 6
                    i64.const 0
                    i64.store align=4
                    local.get 8
                    local.get 6
                    i32.load offset=20
                    i32.store offset=24
                    local.get 8
                    local.get 6
                    i64.load offset=12 align=4
                    i64.store offset=16
                    loop  ;; label = @9
                      local.get 0
                      local.tee 2
                      i64.load align=4
                      local.set 21
                      local.get 0
                      i64.const 0
                      i64.store align=4
                      local.get 6
                      i32.load offset=4
                      local.set 0
                      local.get 6
                      local.get 21
                      i64.store align=4
                      block  ;; label = @10
                        local.get 0
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        br_if 0 (;@10;)
                        local.get 0
                        local.get 0
                        i32.load
                        i32.load offset=8
                        call_indirect (type 0)
                        block  ;; label = @11
                          local.get 0
                          i32.load offset=8
                          local.tee 12
                          if  ;; label = @12
                            local.get 0
                            local.get 12
                            i32.const 1
                            i32.sub
                            i32.store offset=8
                            local.get 12
                            br_if 1 (;@11;)
                          end
                          local.get 0
                          local.get 0
                          i32.load
                          i32.load offset=16
                          call_indirect (type 0)
                        end
                      end
                      local.get 6
                      local.get 2
                      v128.load offset=8 align=4
                      v128.store offset=8 align=4
                      local.get 4
                      local.get 7
                      i32.le_s
                      if  ;; label = @10
                        local.get 5
                        local.get 4
                        i32.const 1
                        i32.shl
                        local.tee 6
                        i32.const 1
                        i32.or
                        local.tee 4
                        i32.const 24
                        i32.mul
                        i32.add
                        local.set 0
                        local.get 9
                        local.get 6
                        i32.const 2
                        i32.add
                        local.tee 6
                        i32.gt_s
                        if  ;; label = @11
                          local.get 6
                          local.get 4
                          local.get 0
                          i32.load offset=8
                          local.get 0
                          i32.load offset=32
                          i32.lt_u
                          local.tee 6
                          select
                          local.set 4
                          local.get 0
                          i32.const 24
                          i32.const 0
                          local.get 6
                          select
                          i32.add
                          local.set 0
                        end
                        local.get 2
                        local.set 6
                        local.get 0
                        i32.load offset=8
                        local.get 10
                        i32.ge_u
                        br_if 1 (;@9;)
                      end
                    end
                    local.get 2
                    local.get 14
                    i32.store
                    local.get 2
                    i32.load offset=4
                    local.set 0
                    local.get 2
                    local.get 13
                    i32.store offset=4
                    block  ;; label = @9
                      local.get 0
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      br_if 0 (;@9;)
                      local.get 0
                      local.get 0
                      i32.load
                      i32.load offset=8
                      call_indirect (type 0)
                      block  ;; label = @10
                        local.get 0
                        i32.load offset=8
                        local.tee 4
                        if  ;; label = @11
                          local.get 0
                          local.get 4
                          i32.const 1
                          i32.sub
                          i32.store offset=8
                          local.get 4
                          br_if 1 (;@10;)
                        end
                        local.get 0
                        local.get 0
                        i32.load
                        i32.load offset=16
                        call_indirect (type 0)
                      end
                    end
                    local.get 2
                    local.get 10
                    i32.store offset=8
                    local.get 2
                    local.get 8
                    i64.load offset=16
                    i64.store offset=12 align=4
                    local.get 2
                    local.get 8
                    i32.load offset=24
                    i32.store offset=20
                  end
                  local.get 3
                  i32.const 1
                  i32.sub
                  local.set 0
                  local.get 3
                  br_if 0 (;@7;)
                end
                local.get 11
                i32.const 24
                i32.div_u
                local.set 0
                loop  ;; label = @7
                  local.get 1
                  local.set 3
                  local.get 5
                  i32.load offset=4
                  local.set 11
                  local.get 5
                  i32.load
                  local.set 7
                  local.get 5
                  i64.const 0
                  i64.store align=4
                  local.get 8
                  local.get 5
                  v128.load offset=8 align=4
                  v128.store offset=16 align=8
                  local.get 0
                  local.tee 9
                  i32.const 2
                  i32.sub
                  i32.const 1
                  i32.shr_u
                  local.set 10
                  local.get 5
                  local.set 0
                  i32.const 0
                  local.set 6
                  loop  ;; label = @8
                    local.get 6
                    i32.const 1
                    i32.shl
                    local.tee 12
                    i32.const 1
                    i32.or
                    local.set 1
                    local.get 0
                    local.tee 2
                    local.get 6
                    i32.const 24
                    i32.mul
                    i32.add
                    local.tee 4
                    i32.const 24
                    i32.add
                    local.set 0
                    block  ;; label = @9
                      local.get 9
                      local.get 12
                      i32.const 2
                      i32.add
                      local.tee 6
                      i32.le_s
                      if  ;; label = @10
                        local.get 1
                        local.set 6
                        br 1 (;@9;)
                      end
                      local.get 6
                      local.get 1
                      local.get 4
                      i32.load offset=32
                      local.get 4
                      i32.load offset=56
                      i32.lt_u
                      local.tee 1
                      select
                      local.set 6
                      local.get 4
                      i32.const 48
                      i32.add
                      local.get 0
                      local.get 1
                      select
                      local.set 0
                    end
                    local.get 0
                    i64.load align=4
                    local.set 21
                    local.get 0
                    i64.const 0
                    i64.store align=4
                    local.get 2
                    i32.load offset=4
                    local.set 1
                    local.get 2
                    local.get 21
                    i64.store align=4
                    block  ;; label = @9
                      local.get 1
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 1
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      br_if 0 (;@9;)
                      local.get 1
                      local.get 1
                      i32.load
                      i32.load offset=8
                      call_indirect (type 0)
                      block  ;; label = @10
                        local.get 1
                        i32.load offset=8
                        local.tee 4
                        if  ;; label = @11
                          local.get 1
                          local.get 4
                          i32.const 1
                          i32.sub
                          i32.store offset=8
                          local.get 4
                          br_if 1 (;@10;)
                        end
                        local.get 1
                        local.get 1
                        i32.load
                        i32.load offset=16
                        call_indirect (type 0)
                      end
                    end
                    local.get 2
                    local.get 0
                    v128.load offset=8 align=4
                    v128.store offset=8 align=4
                    local.get 6
                    local.get 10
                    i32.le_s
                    br_if 0 (;@8;)
                  end
                  block  ;; label = @8
                    local.get 3
                    i32.const 24
                    i32.sub
                    local.tee 1
                    local.get 0
                    i32.eq
                    if  ;; label = @9
                      local.get 0
                      local.get 7
                      i32.store
                      local.get 0
                      i32.load offset=4
                      local.set 2
                      local.get 0
                      local.get 11
                      i32.store offset=4
                      block  ;; label = @10
                        local.get 2
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 2
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        br_if 0 (;@10;)
                        local.get 2
                        local.get 2
                        i32.load
                        i32.load offset=8
                        call_indirect (type 0)
                        block  ;; label = @11
                          local.get 2
                          i32.load offset=8
                          local.tee 3
                          if  ;; label = @12
                            local.get 2
                            local.get 3
                            i32.const 1
                            i32.sub
                            i32.store offset=8
                            local.get 3
                            br_if 1 (;@11;)
                          end
                          local.get 2
                          local.get 2
                          i32.load
                          i32.load offset=16
                          call_indirect (type 0)
                        end
                      end
                      local.get 0
                      local.get 8
                      v128.load offset=16 align=8
                      v128.store offset=8 align=4
                      br 1 (;@8;)
                    end
                    local.get 3
                    i32.const 20
                    i32.sub
                    local.tee 4
                    i32.load
                    local.set 6
                    local.get 1
                    i32.load
                    local.set 2
                    local.get 1
                    i32.const 0
                    i32.store
                    local.get 4
                    i32.const 0
                    i32.store
                    local.get 0
                    local.get 2
                    i32.store
                    local.get 0
                    i32.load offset=4
                    local.set 2
                    local.get 0
                    local.get 6
                    i32.store offset=4
                    block  ;; label = @9
                      local.get 2
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      br_if 0 (;@9;)
                      local.get 2
                      local.get 2
                      i32.load
                      i32.load offset=8
                      call_indirect (type 0)
                      block  ;; label = @10
                        local.get 2
                        i32.load offset=8
                        local.tee 6
                        if  ;; label = @11
                          local.get 2
                          local.get 6
                          i32.const 1
                          i32.sub
                          i32.store offset=8
                          local.get 6
                          br_if 1 (;@10;)
                        end
                        local.get 2
                        local.get 2
                        i32.load
                        i32.load offset=16
                        call_indirect (type 0)
                      end
                    end
                    local.get 0
                    local.get 3
                    i32.const 16
                    i32.sub
                    local.tee 6
                    v128.load align=4
                    v128.store offset=8 align=4
                    local.get 1
                    local.get 7
                    i32.store
                    local.get 4
                    i32.load
                    local.set 2
                    local.get 4
                    local.get 11
                    i32.store
                    block  ;; label = @9
                      local.get 2
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      br_if 0 (;@9;)
                      local.get 2
                      local.get 2
                      i32.load
                      i32.load offset=8
                      call_indirect (type 0)
                      block  ;; label = @10
                        local.get 2
                        i32.load offset=8
                        local.tee 3
                        if  ;; label = @11
                          local.get 2
                          local.get 3
                          i32.const 1
                          i32.sub
                          i32.store offset=8
                          local.get 3
                          br_if 1 (;@10;)
                        end
                        local.get 2
                        local.get 2
                        i32.load
                        i32.load offset=16
                        call_indirect (type 0)
                      end
                    end
                    local.get 6
                    local.get 8
                    v128.load offset=16 align=8
                    v128.store align=4
                    local.get 0
                    i32.const 24
                    i32.add
                    local.get 5
                    i32.sub
                    local.tee 2
                    i32.const 25
                    i32.lt_s
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load offset=8
                    local.tee 11
                    local.get 5
                    local.get 2
                    i32.const 24
                    i32.div_u
                    i32.const 2
                    i32.sub
                    i32.const 1
                    i32.shr_u
                    local.tee 6
                    i32.const 24
                    i32.mul
                    i32.add
                    local.tee 4
                    i32.load offset=8
                    i32.le_u
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load offset=4
                    local.set 7
                    local.get 0
                    i32.load
                    local.set 10
                    local.get 0
                    i64.const 0
                    i64.store align=4
                    local.get 8
                    local.get 0
                    i32.load offset=20
                    i32.store offset=8
                    local.get 8
                    local.get 0
                    i64.load offset=12 align=4
                    i64.store
                    loop  ;; label = @9
                      local.get 4
                      local.tee 2
                      i64.load align=4
                      local.set 21
                      local.get 4
                      i64.const 0
                      i64.store align=4
                      local.get 0
                      i32.load offset=4
                      local.set 3
                      local.get 0
                      local.get 21
                      i64.store align=4
                      block  ;; label = @10
                        local.get 3
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 3
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        br_if 0 (;@10;)
                        local.get 3
                        local.get 3
                        i32.load
                        i32.load offset=8
                        call_indirect (type 0)
                        block  ;; label = @11
                          local.get 3
                          i32.load offset=8
                          local.tee 4
                          if  ;; label = @12
                            local.get 3
                            local.get 4
                            i32.const 1
                            i32.sub
                            i32.store offset=8
                            local.get 4
                            br_if 1 (;@11;)
                          end
                          local.get 3
                          local.get 3
                          i32.load
                          i32.load offset=16
                          call_indirect (type 0)
                        end
                      end
                      local.get 0
                      local.get 2
                      v128.load offset=8 align=4
                      v128.store offset=8 align=4
                      local.get 6
                      if  ;; label = @10
                        local.get 2
                        local.set 0
                        local.get 5
                        local.get 6
                        i32.const 1
                        i32.sub
                        i32.const 1
                        i32.shr_u
                        local.tee 6
                        i32.const 24
                        i32.mul
                        i32.add
                        local.tee 4
                        i32.load offset=8
                        local.get 11
                        i32.lt_u
                        br_if 1 (;@9;)
                      end
                    end
                    local.get 2
                    local.get 10
                    i32.store
                    local.get 2
                    i32.load offset=4
                    local.set 0
                    local.get 2
                    local.get 7
                    i32.store offset=4
                    block  ;; label = @9
                      local.get 0
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      br_if 0 (;@9;)
                      local.get 0
                      local.get 0
                      i32.load
                      i32.load offset=8
                      call_indirect (type 0)
                      block  ;; label = @10
                        local.get 0
                        i32.load offset=8
                        local.tee 3
                        if  ;; label = @11
                          local.get 0
                          local.get 3
                          i32.const 1
                          i32.sub
                          i32.store offset=8
                          local.get 3
                          br_if 1 (;@10;)
                        end
                        local.get 0
                        local.get 0
                        i32.load
                        i32.load offset=16
                        call_indirect (type 0)
                      end
                    end
                    local.get 2
                    local.get 11
                    i32.store offset=8
                    local.get 2
                    local.get 8
                    i64.load
                    i64.store offset=12 align=4
                    local.get 2
                    local.get 8
                    i32.load offset=8
                    i32.store offset=20
                  end
                  local.get 9
                  i32.const 1
                  i32.sub
                  local.set 0
                  local.get 9
                  i32.const 2
                  i32.gt_s
                  br_if 0 (;@7;)
                end
                br 3 (;@3;)
              end
              local.get 5
              local.get 9
              i32.const 1
              i32.shr_u
              i32.const 24
              i32.mul
              i32.add
              local.set 4
              block  ;; label = @6
                local.get 11
                i32.const 3073
                i32.ge_u
                if  ;; label = @7
                  local.get 5
                  local.get 4
                  local.get 12
                  call $fn_1181
                  local.get 5
                  i32.const 24
                  i32.add
                  local.get 4
                  i32.const 24
                  i32.sub
                  local.tee 0
                  local.get 17
                  call $fn_1181
                  local.get 5
                  i32.const 48
                  i32.add
                  local.get 4
                  i32.const 24
                  i32.add
                  local.tee 6
                  local.get 14
                  call $fn_1181
                  local.get 0
                  local.get 4
                  local.get 6
                  call $fn_1181
                  local.get 5
                  i32.load offset=4
                  local.set 9
                  local.get 5
                  i32.load
                  local.set 11
                  local.get 5
                  i64.const 0
                  i64.store align=4
                  local.get 8
                  local.get 5
                  v128.load offset=8 align=4
                  v128.store offset=16 align=8
                  local.get 4
                  i64.load align=4
                  local.set 21
                  local.get 4
                  i64.const 0
                  i64.store align=4
                  local.get 5
                  i32.load offset=4
                  local.set 0
                  local.get 5
                  local.get 21
                  i64.store align=4
                  block  ;; label = @8
                    local.get 0
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 0
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                    block  ;; label = @9
                      local.get 0
                      i32.load offset=8
                      local.tee 6
                      if  ;; label = @10
                        local.get 0
                        local.get 6
                        i32.const 1
                        i32.sub
                        i32.store offset=8
                        local.get 6
                        br_if 1 (;@9;)
                      end
                      local.get 0
                      local.get 0
                      i32.load
                      i32.load offset=16
                      call_indirect (type 0)
                    end
                  end
                  local.get 5
                  local.get 4
                  v128.load offset=8 align=4
                  v128.store offset=8 align=4
                  local.get 4
                  local.get 11
                  i32.store
                  local.get 4
                  i32.load offset=4
                  local.set 0
                  local.get 4
                  local.get 9
                  i32.store offset=4
                  block  ;; label = @8
                    local.get 0
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 0
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                    block  ;; label = @9
                      local.get 0
                      i32.load offset=8
                      local.tee 6
                      if  ;; label = @10
                        local.get 0
                        local.get 6
                        i32.const 1
                        i32.sub
                        i32.store offset=8
                        local.get 6
                        br_if 1 (;@9;)
                      end
                      local.get 0
                      local.get 0
                      i32.load
                      i32.load offset=16
                      call_indirect (type 0)
                    end
                  end
                  local.get 4
                  local.get 8
                  v128.load offset=16 align=8
                  v128.store offset=8 align=4
                  br 1 (;@6;)
                end
                local.get 4
                local.get 5
                local.get 12
                call $fn_1181
              end
              local.get 2
              i32.const 1
              i32.sub
              local.set 2
              local.get 3
              i32.const 1
              i32.and
              local.tee 15
              if  ;; label = @6
                local.get 5
                i32.load offset=8
                local.set 6
                br 2 (;@4;)
              end
              local.get 5
              i32.load offset=8
              local.tee 6
              local.get 5
              i32.const 16
              i32.sub
              i32.load
              i32.gt_u
              br_if 1 (;@4;)
              local.get 5
              i32.load offset=4
              local.set 11
              local.get 5
              i32.load
              local.set 7
              local.get 5
              i64.const 0
              i64.store align=4
              local.get 8
              local.get 5
              i32.load offset=20
              i32.store offset=8
              local.get 8
              local.get 5
              i64.load offset=12 align=4
              i64.store
              local.get 5
              local.set 4
              block  ;; label = @6
                local.get 13
                i32.load
                local.get 6
                i32.gt_u
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 4
                    local.tee 3
                    i32.const 24
                    i32.add
                    local.tee 0
                    local.set 4
                    local.get 6
                    local.get 3
                    i32.load offset=32
                    i32.ge_u
                    br_if 0 (;@8;)
                    br 2 (;@6;)
                  end
                  unreachable
                end
                loop  ;; label = @7
                  local.get 4
                  i32.const 24
                  i32.add
                  local.tee 0
                  local.get 1
                  i32.ge_u
                  br_if 1 (;@6;)
                  local.get 4
                  local.set 3
                  local.get 0
                  local.set 4
                  local.get 6
                  local.get 3
                  i32.load offset=32
                  i32.ge_u
                  br_if 0 (;@7;)
                end
              end
              local.get 1
              local.tee 4
              local.get 0
              i32.gt_u
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 4
                  i32.const 16
                  i32.sub
                  local.set 3
                  local.get 4
                  i32.const 24
                  i32.sub
                  local.set 4
                  local.get 6
                  local.get 3
                  i32.load
                  i32.lt_u
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              local.get 4
              i32.lt_u
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 0
                  i32.load offset=4
                  local.set 10
                  local.get 0
                  i32.load
                  local.set 15
                  local.get 0
                  i64.const 0
                  i64.store align=4
                  local.get 8
                  local.get 0
                  v128.load offset=8 align=4
                  v128.store offset=16 align=8
                  local.get 4
                  i64.load align=4
                  local.set 21
                  local.get 4
                  i64.const 0
                  i64.store align=4
                  local.get 0
                  i32.load offset=4
                  local.set 3
                  local.get 0
                  local.get 21
                  i64.store align=4
                  block  ;; label = @8
                    local.get 3
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 3
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    br_if 0 (;@8;)
                    local.get 3
                    local.get 3
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                    block  ;; label = @9
                      local.get 3
                      i32.load offset=8
                      local.tee 9
                      if  ;; label = @10
                        local.get 3
                        local.get 9
                        i32.const 1
                        i32.sub
                        i32.store offset=8
                        local.get 9
                        br_if 1 (;@9;)
                      end
                      local.get 3
                      local.get 3
                      i32.load
                      i32.load offset=16
                      call_indirect (type 0)
                    end
                  end
                  local.get 0
                  local.get 4
                  v128.load offset=8 align=4
                  v128.store offset=8 align=4
                  local.get 4
                  local.get 15
                  i32.store
                  local.get 4
                  i32.load offset=4
                  local.set 3
                  local.get 4
                  local.get 10
                  i32.store offset=4
                  block  ;; label = @8
                    local.get 3
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 3
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    br_if 0 (;@8;)
                    local.get 3
                    local.get 3
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                    block  ;; label = @9
                      local.get 3
                      i32.load offset=8
                      local.tee 9
                      if  ;; label = @10
                        local.get 3
                        local.get 9
                        i32.const 1
                        i32.sub
                        i32.store offset=8
                        local.get 9
                        br_if 1 (;@9;)
                      end
                      local.get 3
                      local.get 3
                      i32.load
                      i32.load offset=16
                      call_indirect (type 0)
                    end
                  end
                  local.get 4
                  local.get 8
                  v128.load offset=16 align=8
                  v128.store offset=8 align=4
                  loop  ;; label = @8
                    local.get 0
                    local.tee 3
                    i32.const 24
                    i32.add
                    local.tee 9
                    local.set 0
                    local.get 6
                    local.get 3
                    i32.load offset=32
                    i32.ge_u
                    br_if 0 (;@8;)
                  end
                  local.get 4
                  local.set 0
                  loop  ;; label = @8
                    local.get 0
                    i32.const 16
                    i32.sub
                    local.set 3
                    local.get 0
                    i32.const 24
                    i32.sub
                    local.tee 4
                    local.set 0
                    local.get 6
                    local.get 3
                    i32.load
                    i32.lt_u
                    br_if 0 (;@8;)
                  end
                  local.get 9
                  local.tee 0
                  local.get 4
                  i32.lt_u
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              i32.const 24
              i32.sub
              local.tee 4
              local.get 5
              i32.ne
              if  ;; label = @6
                local.get 0
                i32.const 20
                i32.sub
                local.tee 3
                i32.load
                local.set 9
                local.get 4
                i32.load
                local.set 10
                local.get 4
                i32.const 0
                i32.store
                local.get 3
                i32.const 0
                i32.store
                local.get 5
                local.get 10
                i32.store
                local.get 5
                i32.load offset=4
                local.set 3
                local.get 5
                local.get 9
                i32.store offset=4
                block  ;; label = @7
                  local.get 3
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  br_if 0 (;@7;)
                  local.get 3
                  local.get 3
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                  block  ;; label = @8
                    local.get 3
                    i32.load offset=8
                    local.tee 9
                    if  ;; label = @9
                      local.get 3
                      local.get 9
                      i32.const 1
                      i32.sub
                      i32.store offset=8
                      local.get 9
                      br_if 1 (;@8;)
                    end
                    local.get 3
                    local.get 3
                    i32.load
                    i32.load offset=16
                    call_indirect (type 0)
                  end
                end
                local.get 5
                local.get 0
                i32.const 16
                i32.sub
                v128.load align=4
                v128.store offset=8 align=4
              end
              local.get 4
              local.get 7
              i32.store
              local.get 0
              i32.const 20
              i32.sub
              local.tee 4
              i32.load
              local.set 3
              local.get 4
              local.get 11
              i32.store
              block  ;; label = @6
                local.get 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.const -1
                i32.atomic.rmw.add offset=4
                br_if 0 (;@6;)
                local.get 3
                local.get 3
                i32.load
                i32.load offset=8
                call_indirect (type 0)
                block  ;; label = @7
                  local.get 3
                  i32.load offset=8
                  local.tee 4
                  if  ;; label = @8
                    local.get 3
                    local.get 4
                    i32.const 1
                    i32.sub
                    i32.store offset=8
                    local.get 4
                    br_if 1 (;@7;)
                  end
                  local.get 3
                  local.get 3
                  i32.load
                  i32.load offset=16
                  call_indirect (type 0)
                end
              end
              local.get 0
              i32.const 16
              i32.sub
              local.get 6
              i32.store
              local.get 0
              i32.const 12
              i32.sub
              local.tee 3
              local.get 8
              i64.load
              i64.store align=4
              local.get 3
              local.get 8
              i32.load offset=8
              i32.store offset=8
              i32.const 0
              local.set 3
              br 3 (;@2;)
            end
            local.get 5
            local.get 5
            i32.const 24
            i32.add
            local.get 1
            i32.const 24
            i32.sub
            call $fn_1181
            br 1 (;@3;)
          end
          local.get 5
          i32.load offset=4
          local.set 18
          local.get 5
          i32.load
          local.set 19
          local.get 5
          i64.const 0
          i64.store align=4
          local.get 8
          local.get 5
          i32.load offset=20
          i32.store offset=8
          local.get 8
          local.get 5
          i64.load offset=12 align=4
          i64.store
          local.get 5
          local.set 9
          loop  ;; label = @4
            local.get 9
            local.tee 0
            i32.const 24
            i32.add
            local.set 9
            local.get 0
            i32.load offset=32
            local.get 6
            i32.lt_u
            br_if 0 (;@4;)
          end
          local.get 1
          local.set 4
          block  ;; label = @4
            local.get 0
            local.get 5
            i32.eq
            if  ;; label = @5
              loop  ;; label = @6
                local.get 4
                local.get 9
                i32.le_u
                if  ;; label = @7
                  local.get 4
                  local.set 11
                  br 3 (;@4;)
                end
                local.get 4
                i32.const 16
                i32.sub
                local.get 4
                i32.const 24
                i32.sub
                local.tee 11
                local.set 4
                i32.load
                local.get 6
                i32.ge_u
                br_if 0 (;@6;)
                br 2 (;@4;)
              end
              unreachable
            end
            loop  ;; label = @5
              local.get 4
              i32.const 16
              i32.sub
              local.get 4
              i32.const 24
              i32.sub
              local.tee 11
              local.set 4
              i32.load
              local.get 6
              i32.ge_u
              br_if 0 (;@5;)
            end
          end
          local.get 9
          local.tee 0
          local.get 11
          local.tee 4
          i32.lt_u
          if  ;; label = @4
            loop  ;; label = @5
              local.get 0
              i32.load offset=4
              local.set 16
              local.get 0
              i32.load
              local.set 20
              local.get 0
              i64.const 0
              i64.store align=4
              local.get 8
              local.get 0
              v128.load offset=8 align=4
              v128.store offset=16 align=8
              local.get 4
              i64.load align=4
              local.set 21
              local.get 4
              i64.const 0
              i64.store align=4
              local.get 0
              i32.load offset=4
              local.set 7
              local.get 0
              local.get 21
              i64.store align=4
              block  ;; label = @6
                local.get 7
                i32.eqz
                br_if 0 (;@6;)
                local.get 7
                i32.const -1
                i32.atomic.rmw.add offset=4
                br_if 0 (;@6;)
                local.get 7
                local.get 7
                i32.load
                i32.load offset=8
                call_indirect (type 0)
                block  ;; label = @7
                  local.get 7
                  i32.load offset=8
                  local.tee 10
                  if  ;; label = @8
                    local.get 7
                    local.get 10
                    i32.const 1
                    i32.sub
                    i32.store offset=8
                    local.get 10
                    br_if 1 (;@7;)
                  end
                  local.get 7
                  local.get 7
                  i32.load
                  i32.load offset=16
                  call_indirect (type 0)
                end
              end
              local.get 0
              local.get 4
              v128.load offset=8 align=4
              v128.store offset=8 align=4
              local.get 4
              local.get 20
              i32.store
              local.get 4
              i32.load offset=4
              local.set 7
              local.get 4
              local.get 16
              i32.store offset=4
              block  ;; label = @6
                local.get 7
                i32.eqz
                br_if 0 (;@6;)
                local.get 7
                i32.const -1
                i32.atomic.rmw.add offset=4
                br_if 0 (;@6;)
                local.get 7
                local.get 7
                i32.load
                i32.load offset=8
                call_indirect (type 0)
                block  ;; label = @7
                  local.get 7
                  i32.load offset=8
                  local.tee 10
                  if  ;; label = @8
                    local.get 7
                    local.get 10
                    i32.const 1
                    i32.sub
                    i32.store offset=8
                    local.get 10
                    br_if 1 (;@7;)
                  end
                  local.get 7
                  local.get 7
                  i32.load
                  i32.load offset=16
                  call_indirect (type 0)
                end
              end
              local.get 4
              local.get 8
              v128.load offset=16 align=8
              v128.store offset=8 align=4
              loop  ;; label = @6
                local.get 0
                local.tee 7
                i32.const 24
                i32.add
                local.tee 10
                local.set 0
                local.get 7
                i32.load offset=32
                local.get 6
                i32.lt_u
                br_if 0 (;@6;)
              end
              local.get 4
              local.set 0
              loop  ;; label = @6
                local.get 0
                i32.const 16
                i32.sub
                local.get 0
                i32.const 24
                i32.sub
                local.tee 4
                local.set 0
                i32.load
                local.get 6
                i32.ge_u
                br_if 0 (;@6;)
              end
              local.get 10
              local.tee 0
              local.get 4
              i32.lt_u
              br_if 0 (;@5;)
            end
          end
          local.get 0
          i32.const 24
          i32.sub
          local.tee 4
          local.get 5
          i32.ne
          if  ;; label = @4
            local.get 0
            i32.const 20
            i32.sub
            local.tee 7
            i32.load
            local.set 10
            local.get 4
            i32.load
            local.set 16
            local.get 4
            i32.const 0
            i32.store
            local.get 7
            i32.const 0
            i32.store
            local.get 5
            local.get 16
            i32.store
            local.get 5
            i32.load offset=4
            local.set 7
            local.get 5
            local.get 10
            i32.store offset=4
            block  ;; label = @5
              local.get 7
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              i32.const -1
              i32.atomic.rmw.add offset=4
              br_if 0 (;@5;)
              local.get 7
              local.get 7
              i32.load
              i32.load offset=8
              call_indirect (type 0)
              block  ;; label = @6
                local.get 7
                i32.load offset=8
                local.tee 10
                if  ;; label = @7
                  local.get 7
                  local.get 10
                  i32.const 1
                  i32.sub
                  i32.store offset=8
                  local.get 10
                  br_if 1 (;@6;)
                end
                local.get 7
                local.get 7
                i32.load
                i32.load offset=16
                call_indirect (type 0)
              end
            end
            local.get 5
            local.get 0
            i32.const 16
            i32.sub
            v128.load align=4
            v128.store offset=8 align=4
          end
          local.get 4
          local.get 19
          i32.store
          local.get 0
          i32.const 20
          i32.sub
          local.tee 10
          i32.load
          local.set 7
          local.get 10
          local.get 18
          i32.store
          block  ;; label = @4
            local.get 7
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            i32.const -1
            i32.atomic.rmw.add offset=4
            br_if 0 (;@4;)
            local.get 7
            local.get 7
            i32.load
            i32.load offset=8
            call_indirect (type 0)
            block  ;; label = @5
              local.get 7
              i32.load offset=8
              local.tee 10
              if  ;; label = @6
                local.get 7
                local.get 10
                i32.const 1
                i32.sub
                i32.store offset=8
                local.get 10
                br_if 1 (;@5;)
              end
              local.get 7
              local.get 7
              i32.load
              i32.load offset=16
              call_indirect (type 0)
            end
          end
          local.get 0
          i32.const 16
          i32.sub
          local.get 6
          i32.store
          local.get 0
          i32.const 12
          i32.sub
          local.tee 6
          local.get 8
          i64.load
          i64.store align=4
          local.get 6
          local.get 8
          i32.load offset=8
          i32.store offset=8
          local.get 9
          local.get 11
          i32.ge_u
          if  ;; label = @4
            local.get 5
            local.get 4
            call $fn_4352
            local.set 6
            local.get 0
            local.get 1
            call $fn_4352
            if  ;; label = @5
              local.get 4
              local.set 1
              local.get 5
              local.set 0
              local.get 6
              i32.eqz
              br_if 4 (;@1;)
              br 2 (;@3;)
            end
            local.get 6
            br_if 2 (;@2;)
          end
          local.get 5
          local.get 4
          local.get 2
          local.get 15
          call $fn_4356
          i32.const 0
          local.set 3
          br 1 (;@2;)
        end
      end
    end
    local.get 8
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 4357
  ;; Public source: skia::textlayout::TextLine::getRectsForRange(skia::textlayout::SkRange<unsigned long>, skia::textlayout::RectHeightStyle, skia::textlayout::RectWidthStyle, std::__2::vector<skia::textlayout::TextBox, std::__2::allocator<skia::textlayout::TextBox>>&) const::$_0::operator()(skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*) const::'lambda'(skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&)::operator()(skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&) const::'lambda'(SkRect)::operator()(SkRect) const | modules/skparagraph/src/TextLine.cpp | match: exact
  (func $fn_4357 (type 3) (param i32 i32) (result i32)
    (local f32 f32 f32 f32 f32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 7
      i32.load
      local.get 7
      i32.load offset=4
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load
      i32.load
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      i32.load8_u offset=181
      local.get 0
      i32.load offset=4
      i32.load
      i32.load8_u offset=181
      i32.xor
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 7
      call $fn_1303
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      i32.load
      call $fn_1303
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load
        i32.load
        local.tee 7
        f32.load offset=156
        local.tee 2
        local.get 2
        f32.sub
        local.get 0
        i32.load offset=4
        i32.load
        local.tee 8
        f32.load offset=156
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
      local.get 7
      i32.const 20
      i32.add
      local.get 8
      i32.const 20
      i32.add
      call $fn_5493
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=8
        i32.load offset=4
        local.tee 7
        i32.const 16
        i32.sub
        f32.load
        local.tee 2
        local.get 2
        f32.sub
        local.get 1
        f32.load offset=4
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
        local.get 7
        i32.const 8
        i32.sub
        f32.load
        local.tee 2
        local.get 2
        f32.sub
        local.get 1
        f32.load offset=12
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
        block  ;; label = @3
          local.get 7
          i32.const 20
          i32.sub
          local.tee 8
          f32.load
          local.tee 2
          local.get 2
          f32.sub
          local.get 1
          f32.load offset=8
          local.tee 3
          f32.mul
          local.tee 4
          local.get 4
          f32.eq
          if  ;; label = @4
            local.get 2
            local.get 3
            f32.sub
            f32.abs
            f32.const 0x1p-12 (;=0.000244141;)
            f32.le
            i32.eqz
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 2
          local.get 3
          f32.eq
          br_if 1 (;@2;)
          local.get 2
          local.get 2
          f32.eq
          br_if 0 (;@3;)
          local.get 3
          local.get 3
          f32.ne
          br_if 1 (;@2;)
        end
        local.get 7
        i32.const 12
        i32.sub
        f32.load
        local.tee 4
        local.get 4
        f32.sub
        local.get 1
        f32.load
        local.tee 5
        f32.mul
        local.tee 6
        local.get 6
        f32.eq
        if  ;; label = @3
          local.get 4
          local.get 5
          f32.sub
          f32.abs
          f32.const 0x1p-12 (;=0.000244141;)
          f32.le
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 4
        local.get 5
        f32.eq
        br_if 0 (;@2;)
        local.get 4
        local.get 4
        f32.eq
        br_if 1 (;@1;)
        local.get 5
        local.get 5
        f32.eq
        br_if 1 (;@1;)
      end
      local.get 8
      local.get 1
      local.get 8
      local.get 1
      f32.load
      local.get 2
      f32.lt
      select
      f32.load
      f32.store
      local.get 7
      i32.const 12
      i32.sub
      local.tee 1
      local.get 3
      local.get 1
      f32.load
      local.tee 2
      local.get 2
      local.get 3
      f32.lt
      select
      f32.store
      i32.const 1
      local.set 9
    end
    local.get 0
    i32.load
    local.get 0
    i32.load offset=4
    i32.load
    i32.store
    local.get 9)
  ;; Function 4358
  ;; Public source: bool std::__2::__insertion_sort_incomplete[abi:nn190106]<std::__2::_ClassicAlgPolicy, skia::textlayout::TextLine::getRectsForPlaceholders(std::__2::vector<skia::textlayout::TextBox, std::__2::allocator<skia::textlayout::TextBox>>&)::$_0&, std::__2::pair<unsigned long, skia::textlayout::TextBox>*>(std::__2::pair<unsigned long, skia::textlayout::TextBox>*, std::__2::pair<unsigned long, skia::textlayout::TextBox>*, skia::textlayout::TextLine::getRectsForPlaceholders(std::__2::vector<skia::textlayout::TextBox, std::__2::allocator<skia::textlayout::TextBox>>&)::$_0&) | modules/skparagraph/src/TextLine.cpp | match: exact
  (func $fn_4358 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    i32.const 1
    local.set 6
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                local.get 0
                i32.sub
                i32.const 24
                i32.div_s
                br_table 5 (;@1;) 5 (;@1;) 0 (;@6;) 1 (;@5;) 2 (;@4;) 3 (;@3;) 4 (;@2;)
              end
              local.get 1
              i32.const 24
              i32.sub
              local.tee 3
              i32.load
              local.tee 4
              local.get 0
              i32.load
              local.tee 5
              i32.ge_u
              br_if 4 (;@1;)
              local.get 0
              local.get 4
              i32.store
              local.get 3
              local.get 5
              i32.store
              local.get 2
              local.get 0
              i32.load offset=20
              i32.store offset=24
              local.get 2
              local.get 0
              v128.load offset=4 align=4
              v128.store offset=8 align=8
              local.get 0
              local.get 1
              i32.const 20
              i32.sub
              local.tee 1
              i32.const 16
              i32.add
              i32.load
              i32.store offset=20
              local.get 0
              local.get 1
              i64.load offset=8 align=4
              i64.store offset=12 align=4
              local.get 0
              local.get 1
              i64.load align=4
              i64.store offset=4 align=4
              local.get 1
              local.get 2
              i32.load offset=24
              i32.store offset=16
              local.get 1
              local.get 2
              i64.load offset=16
              i64.store offset=8 align=4
              local.get 1
              local.get 2
              i64.load offset=8
              i64.store align=4
              br 4 (;@1;)
            end
            local.get 1
            i32.const 24
            i32.sub
            local.tee 3
            i32.load
            local.set 4
            local.get 0
            i32.load offset=24
            local.tee 5
            local.get 0
            i32.load
            local.tee 7
            i32.ge_u
            if  ;; label = @5
              local.get 4
              local.get 5
              i32.ge_u
              br_if 4 (;@1;)
              local.get 0
              local.get 4
              i32.store offset=24
              local.get 3
              local.get 5
              i32.store
              local.get 2
              local.get 0
              i32.load offset=44
              i32.store offset=24
              local.get 2
              local.get 0
              v128.load offset=28 align=4
              v128.store offset=8 align=8
              local.get 0
              local.get 1
              i32.const 20
              i32.sub
              local.tee 1
              i32.const 16
              i32.add
              i32.load
              i32.store offset=44
              local.get 0
              local.get 1
              i64.load offset=8 align=4
              i64.store offset=36 align=4
              local.get 0
              local.get 1
              i64.load align=4
              i64.store offset=28 align=4
              local.get 1
              local.get 2
              i32.load offset=24
              i32.store offset=16
              local.get 1
              local.get 2
              i64.load offset=16
              i64.store offset=8 align=4
              local.get 1
              local.get 2
              i64.load offset=8
              i64.store align=4
              local.get 0
              i32.load offset=24
              local.tee 1
              local.get 0
              i32.load
              local.tee 3
              i32.ge_u
              br_if 4 (;@1;)
              local.get 0
              local.get 3
              i32.store offset=24
              local.get 0
              local.get 1
              i32.store
              local.get 2
              local.get 0
              i32.load offset=20
              i32.store offset=24
              local.get 2
              local.get 0
              v128.load offset=4 align=4
              v128.store offset=8 align=8
              local.get 0
              local.get 0
              i32.const 28
              i32.add
              local.tee 1
              i32.const 16
              i32.add
              i32.load
              i32.store offset=20
              local.get 0
              local.get 0
              i64.load offset=36 align=4
              i64.store offset=12 align=4
              local.get 0
              local.get 0
              i64.load offset=28 align=4
              i64.store offset=4 align=4
              local.get 1
              local.get 2
              i32.load offset=24
              i32.store offset=16
              local.get 0
              local.get 2
              i64.load offset=16
              i64.store offset=36 align=4
              local.get 0
              local.get 2
              i64.load offset=8
              i64.store offset=28 align=4
              br 4 (;@1;)
            end
            local.get 4
            local.get 5
            i32.lt_u
            if  ;; label = @5
              local.get 0
              local.get 4
              i32.store
              local.get 3
              local.get 7
              i32.store
              local.get 2
              local.get 0
              i32.load offset=20
              i32.store offset=24
              local.get 2
              local.get 0
              v128.load offset=4 align=4
              v128.store offset=8 align=8
              local.get 0
              local.get 1
              i32.const 20
              i32.sub
              local.tee 1
              i32.const 16
              i32.add
              i32.load
              i32.store offset=20
              local.get 0
              local.get 1
              i64.load offset=8 align=4
              i64.store offset=12 align=4
              local.get 0
              local.get 1
              i64.load align=4
              i64.store offset=4 align=4
              local.get 1
              local.get 2
              i32.load offset=24
              i32.store offset=16
              local.get 1
              local.get 2
              i64.load offset=16
              i64.store offset=8 align=4
              local.get 1
              local.get 2
              i64.load offset=8
              i64.store align=4
              br 4 (;@1;)
            end
            local.get 0
            local.get 7
            i32.store offset=24
            local.get 0
            local.get 5
            i32.store
            local.get 2
            local.get 0
            i32.load offset=20
            i32.store offset=24
            local.get 2
            local.get 0
            v128.load offset=4 align=4
            v128.store offset=8 align=8
            local.get 0
            local.get 0
            i32.load offset=44
            i32.store offset=20
            local.get 0
            local.get 0
            i64.load offset=36 align=4
            i64.store offset=12 align=4
            local.get 0
            local.get 0
            i64.load offset=28 align=4
            i64.store offset=4 align=4
            local.get 0
            local.get 2
            i32.load offset=24
            i32.store offset=44
            local.get 0
            local.get 2
            i64.load offset=16
            i64.store offset=36 align=4
            local.get 0
            local.get 2
            i64.load offset=8
            i64.store offset=28 align=4
            local.get 3
            i32.load
            local.tee 4
            local.get 7
            i32.ge_u
            br_if 3 (;@1;)
            local.get 0
            local.get 4
            i32.store offset=24
            local.get 3
            local.get 7
            i32.store
            local.get 2
            local.get 0
            i32.const 28
            i32.add
            local.tee 3
            i32.const 16
            i32.add
            i32.load
            i32.store offset=24
            local.get 2
            local.get 0
            v128.load offset=28 align=4
            v128.store offset=8 align=8
            local.get 3
            local.get 1
            i32.const 20
            i32.sub
            local.tee 1
            i32.const 16
            i32.add
            i32.load
            i32.store offset=16
            local.get 0
            local.get 1
            i64.load offset=8 align=4
            i64.store offset=36 align=4
            local.get 0
            local.get 1
            i64.load align=4
            i64.store offset=28 align=4
            local.get 1
            local.get 2
            i32.load offset=24
            i32.store offset=16
            local.get 1
            local.get 2
            i64.load offset=16
            i64.store offset=8 align=4
            local.get 1
            local.get 2
            i64.load offset=8
            i64.store align=4
            br 3 (;@1;)
          end
          local.get 0
          local.get 0
          i32.const 24
          i32.add
          local.get 0
          i32.const 48
          i32.add
          local.get 1
          i32.const 24
          i32.sub
          call $fn_2327
          br 2 (;@1;)
        end
        local.get 0
        local.get 0
        i32.const 24
        i32.add
        local.get 0
        i32.const 48
        i32.add
        local.get 0
        i32.const 72
        i32.add
        call $fn_2327
        local.get 1
        i32.const 24
        i32.sub
        local.tee 3
        i32.load
        local.tee 4
        local.get 0
        i32.load offset=72
        local.tee 5
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        local.get 4
        i32.store offset=72
        local.get 3
        local.get 5
        i32.store
        local.get 2
        local.get 0
        i32.load offset=92
        i32.store offset=24
        local.get 2
        local.get 0
        v128.load offset=76 align=4
        v128.store offset=8 align=8
        local.get 0
        local.get 1
        i32.const 20
        i32.sub
        local.tee 1
        i32.const 16
        i32.add
        i32.load
        i32.store offset=92
        local.get 0
        local.get 1
        i64.load offset=8 align=4
        i64.store offset=84 align=4
        local.get 0
        local.get 1
        i64.load align=4
        i64.store offset=76 align=4
        local.get 1
        local.get 2
        i32.load offset=24
        i32.store offset=16
        local.get 1
        local.get 2
        i64.load offset=16
        i64.store offset=8 align=4
        local.get 1
        local.get 2
        i64.load offset=8
        i64.store align=4
        local.get 0
        i32.load offset=72
        local.tee 1
        local.get 0
        i32.load offset=48
        local.tee 3
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        local.get 3
        i32.store offset=72
        local.get 0
        local.get 1
        i32.store offset=48
        local.get 2
        local.get 0
        i32.load offset=68
        i32.store offset=24
        local.get 2
        local.get 0
        v128.load offset=52 align=4
        v128.store offset=8 align=8
        local.get 0
        local.get 0
        i32.const 76
        i32.add
        local.tee 3
        i32.const 16
        i32.add
        i32.load
        i32.store offset=68
        local.get 0
        local.get 0
        i64.load offset=84 align=4
        i64.store offset=60 align=4
        local.get 0
        local.get 0
        i64.load offset=76 align=4
        i64.store offset=52 align=4
        local.get 3
        local.get 2
        i32.load offset=24
        i32.store offset=16
        local.get 0
        local.get 2
        i64.load offset=16
        i64.store offset=84 align=4
        local.get 0
        local.get 2
        i64.load offset=8
        i64.store offset=76 align=4
        local.get 1
        local.get 0
        i32.load offset=24
        local.tee 3
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        local.get 3
        i32.store offset=48
        local.get 0
        local.get 1
        i32.store offset=24
        local.get 2
        local.get 0
        i32.load offset=44
        i32.store offset=24
        local.get 2
        local.get 0
        v128.load offset=28 align=4
        v128.store offset=8 align=8
        local.get 0
        local.get 0
        i32.const 52
        i32.add
        local.tee 3
        i32.const 16
        i32.add
        i32.load
        i32.store offset=44
        local.get 0
        local.get 0
        i64.load offset=60 align=4
        i64.store offset=36 align=4
        local.get 0
        local.get 0
        i64.load offset=52 align=4
        i64.store offset=28 align=4
        local.get 3
        local.get 2
        i32.load offset=24
        i32.store offset=16
        local.get 0
        local.get 2
        i64.load offset=16
        i64.store offset=60 align=4
        local.get 0
        local.get 2
        i64.load offset=8
        i64.store offset=52 align=4
        local.get 1
        local.get 0
        i32.load
        local.tee 3
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        local.get 3
        i32.store offset=24
        local.get 0
        local.get 1
        i32.store
        local.get 2
        local.get 0
        i32.load offset=20
        i32.store offset=24
        local.get 2
        local.get 0
        v128.load offset=4 align=4
        v128.store offset=8 align=8
        local.get 0
        local.get 0
        i32.const 28
        i32.add
        local.tee 1
        i32.const 16
        i32.add
        i32.load
        i32.store offset=20
        local.get 0
        local.get 0
        i64.load offset=36 align=4
        i64.store offset=12 align=4
        local.get 0
        local.get 0
        i64.load offset=28 align=4
        i64.store offset=4 align=4
        local.get 1
        local.get 2
        i32.load offset=24
        i32.store offset=16
        local.get 0
        local.get 2
        i64.load offset=16
        i64.store offset=36 align=4
        local.get 0
        local.get 2
        i64.load offset=8
        i64.store offset=28 align=4
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=48
      local.set 3
      block  ;; label = @2
        local.get 0
        i32.load offset=24
        local.tee 5
        local.get 0
        i32.load
        local.tee 4
        i32.ge_u
        if  ;; label = @3
          local.get 3
          local.get 5
          i32.ge_u
          br_if 1 (;@2;)
          local.get 0
          local.get 5
          i32.store offset=48
          local.get 0
          local.get 3
          i32.store offset=24
          local.get 2
          local.get 0
          i32.load offset=44
          i32.store offset=24
          local.get 2
          local.get 0
          v128.load offset=28 align=4
          v128.store offset=8 align=8
          local.get 0
          local.get 0
          i64.load offset=52 align=4
          i64.store offset=28 align=4
          local.get 0
          local.get 0
          i64.load offset=60 align=4
          i64.store offset=36 align=4
          local.get 0
          local.get 0
          i32.load offset=68
          i32.store offset=44
          local.get 0
          local.get 2
          v128.load offset=8 align=8
          v128.store offset=52 align=4
          local.get 0
          local.get 2
          i32.load offset=24
          i32.store offset=68
          local.get 3
          local.get 4
          i32.ge_u
          br_if 1 (;@2;)
          local.get 0
          local.get 4
          i32.store offset=24
          local.get 0
          local.get 3
          i32.store
          local.get 2
          local.get 0
          i32.load offset=20
          i32.store offset=24
          local.get 2
          local.get 0
          v128.load offset=4 align=4
          v128.store offset=8 align=8
          local.get 0
          local.get 0
          i32.const 28
          i32.add
          local.tee 3
          i32.const 16
          i32.add
          i32.load
          i32.store offset=20
          local.get 0
          local.get 0
          i64.load offset=36 align=4
          i64.store offset=12 align=4
          local.get 0
          local.get 0
          i64.load offset=28 align=4
          i64.store offset=4 align=4
          local.get 3
          local.get 2
          i32.load offset=24
          i32.store offset=16
          local.get 0
          local.get 2
          i64.load offset=16
          i64.store offset=36 align=4
          local.get 0
          local.get 2
          i64.load offset=8
          i64.store offset=28 align=4
          br 1 (;@2;)
        end
        local.get 3
        local.get 5
        i32.lt_u
        if  ;; label = @3
          local.get 0
          local.get 4
          i32.store offset=48
          local.get 0
          local.get 3
          i32.store
          local.get 2
          local.get 0
          i32.load offset=20
          i32.store offset=24
          local.get 2
          local.get 0
          v128.load offset=4 align=4
          v128.store offset=8 align=8
          local.get 0
          local.get 0
          i32.load offset=68
          i32.store offset=20
          local.get 0
          local.get 0
          i64.load offset=60 align=4
          i64.store offset=12 align=4
          local.get 0
          local.get 0
          i64.load offset=52 align=4
          i64.store offset=4 align=4
          local.get 0
          local.get 2
          i32.load offset=24
          i32.store offset=68
          local.get 0
          local.get 2
          i64.load offset=16
          i64.store offset=60 align=4
          local.get 0
          local.get 2
          i64.load offset=8
          i64.store offset=52 align=4
          br 1 (;@2;)
        end
        local.get 0
        local.get 4
        i32.store offset=24
        local.get 0
        local.get 5
        i32.store
        local.get 2
        local.get 0
        i32.load offset=20
        i32.store offset=24
        local.get 2
        local.get 0
        v128.load offset=4 align=4
        v128.store offset=8 align=8
        local.get 0
        local.get 0
        i32.load offset=44
        i32.store offset=20
        local.get 0
        local.get 0
        i64.load offset=36 align=4
        i64.store offset=12 align=4
        local.get 0
        local.get 0
        i64.load offset=28 align=4
        i64.store offset=4 align=4
        local.get 0
        local.get 2
        i32.load offset=24
        i32.store offset=44
        local.get 0
        local.get 2
        i64.load offset=16
        i64.store offset=36 align=4
        local.get 0
        local.get 2
        i64.load offset=8
        i64.store offset=28 align=4
        local.get 3
        local.get 4
        i32.ge_u
        br_if 0 (;@2;)
        local.get 0
        local.get 4
        i32.store offset=48
        local.get 0
        local.get 3
        i32.store offset=24
        local.get 2
        local.get 0
        i32.const 28
        i32.add
        local.tee 3
        i32.const 16
        i32.add
        i32.load
        i32.store offset=24
        local.get 2
        local.get 0
        v128.load offset=28 align=4
        v128.store offset=8 align=8
        local.get 3
        local.get 0
        i32.load offset=68
        i32.store offset=16
        local.get 0
        local.get 0
        i64.load offset=60 align=4
        i64.store offset=36 align=4
        local.get 0
        local.get 0
        i64.load offset=52 align=4
        i64.store offset=28 align=4
        local.get 0
        local.get 2
        i32.load offset=24
        i32.store offset=68
        local.get 0
        local.get 2
        i64.load offset=16
        i64.store offset=60 align=4
        local.get 0
        local.get 2
        i64.load offset=8
        i64.store offset=52 align=4
      end
      local.get 0
      i32.const 72
      i32.add
      local.tee 3
      local.get 1
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 48
      i32.add
      local.set 4
      loop  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load
          local.tee 8
          local.get 4
          i32.load
          i32.ge_u
          br_if 0 (;@3;)
          local.get 2
          local.get 3
          i32.load offset=20
          i32.store offset=24
          local.get 2
          local.get 3
          v128.load offset=4 align=4
          v128.store offset=8 align=8
          local.get 3
          local.set 5
          loop  ;; label = @4
            block  ;; label = @5
              local.get 5
              local.get 4
              local.tee 6
              v128.load align=4
              v128.store align=4
              local.get 5
              local.get 4
              i64.load offset=16 align=4
              i64.store offset=16 align=4
              local.get 0
              local.get 4
              i32.eq
              if  ;; label = @6
                local.get 0
                local.set 6
                br 1 (;@5;)
              end
              local.get 8
              local.get 6
              local.tee 5
              i32.const 24
              i32.sub
              local.tee 4
              i32.load
              i32.lt_u
              br_if 1 (;@4;)
            end
          end
          local.get 6
          local.get 8
          i32.store
          local.get 6
          local.get 2
          v128.load offset=8 align=8
          v128.store offset=4 align=4
          local.get 6
          local.get 2
          i32.load offset=24
          i32.store offset=20
          local.get 7
          i32.const 1
          i32.add
          local.tee 7
          i32.const 8
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          i32.const 24
          i32.add
          local.get 1
          i32.eq
          local.set 6
          br 2 (;@1;)
        end
        local.get 3
        local.tee 4
        i32.const 24
        i32.add
        local.tee 6
        local.set 3
        local.get 1
        local.get 6
        i32.ne
        br_if 0 (;@2;)
      end
      i32.const 1
      local.set 6
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 6)
  ;; Function 4359
  ;; Public source: void std::__2::__introsort<std::__2::_ClassicAlgPolicy, skia::textlayout::TextLine::getRectsForPlaceholders(std::__2::vector<skia::textlayout::TextBox, std::__2::allocator<skia::textlayout::TextBox>>&)::$_0&, std::__2::pair<unsigned long, skia::textlayout::TextBox>*, false>(std::__2::pair<unsigned long, skia::textlayout::TextBox>*, std::__2::pair<unsigned long, skia::textlayout::TextBox>*, skia::textlayout::TextLine::getRectsForPlaceholders(std::__2::vector<skia::textlayout::TextBox, std::__2::allocator<skia::textlayout::TextBox>>&)::$_0&, std::__2::iterator_traits<std::__2::pair<unsigned long, skia::textlayout::TextBox>*>::difference_type, bool) | modules/skparagraph/src/TextLine.cpp | match: close
  (func $fn_4359 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.const 24
        i32.sub
        local.set 14
        local.get 1
        i32.const 68
        i32.sub
        local.set 11
        local.get 1
        i32.const 72
        i32.sub
        local.set 16
        local.get 1
        i32.const 44
        i32.sub
        local.set 12
        local.get 1
        i32.const 48
        i32.sub
        local.set 17
        local.get 1
        i32.const 20
        i32.sub
        local.set 10
        loop  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    local.get 0
                    local.tee 4
                    i32.sub
                    local.tee 13
                    i32.const 24
                    i32.div_s
                    local.tee 8
                    br_table 7 (;@1;) 7 (;@1;) 0 (;@8;) 1 (;@7;) 4 (;@4;) 2 (;@6;) 3 (;@5;)
                  end
                  local.get 1
                  i32.const 24
                  i32.sub
                  local.tee 0
                  i32.load
                  local.tee 2
                  local.get 4
                  i32.load
                  local.tee 3
                  i32.ge_u
                  br_if 6 (;@1;)
                  local.get 4
                  local.get 2
                  i32.store
                  local.get 0
                  local.get 3
                  i32.store
                  local.get 5
                  local.get 4
                  i32.const 20
                  i32.add
                  i32.load
                  i32.store offset=16
                  local.get 5
                  local.get 4
                  v128.load offset=4 align=4
                  v128.store align=8
                  local.get 4
                  local.get 1
                  i32.const 20
                  i32.sub
                  local.tee 0
                  i32.const 16
                  i32.add
                  i32.load
                  i32.store offset=20
                  local.get 4
                  local.get 0
                  i64.load offset=8 align=4
                  i64.store offset=12 align=4
                  local.get 4
                  local.get 0
                  i64.load align=4
                  i64.store offset=4 align=4
                  local.get 0
                  local.get 5
                  i32.load offset=16
                  i32.store offset=16
                  local.get 0
                  local.get 5
                  i64.load offset=8
                  i64.store offset=8 align=4
                  local.get 0
                  local.get 5
                  i64.load
                  i64.store align=4
                  br 6 (;@1;)
                end
                local.get 1
                i32.const 24
                i32.sub
                local.tee 0
                i32.load
                local.set 2
                local.get 4
                i32.load offset=24
                local.tee 3
                local.get 4
                i32.load
                local.tee 6
                i32.ge_u
                if  ;; label = @7
                  local.get 2
                  local.get 3
                  i32.ge_u
                  br_if 6 (;@1;)
                  local.get 4
                  local.get 2
                  i32.store offset=24
                  local.get 0
                  local.get 3
                  i32.store
                  local.get 5
                  local.get 4
                  i32.const 44
                  i32.add
                  i32.load
                  i32.store offset=16
                  local.get 5
                  local.get 4
                  v128.load offset=28 align=4
                  v128.store align=8
                  local.get 4
                  local.get 1
                  i32.const 20
                  i32.sub
                  local.tee 0
                  i32.const 16
                  i32.add
                  i32.load
                  i32.store offset=44
                  local.get 4
                  local.get 0
                  i64.load offset=8 align=4
                  i64.store offset=36 align=4
                  local.get 4
                  local.get 0
                  i64.load align=4
                  i64.store offset=28 align=4
                  local.get 0
                  local.get 5
                  i32.load offset=16
                  i32.store offset=16
                  local.get 0
                  local.get 5
                  i64.load offset=8
                  i64.store offset=8 align=4
                  local.get 0
                  local.get 5
                  i64.load
                  i64.store align=4
                  local.get 4
                  i32.load offset=24
                  local.tee 0
                  local.get 4
                  i32.load
                  local.tee 1
                  i32.ge_u
                  br_if 6 (;@1;)
                  local.get 4
                  local.get 1
                  i32.store offset=24
                  local.get 4
                  local.get 0
                  i32.store
                  local.get 5
                  local.get 4
                  i32.const 20
                  i32.add
                  i32.load
                  i32.store offset=16
                  local.get 5
                  local.get 4
                  v128.load offset=4 align=4
                  v128.store align=8
                  local.get 4
                  local.get 4
                  i32.const 28
                  i32.add
                  local.tee 0
                  i32.const 16
                  i32.add
                  i32.load
                  i32.store offset=20
                  local.get 4
                  local.get 4
                  i64.load offset=36 align=4
                  i64.store offset=12 align=4
                  local.get 4
                  local.get 4
                  i64.load offset=28 align=4
                  i64.store offset=4 align=4
                  local.get 0
                  local.get 5
                  i32.load offset=16
                  i32.store offset=16
                  local.get 4
                  local.get 5
                  i64.load offset=8
                  i64.store offset=36 align=4
                  local.get 4
                  local.get 5
                  i64.load
                  i64.store offset=28 align=4
                  br 6 (;@1;)
                end
                local.get 2
                local.get 3
                i32.lt_u
                if  ;; label = @7
                  local.get 4
                  local.get 2
                  i32.store
                  local.get 0
                  local.get 6
                  i32.store
                  local.get 5
                  local.get 4
                  i32.load offset=20
                  i32.store offset=16
                  local.get 5
                  local.get 4
                  v128.load offset=4 align=4
                  v128.store align=8
                  local.get 4
                  local.get 1
                  i32.const 20
                  i32.sub
                  local.tee 0
                  i32.const 16
                  i32.add
                  i32.load
                  i32.store offset=20
                  local.get 4
                  local.get 0
                  i64.load offset=8 align=4
                  i64.store offset=12 align=4
                  local.get 4
                  local.get 0
                  i64.load align=4
                  i64.store offset=4 align=4
                  local.get 0
                  local.get 5
                  i32.load offset=16
                  i32.store offset=16
                  local.get 0
                  local.get 5
                  i64.load offset=8
                  i64.store offset=8 align=4
                  local.get 0
                  local.get 5
                  i64.load
                  i64.store align=4
                  br 6 (;@1;)
                end
                local.get 4
                local.get 6
                i32.store offset=24
                local.get 4
                local.get 3
                i32.store
                local.get 5
                local.get 4
                i32.load offset=20
                i32.store offset=16
                local.get 5
                local.get 4
                v128.load offset=4 align=4
                v128.store align=8
                local.get 4
                local.get 4
                i32.const 44
                i32.add
                i32.load
                i32.store offset=20
                local.get 4
                local.get 4
                i32.const 36
                i32.add
                i64.load align=4
                i64.store offset=12 align=4
                local.get 4
                local.get 4
                i64.load offset=28 align=4
                i64.store offset=4 align=4
                local.get 4
                local.get 5
                i32.load offset=16
                i32.store offset=44
                local.get 4
                local.get 5
                i64.load offset=8
                i64.store offset=36 align=4
                local.get 4
                local.get 5
                i64.load
                i64.store offset=28 align=4
                local.get 0
                i32.load
                local.tee 2
                local.get 6
                i32.ge_u
                br_if 5 (;@1;)
                local.get 4
                local.get 2
                i32.store offset=24
                local.get 0
                local.get 6
                i32.store
                local.get 5
                local.get 4
                i32.const 28
                i32.add
                local.tee 0
                i32.const 16
                i32.add
                i32.load
                i32.store offset=16
                local.get 5
                local.get 4
                v128.load offset=28 align=4
                v128.store align=8
                local.get 0
                local.get 1
                i32.const 20
                i32.sub
                local.tee 0
                i32.const 16
                i32.add
                i32.load
                i32.store offset=16
                local.get 4
                local.get 0
                i64.load offset=8 align=4
                i64.store offset=36 align=4
                local.get 4
                local.get 0
                i64.load align=4
                i64.store offset=28 align=4
                local.get 0
                local.get 5
                i32.load offset=16
                i32.store offset=16
                local.get 0
                local.get 5
                i64.load offset=8
                i64.store offset=8 align=4
                local.get 0
                local.get 5
                i64.load
                i64.store align=4
                br 5 (;@1;)
              end
              local.get 4
              local.get 4
              i32.const 24
              i32.add
              local.get 4
              i32.const 48
              i32.add
              local.get 4
              i32.const 72
              i32.add
              call $fn_2327
              local.get 1
              i32.const 24
              i32.sub
              local.tee 0
              i32.load
              local.tee 2
              local.get 4
              i32.load offset=72
              local.tee 3
              i32.ge_u
              br_if 4 (;@1;)
              local.get 4
              local.get 2
              i32.store offset=72
              local.get 0
              local.get 3
              i32.store
              local.get 5
              local.get 4
              i32.const 92
              i32.add
              i32.load
              i32.store offset=16
              local.get 5
              local.get 4
              v128.load offset=76 align=4
              v128.store align=8
              local.get 4
              local.get 1
              i32.const 20
              i32.sub
              local.tee 0
              i32.const 16
              i32.add
              i32.load
              i32.store offset=92
              local.get 4
              local.get 0
              i64.load offset=8 align=4
              i64.store offset=84 align=4
              local.get 4
              local.get 0
              i64.load align=4
              i64.store offset=76 align=4
              local.get 0
              local.get 5
              i32.load offset=16
              i32.store offset=16
              local.get 0
              local.get 5
              i64.load offset=8
              i64.store offset=8 align=4
              local.get 0
              local.get 5
              i64.load
              i64.store align=4
              local.get 4
              i32.load offset=72
              local.tee 0
              local.get 4
              i32.load offset=48
              local.tee 1
              i32.ge_u
              br_if 4 (;@1;)
              local.get 4
              local.get 1
              i32.store offset=72
              local.get 4
              local.get 0
              i32.store offset=48
              local.get 5
              local.get 4
              i32.const 68
              i32.add
              i32.load
              i32.store offset=16
              local.get 5
              local.get 4
              v128.load offset=52 align=4
              v128.store align=8
              local.get 4
              local.get 4
              i32.const 76
              i32.add
              local.tee 1
              i32.const 16
              i32.add
              i32.load
              i32.store offset=68
              local.get 4
              local.get 4
              i64.load offset=84 align=4
              i64.store offset=60 align=4
              local.get 4
              local.get 4
              i64.load offset=76 align=4
              i64.store offset=52 align=4
              local.get 1
              local.get 5
              i32.load offset=16
              i32.store offset=16
              local.get 4
              local.get 5
              i64.load offset=8
              i64.store offset=84 align=4
              local.get 4
              local.get 5
              i64.load
              i64.store offset=76 align=4
              local.get 0
              local.get 4
              i32.load offset=24
              local.tee 1
              i32.ge_u
              br_if 4 (;@1;)
              local.get 4
              local.get 1
              i32.store offset=48
              local.get 4
              local.get 0
              i32.store offset=24
              local.get 5
              local.get 4
              i32.const 44
              i32.add
              i32.load
              i32.store offset=16
              local.get 5
              local.get 4
              v128.load offset=28 align=4
              v128.store align=8
              local.get 4
              local.get 4
              i32.const 52
              i32.add
              local.tee 1
              i32.const 16
              i32.add
              i32.load
              i32.store offset=44
              local.get 4
              local.get 4
              i64.load offset=60 align=4
              i64.store offset=36 align=4
              local.get 4
              local.get 4
              i64.load offset=52 align=4
              i64.store offset=28 align=4
              local.get 1
              local.get 5
              i32.load offset=16
              i32.store offset=16
              local.get 4
              local.get 5
              i64.load offset=8
              i64.store offset=60 align=4
              local.get 4
              local.get 5
              i64.load
              i64.store offset=52 align=4
              local.get 0
              local.get 4
              i32.load
              local.tee 1
              i32.ge_u
              br_if 4 (;@1;)
              local.get 4
              local.get 1
              i32.store offset=24
              local.get 4
              local.get 0
              i32.store
              local.get 5
              local.get 4
              i32.const 20
              i32.add
              i32.load
              i32.store offset=16
              local.get 5
              local.get 4
              v128.load offset=4 align=4
              v128.store align=8
              local.get 4
              local.get 4
              i32.const 28
              i32.add
              local.tee 0
              i32.const 16
              i32.add
              i32.load
              i32.store offset=20
              local.get 4
              local.get 4
              i64.load offset=36 align=4
              i64.store offset=12 align=4
              local.get 4
              local.get 4
              i64.load offset=28 align=4
              i64.store offset=4 align=4
              local.get 0
              local.get 5
              i32.load offset=16
              i32.store offset=16
              local.get 4
              local.get 5
              i64.load offset=8
              i64.store offset=36 align=4
              local.get 4
              local.get 5
              i64.load
              i64.store offset=28 align=4
              br 4 (;@1;)
            end
            local.get 13
            i32.const 575
            i32.le_s
            if  ;; label = @5
              local.get 1
              local.get 4
              i32.eq
              local.get 4
              i32.const 24
              i32.add
              local.tee 0
              local.get 1
              i32.eq
              i32.or
              local.set 2
              local.get 3
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 2
                br_if 5 (;@1;)
                local.get 4
                local.set 2
                loop  ;; label = @7
                  local.get 0
                  local.get 2
                  i32.load offset=24
                  local.tee 7
                  local.get 2
                  i32.load
                  i32.lt_u
                  if  ;; label = @8
                    local.get 5
                    local.get 2
                    i32.load offset=44
                    i32.store offset=16
                    local.get 5
                    local.get 2
                    v128.load offset=28 align=4
                    v128.store align=8
                    local.get 0
                    local.set 6
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 6
                        local.get 2
                        local.tee 0
                        v128.load align=4
                        v128.store align=4
                        local.get 6
                        local.get 0
                        i64.load offset=16 align=4
                        i64.store offset=16 align=4
                        local.get 0
                        local.get 4
                        i32.eq
                        if  ;; label = @11
                          local.get 4
                          local.set 0
                          br 1 (;@10;)
                        end
                        local.get 0
                        local.set 6
                        local.get 7
                        local.get 0
                        i32.const 24
                        i32.sub
                        local.tee 2
                        i32.load
                        i32.lt_u
                        br_if 1 (;@9;)
                      end
                    end
                    local.get 0
                    local.get 7
                    i32.store
                    local.get 0
                    local.get 5
                    v128.load align=8
                    v128.store offset=4 align=4
                    local.get 0
                    local.get 5
                    i32.load offset=16
                    i32.store offset=20
                  end
                  local.tee 2
                  i32.const 24
                  i32.add
                  local.tee 0
                  local.get 1
                  i32.ne
                  br_if 0 (;@7;)
                end
                br 5 (;@1;)
              end
              local.get 2
              br_if 4 (;@1;)
              loop  ;; label = @6
                local.get 4
                i32.load offset=24
                local.tee 2
                local.get 4
                i32.load
                i32.lt_u
                if  ;; label = @7
                  local.get 5
                  local.get 4
                  i32.load offset=44
                  i32.store offset=16
                  local.get 5
                  local.get 4
                  v128.load offset=28 align=4
                  v128.store align=8
                  local.get 0
                  local.set 6
                  loop  ;; label = @8
                    local.get 6
                    local.get 4
                    v128.load align=4
                    v128.store align=4
                    local.get 6
                    local.get 4
                    i64.load offset=16 align=4
                    i64.store offset=16 align=4
                    local.get 2
                    local.get 4
                    local.tee 6
                    i32.const 24
                    i32.sub
                    local.tee 4
                    i32.load
                    i32.lt_u
                    br_if 0 (;@8;)
                  end
                  local.get 6
                  local.get 2
                  i32.store
                  local.get 6
                  local.get 5
                  v128.load align=8
                  v128.store offset=4 align=4
                  local.get 6
                  local.get 5
                  i32.load offset=16
                  i32.store offset=20
                end
                local.get 0
                local.tee 4
                i32.const 24
                i32.add
                local.tee 0
                local.get 1
                i32.ne
                br_if 0 (;@6;)
              end
              br 4 (;@1;)
            end
            local.get 2
            i32.eqz
            if  ;; label = @5
              local.get 1
              local.get 4
              i32.eq
              br_if 4 (;@1;)
              local.get 8
              i32.const 2
              i32.sub
              i32.const 1
              i32.shr_u
              local.tee 10
              local.set 0
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 10
                  local.get 0
                  local.tee 7
                  i32.lt_u
                  br_if 0 (;@7;)
                  local.get 4
                  local.get 0
                  i32.const 24
                  i32.mul
                  i32.add
                  local.set 2
                  local.get 4
                  local.get 0
                  i32.const 1
                  i32.shl
                  local.tee 3
                  i32.const 1
                  i32.or
                  local.tee 6
                  i32.const 24
                  i32.mul
                  i32.add
                  local.set 0
                  block (result i32)  ;; label = @8
                    local.get 8
                    local.get 3
                    i32.const 2
                    i32.add
                    local.tee 11
                    i32.le_s
                    if  ;; label = @9
                      local.get 0
                      i32.load
                      br 1 (;@8;)
                    end
                    local.get 0
                    i32.const 24
                    i32.add
                    local.get 0
                    local.get 0
                    i32.load
                    local.tee 3
                    local.get 0
                    i32.load offset=24
                    local.tee 9
                    i32.lt_u
                    local.tee 12
                    select
                    local.set 0
                    local.get 11
                    local.get 6
                    local.get 12
                    select
                    local.set 6
                    local.get 3
                    local.get 9
                    local.get 3
                    local.get 9
                    i32.gt_u
                    select
                  end
                  local.get 2
                  i32.load
                  local.tee 11
                  i32.lt_u
                  br_if 0 (;@7;)
                  local.get 5
                  local.get 2
                  i32.load offset=20
                  i32.store offset=16
                  local.get 5
                  local.get 2
                  v128.load offset=4 align=4
                  v128.store align=8
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      local.get 0
                      local.tee 3
                      v128.load align=4
                      v128.store align=4
                      local.get 2
                      local.get 0
                      i64.load offset=16 align=4
                      i64.store offset=16 align=4
                      local.get 6
                      local.get 10
                      i32.gt_s
                      br_if 0 (;@9;)
                      local.get 4
                      local.get 6
                      i32.const 1
                      i32.shl
                      local.tee 2
                      i32.const 1
                      i32.or
                      local.tee 6
                      i32.const 24
                      i32.mul
                      i32.add
                      local.set 0
                      block (result i32)  ;; label = @10
                        local.get 8
                        local.get 2
                        i32.const 2
                        i32.add
                        local.tee 12
                        i32.le_s
                        if  ;; label = @11
                          local.get 0
                          i32.load
                          br 1 (;@10;)
                        end
                        local.get 0
                        i32.const 24
                        i32.add
                        local.get 0
                        local.get 0
                        i32.load
                        local.tee 2
                        local.get 0
                        i32.load offset=24
                        local.tee 9
                        i32.lt_u
                        local.tee 14
                        select
                        local.set 0
                        local.get 12
                        local.get 6
                        local.get 14
                        select
                        local.set 6
                        local.get 2
                        local.get 9
                        local.get 2
                        local.get 9
                        i32.gt_u
                        select
                      end
                      local.set 15
                      local.get 3
                      local.set 2
                      local.get 11
                      local.get 15
                      i32.le_u
                      br_if 1 (;@8;)
                    end
                  end
                  local.get 3
                  local.get 11
                  i32.store
                  local.get 3
                  local.get 5
                  v128.load align=8
                  v128.store offset=4 align=4
                  local.get 3
                  local.get 5
                  i32.load offset=16
                  i32.store offset=20
                end
                local.get 7
                i32.const 1
                i32.sub
                local.set 0
                local.get 7
                i32.const 0
                i32.gt_s
                br_if 0 (;@6;)
              end
              local.get 13
              i32.const 24
              i32.div_u
              local.set 0
              loop  ;; label = @6
                local.get 5
                local.get 4
                i64.load offset=16 align=4
                i64.store offset=16
                local.get 5
                local.get 4
                v128.load align=4
                v128.store align=8
                local.get 0
                local.tee 7
                i32.const 2
                i32.sub
                i32.const 1
                i32.shr_u
                local.set 8
                i32.const 0
                local.set 2
                local.get 4
                local.set 6
                loop  ;; label = @7
                  local.get 2
                  i32.const 1
                  i32.shl
                  local.tee 9
                  i32.const 1
                  i32.or
                  local.set 3
                  local.get 6
                  local.get 2
                  i32.const 24
                  i32.mul
                  i32.add
                  local.tee 2
                  i32.const 24
                  i32.add
                  local.set 0
                  block  ;; label = @8
                    local.get 7
                    local.get 9
                    i32.const 2
                    i32.add
                    local.tee 9
                    i32.le_s
                    if  ;; label = @9
                      local.get 3
                      local.set 2
                      br 1 (;@8;)
                    end
                    local.get 9
                    local.get 3
                    local.get 0
                    i32.load
                    local.get 2
                    i32.const 48
                    i32.add
                    local.tee 3
                    i32.load
                    i32.lt_u
                    local.tee 9
                    select
                    local.set 2
                    local.get 3
                    local.get 0
                    local.get 9
                    select
                    local.set 0
                  end
                  local.get 6
                  local.get 0
                  v128.load align=4
                  v128.store align=4
                  local.get 6
                  local.get 0
                  i32.const 16
                  i32.add
                  i64.load align=4
                  i64.store offset=16 align=4
                  local.get 0
                  local.set 6
                  local.get 2
                  local.get 8
                  i32.le_s
                  br_if 0 (;@7;)
                end
                block  ;; label = @7
                  local.get 1
                  i32.const 24
                  i32.sub
                  local.tee 1
                  local.get 0
                  i32.eq
                  if  ;; label = @8
                    local.get 0
                    local.get 5
                    v128.load align=8
                    v128.store align=4
                    local.get 0
                    local.get 5
                    i64.load offset=16
                    i64.store offset=16 align=4
                    br 1 (;@7;)
                  end
                  local.get 0
                  local.get 1
                  v128.load align=4
                  v128.store align=4
                  local.get 0
                  local.get 1
                  i32.const 16
                  i32.add
                  i64.load align=4
                  i64.store offset=16 align=4
                  local.get 1
                  local.get 5
                  i64.load
                  i64.store align=4
                  local.get 1
                  local.get 5
                  i64.load offset=8
                  i64.store offset=8 align=4
                  local.get 1
                  local.get 5
                  i64.load offset=16
                  i64.store offset=16 align=4
                  local.get 0
                  local.get 4
                  i32.sub
                  i32.const 24
                  i32.add
                  local.tee 2
                  i32.const 25
                  i32.lt_s
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load
                  local.tee 6
                  local.get 4
                  local.get 2
                  i32.const 24
                  i32.div_u
                  i32.const 2
                  i32.sub
                  i32.const 1
                  i32.shr_u
                  local.tee 2
                  i32.const 24
                  i32.mul
                  i32.add
                  local.tee 9
                  i32.load
                  i32.le_u
                  br_if 0 (;@7;)
                  local.get 5
                  local.get 0
                  i32.load offset=20
                  i32.store offset=40
                  local.get 5
                  local.get 0
                  v128.load offset=4 align=4
                  v128.store offset=24 align=8
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 0
                      local.get 9
                      local.tee 3
                      v128.load align=4
                      v128.store align=4
                      local.get 0
                      local.get 3
                      i64.load offset=16 align=4
                      i64.store offset=16 align=4
                      local.get 2
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 3
                      local.set 0
                      local.get 4
                      local.get 2
                      i32.const 1
                      i32.sub
                      i32.const 1
                      i32.shr_u
                      local.tee 2
                      i32.const 24
                      i32.mul
                      i32.add
                      local.tee 9
                      i32.load
                      local.get 6
                      i32.lt_u
                      br_if 1 (;@8;)
                    end
                  end
                  local.get 3
                  local.get 6
                  i32.store
                  local.get 3
                  local.get 5
                  v128.load offset=24 align=8
                  v128.store offset=4 align=4
                  local.get 3
                  local.get 5
                  i32.load offset=40
                  i32.store offset=20
                end
                local.get 7
                i32.const 1
                i32.sub
                local.set 0
                local.get 7
                i32.const 2
                i32.gt_s
                br_if 0 (;@6;)
              end
              br 4 (;@1;)
            end
            local.get 4
            local.get 8
            i32.const 1
            i32.shr_u
            i32.const 24
            i32.mul
            i32.add
            local.set 0
            local.get 14
            i32.load
            local.set 6
            block  ;; label = @5
              local.get 13
              i32.const 3073
              i32.ge_u
              if  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load
                  local.tee 7
                  local.get 4
                  i32.load
                  local.tee 8
                  i32.ge_u
                  if  ;; label = @8
                    local.get 6
                    local.get 7
                    i32.ge_u
                    br_if 1 (;@7;)
                    local.get 0
                    local.get 6
                    i32.store
                    local.get 14
                    local.get 7
                    i32.store
                    local.get 5
                    local.get 0
                    i32.load offset=20
                    i32.store offset=16
                    local.get 5
                    local.get 0
                    v128.load offset=4 align=4
                    v128.store align=8
                    local.get 0
                    local.get 10
                    i32.load offset=16
                    i32.store offset=20
                    local.get 0
                    local.get 10
                    i64.load offset=8 align=4
                    i64.store offset=12 align=4
                    local.get 0
                    local.get 10
                    i64.load align=4
                    i64.store offset=4 align=4
                    local.get 10
                    local.get 5
                    i32.load offset=16
                    i32.store offset=16
                    local.get 10
                    local.get 5
                    i64.load offset=8
                    i64.store offset=8 align=4
                    local.get 10
                    local.get 5
                    i64.load
                    i64.store align=4
                    local.get 0
                    i32.load
                    local.tee 6
                    local.get 4
                    i32.load
                    local.tee 7
                    i32.ge_u
                    br_if 1 (;@7;)
                    local.get 4
                    local.get 6
                    i32.store
                    local.get 0
                    local.get 7
                    i32.store
                    local.get 5
                    local.get 4
                    i32.const 20
                    i32.add
                    i32.load
                    i32.store offset=16
                    local.get 5
                    local.get 4
                    v128.load offset=4 align=4
                    v128.store align=8
                    local.get 4
                    local.get 0
                    i32.const 4
                    i32.add
                    local.tee 6
                    i32.const 16
                    i32.add
                    i32.load
                    i32.store offset=20
                    local.get 4
                    local.get 0
                    i64.load offset=12 align=4
                    i64.store offset=12 align=4
                    local.get 4
                    local.get 0
                    i64.load offset=4 align=4
                    i64.store offset=4 align=4
                    local.get 6
                    local.get 5
                    i32.load offset=16
                    i32.store offset=16
                    local.get 0
                    local.get 5
                    i64.load offset=8
                    i64.store offset=12 align=4
                    local.get 0
                    local.get 5
                    i64.load
                    i64.store offset=4 align=4
                    br 1 (;@7;)
                  end
                  local.get 6
                  local.get 7
                  i32.lt_u
                  if  ;; label = @8
                    local.get 4
                    local.get 6
                    i32.store
                    local.get 14
                    local.get 8
                    i32.store
                    local.get 5
                    local.get 4
                    i32.load offset=20
                    i32.store offset=16
                    local.get 5
                    local.get 4
                    v128.load offset=4 align=4
                    v128.store align=8
                    local.get 4
                    local.get 10
                    i32.load offset=16
                    i32.store offset=20
                    local.get 4
                    local.get 10
                    i64.load offset=8 align=4
                    i64.store offset=12 align=4
                    local.get 4
                    local.get 10
                    i64.load align=4
                    i64.store offset=4 align=4
                    local.get 10
                    local.get 5
                    i32.load offset=16
                    i32.store offset=16
                    local.get 10
                    local.get 5
                    i64.load offset=8
                    i64.store offset=8 align=4
                    local.get 10
                    local.get 5
                    i64.load
                    i64.store align=4
                    br 1 (;@7;)
                  end
                  local.get 4
                  local.get 7
                  i32.store
                  local.get 0
                  local.get 8
                  i32.store
                  local.get 5
                  local.get 4
                  i32.load offset=20
                  i32.store offset=16
                  local.get 5
                  local.get 4
                  v128.load offset=4 align=4
                  v128.store align=8
                  local.get 4
                  local.get 0
                  i32.load offset=20
                  i32.store offset=20
                  local.get 4
                  local.get 0
                  i64.load offset=12 align=4
                  i64.store offset=12 align=4
                  local.get 4
                  local.get 0
                  i64.load offset=4 align=4
                  i64.store offset=4 align=4
                  local.get 0
                  local.get 5
                  i32.load offset=16
                  i32.store offset=20
                  local.get 0
                  local.get 5
                  i64.load offset=8
                  i64.store offset=12 align=4
                  local.get 0
                  local.get 5
                  i64.load
                  i64.store offset=4 align=4
                  local.get 14
                  i32.load
                  local.tee 6
                  local.get 0
                  i32.load
                  local.tee 7
                  i32.ge_u
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 6
                  i32.store
                  local.get 14
                  local.get 7
                  i32.store
                  local.get 5
                  local.get 0
                  i32.const 4
                  i32.add
                  local.tee 6
                  i32.const 16
                  i32.add
                  i32.load
                  i32.store offset=16
                  local.get 5
                  local.get 0
                  v128.load offset=4 align=4
                  v128.store align=8
                  local.get 6
                  local.get 10
                  i32.load offset=16
                  i32.store offset=16
                  local.get 0
                  local.get 10
                  i64.load offset=8 align=4
                  i64.store offset=12 align=4
                  local.get 0
                  local.get 10
                  i64.load align=4
                  i64.store offset=4 align=4
                  local.get 10
                  local.get 5
                  i32.load offset=16
                  i32.store offset=16
                  local.get 10
                  local.get 5
                  i64.load offset=8
                  i64.store offset=8 align=4
                  local.get 10
                  local.get 5
                  i64.load
                  i64.store align=4
                end
                local.get 17
                i32.load
                local.set 7
                block  ;; label = @7
                  local.get 0
                  i32.const 24
                  i32.sub
                  local.tee 6
                  i32.load
                  local.tee 8
                  local.get 4
                  i32.load offset=24
                  local.tee 9
                  i32.ge_u
                  if  ;; label = @8
                    local.get 7
                    local.get 8
                    i32.ge_u
                    br_if 1 (;@7;)
                    local.get 6
                    local.get 7
                    i32.store
                    local.get 17
                    local.get 8
                    i32.store
                    local.get 5
                    local.get 0
                    i32.const 20
                    i32.sub
                    local.tee 7
                    i32.const 16
                    i32.add
                    i32.load
                    i32.store offset=16
                    local.get 5
                    local.get 7
                    v128.load align=4
                    v128.store align=8
                    local.get 7
                    local.get 12
                    i32.load offset=16
                    i32.store offset=16
                    local.get 7
                    local.get 12
                    i64.load offset=8 align=4
                    i64.store offset=8 align=4
                    local.get 7
                    local.get 12
                    i64.load align=4
                    i64.store align=4
                    local.get 12
                    local.get 5
                    i32.load offset=16
                    i32.store offset=16
                    local.get 12
                    local.get 5
                    i64.load offset=8
                    i64.store offset=8 align=4
                    local.get 12
                    local.get 5
                    i64.load
                    i64.store align=4
                    local.get 6
                    i32.load
                    local.tee 8
                    local.get 4
                    i32.load offset=24
                    local.tee 9
                    i32.ge_u
                    br_if 1 (;@7;)
                    local.get 4
                    local.get 8
                    i32.store offset=24
                    local.get 6
                    local.get 9
                    i32.store
                    local.get 5
                    local.get 4
                    i32.const 44
                    i32.add
                    i32.load
                    i32.store offset=16
                    local.get 5
                    local.get 4
                    v128.load offset=28 align=4
                    v128.store align=8
                    local.get 4
                    local.get 7
                    i32.load offset=16
                    i32.store offset=44
                    local.get 4
                    local.get 7
                    i64.load offset=8 align=4
                    i64.store offset=36 align=4
                    local.get 4
                    local.get 7
                    i64.load align=4
                    i64.store offset=28 align=4
                    local.get 7
                    local.get 5
                    i32.load offset=16
                    i32.store offset=16
                    local.get 7
                    local.get 5
                    i64.load offset=8
                    i64.store offset=8 align=4
                    local.get 7
                    local.get 5
                    i64.load
                    i64.store align=4
                    br 1 (;@7;)
                  end
                  local.get 7
                  local.get 8
                  i32.lt_u
                  if  ;; label = @8
                    local.get 4
                    local.get 7
                    i32.store offset=24
                    local.get 17
                    local.get 9
                    i32.store
                    local.get 5
                    local.get 4
                    i32.load offset=44
                    i32.store offset=16
                    local.get 5
                    local.get 4
                    v128.load offset=28 align=4
                    v128.store align=8
                    local.get 4
                    local.get 12
                    i32.load offset=16
                    i32.store offset=44
                    local.get 4
                    local.get 12
                    i64.load offset=8 align=4
                    i64.store offset=36 align=4
                    local.get 4
                    local.get 12
                    i64.load align=4
                    i64.store offset=28 align=4
                    local.get 12
                    local.get 5
                    i32.load offset=16
                    i32.store offset=16
                    local.get 12
                    local.get 5
                    i64.load offset=8
                    i64.store offset=8 align=4
                    local.get 12
                    local.get 5
                    i64.load
                    i64.store align=4
                    br 1 (;@7;)
                  end
                  local.get 4
                  local.get 8
                  i32.store offset=24
                  local.get 6
                  local.get 9
                  i32.store
                  local.get 5
                  local.get 4
                  i32.load offset=44
                  i32.store offset=16
                  local.get 5
                  local.get 4
                  v128.load offset=28 align=4
                  v128.store align=8
                  local.get 4
                  local.get 0
                  i32.const 20
                  i32.sub
                  local.tee 7
                  i32.const 16
                  i32.add
                  i32.load
                  i32.store offset=44
                  local.get 4
                  local.get 7
                  i64.load offset=8 align=4
                  i64.store offset=36 align=4
                  local.get 4
                  local.get 7
                  i64.load align=4
                  i64.store offset=28 align=4
                  local.get 7
                  local.get 5
                  i32.load offset=16
                  i32.store offset=16
                  local.get 7
                  local.get 5
                  i64.load offset=8
                  i64.store offset=8 align=4
                  local.get 7
                  local.get 5
                  i64.load
                  i64.store align=4
                  local.get 17
                  i32.load
                  local.tee 8
                  local.get 6
                  i32.load
                  local.tee 9
                  i32.ge_u
                  br_if 0 (;@7;)
                  local.get 6
                  local.get 8
                  i32.store
                  local.get 17
                  local.get 9
                  i32.store
                  local.get 5
                  local.get 7
                  i32.load offset=16
                  i32.store offset=16
                  local.get 5
                  local.get 7
                  v128.load align=4
                  v128.store align=8
                  local.get 7
                  local.get 12
                  i32.load offset=16
                  i32.store offset=16
                  local.get 7
                  local.get 12
                  i64.load offset=8 align=4
                  i64.store offset=8 align=4
                  local.get 7
                  local.get 12
                  i64.load align=4
                  i64.store align=4
                  local.get 12
                  local.get 5
                  i32.load offset=16
                  i32.store offset=16
                  local.get 12
                  local.get 5
                  i64.load offset=8
                  i64.store offset=8 align=4
                  local.get 12
                  local.get 5
                  i64.load
                  i64.store align=4
                end
                local.get 16
                i32.load
                local.set 7
                block  ;; label = @7
                  local.get 0
                  i32.load offset=24
                  local.tee 8
                  local.get 4
                  i32.load offset=48
                  local.tee 9
                  i32.ge_u
                  if  ;; label = @8
                    local.get 7
                    local.get 8
                    i32.ge_u
                    br_if 1 (;@7;)
                    local.get 0
                    local.get 7
                    i32.store offset=24
                    local.get 16
                    local.get 8
                    i32.store
                    local.get 5
                    local.get 0
                    i32.load offset=44
                    i32.store offset=16
                    local.get 5
                    local.get 0
                    v128.load offset=28 align=4
                    v128.store align=8
                    local.get 0
                    local.get 11
                    i32.load offset=16
                    i32.store offset=44
                    local.get 0
                    local.get 11
                    i64.load offset=8 align=4
                    i64.store offset=36 align=4
                    local.get 0
                    local.get 11
                    i64.load align=4
                    i64.store offset=28 align=4
                    local.get 11
                    local.get 5
                    i32.load offset=16
                    i32.store offset=16
                    local.get 11
                    local.get 5
                    i64.load offset=8
                    i64.store offset=8 align=4
                    local.get 11
                    local.get 5
                    i64.load
                    i64.store align=4
                    local.get 0
                    i32.load offset=24
                    local.tee 7
                    local.get 4
                    i32.load offset=48
                    local.tee 8
                    i32.ge_u
                    br_if 1 (;@7;)
                    local.get 4
                    local.get 7
                    i32.store offset=48
                    local.get 0
                    local.get 8
                    i32.store offset=24
                    local.get 5
                    local.get 4
                    i32.const 68
                    i32.add
                    i32.load
                    i32.store offset=16
                    local.get 5
                    local.get 4
                    v128.load offset=52 align=4
                    v128.store align=8
                    local.get 4
                    local.get 0
                    i32.const 28
                    i32.add
                    local.tee 7
                    i32.const 16
                    i32.add
                    i32.load
                    i32.store offset=68
                    local.get 4
                    local.get 0
                    i64.load offset=36 align=4
                    i64.store offset=60 align=4
                    local.get 4
                    local.get 0
                    i64.load offset=28 align=4
                    i64.store offset=52 align=4
                    local.get 7
                    local.get 5
                    i32.load offset=16
                    i32.store offset=16
                    local.get 0
                    local.get 5
                    i64.load offset=8
                    i64.store offset=36 align=4
                    local.get 0
                    local.get 5
                    i64.load
                    i64.store offset=28 align=4
                    br 1 (;@7;)
                  end
                  local.get 7
                  local.get 8
                  i32.lt_u
                  if  ;; label = @8
                    local.get 4
                    local.get 7
                    i32.store offset=48
                    local.get 16
                    local.get 9
                    i32.store
                    local.get 5
                    local.get 4
                    i32.load offset=68
                    i32.store offset=16
                    local.get 5
                    local.get 4
                    v128.load offset=52 align=4
                    v128.store align=8
                    local.get 4
                    local.get 11
                    i32.load offset=16
                    i32.store offset=68
                    local.get 4
                    local.get 11
                    i64.load offset=8 align=4
                    i64.store offset=60 align=4
                    local.get 4
                    local.get 11
                    i64.load align=4
                    i64.store offset=52 align=4
                    local.get 11
                    local.get 5
                    i32.load offset=16
                    i32.store offset=16
                    local.get 11
                    local.get 5
                    i64.load offset=8
                    i64.store offset=8 align=4
                    local.get 11
                    local.get 5
                    i64.load
                    i64.store align=4
                    br 1 (;@7;)
                  end
                  local.get 4
                  local.get 8
                  i32.store offset=48
                  local.get 0
                  local.get 9
                  i32.store offset=24
                  local.get 5
                  local.get 4
                  i32.load offset=68
                  i32.store offset=16
                  local.get 5
                  local.get 4
                  v128.load offset=52 align=4
                  v128.store align=8
                  local.get 4
                  local.get 0
                  i32.load offset=44
                  i32.store offset=68
                  local.get 4
                  local.get 0
                  i64.load offset=36 align=4
                  i64.store offset=60 align=4
                  local.get 4
                  local.get 0
                  i64.load offset=28 align=4
                  i64.store offset=52 align=4
                  local.get 0
                  local.get 5
                  i32.load offset=16
                  i32.store offset=44
                  local.get 0
                  local.get 5
                  i64.load offset=8
                  i64.store offset=36 align=4
                  local.get 0
                  local.get 5
                  i64.load
                  i64.store offset=28 align=4
                  local.get 16
                  i32.load
                  local.tee 7
                  local.get 0
                  i32.load offset=24
                  local.tee 8
                  i32.ge_u
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 7
                  i32.store offset=24
                  local.get 16
                  local.get 8
                  i32.store
                  local.get 5
                  local.get 0
                  i32.const 28
                  i32.add
                  local.tee 7
                  i32.const 16
                  i32.add
                  i32.load
                  i32.store offset=16
                  local.get 5
                  local.get 0
                  v128.load offset=28 align=4
                  v128.store align=8
                  local.get 7
                  local.get 11
                  i32.load offset=16
                  i32.store offset=16
                  local.get 0
                  local.get 11
                  i64.load offset=8 align=4
                  i64.store offset=36 align=4
                  local.get 0
                  local.get 11
                  i64.load align=4
                  i64.store offset=28 align=4
                  local.get 11
                  local.get 5
                  i32.load offset=16
                  i32.store offset=16
                  local.get 11
                  local.get 5
                  i64.load offset=8
                  i64.store offset=8 align=4
                  local.get 11
                  local.get 5
                  i64.load
                  i64.store align=4
                end
                local.get 0
                i32.load offset=24
                local.set 8
                block  ;; label = @7
                  local.get 0
                  i32.load
                  local.tee 9
                  local.get 6
                  i32.load
                  local.tee 13
                  i32.ge_u
                  if  ;; label = @8
                    local.get 8
                    local.get 9
                    i32.ge_u
                    br_if 1 (;@7;)
                    local.get 0
                    local.get 9
                    i32.store offset=24
                    local.get 0
                    local.get 8
                    i32.store
                    local.get 5
                    local.get 0
                    i32.load offset=20
                    i32.store offset=16
                    local.get 5
                    local.get 0
                    v128.load offset=4 align=4
                    v128.store align=8
                    local.get 0
                    local.get 0
                    i64.load offset=28 align=4
                    i64.store offset=4 align=4
                    local.get 0
                    local.get 0
                    i64.load offset=36 align=4
                    i64.store offset=12 align=4
                    local.get 0
                    local.get 0
                    i32.load offset=44
                    i32.store offset=20
                    local.get 0
                    local.get 5
                    v128.load align=8
                    v128.store offset=28 align=4
                    local.get 0
                    local.get 5
                    i32.load offset=16
                    i32.store offset=44
                    local.get 0
                    i32.load
                    local.tee 7
                    local.get 6
                    i32.load
                    local.tee 8
                    i32.ge_u
                    br_if 1 (;@7;)
                    local.get 6
                    local.get 7
                    i32.store
                    local.get 0
                    local.get 8
                    i32.store
                    local.get 5
                    local.get 0
                    i32.const 20
                    i32.sub
                    local.tee 6
                    i32.const 16
                    i32.add
                    i32.load
                    i32.store offset=16
                    local.get 5
                    local.get 6
                    v128.load align=4
                    v128.store align=8
                    local.get 6
                    local.get 0
                    i32.const 4
                    i32.add
                    local.tee 7
                    i32.const 16
                    i32.add
                    i32.load
                    i32.store offset=16
                    local.get 6
                    local.get 0
                    i64.load offset=12 align=4
                    i64.store offset=8 align=4
                    local.get 6
                    local.get 0
                    i64.load offset=4 align=4
                    i64.store align=4
                    local.get 7
                    local.get 5
                    i32.load offset=16
                    i32.store offset=16
                    local.get 0
                    local.get 5
                    i64.load offset=8
                    i64.store offset=12 align=4
                    local.get 0
                    local.get 5
                    i64.load
                    i64.store offset=4 align=4
                    br 1 (;@7;)
                  end
                  local.get 0
                  i32.const 20
                  i32.sub
                  local.set 7
                  local.get 8
                  local.get 9
                  i32.lt_u
                  if  ;; label = @8
                    local.get 6
                    local.get 8
                    i32.store
                    local.get 0
                    local.get 13
                    i32.store offset=24
                    local.get 5
                    local.get 7
                    i32.load offset=16
                    i32.store offset=16
                    local.get 5
                    local.get 7
                    v128.load align=4
                    v128.store align=8
                    local.get 7
                    local.get 0
                    i32.load offset=44
                    i32.store offset=16
                    local.get 7
                    local.get 0
                    i64.load offset=36 align=4
                    i64.store offset=8 align=4
                    local.get 7
                    local.get 0
                    i64.load offset=28 align=4
                    i64.store align=4
                    local.get 0
                    local.get 5
                    i32.load offset=16
                    i32.store offset=44
                    local.get 0
                    local.get 5
                    i64.load offset=8
                    i64.store offset=36 align=4
                    local.get 0
                    local.get 5
                    i64.load
                    i64.store offset=28 align=4
                    br 1 (;@7;)
                  end
                  local.get 6
                  local.get 9
                  i32.store
                  local.get 0
                  local.get 13
                  i32.store
                  local.get 5
                  local.get 7
                  i32.load offset=16
                  i32.store offset=16
                  local.get 5
                  local.get 7
                  v128.load align=4
                  v128.store align=8
                  local.get 7
                  local.get 0
                  i32.load offset=20
                  i32.store offset=16
                  local.get 7
                  local.get 0
                  i64.load offset=12 align=4
                  i64.store offset=8 align=4
                  local.get 7
                  local.get 0
                  i64.load offset=4 align=4
                  i64.store align=4
                  local.get 0
                  local.get 5
                  i32.load offset=16
                  i32.store offset=20
                  local.get 0
                  local.get 5
                  i64.load offset=8
                  i64.store offset=12 align=4
                  local.get 0
                  local.get 5
                  i64.load
                  i64.store offset=4 align=4
                  local.get 0
                  i32.load offset=24
                  local.tee 6
                  local.get 0
                  i32.load
                  local.tee 7
                  i32.ge_u
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 7
                  i32.store offset=24
                  local.get 0
                  local.get 6
                  i32.store
                  local.get 5
                  local.get 0
                  i32.const 4
                  i32.add
                  local.tee 6
                  i32.const 16
                  i32.add
                  i32.load
                  i32.store offset=16
                  local.get 5
                  local.get 0
                  v128.load offset=4 align=4
                  v128.store align=8
                  local.get 6
                  local.get 0
                  i32.load offset=44
                  i32.store offset=16
                  local.get 0
                  local.get 0
                  i64.load offset=36 align=4
                  i64.store offset=12 align=4
                  local.get 0
                  local.get 0
                  i64.load offset=28 align=4
                  i64.store offset=4 align=4
                  local.get 0
                  local.get 5
                  i32.load offset=16
                  i32.store offset=44
                  local.get 0
                  local.get 5
                  i64.load offset=8
                  i64.store offset=36 align=4
                  local.get 0
                  local.get 5
                  i64.load
                  i64.store offset=28 align=4
                end
                local.get 4
                i32.load
                local.set 6
                local.get 4
                local.get 0
                i32.load
                i32.store
                local.get 0
                local.get 6
                i32.store
                local.get 5
                local.get 4
                i32.const 20
                i32.add
                i32.load
                i32.store offset=16
                local.get 5
                local.get 4
                v128.load offset=4 align=4
                v128.store align=8
                local.get 4
                local.get 0
                i32.load offset=20
                i32.store offset=20
                local.get 4
                local.get 0
                i64.load offset=12 align=4
                i64.store offset=12 align=4
                local.get 4
                local.get 0
                i64.load offset=4 align=4
                i64.store offset=4 align=4
                local.get 0
                local.get 5
                i32.load offset=16
                i32.store offset=20
                local.get 0
                local.get 5
                i64.load offset=8
                i64.store offset=12 align=4
                local.get 0
                local.get 5
                i64.load
                i64.store offset=4 align=4
                br 1 (;@5;)
              end
              local.get 4
              i32.load
              local.tee 7
              local.get 0
              i32.load
              local.tee 8
              i32.ge_u
              if  ;; label = @6
                local.get 6
                local.get 7
                i32.ge_u
                br_if 1 (;@5;)
                local.get 4
                local.get 6
                i32.store
                local.get 14
                local.get 7
                i32.store
                local.get 5
                local.get 4
                i32.const 20
                i32.add
                i32.load
                i32.store offset=16
                local.get 5
                local.get 4
                v128.load offset=4 align=4
                v128.store align=8
                local.get 4
                local.get 10
                i32.load offset=16
                i32.store offset=20
                local.get 4
                local.get 10
                i64.load offset=8 align=4
                i64.store offset=12 align=4
                local.get 4
                local.get 10
                i64.load align=4
                i64.store offset=4 align=4
                local.get 10
                local.get 5
                i32.load offset=16
                i32.store offset=16
                local.get 10
                local.get 5
                i64.load offset=8
                i64.store offset=8 align=4
                local.get 10
                local.get 5
                i64.load
                i64.store align=4
                local.get 4
                i32.load
                local.tee 6
                local.get 0
                i32.load
                local.tee 7
                i32.ge_u
                br_if 1 (;@5;)
                local.get 0
                local.get 6
                i32.store
                local.get 4
                local.get 7
                i32.store
                local.get 5
                local.get 0
                i32.load offset=20
                i32.store offset=16
                local.get 5
                local.get 0
                v128.load offset=4 align=4
                v128.store align=8
                local.get 0
                local.get 4
                i32.const 4
                i32.add
                local.tee 6
                i32.const 16
                i32.add
                i32.load
                i32.store offset=20
                local.get 0
                local.get 4
                i64.load offset=12 align=4
                i64.store offset=12 align=4
                local.get 0
                local.get 4
                i64.load offset=4 align=4
                i64.store offset=4 align=4
                local.get 6
                local.get 5
                i32.load offset=16
                i32.store offset=16
                local.get 4
                local.get 5
                i64.load offset=8
                i64.store offset=12 align=4
                local.get 4
                local.get 5
                i64.load
                i64.store offset=4 align=4
                br 1 (;@5;)
              end
              local.get 6
              local.get 7
              i32.lt_u
              if  ;; label = @6
                local.get 0
                local.get 6
                i32.store
                local.get 14
                local.get 8
                i32.store
                local.get 5
                local.get 0
                i32.load offset=20
                i32.store offset=16
                local.get 5
                local.get 0
                v128.load offset=4 align=4
                v128.store align=8
                local.get 0
                local.get 10
                i32.load offset=16
                i32.store offset=20
                local.get 0
                local.get 10
                i64.load offset=8 align=4
                i64.store offset=12 align=4
                local.get 0
                local.get 10
                i64.load align=4
                i64.store offset=4 align=4
                local.get 10
                local.get 5
                i32.load offset=16
                i32.store offset=16
                local.get 10
                local.get 5
                i64.load offset=8
                i64.store offset=8 align=4
                local.get 10
                local.get 5
                i64.load
                i64.store align=4
                br 1 (;@5;)
              end
              local.get 0
              local.get 7
              i32.store
              local.get 4
              local.get 8
              i32.store
              local.get 5
              local.get 0
              i32.load offset=20
              i32.store offset=16
              local.get 5
              local.get 0
              v128.load offset=4 align=4
              v128.store align=8
              local.get 0
              local.get 4
              i32.const 20
              i32.add
              i32.load
              i32.store offset=20
              local.get 0
              local.get 4
              i32.const 12
              i32.add
              i64.load align=4
              i64.store offset=12 align=4
              local.get 0
              local.get 4
              i64.load offset=4 align=4
              i64.store offset=4 align=4
              local.get 4
              local.get 5
              i32.load offset=16
              i32.store offset=20
              local.get 4
              local.get 5
              i64.load offset=8
              i64.store offset=12 align=4
              local.get 4
              local.get 5
              i64.load
              i64.store offset=4 align=4
              local.get 14
              i32.load
              local.tee 0
              local.get 4
              i32.load
              local.tee 6
              i32.ge_u
              br_if 0 (;@5;)
              local.get 4
              local.get 0
              i32.store
              local.get 14
              local.get 6
              i32.store
              local.get 5
              local.get 4
              i32.const 4
              i32.add
              local.tee 0
              i32.const 16
              i32.add
              i32.load
              i32.store offset=16
              local.get 5
              local.get 4
              v128.load offset=4 align=4
              v128.store align=8
              local.get 0
              local.get 10
              i32.load offset=16
              i32.store offset=16
              local.get 4
              local.get 10
              i64.load offset=8 align=4
              i64.store offset=12 align=4
              local.get 4
              local.get 10
              i64.load align=4
              i64.store offset=4 align=4
              local.get 10
              local.get 5
              i32.load offset=16
              i32.store offset=16
              local.get 10
              local.get 5
              i64.load offset=8
              i64.store offset=8 align=4
              local.get 10
              local.get 5
              i64.load
              i64.store align=4
            end
            local.get 2
            i32.const 1
            i32.sub
            local.set 2
            local.get 4
            i32.load
            local.set 13
            block  ;; label = @5
              local.get 3
              i32.const 1
              i32.and
              local.tee 18
              br_if 0 (;@5;)
              local.get 4
              i32.const 24
              i32.sub
              i32.load
              local.get 13
              i32.lt_u
              br_if 0 (;@5;)
              local.get 5
              local.get 4
              i32.load offset=20
              i32.store offset=40
              local.get 5
              local.get 4
              v128.load offset=4 align=4
              v128.store offset=24 align=8
              local.get 4
              local.tee 6
              local.set 0
              block  ;; label = @6
                local.get 14
                i32.load
                local.get 13
                i32.gt_u
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 6
                    i32.load offset=24
                    local.get 6
                    i32.const 24
                    i32.add
                    local.tee 0
                    local.set 6
                    local.get 13
                    i32.le_u
                    br_if 0 (;@8;)
                    br 2 (;@6;)
                  end
                  unreachable
                end
                loop  ;; label = @7
                  local.get 0
                  i32.const 24
                  i32.add
                  local.tee 0
                  local.get 1
                  i32.ge_u
                  br_if 1 (;@6;)
                  local.get 13
                  local.get 0
                  i32.load
                  i32.ge_u
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              local.get 1
              local.tee 6
              i32.lt_u
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 13
                  local.get 6
                  i32.const 24
                  i32.sub
                  local.tee 6
                  i32.load
                  i32.lt_u
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              local.get 6
              i32.lt_u
              if  ;; label = @6
                local.get 6
                i32.load
                local.set 15
                local.get 0
                i32.load
                local.set 9
                loop  ;; label = @7
                  local.get 0
                  local.get 15
                  i32.store
                  local.get 6
                  local.get 9
                  i32.store
                  local.get 5
                  local.get 0
                  i32.const 20
                  i32.add
                  i32.load
                  i32.store offset=16
                  local.get 5
                  local.get 0
                  v128.load offset=4 align=4
                  v128.store align=8
                  local.get 0
                  local.get 6
                  i32.const 20
                  i32.add
                  i32.load
                  i32.store offset=20
                  local.get 0
                  local.get 6
                  i32.const 12
                  i32.add
                  i64.load align=4
                  i64.store offset=12 align=4
                  local.get 0
                  local.get 6
                  i64.load offset=4 align=4
                  i64.store offset=4 align=4
                  local.get 6
                  local.get 5
                  i32.load offset=16
                  i32.store offset=20
                  local.get 6
                  local.get 5
                  i64.load offset=8
                  i64.store offset=12 align=4
                  local.get 6
                  local.get 5
                  i64.load
                  i64.store offset=4 align=4
                  loop  ;; label = @8
                    local.get 0
                    i32.load offset=24
                    local.set 9
                    local.get 0
                    i32.const 24
                    i32.add
                    local.set 0
                    local.get 9
                    local.get 13
                    i32.le_u
                    br_if 0 (;@8;)
                  end
                  loop  ;; label = @8
                    local.get 13
                    local.get 6
                    i32.const 24
                    i32.sub
                    local.tee 6
                    i32.load
                    local.tee 15
                    i32.lt_u
                    br_if 0 (;@8;)
                  end
                  local.get 0
                  local.get 6
                  i32.lt_u
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              i32.const 24
              i32.sub
              local.tee 3
              local.get 4
              i32.ne
              if  ;; label = @6
                local.get 4
                local.get 3
                v128.load align=4
                v128.store align=4
                local.get 4
                local.get 3
                i64.load offset=16 align=4
                i64.store offset=16 align=4
              end
              local.get 3
              local.get 13
              i32.store
              local.get 0
              i32.const 20
              i32.sub
              local.tee 3
              local.get 5
              i32.load offset=40
              i32.store offset=16
              local.get 3
              local.get 5
              v128.load offset=24 align=8
              v128.store align=4
              i32.const 0
              local.set 3
              br 2 (;@3;)
            end
            local.get 5
            local.get 4
            i32.load offset=20
            i32.store offset=40
            local.get 5
            local.get 4
            v128.load offset=4 align=4
            v128.store offset=24 align=8
            local.get 4
            local.set 7
            loop  ;; label = @5
              local.get 7
              local.tee 0
              i32.const 24
              i32.add
              local.set 7
              local.get 0
              i32.load offset=24
              local.tee 9
              local.get 13
              i32.lt_u
              br_if 0 (;@5;)
            end
            local.get 1
            local.set 8
            block  ;; label = @5
              local.get 0
              local.get 4
              i32.eq
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 7
                  local.get 8
                  i32.ge_u
                  br_if 2 (;@5;)
                  local.get 8
                  i32.const 24
                  i32.sub
                  local.tee 8
                  i32.load
                  local.get 13
                  i32.ge_u
                  br_if 0 (;@7;)
                  br 2 (;@5;)
                end
                unreachable
              end
              loop  ;; label = @6
                local.get 8
                i32.const 24
                i32.sub
                local.tee 8
                i32.load
                local.get 13
                i32.ge_u
                br_if 0 (;@6;)
              end
            end
            local.get 8
            local.get 7
            local.tee 0
            i32.gt_u
            if  ;; label = @5
              local.get 8
              i32.load
              local.set 15
              local.get 8
              local.set 6
              loop  ;; label = @6
                local.get 0
                local.get 15
                i32.store
                local.get 6
                local.get 9
                i32.store
                local.get 5
                local.get 0
                i32.const 20
                i32.add
                i32.load
                i32.store offset=16
                local.get 5
                local.get 0
                v128.load offset=4 align=4
                v128.store align=8
                local.get 0
                local.get 6
                i32.const 20
                i32.add
                i32.load
                i32.store offset=20
                local.get 0
                local.get 6
                i32.const 12
                i32.add
                i64.load align=4
                i64.store offset=12 align=4
                local.get 0
                local.get 6
                i64.load offset=4 align=4
                i64.store offset=4 align=4
                local.get 6
                local.get 5
                i32.load offset=16
                i32.store offset=20
                local.get 6
                local.get 5
                i64.load offset=8
                i64.store offset=12 align=4
                local.get 6
                local.get 5
                i64.load
                i64.store offset=4 align=4
                loop  ;; label = @7
                  local.get 0
                  i32.load offset=24
                  local.set 9
                  local.get 0
                  i32.const 24
                  i32.add
                  local.set 0
                  local.get 9
                  local.get 13
                  i32.lt_u
                  br_if 0 (;@7;)
                end
                loop  ;; label = @7
                  local.get 6
                  i32.const 24
                  i32.sub
                  local.tee 6
                  i32.load
                  local.tee 15
                  local.get 13
                  i32.ge_u
                  br_if 0 (;@7;)
                end
                local.get 0
                local.get 6
                i32.lt_u
                br_if 0 (;@6;)
              end
            end
            local.get 0
            i32.const 24
            i32.sub
            local.tee 6
            local.get 4
            i32.ne
            if  ;; label = @5
              local.get 4
              local.get 6
              v128.load align=4
              v128.store align=4
              local.get 4
              local.get 6
              i64.load offset=16 align=4
              i64.store offset=16 align=4
            end
            local.get 6
            local.get 13
            i32.store
            local.get 0
            i32.const 20
            i32.sub
            local.tee 9
            local.get 5
            i32.load offset=40
            i32.store offset=16
            local.get 9
            local.get 5
            v128.load offset=24 align=8
            v128.store align=4
            local.get 7
            local.get 8
            i32.ge_u
            if  ;; label = @5
              local.get 4
              local.get 6
              call $fn_4358
              local.set 7
              local.get 0
              local.get 1
              call $fn_4358
              if  ;; label = @6
                local.get 6
                local.set 1
                local.get 4
                local.set 0
                local.get 7
                i32.eqz
                br_if 4 (;@2;)
                br 5 (;@1;)
              end
              local.get 7
              br_if 2 (;@3;)
            end
            local.get 4
            local.get 6
            local.get 2
            local.get 18
            call $fn_4359
            i32.const 0
            local.set 3
            br 1 (;@3;)
          end
        end
      end
      local.get 4
      local.get 4
      i32.const 24
      i32.add
      local.get 4
      i32.const 48
      i32.add
      local.get 1
      i32.const 24
      i32.sub
      call $fn_2327
    end
    local.get 5
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 4360
  ;; Public source: skia::textlayout::TextLine::getMetrics() const | modules/skparagraph/src/TextLine.cpp | match: exact
  (func $fn_4360 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 v128 f32 f32 f64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
    local.get 0
    i64.const 0
    i64.store offset=88
    local.get 0
    i64.const 5183643170566569984
    i64.store offset=40
    local.get 0
    v128.const i32x4 0xe0000000 0x47efffff 0xe0000000 0xc7efffff
    v128.store offset=24 align=8
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=48 align=8
    local.get 0
    i32.const 0
    i32.store8 offset=16
    local.get 0
    i32.const -64
    i32.sub
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
    local.get 0
    i32.const 0
    i32.store offset=80
    local.get 0
    local.get 0
    i32.const 88
    i32.add
    i32.store offset=84
    local.get 1
    i32.load
    call $fn_1180
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 1
      i32.load
      local.tee 4
      i32.load offset=588
      local.tee 2
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      local.get 4
      i32.load offset=584
      local.tee 6
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.load
      i32.store
      local.get 1
      i32.load offset=16
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      local.get 6
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.load
      i32.store offset=8
      local.get 1
      i32.load offset=24
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      local.get 6
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.load
      i32.store offset=4
      local.get 1
      i32.load offset=32
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      local.get 6
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.load
      i32.store offset=12
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=48
          local.tee 2
          local.get 1
          i32.load offset=44
          i32.ne
          if  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.const 1
              i32.sub
              local.tee 2
              i32.const 0
              i32.ge_s
              if  ;; label = @6
                local.get 2
                local.get 4
                i32.load offset=516
                i32.lt_s
                br_if 1 (;@5;)
              end
              unreachable
            end
            local.get 4
            i32.load offset=512
            local.get 2
            i32.const 36
            i32.mul
            i32.add
            local.get 1
            i32.load
            local.set 4
            i32.const 1
            local.set 6
            i32.load8_u offset=30
            br_if 2 (;@2;)
            local.get 1
            i32.load offset=96
            br_if 2 (;@2;)
            local.get 1
            i32.load offset=48
            local.set 2
            br 1 (;@3;)
          end
          i32.const 1
          local.set 6
          local.get 1
          i32.load offset=96
          br_if 1 (;@2;)
        end
        local.get 2
        local.get 4
        i32.load offset=516
        i32.const 1
        i32.sub
        i32.eq
        local.set 6
      end
      local.get 0
      local.get 6
      i32.store8 offset=16
      local.get 0
      local.get 1
      f32.load offset=132
      f32.neg
      f64.promote_f32
      local.tee 10
      f64.store offset=24
      local.get 1
      f32.load offset=136
      local.set 8
      local.get 0
      local.get 10
      f64.store offset=40
      local.get 0
      local.get 8
      f64.promote_f32
      f64.store offset=32
      local.get 1
      f32.load offset=76
      local.set 8
      local.get 0
      local.get 1
      i32.const 72
      i32.add
      v128.load64_zero align=4
      f64x2.promote_low_f32x4
      local.tee 7
      local.get 7
      i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 4 5 6 7
      v128.store offset=48 align=8
      local.get 4
      i32.load8_u offset=355
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 7
        v128.const i32x4 0x00000000 0x40590000 0x00000000 0x40590000
        f64x2.mul
        v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
        f64x2.add
        f64x2.floor
        local.tee 7
        f64x2.extract_lane 0
        f32.demote_f64
        f32x4.splat
        local.get 7
        f64x2.extract_lane 1
        f32.demote_f64
        f32x4.replace_lane 1
        v128.const i32x4 0x42c80000 0x42c80000 0x42c80000 0x42c80000
        f32x4.div
        local.get 7
        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
        f64x2.promote_low_f32x4
        v128.store offset=48 align=8
      end
      local.get 1
      f32.load offset=84
      local.set 9
      local.get 0
      local.get 1
      f32.load offset=88
      local.get 1
      f32.load offset=80
      f32.add
      f64.promote_f32
      f64.store offset=64
      local.get 0
      local.get 8
      local.get 9
      f32.const 0x0p+0 (;=0;)
      f32.add
      f32.add
      local.get 1
      f32.load offset=108
      f32.sub
      f64.promote_f32
      f64.store offset=72
      local.get 0
      local.get 1
      local.get 4
      i32.load offset=612
      i32.sub
      i32.const 180
      i32.div_s
      i32.store offset=80
      local.get 5
      local.get 0
      i32.store offset=16
      local.get 5
      local.get 1
      i32.store offset=12
      local.get 5
      i32.const 1831488
      i32.store offset=8
      local.get 5
      local.get 5
      i32.const 8
      i32.add
      local.tee 4
      i32.store offset=24
      local.get 1
      i32.const 0
      local.get 4
      call $fn_1084
      block  ;; label = @2
        local.get 4
        local.get 5
        i32.load offset=24
        local.tee 0
        i32.eq
        if (result i32)  ;; label = @3
          i32.const 16
        else
          local.get 0
          i32.eqz
          br_if 1 (;@2;)
          i32.const 20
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
      local.get 5
      i32.const 32
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 4361
  ;; Public source: skia::textlayout::(anonymous namespace)::isolateClusterGlyphs(skia::textlayout::ParagraphImpl const*, skia::textlayout::Run const*, skia::textlayout::Cluster const*, skia::textlayout::SkRange<unsigned long>, bool) | modules/skparagraph/src/TextLine.cpp | match: exact
  (func $fn_4361 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 10
    global.set 0
    local.get 10
    local.get 1
    i32.const 8
    i32.add
    local.tee 14
    local.get 3
    i64.load offset=4 align=4
    local.tee 15
    i32.wrap_i64
    local.tee 9
    i32.add
    local.tee 1
    i32.store offset=12
    local.get 3
    i32.const 12
    i32.add
    local.set 11
    local.get 3
    i32.const 16
    i32.add
    local.set 12
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load offset=16
          local.get 3
          i32.load offset=12
          i32.sub
          local.tee 7
          i32.const 2
          i32.ge_u
          if (result i32)  ;; label = @4
            local.get 1
            local.get 15
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            local.tee 13
            local.get 9
            i32.sub
            call $fn_1970
            local.get 7
            i32.eq
            br_if 1 (;@3;)
            local.get 3
            i32.load offset=4
          else
            local.get 9
          end
          local.get 4
          i32.lt_u
          br_if 1 (;@2;)
          local.get 12
          i32.load
          local.set 7
          local.get 11
          i32.load
          local.set 8
          br 2 (;@1;)
        end
        local.get 11
        i32.load
        local.set 7
        local.get 12
        i32.load
        local.set 8
        local.get 9
        local.get 13
        i32.lt_u
        if  ;; label = @3
          local.get 13
          local.get 14
          i32.add
          local.set 9
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 10
            i32.const 12
            i32.add
            local.get 9
            call $fn_573
            drop
            block  ;; label = @5
              local.get 1
              local.get 14
              i32.sub
              local.tee 1
              local.get 4
              i32.lt_u
              br_if 0 (;@5;)
              local.get 1
              local.get 5
              i32.ge_u
              br_if 0 (;@5;)
              local.get 7
              block (result i32)  ;; label = @6
                local.get 2
                i32.load8_u offset=181
                i32.const 1
                i32.and
                i32.eqz
                if  ;; label = @7
                  local.get 11
                  i32.load
                  local.get 3
                  i32.add
                  br 1 (;@6;)
                end
                local.get 12
                i32.load
                local.get 3
                i32.const -1
                i32.xor
                i32.add
              end
              local.tee 1
              i32.const 1
              i32.add
              local.tee 13
              local.get 7
              local.get 13
              i32.gt_u
              select
              local.set 7
              local.get 1
              local.get 8
              local.get 1
              local.get 8
              i32.lt_u
              select
              local.set 8
            end
            local.get 3
            i32.const 1
            i32.add
            local.set 3
            local.get 10
            i32.load offset=12
            local.tee 1
            local.get 9
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 7
        local.get 8
        i32.gt_u
        br_if 1 (;@1;)
      end
      local.get 11
      local.get 12
      local.get 6
      local.get 2
      i32.load8_u offset=181
      i32.const 1
      i32.and
      i32.eqz
      i32.xor
      select
      i32.load
      local.tee 8
      local.set 7
    end
    local.get 0
    local.get 7
    i32.store offset=4
    local.get 0
    local.get 8
    i32.store
    local.get 10
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 4362
  ;; Public source: skia::textlayout::(anonymous namespace)::shouldIsolateCluster(skia::textlayout::ParagraphImpl const*, skia::textlayout::Cluster const*) | modules/skparagraph/src/TextLine.cpp | match: exact
  (func $fn_4362 (type 72) (param i32 i64) (result i32)
    (local i32 i32 i32 i32 i32)
    i32.const 1
    local.set 2
    block  ;; label = @1
      local.get 1
      i32.wrap_i64
      local.tee 4
      local.get 1
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      local.tee 5
      i32.lt_u
      if (result i32)  ;; label = @2
        local.get 0
        i32.load offset=528
        local.set 6
        local.get 4
        local.set 2
        loop  ;; label = @3
          local.get 4
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 2
          local.get 6
          i32.ge_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=524
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.const 1
          i32.shr_u
          i32.const 1
          i32.and
          local.get 3
          i32.add
          local.set 3
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        i32.const 2
        i32.lt_u
      else
        i32.const 1
      end
      return
    end
    unreachable)
  ;; Function 4363
  (func $fn_4363 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 240
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i64.load offset=4 align=4
    local.set 10
    local.get 2
    i32.load
    local.tee 3
    local.set 8
    i32.const -1
    local.set 5
    local.get 0
    i32.load
    local.set 6
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 3
        local.get 6
        i32.load offset=504
        i32.lt_s
        br_if 1 (;@1;)
      end
      unreachable
    end
    local.get 6
    i32.load offset=500
    local.get 3
    i32.const 192
    i32.mul
    i32.add
    local.set 9
    block  ;; label = @1
      local.get 10
      i32.wrap_i64
      local.tee 3
      local.get 10
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      local.tee 7
      i32.ge_u
      br_if 0 (;@1;)
      local.get 9
      i32.load8_u offset=181
      i32.const 1
      i32.and
      i32.eqz
      if  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.const 0
            i32.ge_s
            if  ;; label = @5
              local.get 3
              local.get 6
              i32.load offset=472
              i32.lt_s
              br_if 1 (;@4;)
            end
            unreachable
          end
          local.get 6
          i32.load offset=468
          local.get 3
          i32.const 284
          i32.mul
          i32.add
          i32.load offset=4
          local.get 2
          i32.load offset=8
          i32.ge_u
          if  ;; label = @4
            local.get 3
            local.set 5
            br 3 (;@1;)
          end
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 7
          i32.ne
          br_if 0 (;@3;)
          br 2 (;@1;)
        end
        unreachable
      end
      loop  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 3
            local.get 6
            i32.load offset=472
            i32.lt_s
            br_if 1 (;@3;)
          end
          unreachable
        end
        local.get 6
        i32.load offset=468
        local.get 3
        i32.const 284
        i32.mul
        i32.add
        i32.load offset=4
        local.get 2
        i32.load offset=4
        i32.ge_u
        if  ;; label = @3
          local.get 3
          local.set 5
          br 2 (;@1;)
        end
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 7
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 6
      i32.load offset=628
      local.tee 7
      if  ;; label = @2
        local.get 6
        i32.load offset=624
        local.tee 3
        local.get 7
        i32.const 200
        i32.mul
        i32.add
        local.set 7
        loop  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.load
            local.get 8
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=4
            local.get 5
            i32.ne
            br_if 0 (;@4;)
            i32.const 192
            call $allocate_or_abort_207
            local.tee 1
            local.get 3
            i32.load offset=24
            i32.store offset=16
            local.get 1
            local.get 3
            v128.load offset=8 align=4
            v128.store align=4
            local.get 3
            i32.load offset=28
            local.tee 0
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 1
            local.get 0
            i32.store offset=20
            local.get 1
            local.get 3
            i64.load offset=39 align=1
            i64.store offset=31 align=1
            local.get 1
            local.get 3
            i64.load offset=32 align=4
            i64.store offset=24 align=4
            local.get 1
            local.get 3
            i32.load offset=80
            i32.store offset=72
            local.get 1
            local.get 3
            i32.const -64
            i32.sub
            v128.load align=4
            v128.store offset=56 align=4
            local.get 1
            local.get 3
            v128.load offset=48 align=4
            v128.store offset=40 align=4
            local.get 3
            i32.load offset=84
            local.tee 0
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.atomic.rmw.add
              drop
            end
            local.get 1
            local.get 0
            i32.store offset=76
            local.get 3
            i32.load offset=88
            local.set 2
            local.get 3
            i32.load offset=92
            local.set 0
            local.get 4
            i64.const 536870911
            i64.store offset=24
            local.get 4
            i32.const 8
            i32.store offset=16
            local.get 4
            i32.const 224
            i32.add
            local.get 4
            i32.const 16
            i32.add
            local.get 0
            f64.const 0x1p+0 (;=1;)
            call $fn_220
            local.get 4
            i32.load offset=228
            local.set 5
            local.get 1
            local.get 4
            i32.load offset=224
            local.tee 6
            i32.store offset=80
            local.get 1
            local.get 0
            i32.store offset=84
            local.get 1
            local.get 5
            i32.const 2
            i32.shr_u
            i32.const 1
            i32.or
            i32.store offset=88
            block  ;; label = @5
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.const 3
              i32.shl
              local.tee 0
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              local.get 2
              local.get 0
              memory.copy
            end
            local.get 1
            i32.const 92
            i32.add
            local.get 3
            i32.const 100
            i32.add
            i32.const 96
            memory.copy
            block  ;; label = @5
              local.get 3
              i32.load offset=196
              local.tee 0
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.const 1853300
              i32.eq
              br_if 0 (;@5;)
              local.get 0
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 1
            local.get 0
            i32.store offset=188
            br 3 (;@1;)
          end
          local.get 3
          i32.const 200
          i32.add
          local.tee 3
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      local.get 0
      i64.load offset=4 align=4
      local.tee 10
      i64.store offset=8
      local.get 4
      local.get 10
      i64.store offset=16
      local.get 6
      local.get 4
      i32.const 8
      i32.add
      local.get 1
      local.get 2
      call $fn_3003
      local.set 1
      local.get 0
      i32.load
      local.set 7
      local.get 4
      local.get 5
      i32.store offset=20
      local.get 4
      local.get 8
      i32.store offset=16
      local.get 4
      local.get 1
      i32.load offset=16
      i32.store offset=40
      local.get 4
      local.get 1
      v128.load align=4
      v128.store offset=24 align=4
      local.get 1
      i32.load offset=20
      local.tee 0
      if  ;; label = @2
        local.get 0
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 4
      local.get 0
      i32.store offset=44
      local.get 4
      local.get 1
      i64.load offset=31 align=1
      i64.store offset=55 align=1
      local.get 4
      local.get 1
      i64.load offset=24 align=4
      i64.store offset=48 align=4
      local.get 4
      local.get 1
      i32.load offset=72
      i32.store offset=96
      local.get 4
      local.get 1
      v128.load offset=56 align=4
      v128.store offset=80 align=4
      local.get 4
      local.get 1
      v128.load offset=40 align=4
      v128.store offset=64 align=4
      local.get 1
      i32.load offset=76
      local.tee 0
      if  ;; label = @2
        local.get 0
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 4
      local.get 0
      i32.store offset=100
      local.get 1
      i32.load offset=80
      local.set 2
      local.get 1
      i32.load offset=84
      local.set 0
      local.get 4
      i64.const 536870911
      i64.store offset=232
      local.get 4
      i32.const 8
      i32.store offset=224
      local.get 4
      i32.const 216
      i32.add
      local.get 4
      i32.const 224
      i32.add
      local.get 0
      f64.const 0x1p+0 (;=1;)
      call $fn_220
      local.get 4
      local.get 0
      i32.store offset=108
      local.get 4
      local.get 4
      i32.load offset=216
      local.tee 3
      i32.store offset=104
      local.get 4
      local.get 4
      i32.load offset=220
      i32.const 2
      i32.shr_u
      i32.const 1
      i32.or
      i32.store offset=112
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 3
        i32.shl
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 2
        local.get 0
        memory.copy
      end
      local.get 4
      i32.const 116
      i32.add
      local.get 1
      i32.const 92
      i32.add
      i32.const 96
      memory.copy
      local.get 4
      i32.const 212
      i32.add
      local.set 0
      block  ;; label = @2
        local.get 1
        i32.load offset=188
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const 1853300
        i32.eq
        br_if 0 (;@2;)
        local.get 2
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 0
      local.get 2
      i32.store
      local.get 0
      local.get 4
      i32.const 16
      i32.add
      local.set 6
      global.get 0
      i32.const 32
      i32.sub
      local.tee 3
      global.set 0
      block  ;; label = @2
        local.get 7
        i32.const 624
        i32.add
        local.tee 0
        i32.load offset=4
        local.tee 5
        local.get 0
        i32.load offset=8
        i32.const 1
        i32.shr_u
        i32.lt_s
        if  ;; label = @3
          local.get 0
          i32.load
          local.get 5
          i32.const 200
          i32.mul
          i32.add
          local.tee 5
          local.get 6
          i64.load align=4
          i64.store align=4
          local.get 5
          i32.const 8
          i32.add
          local.get 6
          i32.const 8
          i32.add
          call $fn_3001
          br 1 (;@2;)
        end
        local.get 5
        i32.const 21474836
        i32.ge_u
        if  ;; label = @3
          call $fn_230
          local.get 0
          i32.load offset=4
          local.set 5
        end
        local.get 3
        i64.const 21474836
        i64.store offset=24
        local.get 3
        i32.const 200
        i32.store offset=16
        local.get 3
        i32.const 8
        i32.add
        local.get 3
        i32.const 16
        i32.add
        local.get 5
        i32.const 1
        i32.add
        f64.const 0x1.8p+0 (;=1.5;)
        call $fn_220
        local.get 3
        i32.load offset=8
        local.get 0
        i32.load offset=4
        i32.const 200
        i32.mul
        i32.add
        local.tee 5
        local.get 6
        i64.load align=4
        i64.store align=4
        local.get 5
        i32.const 8
        i32.add
        local.get 6
        i32.const 8
        i32.add
        call $fn_3001
        local.get 3
        i64.load offset=8
        local.tee 10
        i32.wrap_i64
        local.set 7
        i32.const 0
        local.set 6
        local.get 0
        i32.load offset=4
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          loop  ;; label = @4
            local.get 7
            local.get 6
            i32.const 200
            i32.mul
            local.tee 5
            i32.add
            local.tee 8
            local.get 0
            i32.load
            local.get 5
            i32.add
            local.tee 9
            i64.load align=4
            i64.store align=4
            local.get 8
            i32.const 8
            i32.add
            local.get 9
            i32.const 8
            i32.add
            call $fn_3001
            local.get 0
            i32.load
            local.get 5
            i32.add
            local.tee 5
            i32.const 196
            i32.add
            call $fn_209
            drop
            local.get 5
            i32.load8_u offset=96
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 5
              i32.load offset=88
              call $free_if_nonzero_208
            end
            block  ;; label = @5
              local.get 5
              i32.load offset=84
              local.tee 8
              i32.eqz
              br_if 0 (;@5;)
              local.get 8
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 8
              call $free_if_nonzero_208
            end
            block  ;; label = @5
              local.get 5
              i32.load offset=28
              local.tee 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 5
              local.get 5
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 6
            i32.const 1
            i32.add
            local.tee 6
            local.get 0
            i32.load offset=4
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load8_u offset=8
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load
          call $free_if_nonzero_208
        end
        local.get 0
        local.get 7
        i32.store
        local.get 0
        local.get 10
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.const 200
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
      local.get 3
      i32.const 32
      i32.add
      global.set 0
      call $fn_209
      drop
      local.get 4
      i32.load8_u offset=112
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 4
        i32.load offset=104
        call $free_if_nonzero_208
      end
      block  ;; label = @2
        local.get 4
        i32.load offset=100
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        call $free_if_nonzero_208
      end
      local.get 4
      i32.load offset=44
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
    i32.const 240
    i32.add
    global.set 0
    local.get 1)
  ;; Function 4364
  (func $fn_4364 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 272
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load
          i32.load8_u
          br_if 0 (;@3;)
          local.get 1
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
          local.get 1
          local.get 0
          i32.load offset=4
          local.tee 5
          i32.load
          local.tee 3
          i32.load offset=504
          i32.ge_s
          br_if 1 (;@2;)
          local.get 2
          local.get 3
          i32.load offset=500
          local.get 1
          i32.const 192
          i32.mul
          i32.add
          local.tee 1
          i32.load offset=16
          i32.store offset=56
          local.get 2
          local.get 1
          v128.load align=4
          v128.store offset=40 align=8
          local.get 1
          i32.load offset=20
          local.tee 3
          if  ;; label = @4
            local.get 3
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 2
          local.get 3
          i32.store offset=60
          local.get 2
          local.get 1
          i64.load offset=31 align=1
          i64.store offset=71 align=1
          local.get 2
          local.get 1
          i64.load offset=24 align=4
          i64.store offset=64
          local.get 2
          local.get 1
          i32.load offset=72
          i32.store offset=112
          local.get 2
          local.get 1
          v128.load offset=56 align=4
          v128.store offset=96 align=8
          local.get 2
          local.get 1
          v128.load offset=40 align=4
          v128.store offset=80 align=8
          local.get 1
          i32.load offset=76
          local.tee 3
          if  ;; label = @4
            local.get 3
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 2
          local.get 3
          i32.store offset=116
          local.get 1
          i32.load offset=80
          local.set 4
          local.get 1
          i32.load offset=84
          local.set 3
          local.get 2
          i64.const 536870911
          i64.store offset=248
          local.get 2
          i32.const 8
          i32.store offset=240
          local.get 2
          i32.const 232
          i32.add
          local.get 2
          i32.const 240
          i32.add
          local.get 3
          f64.const 0x1p+0 (;=1;)
          call $fn_220
          local.get 2
          local.get 3
          i32.store offset=124
          local.get 2
          local.get 2
          i32.load offset=232
          local.tee 6
          i32.store offset=120
          local.get 2
          local.get 2
          i32.load offset=236
          i32.const 2
          i32.shr_u
          i32.const 1
          i32.or
          i32.store offset=128
          block  ;; label = @4
            local.get 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.const 3
            i32.shl
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            local.get 4
            local.get 3
            memory.copy
          end
          local.get 2
          i32.const 132
          i32.add
          local.get 1
          i32.const 92
          i32.add
          i32.const 96
          memory.copy
          local.get 2
          i32.const 228
          i32.add
          local.set 3
          block  ;; label = @4
            local.get 1
            i32.load offset=188
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const 1853300
            i32.eq
            br_if 0 (;@4;)
            local.get 1
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 3
          local.get 1
          i32.store
          local.get 3
          block  ;; label = @4
            local.get 5
            i32.load offset=44
            local.tee 3
            local.get 2
            i64.load offset=52 align=4
            local.tee 11
            i32.wrap_i64
            local.tee 1
            local.get 1
            local.get 3
            i32.lt_u
            select
            local.tee 8
            local.get 11
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            local.tee 3
            local.get 5
            i32.load offset=48
            local.tee 4
            local.get 3
            local.get 4
            i32.lt_u
            select
            local.tee 7
            i32.ge_u
            br_if 0 (;@4;)
            local.get 5
            i32.load offset=36
            local.set 4
            local.get 5
            i32.load offset=40
            local.set 6
            local.get 5
            i32.load
            local.set 10
            local.get 2
            local.get 8
            i64.extend_i32_u
            local.get 7
            i64.extend_i32_u
            i64.const 32
            i64.shl
            i64.or
            local.tee 11
            i64.store offset=16
            local.get 2
            local.get 11
            i64.store offset=32
            local.get 2
            i32.const 240
            i32.add
            local.get 10
            local.get 2
            i32.const 16
            i32.add
            call $fn_4342
            local.get 5
            i32.load
            local.set 5
            local.get 2
            local.get 4
            local.get 1
            local.get 1
            local.get 4
            i32.lt_u
            select
            local.tee 1
            i32.store offset=24
            local.get 2
            local.get 3
            local.get 6
            local.get 3
            local.get 6
            i32.lt_u
            select
            local.tee 3
            local.get 1
            local.get 1
            local.get 3
            i32.lt_u
            select
            i32.store offset=28
            local.get 2
            local.get 2
            i64.load offset=24 align=4
            i64.store offset=8
            local.get 2
            i32.const 232
            i32.add
            local.get 5
            local.get 2
            i32.const 8
            i32.add
            call $fn_4342
            local.get 0
            i32.load offset=20
            local.set 3
            local.get 0
            i32.load offset=16
            local.set 6
            local.get 0
            i32.load offset=12
            local.set 8
            local.get 0
            i32.load
            local.set 5
            local.get 2
            i32.load offset=244
            local.set 4
            local.get 2
            i32.load offset=240
            local.set 1
            local.get 0
            i32.load offset=8
            i32.load8_u
            local.get 2
            i32.load8_u offset=221
            i32.const 1
            i32.and
            i32.eq
            if  ;; label = @5
              local.get 4
              i32.eqz
              br_if 1 (;@4;)
              local.get 5
              i32.load8_u
              br_if 1 (;@4;)
              local.get 1
              local.get 4
              i32.const 36
              i32.mul
              i32.add
              local.set 4
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  i32.load8_u
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load offset=232
                  local.get 2
                  i32.load offset=236
                  i32.const 36
                  i32.mul
                  i32.add
                  local.get 1
                  i32.le_u
                  local.tee 0
                  local.get 8
                  i32.load8_u
                  i32.eqz
                  i32.and
                  br_if 0 (;@7;)
                  local.get 3
                  local.get 3
                  i32.load
                  local.tee 7
                  i32.const 1
                  i32.add
                  i32.store
                  local.get 2
                  local.get 7
                  i32.store offset=264
                  local.get 2
                  local.get 1
                  i32.store offset=268
                  local.get 2
                  local.get 0
                  i32.store8 offset=263
                  local.get 6
                  i32.load offset=16
                  local.tee 0
                  i32.eqz
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 2
                  i32.const 268
                  i32.add
                  local.get 2
                  i32.const 264
                  i32.add
                  local.get 2
                  i32.const 263
                  i32.add
                  local.get 0
                  i32.load
                  i32.load offset=24
                  call_indirect (type 8)
                  br_if 0 (;@7;)
                  local.get 5
                  i32.const 1
                  i32.store8
                end
                local.get 1
                i32.const 36
                i32.add
                local.tee 1
                local.get 4
                i32.ne
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            local.get 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.load8_u
            br_if 0 (;@4;)
            local.get 1
            local.get 4
            i32.const 36
            i32.mul
            i32.add
            local.set 0
            loop  ;; label = @5
              local.get 0
              i32.const 36
              i32.sub
              local.set 0
              block  ;; label = @6
                local.get 5
                i32.load8_u
                br_if 0 (;@6;)
                local.get 2
                i32.load offset=232
                local.get 2
                i32.load offset=236
                i32.const 36
                i32.mul
                i32.add
                local.get 0
                i32.le_u
                local.tee 4
                local.get 8
                i32.load8_u
                i32.eqz
                i32.and
                br_if 0 (;@6;)
                local.get 3
                local.get 3
                i32.load
                local.tee 7
                i32.const 1
                i32.add
                i32.store
                local.get 2
                local.get 7
                i32.store offset=264
                local.get 2
                local.get 0
                i32.store offset=268
                local.get 2
                local.get 4
                i32.store8 offset=263
                local.get 6
                i32.load offset=16
                local.tee 4
                i32.eqz
                br_if 5 (;@1;)
                local.get 4
                local.get 2
                i32.const 268
                i32.add
                local.get 2
                i32.const 264
                i32.add
                local.get 2
                i32.const 263
                i32.add
                local.get 4
                i32.load
                i32.load offset=24
                call_indirect (type 8)
                br_if 0 (;@6;)
                local.get 5
                i32.const 1
                i32.store8
              end
              local.get 0
              local.get 1
              i32.ne
              br_if 0 (;@5;)
            end
          end
          call $fn_209
          drop
          local.get 2
          i32.load8_u offset=128
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 2
            i32.load offset=120
            call $free_if_nonzero_208
          end
          block  ;; label = @4
            local.get 2
            i32.load offset=116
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
          local.get 2
          i32.load offset=60
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 2
        i32.const 272
        i32.add
        global.set 0
        return
      end
      unreachable
    end
    call $fn_237
    unreachable)
  ;; Function 4365
  ;; Public source: skia::textlayout::TextLine::buildTextBlob(skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&) | modules/skparagraph/src/TextLine.cpp | match: close
  (func $fn_4365 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 i64 i64 v128 v128 f64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 5
    global.set 0
    local.get 2
    i32.load
    call $fn_1303
    i32.eqz
    if  ;; label = @1
      local.get 0
      block (result i32)  ;; label = @2
        local.get 0
        i32.load offset=172
        local.tee 3
        local.get 0
        i32.load offset=176
        i32.lt_u
        if  ;; label = @3
          local.get 3
          i32.const 0
          i32.const 112
          memory.fill
          local.get 3
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=12 align=4
          local.get 3
          i32.const 0
          i32.store offset=60
          local.get 3
          i64.const 4647714815446351872
          i64.store offset=52 align=4
          local.get 3
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=28 align=4
          local.get 3
          i64.const 4575657221408423936
          i64.store offset=44 align=4
          local.get 3
          i32.const 0
          i32.store8 offset=64
          local.get 3
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=88 align=4
          local.get 3
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=68 align=4
          local.get 3
          i32.const 0
          i32.store8 offset=84
          local.get 3
          i32.const 112
          i32.add
          br 1 (;@2;)
        end
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=172
            local.get 0
            i32.load offset=168
            local.tee 4
            i32.sub
            local.tee 6
            i32.const 112
            i32.div_s
            i32.const 1
            i32.add
            local.tee 3
            i32.const 38347923
            i32.lt_u
            if  ;; label = @5
              i32.const 38347922
              local.get 0
              i32.load offset=176
              local.get 4
              i32.sub
              i32.const 112
              i32.div_s
              local.tee 4
              i32.const 1
              i32.shl
              local.tee 7
              local.get 3
              local.get 3
              local.get 7
              i32.lt_u
              select
              local.get 4
              i32.const 19173961
              i32.ge_u
              select
              local.tee 10
              if  ;; label = @6
                local.get 10
                i32.const 38347923
                i32.ge_u
                br_if 2 (;@4;)
                local.get 10
                i32.const 112
                i32.mul
                call $allocate_or_abort_207
                local.set 12
              end
              local.get 6
              local.get 12
              i32.add
              local.tee 6
              i32.const 0
              i32.const 112
              memory.fill
              local.get 6
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=12 align=4
              local.get 6
              i32.const 0
              i32.store offset=60
              local.get 6
              i64.const 4647714815446351872
              i64.store offset=52 align=4
              local.get 6
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=28 align=4
              local.get 6
              i64.const 4575657221408423936
              i64.store offset=44 align=4
              local.get 6
              i32.const 0
              i32.store8 offset=64
              local.get 6
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=88 align=4
              local.get 6
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=68 align=4
              local.get 6
              i32.const 0
              i32.store8 offset=84
              local.get 0
              i32.load offset=168
              local.tee 3
              local.set 8
              local.get 0
              i32.load offset=172
              local.tee 4
              local.set 11
              local.get 6
              local.get 4
              local.get 3
              i32.sub
              i32.const -112
              i32.div_s
              i32.const 112
              i32.mul
              i32.add
              local.tee 13
              local.set 4
              global.get 0
              i32.const 16
              i32.sub
              local.tee 7
              global.set 0
              local.get 8
              local.get 11
              i32.ne
              if  ;; label = @6
                i32.const 1831056
                i64.load
                local.set 20
                loop  ;; label = @7
                  local.get 3
                  i32.load
                  local.set 9
                  local.get 3
                  i32.const 0
                  i32.store
                  local.get 4
                  local.get 9
                  i32.store
                  local.get 3
                  i64.load offset=4 align=4
                  local.set 21
                  local.get 4
                  i32.const 255
                  i32.store8 offset=64
                  local.get 4
                  i32.const 0
                  i32.store8 offset=12
                  local.get 4
                  local.get 21
                  i64.store offset=4 align=4
                  local.get 3
                  i32.load8_u offset=64
                  local.tee 9
                  i32.const 255
                  i32.ne
                  if  ;; label = @8
                    local.get 7
                    local.get 4
                    i32.const 12
                    i32.add
                    i32.store offset=4
                    local.get 7
                    local.get 20
                    i64.store offset=8
                    local.get 7
                    i32.const 4
                    i32.add
                    local.get 3
                    i32.const 12
                    i32.add
                    local.get 7
                    i32.const 8
                    i32.add
                    local.get 9
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    call_indirect (type 2)
                    local.get 4
                    local.get 9
                    i32.store8 offset=64
                  end
                  local.get 4
                  local.get 3
                  v128.load offset=68 align=4
                  v128.store offset=68 align=4
                  local.get 4
                  local.get 3
                  i32.load offset=108
                  i32.store offset=108
                  local.get 4
                  local.get 3
                  i64.load offset=100 align=4
                  i64.store offset=100 align=4
                  local.get 4
                  local.get 3
                  v128.load offset=84 align=4
                  v128.store offset=84 align=4
                  local.get 4
                  i32.const 112
                  i32.add
                  local.set 4
                  local.get 3
                  i32.const 112
                  i32.add
                  local.tee 3
                  local.get 11
                  i32.ne
                  br_if 0 (;@7;)
                end
                i32.const 1831048
                i64.load
                local.set 20
                loop  ;; label = @7
                  local.get 8
                  i32.load8_u offset=64
                  local.tee 3
                  i32.const 255
                  i32.ne
                  if  ;; label = @8
                    local.get 7
                    local.get 20
                    i64.store offset=8
                    local.get 7
                    i32.const 4
                    i32.add
                    local.get 8
                    i32.const 12
                    i32.add
                    local.get 7
                    i32.const 8
                    i32.add
                    local.get 3
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    call_indirect (type 2)
                  end
                  local.get 8
                  i32.const 255
                  i32.store8 offset=64
                  block  ;; label = @8
                    local.get 8
                    i32.load
                    local.tee 3
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 3
                    i32.const -1
                    i32.atomic.rmw.add
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 3
                    call $fn_756
                    call $free_if_nonzero_208
                  end
                  local.get 8
                  i32.const 112
                  i32.add
                  local.tee 8
                  local.get 11
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 7
              i32.const 16
              i32.add
              global.set 0
              local.get 0
              local.get 6
              i32.const 112
              i32.add
              local.tee 4
              i32.store offset=172
              local.get 0
              i32.load offset=168
              local.set 3
              local.get 0
              local.get 13
              i32.store offset=168
              local.get 0
              i32.load offset=176
              drop
              local.get 0
              local.get 12
              local.get 10
              i32.const 112
              i32.mul
              i32.add
              i32.store offset=176
              local.get 3
              if  ;; label = @6
                local.get 3
                call $free
              end
              local.get 4
              br 2 (;@3;)
            end
            call $fn_225
            unreachable
          end
          call $fn_237
          unreachable
        end
      end
      local.tee 3
      i32.store offset=172
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load8_u offset=148
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 5
                i32.const 0
                i32.store8 offset=12
                local.get 5
                i32.const 255
                i32.store8 offset=64
                local.get 1
                i32.load8_u offset=204
                local.tee 4
                i32.const 255
                i32.ne
                br_if 1 (;@5;)
                local.get 3
                i32.const 48
                i32.sub
                local.tee 4
                i32.load8_u
                local.tee 6
                i32.const 255
                i32.eq
                br_if 3 (;@3;)
                local.get 5
                i32.const 1831048
                i64.load
                i64.store offset=72
                local.get 5
                i32.const 68
                i32.add
                local.get 3
                i32.const 100
                i32.sub
                local.get 5
                i32.const 72
                i32.add
                local.get 6
                i32.const 2
                i32.shl
                i32.add
                i32.load
                call_indirect (type 2)
                local.get 4
                i32.const 255
                i32.store8
                br 3 (;@3;)
              end
              local.get 3
              i32.const 48
              i32.sub
              i32.load8_u
              br_if 1 (;@4;)
              local.get 3
              i32.const 100
              i32.sub
              local.get 1
              i32.load offset=84
              call $via_paint_set_color_int_625
              br 3 (;@2;)
            end
            local.get 5
            local.get 5
            i32.const 12
            i32.add
            local.tee 6
            i32.store offset=68
            local.get 5
            i32.const 1831064
            i64.load
            i64.store offset=72
            local.get 5
            i32.const 68
            i32.add
            local.tee 7
            local.get 1
            i32.const 152
            i32.add
            local.get 5
            i32.const 72
            i32.add
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            local.tee 8
            i32.load
            call_indirect (type 2)
            local.get 5
            local.get 4
            i32.store8 offset=64
            local.get 5
            local.get 3
            i32.const 100
            i32.sub
            local.tee 4
            i32.store offset=68
            local.get 5
            i32.const 1831072
            i64.load
            i64.store offset=72
            local.get 7
            local.get 4
            local.get 6
            local.get 8
            i32.load
            call_indirect (type 4)
            br 1 (;@3;)
          end
          call $fn_237
          unreachable
        end
        local.get 5
        i32.load8_u offset=64
        local.tee 4
        i32.const 255
        i32.eq
        br_if 0 (;@2;)
        local.get 5
        i32.const 1831048
        i64.load
        i64.store offset=72
        local.get 5
        i32.const 68
        i32.add
        local.get 5
        i32.const 12
        i32.add
        local.get 5
        i32.const 72
        i32.add
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.load
        call_indirect (type 2)
      end
      local.get 3
      i32.const 112
      i32.sub
      local.set 6
      local.get 3
      i32.const 8
      i32.sub
      local.get 2
      i32.load
      i32.store
      local.get 3
      i32.const 4
      i32.sub
      local.get 2
      i32.load offset=4
      i32.store
      local.get 5
      i32.const 12
      i32.add
      local.tee 4
      i32.const 0
      i32.store offset=36
      local.get 4
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 4
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=4
      local.get 4
      i32.const 0
      i32.store8 offset=32
      local.get 2
      i32.load
      local.get 4
      local.get 2
      i32.load offset=4
      local.get 2
      i32.load offset=8
      call $fn_3007
      local.get 3
      i32.const 28
      i32.sub
      local.get 2
      i32.load8_u offset=36
      local.tee 7
      i32.store8
      block (result f32)  ;; label = @2
        local.get 7
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 0
          f32.load offset=136
          f64.promote_f32
          local.get 0
          f32.load offset=132
          f64.promote_f32
          f64.sub
          local.get 0
          f32.load offset=140
          f64.promote_f32
          f64.add
          call $fn_429
          local.set 24
          local.get 0
          f32.load offset=84
          f32.const 0x0p+0 (;=0;)
          f32.add
          local.tee 15
          local.get 2
          f32.load offset=28
          f32.const 0x0p+0 (;=0;)
          local.get 24
          f32.demote_f64
          local.get 0
          f32.load offset=76
          f32.sub
          local.tee 16
          local.get 16
          f32.const 0x0p+0 (;=0;)
          f32.lt
          select
          f32.add
          f32.add
          local.set 16
          local.get 2
          f32.load offset=24
          local.get 0
          f32.load offset=88
          local.get 0
          f32.load offset=80
          f32.add
          local.tee 14
          f32.add
          local.set 17
          local.get 2
          f32.load offset=16
          local.get 14
          f32.add
          local.set 14
          local.get 2
          f32.load offset=20
          local.get 15
          f32.add
          br 1 (;@2;)
        end
        local.get 0
        f32.load offset=84
        f32.const 0x0p+0 (;=0;)
        f32.add
        local.tee 15
        local.get 2
        f32.load offset=28
        f32.add
        local.set 16
        local.get 0
        f32.load offset=88
        local.get 0
        f32.load offset=80
        f32.add
        local.tee 14
        local.get 2
        f32.load offset=24
        f32.add
        local.set 17
        local.get 14
        local.get 2
        f32.load offset=16
        f32.add
        local.set 14
        local.get 15
        local.get 2
        f32.load offset=20
        f32.add
      end
      local.set 15
      local.get 3
      i32.const 12
      i32.sub
      local.get 16
      f32.store
      local.get 3
      i32.const 16
      i32.sub
      local.get 17
      f32.store
      local.get 3
      i32.const 20
      i32.sub
      local.get 15
      f32.store
      local.get 3
      i32.const 24
      i32.sub
      local.get 14
      f32.store
      local.get 1
      f32.load offset=60
      local.set 16
      local.get 0
      f32.load offset=104
      local.set 17
      local.get 0
      f32.load offset=112
      local.set 14
      local.get 5
      i32.const 72
      i32.add
      local.get 4
      call $fn_2568
      local.get 5
      i32.load offset=72
      local.set 7
      local.get 5
      i32.const 0
      i32.store offset=72
      local.get 6
      i32.load
      local.set 1
      local.get 6
      local.get 7
      i32.store
      block  ;; label = @2
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        call $fn_756
        call $free_if_nonzero_208
      end
      block  ;; label = @2
        local.get 5
        i32.load offset=72
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        call $fn_756
        call $free_if_nonzero_208
      end
      local.get 6
      i32.load
      local.tee 1
      if  ;; label = @2
        local.get 3
        i32.const 44
        i32.sub
        local.tee 6
        local.get 1
        v128.load offset=4 align=4
        local.tee 22
        local.get 6
        v128.load align=4
        local.tee 23
        local.get 22
        local.get 23
        i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
        local.get 23
        local.get 22
        i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
        f32x4.lt
        v128.bitselect
        v128.store align=4
      end
      local.get 2
      f32.load offset=12
      local.set 15
      local.get 0
      f32.load offset=80
      local.set 18
      local.get 0
      f32.load offset=88
      local.set 19
      local.get 3
      i32.const 104
      i32.sub
      local.get 0
      f32.load offset=84
      f32.const 0x0p+0 (;=0;)
      f32.add
      local.get 16
      local.get 14
      f32.const 0x1p-1 (;=0.5;)
      f32.mul
      local.get 17
      f32.sub
      f32.add
      f64.promote_f32
      f64.const 0x1p-1 (;=0.5;)
      f64.add
      f64.floor
      f32.demote_f64
      f32.add
      f32.store
      local.get 3
      i32.const 108
      i32.sub
      local.get 15
      local.get 19
      local.get 18
      f32.add
      f32.add
      f32.store
      local.get 4
      call $fn_1536
    end
    local.get 5
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 4366
  ;; Public source: skia::textlayout::InternalLineMetrics::runTop(skia::textlayout::Run const*, skia::textlayout::LineMetricStyle) const | modules/skparagraph/src/TextLine.cpp | match: exact
  (func $fn_4366 (type 49) (param i32 i32 i32) (result f32)
    (local f32 f32 f32)
    local.get 0
    f32.load offset=8
    local.tee 3
    f32.const 0x1p-1 (;=0.5;)
    f32.mul
    local.get 0
    f32.load
    local.tee 4
    f32.sub
    local.get 1
    i32.const 168
    i32.const 100
    local.get 2
    select
    i32.add
    f32.load
    local.get 1
    f32.load offset=164
    f32.add
    f32.add
    local.get 0
    f32.load offset=4
    local.tee 5
    f64.promote_f32
    local.get 4
    f64.promote_f32
    f64.sub
    local.get 3
    f64.promote_f32
    f64.add
    call $fn_429
    f32.demote_f64
    local.get 3
    local.get 5
    local.get 4
    f32.sub
    f32.add
    f32.sub
    f32.add)
  ;; Function 4367
  ;; Public source: skia::textlayout::TextLine::ensureTextBlobCachePopulated() | modules/skparagraph/src/TextLine.cpp | match: exact
  (func $fn_4367 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=165
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=8
            local.get 0
            i32.load offset=4
            i32.sub
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=64
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=96
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=100
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=60
            i32.load
            local.tee 3
            i32.const 0
            i32.lt_s
            br_if 3 (;@1;)
            local.get 3
            local.get 0
            i32.load
            local.tee 1
            i32.load offset=504
            i32.ge_s
            br_if 3 (;@1;)
            local.get 1
            i32.load offset=500
            local.get 3
            i32.const 192
            i32.mul
            i32.add
            call $fn_1303
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=40
            local.get 0
            i32.load offset=36
            i32.eq
            br_if 2 (;@2;)
            local.get 0
            i32.load
            local.set 3
            block  ;; label = @5
              local.get 0
              i32.load offset=4
              local.tee 1
              i32.const 0
              i32.ge_s
              if  ;; label = @6
                local.get 1
                local.get 3
                i32.load offset=472
                i32.lt_s
                br_if 1 (;@5;)
              end
              unreachable
            end
            local.get 3
            i32.load offset=468
            local.get 1
            i32.const 284
            i32.mul
            i32.add
            local.set 5
            local.get 0
            i32.load offset=64
            i32.const 0
            i32.le_s
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=60
            i32.load
            local.tee 3
            i32.const 0
            i32.lt_s
            br_if 3 (;@1;)
            local.get 3
            local.get 0
            i32.load
            local.tee 1
            i32.load offset=504
            i32.ge_s
            br_if 3 (;@1;)
            local.get 1
            i32.load offset=500
            local.set 1
            local.get 2
            local.get 0
            i32.load offset=128
            i32.store offset=48
            local.get 2
            local.get 0
            i64.load offset=120 align=4
            i64.store offset=40
            local.get 2
            local.get 0
            v128.load offset=104 align=4
            v128.store offset=24 align=8
            local.get 2
            i32.const 24
            i32.add
            local.tee 6
            local.get 1
            local.get 3
            i32.const 192
            i32.mul
            i32.add
            local.tee 3
            local.get 0
            i32.load8_u offset=163
            call $fn_4366
            local.set 9
            local.get 3
            i32.const 172
            i32.const 104
            local.get 0
            i32.load8_u offset=164
            select
            i32.add
            f32.load
            local.set 11
            local.get 3
            i32.const 168
            i32.const 100
            local.get 0
            i32.load8_u offset=163
            select
            i32.add
            f32.load
            local.set 12
            local.get 3
            f32.load offset=164
            local.set 10
            local.get 0
            f32.load offset=72
            local.set 13
            local.get 0
            i32.load
            local.set 1
            block  ;; label = @5
              local.get 0
              i32.load offset=36
              local.tee 4
              i32.const 0
              i32.ge_s
              if  ;; label = @6
                local.get 4
                local.get 1
                i32.load offset=516
                i32.lt_s
                br_if 1 (;@5;)
              end
              unreachable
            end
            local.get 2
            local.get 1
            i32.load offset=512
            local.get 4
            i32.const 36
            i32.mul
            i32.add
            local.tee 7
            local.get 0
            i32.load
            local.set 1
            block  ;; label = @5
              local.get 0
              i32.load offset=40
              i32.const 1
              i32.sub
              local.tee 4
              i32.const 0
              i32.ge_s
              if  ;; label = @6
                local.get 4
                local.get 1
                i32.load offset=516
                i32.lt_s
                br_if 1 (;@5;)
              end
              unreachable
            end
            local.get 1
            i32.load offset=512
            local.get 4
            i32.const 36
            i32.mul
            i32.add
            local.tee 1
            local.get 3
            i32.load8_u offset=181
            i32.const 1
            i32.and
            local.tee 4
            select
            local.tee 8
            i32.const 12
            i32.const 16
            local.get 8
            i32.load8_u offset=30
            select
            i32.add
            i32.load
            local.get 1
            local.get 7
            local.get 4
            select
            i32.load offset=12
            local.tee 1
            i32.sub
            i32.store offset=32
            local.get 2
            local.get 1
            i32.store offset=28
            local.get 2
            local.get 3
            i32.store offset=24
            local.get 3
            local.get 1
            call $fn_1661
            local.set 14
            local.get 2
            i32.const 0
            i32.store8 offset=60
            local.get 2
            i32.const 0
            i32.store offset=56
            local.get 2
            local.get 9
            local.get 10
            local.get 11
            f32.add
            local.get 10
            local.get 12
            f32.add
            f32.sub
            f32.add
            f32.store offset=52
            local.get 2
            local.get 13
            f32.const 0x0p+0 (;=0;)
            f32.add
            f32.store offset=48
            local.get 2
            local.get 9
            f32.store offset=44
            local.get 2
            i32.const 0
            i32.store offset=40
            local.get 2
            local.get 14
            f32.neg
            f32.store offset=36
            local.get 2
            local.get 2
            i64.load offset=16 align=4
            i64.store offset=8
            local.get 0
            local.get 5
            i32.const 8
            i32.add
            local.get 6
            call $fn_4365
            br 1 (;@3;)
          end
          local.get 2
          local.get 0
          i32.store offset=28
          local.get 2
          i32.const 1831344
          i32.store offset=24
          local.get 2
          local.get 2
          i32.const 24
          i32.add
          local.tee 1
          i32.store offset=40
          local.get 0
          i32.const 0
          local.get 1
          call $fn_1084
          local.get 1
          local.get 2
          i32.load offset=40
          local.tee 3
          i32.eq
          if (result i32)  ;; label = @4
            i32.const 16
          else
            local.get 3
            i32.eqz
            br_if 1 (;@3;)
            i32.const 20
          end
          local.set 1
          local.get 3
          local.get 3
          i32.load
          local.get 1
          i32.add
          i32.load
          call_indirect (type 0)
        end
        local.get 0
        i32.const 1
        i32.store8 offset=165
      end
      local.get 2
      i32.const -64
      i32.sub
      global.set 0
      return
    end
    unreachable)
  ;; Function 4368
  ;; Public source: skia::textlayout::TextLine::paint(skia::textlayout::ParagraphPainter*, float, float) | modules/skparagraph/src/TextLine.cpp | match: exact
  (func $fn_4368 (type 30) (param i32 i32 f32 f32)
    (local i32 i32 i32 v128)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.load8_u offset=160
    i32.const 1
    i32.eq
    if  ;; label = @1
      i32.const 20
      call $allocate_or_abort_207
      local.tee 4
      local.get 0
      i32.store offset=16
      local.get 4
      local.get 3
      f32.store offset=12
      local.get 4
      local.get 2
      f32.store offset=8
      local.get 4
      local.get 1
      i32.store offset=4
      local.get 4
      i32.const 1831128
      i32.store
      local.get 5
      local.get 4
      i32.store offset=16
      local.get 0
      i32.const 0
      local.get 5
      call $fn_1084
      local.get 4
      local.get 4
      i32.load
      i32.load offset=20
      call_indirect (type 0)
    end
    local.get 0
    i32.load8_u offset=161
    i32.const 1
    i32.eq
    if  ;; label = @1
      i32.const 20
      call $allocate_or_abort_207
      local.tee 4
      local.get 0
      i32.store offset=16
      local.get 4
      local.get 3
      f32.store offset=12
      local.get 4
      local.get 2
      f32.store offset=8
      local.get 4
      local.get 1
      i32.store offset=4
      local.get 4
      i32.const 1831200
      i32.store
      local.get 5
      local.get 4
      i32.store offset=16
      local.get 0
      i32.const 0
      local.get 5
      call $fn_1084
      local.get 4
      local.get 4
      i32.load
      i32.load offset=20
      call_indirect (type 0)
    end
    local.get 0
    call $fn_4367
    local.get 0
    i32.load offset=168
    local.tee 4
    local.get 0
    i32.load offset=172
    local.tee 6
    i32.ne
    if  ;; label = @1
      local.get 2
      f32x4.splat
      local.get 3
      f32x4.replace_lane 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 4 5 6 7
      local.set 7
      loop  ;; label = @2
        local.get 4
        i32.load8_u offset=84
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=40
          call_indirect (type 0)
          local.get 5
          local.get 7
          local.get 4
          v128.load offset=88 align=4
          f32x4.add
          v128.store
          local.get 1
          local.get 5
          local.get 1
          i32.load
          i32.load offset=32
          call_indirect (type 2)
        end
        local.get 1
        local.get 4
        local.get 2
        local.get 4
        f32.load offset=4
        f32.add
        local.get 3
        local.get 4
        f32.load offset=8
        f32.add
        local.get 4
        i32.const 12
        i32.add
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 50)
        local.get 4
        i32.load8_u offset=84
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=44
          call_indirect (type 0)
        end
        local.get 4
        i32.const 112
        i32.add
        local.tee 4
        local.get 6
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=162
    if  ;; label = @1
      i32.const 20
      call $allocate_or_abort_207
      local.tee 4
      local.get 0
      i32.store offset=16
      local.get 4
      local.get 3
      f32.store offset=12
      local.get 4
      local.get 2
      f32.store offset=8
      local.get 4
      local.get 1
      i32.store offset=4
      local.get 4
      i32.const 1831272
      i32.store
      local.get 5
      local.get 4
      i32.store offset=16
      local.get 0
      i32.const 0
      local.get 5
      call $fn_1084
      local.get 4
      local.get 4
      i32.load
      i32.load offset=20
      call_indirect (type 0)
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 4369
  ;; Public source: skia::textlayout::TextLine::TextLine(skia::textlayout::ParagraphImpl*, SkPoint, SkPoint, skia::textlayout::SkRange<unsigned long>, skia::textlayout::SkRange<unsigned long>, skia::textlayout::SkRange<unsigned long>, skia::textlayout::SkRange<unsigned long>, skia::textlayout::SkRange<unsigned long>, skia::textlayout::SkRange<unsigned long>, float, skia::textlayout::InternalLineMetrics) | modules/skparagraph/src/TextLine.cpp | match: close
  (func $fn_4369 (type 221) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 i32) (result i32)
    (local i32 i32 f32 f32 f32 f32 i64 i64 v128)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 12
    global.set 0
    local.get 0
    local.get 1
    i32.store
    local.get 0
    local.get 4
    i64.load align=4
    i64.store offset=4 align=4
    local.get 0
    local.get 5
    i64.load align=4
    i64.store offset=12 align=4
    local.get 0
    local.get 6
    i64.load align=4
    i64.store offset=20 align=4
    local.get 0
    local.get 7
    i64.load align=4
    i64.store offset=28 align=4
    local.get 0
    local.get 8
    i64.load align=4
    i64.store offset=36 align=4
    local.get 9
    i64.load align=4
    local.set 18
    local.get 0
    local.get 0
    i32.const 52
    i32.add
    i32.store offset=60
    local.get 0
    local.get 18
    i64.store offset=44 align=4
    local.get 0
    i64.const 17179869184
    i64.store offset=64 align=4
    local.get 0
    local.get 3
    i64.load align=4
    i64.store offset=72 align=4
    local.get 2
    i64.load align=4
    local.set 19
    local.get 0
    i64.const 0
    i64.store offset=96 align=4
    local.get 0
    local.get 10
    f32.store offset=92
    local.get 0
    i32.const 0
    i32.store offset=88
    local.get 0
    local.get 19
    i64.store offset=80 align=4
    local.get 0
    local.get 11
    i64.load align=4
    i64.store offset=104 align=4
    local.get 11
    i32.load offset=24
    local.set 2
    local.get 11
    v128.load offset=8 align=4
    local.set 20
    local.get 0
    i32.const 0
    i32.store offset=176
    local.get 0
    i64.const 0
    i64.store offset=168 align=4
    local.get 0
    i32.const 1
    i32.store16 offset=164
    local.get 0
    i32.const 16777216
    i32.store offset=160
    local.get 0
    i32.const 0
    i32.store8 offset=156
    local.get 0
    i64.const 4286578687
    i64.store offset=148 align=4
    local.get 0
    v128.const i32x4 0x7f7fffff 0xff7fffff 0x00000000 0x7f7fffff
    v128.store offset=132 align=4
    local.get 0
    local.get 20
    v128.store offset=112 align=4
    local.get 0
    local.get 2
    i32.store offset=128
    block  ;; label = @1
      local.get 18
      i32.wrap_i64
      local.tee 2
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 2
        local.get 1
        i32.load offset=516
        i32.lt_s
        br_if 1 (;@1;)
      end
      unreachable
    end
    local.get 1
    i32.load offset=512
    local.get 2
    i32.const 36
    i32.mul
    i32.add
    local.tee 6
    i32.load
    local.set 8
    block  ;; label = @1
      local.get 0
      i32.load offset=48
      i32.const 1
      i32.sub
      local.tee 2
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 2
        local.get 1
        i32.load offset=516
        i32.lt_s
        br_if 1 (;@1;)
      end
      unreachable
    end
    local.get 1
    i32.load offset=512
    local.get 2
    i32.const 36
    i32.mul
    i32.add
    local.tee 7
    i32.load
    local.set 2
    local.get 0
    i32.const 0
    i32.store8 offset=162
    local.get 0
    i32.const 0
    i32.store16 offset=160
    local.get 2
    local.get 8
    i32.sub
    local.tee 9
    i32.const 1
    i32.add
    local.set 3
    local.get 0
    i32.load offset=4
    local.tee 4
    local.get 0
    i32.load offset=8
    local.tee 11
    i32.lt_u
    if  ;; label = @1
      local.get 0
      i32.load
      i32.load offset=468
      local.set 13
      loop  ;; label = @2
        local.get 13
        local.get 4
        i32.const 284
        i32.mul
        i32.add
        local.tee 5
        i32.load8_u offset=96
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.store8 offset=160
        end
        local.get 5
        i32.load offset=8
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.store8 offset=162
        end
        local.get 5
        i32.load offset=220
        local.get 5
        i32.load offset=216
        i32.ne
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.store8 offset=161
        end
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 11
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 12
    i32.const 0
    i32.store offset=44
    local.get 12
    i32.const 0
    i32.store offset=32
    block  ;; label = @1
      local.get 3
      if (result i32)  ;; label = @2
        i32.const 0
        call $free_if_nonzero_208
        block (result i32)  ;; label = @3
          local.get 3
          i32.const 9
          i32.ge_s
          if  ;; label = @4
            local.get 3
            i32.const 1
            call $fn_277
            br 1 (;@3;)
          end
          local.get 12
          i32.const 36
          i32.add
          i32.const 0
          local.get 9
          i32.const 2147483647
          i32.lt_u
          select
        end
        local.set 2
        local.get 12
        local.get 3
        i32.store offset=44
        local.get 12
        local.get 2
        i32.store offset=32
        local.get 6
        i32.load
        local.set 8
        local.get 7
        i32.load
      else
        local.get 2
      end
      local.get 8
      i32.ge_u
      if  ;; label = @2
        i32.const 0
        local.set 5
        local.get 8
        local.set 11
        loop  ;; label = @3
          local.get 8
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 11
          local.get 0
          i32.load
          local.tee 2
          i32.load offset=504
          i32.ge_s
          br_if 2 (;@1;)
          local.get 5
          local.get 12
          i32.load offset=44
          i32.ge_s
          br_if 2 (;@1;)
          local.get 12
          i32.load offset=32
          local.get 5
          i32.add
          local.get 2
          i32.load offset=500
          local.get 11
          i32.const 192
          i32.mul
          i32.add
          local.tee 2
          i32.load8_u offset=181
          i32.store8
          local.get 2
          f32.load offset=172
          local.set 15
          local.get 2
          f32.load offset=164
          local.set 14
          local.get 2
          f32.load offset=168
          local.set 16
          local.get 0
          local.get 2
          f32.load offset=112
          local.tee 10
          local.get 0
          f32.load offset=140
          local.tee 17
          local.get 10
          local.get 17
          f32.gt
          select
          f32.store offset=140
          local.get 0
          local.get 10
          local.get 0
          f32.load offset=152
          local.tee 17
          local.get 10
          local.get 17
          f32.gt
          select
          f32.store offset=152
          local.get 0
          local.get 16
          local.get 14
          f32.add
          local.tee 10
          local.get 0
          f32.load offset=132
          local.tee 16
          local.get 10
          local.get 16
          f32.lt
          select
          f32.store offset=132
          local.get 0
          local.get 14
          local.get 15
          f32.add
          local.tee 14
          local.get 0
          f32.load offset=136
          local.tee 15
          local.get 14
          local.get 15
          f32.gt
          select
          f32.store offset=136
          local.get 0
          local.get 10
          local.get 0
          f32.load offset=144
          local.tee 15
          local.get 10
          local.get 15
          f32.lt
          select
          f32.store offset=144
          local.get 0
          local.get 14
          local.get 0
          f32.load offset=148
          local.tee 10
          local.get 10
          local.get 14
          f32.lt
          select
          f32.store offset=148
          local.get 5
          i32.const 1
          i32.add
          local.set 5
          local.get 11
          local.get 7
          i32.load
          i32.lt_u
          local.get 11
          i32.const 1
          i32.add
          local.set 11
          br_if 0 (;@3;)
        end
      end
      i32.const 0
      local.set 4
      local.get 12
      i32.const 0
      i32.store offset=28
      local.get 12
      i32.const 0
      i32.store offset=4
      local.get 3
      if  ;; label = @2
        i32.const 0
        call $free_if_nonzero_208
        block (result i32)  ;; label = @3
          local.get 3
          i32.const 6
          i32.ge_s
          if  ;; label = @4
            local.get 3
            i32.const 4
            call $fn_277
            br 1 (;@3;)
          end
          local.get 12
          i32.const 8
          i32.add
          i32.const 0
          local.get 9
          i32.const 2147483647
          i32.lt_u
          select
        end
        local.set 4
        local.get 12
        local.get 3
        i32.store offset=28
        local.get 12
        local.get 4
        i32.store offset=4
      end
      local.get 0
      i32.load
      i32.load offset=720
      local.tee 2
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 2
      local.get 12
      i32.load offset=32
      local.get 3
      local.get 4
      local.get 2
      i32.load
      i32.load offset=108
      call_indirect (type 6)
      local.get 2
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 0
      i32.const 60
      i32.add
      local.set 4
      local.get 12
      i32.load offset=28
      local.tee 2
      if  ;; label = @2
        local.get 12
        i32.load offset=4
        local.tee 11
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.set 2
        local.get 6
        i32.load
        local.set 3
        loop  ;; label = @3
          local.get 12
          local.get 11
          i32.load
          local.get 3
          i32.add
          i32.store
          local.get 4
          local.get 12
          call $fn_403
          local.get 11
          i32.const 4
          i32.add
          local.tee 11
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 6
        local.get 7
        i32.le_u
        if  ;; label = @3
          loop  ;; label = @4
            local.get 0
            i32.load
            local.set 2
            block  ;; label = @5
              local.get 6
              i32.load
              local.tee 3
              i32.const 0
              i32.ge_s
              if  ;; label = @6
                local.get 3
                local.get 2
                i32.load offset=504
                i32.lt_s
                br_if 1 (;@5;)
              end
              unreachable
            end
            block  ;; label = @5
              local.get 2
              i32.load offset=500
              local.get 3
              i32.const 192
              i32.mul
              i32.add
              i32.load offset=40
              i32.const -1
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              i32.load
              local.set 2
              block  ;; label = @6
                local.get 6
                i32.load
                local.tee 3
                i32.const 0
                i32.ge_s
                if  ;; label = @7
                  local.get 3
                  local.get 2
                  i32.load offset=504
                  i32.lt_s
                  br_if 1 (;@6;)
                end
                unreachable
              end
              local.get 2
              i32.load offset=500
              local.get 3
              i32.const 192
              i32.mul
              i32.add
              call $fn_3006
              br_if 0 (;@5;)
              local.get 6
              i32.load8_u offset=33
              br_if 0 (;@5;)
              local.get 0
              local.get 6
              f32.load offset=24
              local.get 0
              f32.load offset=88
              f32.add
              local.tee 10
              f32.store offset=88
              br 3 (;@2;)
            end
            local.get 6
            i32.const 36
            i32.add
            local.tee 6
            local.get 7
            i32.le_u
            br_if 0 (;@4;)
          end
        end
        local.get 0
        f32.load offset=88
        local.set 10
      end
      block  ;; label = @2
        local.get 10
        f32.const 0x0p+0 (;=0;)
        f32.gt
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=64
        local.tee 2
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 2
          local.tee 3
          local.get 0
          i32.load offset=64
          i32.gt_s
          br_if 2 (;@1;)
          local.get 4
          i32.load
          local.get 2
          i32.const 1
          i32.sub
          local.tee 2
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 5
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 5
          local.get 1
          i32.load offset=504
          i32.ge_s
          br_if 2 (;@1;)
          local.get 1
          i32.load offset=500
          local.get 5
          i32.const 192
          i32.mul
          i32.add
          local.tee 7
          i64.load offset=12 align=4
          local.tee 18
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          local.set 5
          block  ;; label = @4
            local.get 0
            i32.load offset=36
            local.tee 8
            local.get 18
            i32.wrap_i64
            local.tee 6
            i32.eq
            local.get 0
            i32.load offset=40
            local.tee 9
            local.get 5
            i32.eq
            i32.and
            br_if 0 (;@4;)
            local.get 9
            local.get 5
            local.get 5
            local.get 9
            i32.gt_u
            select
            local.tee 5
            local.get 6
            local.get 8
            local.get 6
            local.get 8
            i32.gt_u
            select
            local.tee 6
            i32.ge_u
            br_if 0 (;@4;)
            i32.const 1868320
            i64.load
            local.tee 18
            i32.wrap_i64
            local.set 6
            local.get 18
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            local.set 5
          end
          block  ;; label = @4
            local.get 7
            i32.load offset=40
            i32.const -1
            i32.ne
            br_if 0 (;@4;)
            local.get 5
            local.get 6
            i32.eq
            br_if 0 (;@4;)
            local.get 5
            local.get 6
            i32.sub
            local.set 9
            i32.const 0
            local.set 11
            loop  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 6
                  local.get 11
                  i32.add
                  local.get 5
                  local.get 11
                  i32.const -1
                  i32.xor
                  i32.add
                  local.get 7
                  i32.load8_u offset=181
                  i32.const 1
                  i32.and
                  select
                  local.tee 8
                  i32.const 0
                  i32.ge_s
                  if  ;; label = @8
                    local.get 8
                    local.get 1
                    i32.load offset=516
                    i32.lt_s
                    br_if 1 (;@7;)
                  end
                  unreachable
                end
                local.get 1
                i32.load offset=512
                local.get 8
                i32.const 36
                i32.mul
                i32.add
                local.tee 13
                i32.load8_u offset=33
                local.set 8
                local.get 11
                i32.const 1
                i32.add
                local.tee 11
                local.get 9
                i32.ge_u
                br_if 0 (;@6;)
                local.get 8
                i32.const 1
                i32.and
                br_if 1 (;@5;)
              end
            end
            local.get 8
            i32.const 1
            i32.and
            br_if 0 (;@4;)
            local.get 0
            f32.const 0x0p+0 (;=0;)
            local.get 13
            f32.load offset=24
            local.tee 10
            local.get 10
            f32.const 0x0p+0 (;=0;)
            f32.lt
            select
            local.tee 10
            local.get 0
            f32.load offset=88
            local.tee 14
            local.get 10
            local.get 14
            f32.lt
            select
            f32.store offset=88
            br 2 (;@2;)
          end
          local.get 3
          i32.const 1
          i32.gt_u
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 12
        i32.load offset=28
        i32.eqz
        br_if 0 (;@2;)
        local.get 12
        i32.load offset=4
        local.tee 1
        local.get 12
        i32.const 8
        i32.add
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $free_if_nonzero_208
      end
      block  ;; label = @2
        local.get 12
        i32.load offset=44
        i32.eqz
        br_if 0 (;@2;)
        local.get 12
        i32.load offset=32
        local.tee 1
        local.get 12
        i32.const 36
        i32.add
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $free_if_nonzero_208
      end
      local.get 12
      i32.const 48
      i32.add
      global.set 0
      local.get 0
      return
    end
    unreachable)
  ;; Function 4370
  ;; Public source: skia::textlayout::ParagraphPainter::DecorationStyle::DecorationStyle(unsigned int, float, std::__2::optional<skia::textlayout::ParagraphPainter::DashPathEffect>) | modules/skparagraph/src/ParagraphPainterImpl.cpp | match: likely
  (func $fn_4370 (type 109) (param i32 i32 f32 i32) (result i32)
    (local i32 i32 i32 f32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    local.get 2
    f32.store offset=4
    local.get 0
    local.get 1
    i32.store
    local.get 0
    local.get 3
    i64.load align=4
    i64.store offset=8 align=4
    local.get 0
    local.get 3
    i32.load offset=8
    i32.store offset=16
    local.get 0
    i32.const 20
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
    local.get 1
    local.set 3
    local.get 1
    local.get 1
    i32.load offset=48
    i32.const -193
    i32.and
    i32.const 64
    i32.or
    i32.store offset=48
    local.get 0
    local.get 0
    i32.load offset=68
    i32.const 1
    i32.or
    i32.store offset=68
    local.get 1
    local.get 0
    i32.load
    call $via_paint_set_color_int_625
    local.get 0
    f32.load offset=4
    local.tee 2
    f32.const 0x0p+0 (;=0;)
    f32.ge
    if  ;; label = @1
      local.get 1
      local.get 2
      f32.store offset=40
    end
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=16
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      local.get 0
      f32.load offset=8
      local.tee 7
      f32.store offset=32
      local.get 0
      f32.load offset=12
      local.set 2
      local.get 4
      i32.const 4
      i32.store offset=20
      local.get 4
      local.get 2
      f32.store offset=44
      local.get 4
      local.get 7
      f32.store offset=40
      local.get 4
      local.get 2
      f32.store offset=36
      local.get 4
      local.get 4
      i32.const 32
      i32.add
      i32.store offset=16
      local.get 4
      local.get 4
      i64.load offset=16 align=4
      i64.store
      local.get 4
      i32.const 24
      i32.add
      local.tee 1
      local.get 4
      f32.const 0x0p+0 (;=0;)
      call $fn_2025
      local.get 4
      i32.const 12
      i32.add
      local.tee 5
      f32.const 0x0p+0 (;=0;)
      f32.const 0x0p+0 (;=0;)
      i32.const 0
      call $via_path_effect_make_discrete_5169
      local.get 4
      i32.const 28
      i32.add
      local.tee 6
      local.get 1
      local.get 5
      call $via_path_effect_make_compose_5773
      local.get 3
      local.get 6
      call $fn_626
      block  ;; label = @2
        local.get 4
        i32.load offset=28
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
      i32.load offset=24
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
    local.get 4
    i32.const 48
    i32.add
    global.set 0
    local.get 0)
  ;; Function 4371
  ;; Public source: skia::textlayout::Cluster::sizeToChar(skia::textlayout::ParagraphImpl*, unsigned long) const | modules/skparagraph/src/Run.cpp | match: close
  (func $fn_4371 (type 49) (param i32 i32 i32) (result f32)
    (local f32 f32 f32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        local.get 0
        i32.load offset=4
        local.tee 6
        i32.le_u
        br_if 0 (;@2;)
        local.get 2
        local.get 0
        i32.load offset=8
        local.tee 7
        i32.ge_u
        br_if 0 (;@2;)
        local.get 0
        f32.load offset=20
        local.set 3
        block  ;; label = @3
          local.get 0
          i32.load
          local.tee 11
          i32.const -1
          i32.eq
          br_if 0 (;@3;)
          local.get 3
          f32.const 0x0p+0 (;=0;)
          f32.gt
          i32.eqz
          br_if 0 (;@3;)
          local.get 11
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 11
          local.get 1
          i32.load offset=504
          i32.ge_s
          br_if 2 (;@1;)
          local.get 1
          i32.load offset=500
          local.get 8
          local.get 1
          i32.load offset=492
          i32.const 8
          i32.add
          local.tee 12
          local.get 6
          i32.add
          local.tee 9
          i32.store offset=12
          f32.const 0x0p+0 (;=0;)
          local.set 3
          local.get 6
          local.get 7
          i32.ge_u
          br_if 1 (;@2;)
          local.get 2
          local.get 12
          i32.add
          local.set 6
          local.get 7
          local.get 12
          i32.add
          local.set 7
          local.get 11
          i32.const 192
          i32.mul
          i32.add
          i32.const 20
          i32.add
          local.set 2
          loop  ;; label = @4
            local.get 8
            i32.const 12
            i32.add
            local.get 7
            call $fn_573
            i32.const 0
            i32.ge_s
            if  ;; label = @5
              local.get 9
              local.get 12
              i32.sub
              local.tee 10
              i32.const 0
              i32.lt_s
              br_if 4 (;@1;)
              local.get 10
              local.get 1
              i32.load offset=528
              i32.ge_s
              br_if 4 (;@1;)
              local.get 1
              i32.load offset=524
              local.get 10
              i32.const 2
              i32.shl
              i32.add
              i32.load8_u
              i32.const 2
              i32.and
              if  ;; label = @6
                local.get 5
                local.get 2
                local.get 9
                local.get 8
                i32.load offset=12
                local.get 9
                i32.sub
                i32.const 0
                i32.const 0
                call $fn_2572
                local.tee 3
                f32.add
                local.get 5
                local.get 6
                local.get 9
                i32.gt_u
                select
                local.set 5
                local.get 4
                local.get 3
                f32.add
                local.set 4
              end
              local.get 8
              i32.load offset=12
              local.tee 9
              local.get 7
              i32.lt_u
              br_if 1 (;@4;)
            end
          end
          f32.const 0x0p+0 (;=0;)
          local.set 3
          local.get 4
          f32.const 0x0p+0 (;=0;)
          f32.gt
          i32.eqz
          br_if 1 (;@2;)
          local.get 5
          local.get 4
          f32.div
          local.get 0
          f32.load offset=20
          f32.mul
          local.set 3
          br 1 (;@2;)
        end
        local.get 2
        local.get 6
        i32.sub
        f64.convert_i32_u
        local.get 7
        local.get 6
        i32.sub
        f64.convert_i32_u
        f64.div
        local.get 3
        f64.promote_f32
        f64.mul
        f32.demote_f64
        local.set 3
      end
      local.get 8
      i32.const 16
      i32.add
      global.set 0
      local.get 3
      return
    end
    unreachable)
  ;; Function 4372
  ;; Public source: skia::textlayout::Run::shift(skia::textlayout::Cluster const*, float) | modules/skparagraph/src/Run.cpp | match: exact
  (func $fn_4372 (type 34) (param i32 i32 f32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128)
    block  ;; label = @1
      local.get 2
      f32.const 0x0p+0 (;=0;)
      f32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=76
      local.set 6
      local.get 1
      i32.load offset=16
      local.tee 4
      local.get 1
      i32.load offset=12
      local.tee 0
      i32.gt_u
      if  ;; label = @2
        local.get 6
        i32.const 12
        i32.add
        local.set 5
        local.get 0
        local.set 1
        local.get 4
        local.get 0
        i32.sub
        local.tee 3
        i32.const 4
        i32.gt_u
        if  ;; label = @3
          local.get 5
          i32.const 24
          i32.add
          local.set 9
          local.get 5
          i32.const 16
          i32.add
          local.set 10
          local.get 5
          i32.const 8
          i32.add
          local.set 11
          local.get 0
          local.get 3
          local.get 3
          i32.const 3
          i32.and
          local.tee 1
          i32.const 4
          local.get 1
          select
          i32.sub
          local.tee 12
          i32.add
          local.set 1
          local.get 2
          f32x4.splat
          local.set 14
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 5
            local.get 0
            local.get 3
            i32.add
            i32.const 3
            i32.shl
            local.tee 7
            i32.add
            local.tee 8
            local.get 14
            local.get 8
            v128.load align=4
            local.get 8
            v128.load offset=16 align=4
            i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
            f32x4.add
            local.tee 13
            f32x4.extract_lane 0
            f32.store
            local.get 7
            local.get 11
            i32.add
            local.get 13
            f32x4.extract_lane 1
            f32.store
            local.get 7
            local.get 10
            i32.add
            local.get 13
            f32x4.extract_lane 2
            f32.store
            local.get 7
            local.get 9
            i32.add
            local.get 13
            f32x4.extract_lane 3
            f32.store
            local.get 3
            i32.const 4
            i32.add
            local.tee 3
            local.get 12
            i32.ne
            br_if 0 (;@4;)
          end
        end
        loop  ;; label = @3
          local.get 5
          local.get 1
          i32.const 3
          i32.shl
          i32.add
          local.tee 3
          local.get 2
          local.get 3
          f32.load
          f32.add
          f32.store
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 6
      i32.load offset=4
      local.get 4
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 4
      i32.eq
      i32.const 0
      local.get 4
      select
      br_if 0 (;@1;)
      local.get 6
      local.get 4
      i32.const 3
      i32.shl
      i32.add
      local.tee 0
      local.get 2
      local.get 0
      f32.load offset=12
      f32.add
      f32.store offset=12
    end)
  ;; Function 4373
  (func $fn_4373 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    block (result i32)  ;; label = @1
      local.get 1
      i32.load
      local.set 4
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load
          local.tee 3
          if  ;; label = @4
            local.get 4
            i32.load offset=524
            local.set 5
            local.get 3
            local.get 4
            i32.load offset=528
            i32.lt_s
            local.set 4
            loop  ;; label = @5
              local.get 3
              i32.const 0
              i32.lt_s
              br_if 3 (;@2;)
              local.get 4
              i32.eqz
              br_if 3 (;@2;)
              local.get 5
              local.get 3
              i32.const 2
              i32.shl
              i32.add
              i32.load8_u
              i32.const 128
              i32.and
              br_if 2 (;@3;)
              local.get 3
              i32.const 1
              i32.sub
              local.tee 3
              br_if 0 (;@5;)
            end
          end
          i32.const 0
          local.set 3
        end
        local.get 3
        br 1 (;@1;)
      end
      unreachable
    end
    local.set 5
    local.get 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load
          local.tee 4
          i32.load offset=492
          i32.load
          local.tee 3
          local.get 2
          i32.load offset=4
          local.tee 1
          i32.le_u
          br_if 0 (;@3;)
          local.get 4
          i32.load offset=524
          local.set 2
          local.get 4
          i32.load offset=528
          local.set 4
          local.get 1
          i32.const 0
          i32.lt_s
          local.set 6
          loop  ;; label = @4
            local.get 6
            br_if 2 (;@2;)
            local.get 1
            local.get 4
            i32.ge_s
            br_if 2 (;@2;)
            local.get 2
            local.get 1
            i32.const 2
            i32.shl
            i32.add
            i32.load8_u
            i32.const 128
            i32.and
            br_if 1 (;@3;)
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.set 1
        end
        local.get 1
        br 1 (;@1;)
      end
      unreachable
    end
    i32.store offset=8
    local.get 0
    local.get 5
    i32.store offset=4
    local.get 0
    i32.const 1
    i32.store8)
  ;; Function 4374
  ;; Public source: skia::textlayout::Run::commit(skia::textlayout::Run::ShapingBuffer const&) | modules/skparagraph/src/Run.cpp | match: close
  (func $fn_4374 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 v128 v128 v128)
    block  ;; label = @1
      local.get 0
      i32.load offset=76
      i32.load offset=4
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load
      local.set 5
      i32.const 0
      local.set 1
      block  ;; label = @2
        local.get 2
        i32.const 4
        i32.ge_u
        if  ;; label = @3
          local.get 2
          i32.const -4
          i32.and
          local.set 1
          loop  ;; label = @4
            local.get 5
            local.get 3
            i32.const 3
            i32.shl
            i32.add
            local.tee 4
            v128.load align=4
            local.tee 9
            local.get 4
            v128.load offset=16 align=4
            local.tee 10
            i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
            local.get 8
            v128.or
            local.get 9
            local.get 10
            i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
            v128.or
            local.set 8
            local.get 3
            i32.const 4
            i32.add
            local.tee 3
            local.get 1
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 8
          local.get 8
          local.get 8
          i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
          v128.or
          local.tee 8
          local.get 8
          local.get 8
          i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
          v128.or
          i32x4.extract_lane 0
          local.set 3
          local.get 1
          local.get 2
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 3
          local.get 5
          local.get 1
          i32.const 3
          i32.shl
          i32.add
          local.tee 3
          i32.load
          i32.or
          local.get 3
          i32.load offset=4
          i32.or
          local.set 3
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      i32.const 2147483647
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 12
      i32.mul
      local.tee 6
      local.get 2
      i32.const 3
      i32.shl
      local.tee 3
      i32.add
      local.get 2
      i32.const 1
      i32.add
      local.tee 7
      i32.const 1
      i32.shl
      i32.const -4
      i32.and
      i32.add
      i32.const 24
      i32.add
      i32.const 2
      call $fn_313
      local.tee 1
      i32.const 1
      i32.store8 offset=8
      local.get 1
      local.get 2
      i32.store offset=4
      local.get 1
      i32.const 1
      i32.store
      local.get 1
      i32.const 12
      i32.add
      local.set 4
      local.get 6
      local.get 2
      i32.const 1
      i32.shl
      i32.add
      i32.const 12
      i32.add
      local.tee 6
      if  ;; label = @2
        local.get 4
        local.get 0
        i32.load offset=76
        i32.const 12
        i32.add
        local.get 6
        memory.copy
      end
      local.get 3
      if  ;; label = @2
        local.get 3
        local.get 4
        i32.add
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.get 7
        i32.const 2147483646
        i32.and
        i32.const 1
        i32.shl
        i32.add
        i32.const 12
        i32.add
        local.get 5
        local.get 3
        memory.copy
      end
      local.get 0
      i32.load offset=76
      local.set 2
      local.get 0
      local.get 1
      i32.store offset=76
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      call $free_if_nonzero_208
    end)
  ;; Function 4375
  (func $fn_4375 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 f32 f32)
    local.get 3
    i32.const 14
    i32.mul
    i32.const 24
    i32.add
    i32.const 2
    call $fn_313
    local.tee 4
    i32.const 0
    i32.store8 offset=8
    local.get 4
    local.get 3
    i32.store offset=4
    local.get 4
    i32.const 1
    i32.store
    local.get 1
    i32.load offset=76
    local.set 5
    local.get 1
    local.get 4
    i32.store offset=76
    block  ;; label = @1
      local.get 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 5
      call $free_if_nonzero_208
    end
    local.get 1
    f32.load offset=48
    local.set 6
    local.get 1
    f32.load offset=56
    local.set 7
    local.get 1
    i32.load offset=76
    local.tee 4
    local.get 4
    i32.load offset=4
    i32.const 3
    i32.shl
    i32.add
    local.tee 4
    local.get 1
    f32.load offset=60
    local.get 1
    f32.load offset=52
    f32.add
    f32.store offset=16
    local.get 4
    local.get 7
    local.get 6
    f32.add
    f32.store offset=12
    local.get 1
    i32.load offset=76
    local.tee 5
    local.get 5
    i32.load offset=4
    local.tee 4
    i32.const 3
    i32.shl
    i32.add
    local.get 4
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    i32.load offset=68
    i32.const 0
    local.get 1
    i32.load offset=72
    local.get 1
    i32.load8_u offset=181
    i32.const 1
    i32.and
    select
    i32.add
    i32.store offset=20
    local.get 3
    local.get 2
    i32.load offset=4
    i32.gt_s
    if  ;; label = @1
      local.get 2
      local.get 3
      call $fn_2101
      local.get 1
      i32.load offset=76
      local.tee 5
      i32.load offset=4
      local.set 4
    end
    local.get 0
    local.get 5
    i32.const 12
    i32.add
    local.tee 3
    i32.store offset=4
    local.get 0
    local.get 3
    local.get 4
    i32.const 3
    i32.shl
    i32.add
    i32.const 8
    i32.add
    local.tee 3
    local.get 4
    i32.const 2
    i32.shl
    i32.add
    i32.const 4
    i32.add
    i32.store
    local.get 2
    i32.load
    local.set 2
    local.get 0
    local.get 3
    i32.store offset=12
    local.get 0
    local.get 2
    i32.store offset=8
    local.get 0
    local.get 1
    i64.load offset=56 align=4
    i64.store offset=16 align=4)
  ;; Function 4376
  (func $fn_4376 (type 4) (param i32 i32 i32)
    (local i32 f32 f32)
    local.get 1
    i32.const 12
    i32.mul
    local.get 1
    i32.const 3
    i32.shl
    i32.const 0
    local.get 2
    select
    i32.add
    local.get 1
    i32.const 1
    i32.add
    i32.const 2147483646
    i32.and
    local.get 1
    local.get 2
    select
    i32.const 1
    i32.shl
    i32.add
    i32.const 24
    i32.add
    i32.const 2
    call $fn_313
    local.tee 3
    local.get 2
    i32.store8 offset=8
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    i32.const 1
    i32.store
    local.get 0
    i32.load offset=76
    local.set 1
    local.get 0
    local.get 3
    i32.store offset=76
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0
    f32.load offset=48
    local.set 4
    local.get 0
    f32.load offset=56
    local.set 5
    local.get 0
    i32.load offset=76
    local.tee 1
    local.get 1
    i32.load offset=4
    i32.const 3
    i32.shl
    i32.add
    local.tee 1
    local.get 0
    f32.load offset=60
    local.get 0
    f32.load offset=52
    f32.add
    f32.store offset=16
    local.get 1
    local.get 5
    local.get 4
    f32.add
    f32.store offset=12
    local.get 0
    i32.load offset=76
    local.tee 1
    local.get 1
    i32.load offset=4
    local.tee 1
    i32.const 3
    i32.shl
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    local.get 0
    i32.load offset=68
    i32.const 0
    local.get 0
    i32.load offset=72
    local.get 0
    i32.load8_u offset=181
    i32.const 1
    i32.and
    select
    i32.add
    i32.store offset=20)
  ;; Function 4377
  ;; Public source: skia::textlayout::ParagraphStyle::effective_align() const | modules/skparagraph/src/ParagraphStyle.cpp | match: exact
  (func $fn_4377 (type 1) (param i32) (result i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=308
          local.tee 1
          i32.const 4
          i32.sub
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 0
        i32.load offset=312
        i32.const 1
        i32.ne
        return
      end
      local.get 0
      i32.load offset=312
      i32.const 1
      i32.eq
      local.set 1
    end
    local.get 1)
  ;; Function 4378
  ;; Direct call path from pencil_images_deferred_from_picture
  ;; Direct callers in the API: pencil_images_deferred_from_picture
  (func $via_images_deferred_from_picture_4378 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 8
    global.set 0
    local.get 1
    i32.load
    local.set 9
    local.get 1
    i32.const 0
    i32.store
    local.get 8
    local.get 9
    i32.store offset=60
    local.get 6
    i32.load
    local.set 1
    local.get 6
    i32.const 0
    i32.store
    local.get 8
    local.get 1
    i32.store offset=56
    local.get 8
    local.get 7
    v128.load align=4
    v128.store align=8
    i32.const 0
    local.set 1
    global.get 0
    i32.const 48
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 8
      i32.load offset=60
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.load offset=56
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 6
      local.get 2
      i64.load align=4
      i64.store offset=16
      local.get 8
      i32.const 0
      i32.store offset=56
      local.get 6
      local.get 7
      i32.store offset=12
      local.get 6
      local.get 6
      i64.load offset=16
      i64.store
      local.get 6
      i32.const 28
      i32.add
      local.get 6
      i32.const 16
      i32.const 4
      local.get 5
      i32.const 1
      i32.eq
      select
      i32.const 2
      local.get 6
      i32.const 12
      i32.add
      call $fn_1341
      block  ;; label = @2
        local.get 6
        i32.load offset=12
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        call $free
      end
      i32.const 144
      call $allocate_or_abort_207
      local.get 8
      i32.load offset=60
      local.set 2
      local.get 8
      i32.const 0
      i32.store offset=60
      local.get 6
      i32.const 28
      i32.add
      call $fn_3280
      local.tee 1
      i32.const 0
      i32.store8 offset=124
      local.get 1
      i32.const 0
      i32.store8 offset=72
      local.get 1
      i64.const 69784829952
      i64.store offset=64 align=4
      local.get 1
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=48 align=4
      local.get 1
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=32 align=4
      local.get 1
      local.get 2
      i32.store offset=28
      local.get 1
      i32.const 1830816
      i32.store
      local.get 1
      local.get 8
      v128.load align=4
      v128.store offset=128 align=4
      block  ;; label = @2
        local.get 3
        if  ;; label = @3
          local.get 1
          local.get 3
          v128.load align=4
          v128.store offset=32 align=4
          local.get 1
          local.get 3
          i64.load offset=32 align=4
          i64.store offset=64 align=4
          local.get 1
          local.get 3
          v128.load offset=16 align=4
          v128.store offset=48 align=4
          br 1 (;@2;)
        end
        local.get 1
        i64.const 69784829952
        i64.store offset=64 align=4
        local.get 1
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=48 align=4
        local.get 1
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=32 align=4
      end
      block  ;; label = @2
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 72
        i32.add
        local.set 2
        local.get 1
        i32.load8_u offset=124
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 2
          local.get 4
          call $fn_1212
          br 1 (;@2;)
        end
        local.get 2
        local.get 4
        call $fn_286
        drop
        local.get 1
        i32.const 1
        i32.store8 offset=124
      end
      local.get 6
      i32.const 28
      i32.add
      call $fn_211
      drop
    end
    local.get 6
    i32.const 48
    i32.add
    global.set 0
    local.get 1
    local.set 3
    block  ;; label = @1
      local.get 8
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
      call $free
    end
    block  ;; label = @1
      local.get 8
      i32.load offset=60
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
    local.get 8
    i32.const 20
    i32.add
    local.set 2
    block  ;; label = @1
      local.get 3
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      i32.const 20
      call $allocate_or_abort_207
      local.tee 1
      i32.const 0
      i32.store offset=16
      local.get 1
      i32.const 0
      i32.store8 offset=12
      local.get 1
      i32.const 1
      i32.store offset=8
      local.get 1
      local.get 3
      i32.store offset=4
      local.get 1
      i32.const 1
      i32.store
      local.get 2
      local.get 1
      i32.store
    end
    local.get 8
    i32.const 0
    i32.store offset=16
    local.get 8
    i32.const 24
    i32.add
    local.get 2
    i32.const 0
    local.get 8
    i32.const 16
    i32.add
    call $fn_2465
    local.set 1
    block  ;; label = @1
      local.get 8
      i32.load offset=16
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      call $free
    end
    block  ;; label = @1
      local.get 8
      i32.load offset=20
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.const 8
      i32.add
      call $fn_339
      drop
      local.get 2
      i32.load offset=4
      local.set 3
      local.get 2
      i32.const 0
      i32.store offset=4
      local.get 3
      if  ;; label = @2
        local.get 3
        local.get 3
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 2
      call $free
    end
    block  ;; label = @1
      local.get 1
      i32.load
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 6
        br 1 (;@1;)
      end
      i32.const 108
      call $allocate_or_abort_207
      global.get 0
      i32.const 16
      i32.sub
      local.tee 3
      global.set 0
      local.get 1
      i32.load offset=28
      local.set 4
      local.get 3
      i32.const 0
      i32.store offset=12
      local.get 1
      i32.const 4
      i32.add
      local.get 4
      local.get 3
      i32.const 12
      i32.add
      call $fn_1806
      local.set 6
      block  ;; label = @2
        local.get 3
        i32.load offset=12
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
      local.get 6
      i32.const 943136
      i32.store
      local.get 1
      i32.load
      local.set 2
      local.get 1
      i32.const 0
      i32.store
      local.get 6
      i64.const 0
      i64.store offset=68 align=4
      local.get 6
      i32.const 0
      i32.store8 offset=64
      local.get 6
      i32.const 1
      i32.store offset=60
      local.get 6
      local.get 2
      i32.store offset=56
      local.get 6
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
      local.get 3
      i32.const 16
      i32.add
      global.set 0
      local.get 6
      i32.const 1830860
      i32.store
    end
    local.get 0
    local.get 6
    i32.store
    block  ;; label = @1
      local.get 1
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
    local.get 1
    i32.const 4
    i32.add
    call $fn_211
    drop
    block  ;; label = @1
      local.get 1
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
    local.get 8
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 4379
  ;; Public source: SkCodec::onGetYUVAPlanes(SkYUVAPixmaps const&) | src/codec/SkBmpBaseCodec.cpp (shared by several files) | match: exact
  ;; Initial table slot: 5428, 5443
  (func $fn_4379 (type 3) (param i32 i32) (result i32)
    i32.const 9)
  ;; Function 4380
  ;; Public source: SkFrameHolder::setAlphaAndRequiredFrame(SkFrame*) | src/codec/SkCodec.cpp | match: exact
  (func $fn_4380 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 1)
    local.set 8
    local.get 2
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=8
    local.get 2
    i64.const 0
    i64.store
    local.get 2
    local.get 1
    v128.load offset=16 align=4
    v128.store offset=16
    local.get 2
    i32.const 16
    i32.add
    local.tee 4
    local.get 4
    local.get 2
    call $fn_248
    local.set 3
    local.get 2
    v128.load offset=16
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 3
    select
    local.set 15
    block  ;; label = @1
      local.get 1
      i32.load offset=4
      local.tee 3
      i32.eqz
      if  ;; label = @2
        i32.const 1
        local.set 0
        block  ;; label = @3
          local.get 8
          br_if 0 (;@3;)
          local.get 2
          i32.load
          local.get 15
          i32x4.extract_lane 0
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=4
          local.get 15
          i32x4.extract_lane 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=8
          local.get 15
          i32x4.extract_lane 2
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=12
          local.get 15
          i32x4.extract_lane 3
          i32.ne
          local.set 0
        end
        local.get 1
        i32.const -1
        i32.store offset=12
        local.get 1
        local.get 0
        i32.store8 offset=8
        br 1 (;@1;)
      end
      local.get 8
      i32.const 0
      i32.ne
      local.tee 4
      local.get 1
      i32.load offset=40
      local.tee 9
      i32.eqz
      i32.and
      local.set 6
      block  ;; label = @2
        local.get 15
        local.get 2
        v128.load
        i32x4.eq
        i32x4.all_true
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.store offset=12
        local.get 1
        local.get 4
        i32.store8 offset=8
        br 1 (;@1;)
      end
      local.get 0
      local.get 3
      i32.const 1
      i32.sub
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 3)
      local.tee 3
      i32.load offset=32
      local.tee 4
      i32.const 3
      i32.eq
      if  ;; label = @2
        loop  ;; label = @3
          local.get 3
          i32.load offset=4
          local.tee 3
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.const -1
            i32.store offset=12
            local.get 1
            i32.const 1
            i32.store8 offset=8
            br 3 (;@1;)
          end
          local.get 0
          local.get 3
          i32.const 1
          i32.sub
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 3)
          local.tee 3
          i32.load offset=32
          local.tee 4
          i32.const 3
          i32.eq
          br_if 0 (;@3;)
        end
      end
      local.get 2
      local.get 3
      v128.load offset=16 align=4
      v128.store offset=16
      local.get 2
      i32.const 16
      i32.add
      local.tee 5
      local.get 5
      local.get 2
      call $fn_248
      local.set 5
      local.get 2
      v128.load offset=16
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      local.get 5
      select
      local.set 16
      block  ;; label = @2
        local.get 4
        i32.const 2
        i32.ne
        br_if 0 (;@2;)
        local.get 16
        local.get 2
        v128.load
        i32x4.eq
        i32x4.all_true
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.load offset=12
          i32.const -1
          i32.ne
          br_if 1 (;@2;)
        end
        local.get 1
        i32.const -1
        i32.store offset=12
        local.get 1
        i32.const 1
        i32.store8 offset=8
        br 1 (;@1;)
      end
      local.get 6
      i32.eqz
      if  ;; label = @2
        block  ;; label = @3
          local.get 16
          i32x4.extract_lane 2
          local.tee 4
          i64.extend_i32_s
          local.get 16
          i32x4.extract_lane 0
          local.tee 6
          i64.extend_i32_s
          i64.sub
          local.tee 17
          i64.const 0
          i64.le_s
          br_if 0 (;@3;)
          local.get 16
          i32x4.extract_lane 3
          local.tee 5
          i64.extend_i32_s
          local.get 16
          i32x4.extract_lane 1
          local.tee 7
          i64.extend_i32_s
          i64.sub
          local.tee 18
          i64.const 0
          i64.le_s
          br_if 0 (;@3;)
          local.get 17
          local.get 18
          i64.or
          i64.const 2147483647
          i64.gt_u
          br_if 0 (;@3;)
          local.get 15
          i32x4.extract_lane 2
          local.tee 10
          i64.extend_i32_s
          local.get 15
          i32x4.extract_lane 0
          local.tee 11
          i64.extend_i32_s
          i64.sub
          local.tee 17
          i64.const 0
          i64.gt_s
          local.get 15
          i32x4.extract_lane 3
          local.tee 12
          i64.extend_i32_s
          local.get 15
          i32x4.extract_lane 1
          local.tee 13
          i64.extend_i32_s
          i64.sub
          local.tee 18
          i64.const 0
          i64.gt_s
          i32.and
          local.get 17
          local.get 18
          i64.or
          i64.const 2147483648
          i64.lt_u
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 4
            local.get 10
            i32.gt_s
            br_if 1 (;@3;)
            local.get 7
            local.get 13
            i32.lt_s
            br_if 1 (;@3;)
            local.get 6
            local.get 11
            i32.lt_s
            br_if 1 (;@3;)
            local.get 5
            local.get 12
            i32.gt_s
            br_if 1 (;@3;)
            local.get 3
            i32.load offset=12
            local.tee 3
            i32.const -1
            i32.eq
            if  ;; label = @5
              local.get 1
              i32.const 1
              i32.store8 offset=8
              local.get 1
              i32.const -1
              i32.store offset=12
              br 4 (;@1;)
            end
            local.get 2
            local.get 0
            local.get 3
            local.get 0
            i32.load
            i32.load offset=8
            call_indirect (type 3)
            local.tee 3
            v128.load offset=16 align=4
            v128.store offset=16 align=8
            i32.const 0
            local.set 6
            i32.const 0
            local.set 7
            i32.const 0
            local.set 4
            i32.const 0
            local.set 5
            local.get 2
            i32.const 16
            i32.add
            local.tee 14
            local.get 14
            local.get 2
            call $fn_248
            if  ;; label = @5
              local.get 2
              i32.load offset=28
              local.set 5
              local.get 2
              i32.load offset=20
              local.set 7
              local.get 2
              i32.load offset=16
              local.set 6
              local.get 2
              i32.load offset=24
              local.set 4
            end
            local.get 4
            i64.extend_i32_s
            local.get 6
            i64.extend_i32_s
            i64.sub
            local.tee 17
            i64.const 0
            i64.le_s
            br_if 1 (;@3;)
            local.get 5
            i64.extend_i32_s
            local.get 7
            i64.extend_i32_s
            i64.sub
            local.tee 18
            i64.const 0
            i64.le_s
            br_if 1 (;@3;)
            local.get 17
            local.get 18
            i64.or
            i64.const 2147483648
            i64.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 1
        local.get 3
        i32.load offset=4
        i32.store offset=12
        local.get 3
        i32.load offset=32
        i32.const 2
        i32.eq
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.store8 offset=8
          br 2 (;@1;)
        end
        i32.const 1
        local.set 0
        local.get 1
        local.get 3
        i32.load8_u offset=8
        if (result i32)  ;; label = @3
          i32.const 1
        else
          local.get 8
          i32.const 0
          i32.ne
          local.get 9
          i32.const 0
          i32.ne
          i32.and
        end
        i32.store8 offset=8
        br 1 (;@1;)
      end
      local.get 1
      local.get 3
      i32.load offset=4
      i32.store offset=12
      local.get 1
      local.get 3
      i32.load8_u offset=8
      local.get 4
      i32.const 2
      i32.eq
      i32.or
      i32.store8 offset=8
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 4381
  ;; Public source: SkFrame::fillIn(SkCodec::FrameInfo*, bool) const | src/codec/SkCodec.cpp | match: exact
  (func $fn_4381 (type 4) (param i32 i32 i32)
    (local i32)
    local.get 1
    local.get 0
    i32.load offset=12
    i32.store
    local.get 0
    i32.load offset=36
    local.set 3
    local.get 1
    local.get 2
    i32.store8 offset=8
    local.get 1
    local.get 3
    i32.store offset=4
    local.get 1
    i32.const 3
    i32.const 1
    local.get 0
    i32.load8_u offset=8
    select
    i32.store offset=12
    local.get 1
    local.get 0
    local.get 0
    i32.load
    i32.load offset=8
    call_indirect (type 1)
    i32.const 0
    i32.ne
    i32.store8 offset=16
    local.get 1
    local.get 0
    i32.load offset=32
    i32.store offset=20
    local.get 1
    local.get 0
    i32.load offset=40
    i32.store offset=24
    local.get 1
    local.get 0
    v128.load offset=16 align=4
    v128.store offset=28 align=4)
  ;; Function 4382
  (func $fn_4382 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      local.get 4
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.load offset=4
        i32.const 13
        i32.sub
        i32.const -2
        i32.lt_u
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=84
        call_indirect (type 1)
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 0
        i32.load offset=188
        local.get 4
        i32.load
        i32.load offset=8
        call_indirect (type 3)
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=12
        i32.const -1
        i32.ne
        br_if 1 (;@1;)
        block (result i32)  ;; label = @3
          i32.const 1
          local.get 4
          i32.load offset=16
          br_if 0 (;@3;)
          drop
          i32.const 1
          local.get 4
          i32.load offset=20
          br_if 0 (;@3;)
          drop
          i32.const 1
          local.get 4
          i32.load offset=24
          local.get 0
          i32.load offset=4
          i32.ne
          br_if 0 (;@3;)
          drop
          local.get 4
          i32.load offset=28
          local.get 0
          i32.load offset=8
          i32.ne
        end
        local.get 6
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        br_if 1 (;@1;)
      end
      local.get 5
      local.get 6
      i32.sub
      local.set 5
      block (result i32)  ;; label = @2
        local.get 0
        i32.const 0
        local.get 0
        i32.load
        i32.load offset=112
        call_indirect (type 3)
        local.tee 4
        if  ;; label = @3
          local.get 4
          local.get 4
          i32.load
          i32.load
          call_indirect (type 1)
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=184
        local.tee 4
        if  ;; label = @3
          local.get 4
          i32.load offset=8
          local.get 4
          i32.load
          i32.sub
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=12
      end
      local.set 8
      local.get 0
      local.get 0
      i32.load
      i32.load offset=52
      call_indirect (type 1)
      local.set 9
      local.get 7
      i32.const 12
      i32.add
      local.set 0
      local.get 1
      i32.load
      local.tee 4
      if  ;; label = @2
        local.get 4
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 0
      local.get 4
      i32.store
      local.get 0
      local.get 1
      i64.load offset=4 align=4
      i64.store offset=4 align=4
      local.get 0
      local.get 8
      i64.extend_i32_u
      local.get 5
      i64.extend_i32_u
      i64.const 32
      i64.shl
      i64.or
      i64.store offset=12 align=4
      local.get 0
      local.get 2
      local.get 3
      local.get 6
      i32.mul
      i32.const 0
      local.get 9
      i32.const 1
      i32.ne
      select
      i32.add
      local.get 3
      i32.const 1
      call $fn_1663
      local.get 0
      call $fn_211
      drop
    end
    local.get 7
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 4383
  (func $fn_4383 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 0
    i32.store offset=200
    block  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=64
      call_indirect (type 1)
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        i32.load offset=4
        local.tee 5
        i32.const 16
        i32.gt_u
        br_if 0 (;@2;)
        i32.const 1
        local.get 5
        i32.shl
        i32.const 67712
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load
        local.tee 4
        if  ;; label = @3
          local.get 4
          local.get 0
          i32.const 208
          i32.add
          local.tee 4
          call $fn_2481
          local.get 0
          local.get 4
          i32.store offset=1164
          i32.const 1
          local.set 4
          br 2 (;@1;)
        end
        local.get 0
        local.get 0
        i32.load offset=24
        local.tee 4
        if (result i32)  ;; label = @3
          local.get 4
        else
          i32.const 126552
        end
        i32.store offset=1164
        i32.const 1
        local.set 4
        br 1 (;@1;)
      end
      local.get 1
      i32.load
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      local.get 0
      i32.const 208
      i32.add
      local.tee 4
      call $fn_2481
      local.get 0
      local.get 4
      i32.store offset=1164
      local.get 0
      i32.load offset=24
      local.tee 4
      if (result i32)  ;; label = @2
        local.get 4
      else
        i32.const 126552
      end
      local.get 0
      i32.load offset=1164
      call $via_images_deferred_from_encoded_data_5195
      i32.const 1
      i32.xor
      local.set 4
    end
    local.get 0
    local.get 1
    local.get 3
    local.get 4
    local.get 0
    i32.load
    i32.load offset=60
    call_indirect (type 8)
    local.set 3
    block  ;; label = @1
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 2
      i32.const 2
      i32.const 1
      local.get 1
      i32.load offset=4
      local.tee 5
      i32.const 16
      i32.eq
      select
      local.get 0
      i32.load offset=12
      i32.const 4
      i32.ne
      select
      local.tee 6
      i32.store offset=200
      i32.const 12
      local.set 4
      i32.const 0
      local.set 3
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 5
                    i32.const 2
                    i32.sub
                    br_table 1 (;@7;) 7 (;@1;) 6 (;@2;) 7 (;@1;) 0 (;@8;) 3 (;@5;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 4 (;@4;) 7 (;@1;) 7 (;@1;) 5 (;@3;) 7 (;@1;) 2 (;@6;) 7 (;@1;)
                  end
                  i32.const 13
                  local.set 4
                  br 5 (;@2;)
                end
                i32.const 12
                i32.const 7
                local.get 6
                i32.const 1
                i32.eq
                select
                local.set 4
                br 4 (;@2;)
              end
              i32.const 32
              local.set 4
              br 3 (;@2;)
            end
            i32.const 16
            local.set 4
            br 2 (;@2;)
          end
          i32.const 39
          local.set 4
          br 1 (;@2;)
        end
        i32.const 2
        local.set 4
      end
      local.get 0
      local.get 4
      i32.store offset=204
      local.get 0
      i32.const 1
      i32.const 2
      i32.const 1
      local.get 1
      i32.load offset=8
      i32.const 2
      i32.eq
      select
      local.get 2
      i32.const 1
      i32.ne
      select
      i32.store offset=1168
      i32.const 1
      local.set 3
    end
    local.get 3)
  ;; Function 4384
  ;; Direct call path from pencil_images_deferred_from_encoded_data
  ;; Direct callers in the API: pencil_images_deferred_from_encoded_data
  (func $via_images_deferred_from_encoded_data_4384 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 0
    i32.store offset=44
    local.get 2
    local.get 3
    i32.const 40
    i32.add
    local.get 2
    select
    local.set 4
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.eqz
            if  ;; label = @5
              local.get 4
              i32.const 6
              i32.store
              br 1 (;@4;)
            end
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                local.get 3
                i32.const 32
                local.get 0
                i32.load
                i32.load offset=12
                call_indirect (type 5)
                local.tee 6
                br_if 0 (;@6;)
                local.get 0
                local.get 3
                i32.const 32
                local.get 0
                i32.load
                i32.load offset=8
                call_indirect (type 5)
                local.set 6
                local.get 0
                local.get 0
                i32.load
                i32.load offset=20
                call_indirect (type 1)
                br_if 0 (;@6;)
                local.get 4
                i32.const 7
                i32.store
                br 1 (;@5;)
              end
              block  ;; label = @6
                local.get 1
                i32.load offset=4
                local.tee 5
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.load
                local.tee 2
                local.get 5
                i32.const 4
                i32.shl
                i32.add
                local.set 7
                i32.const 0
                local.set 1
                loop  ;; label = @7
                  local.get 3
                  local.get 6
                  local.get 2
                  i32.load offset=8
                  call_indirect (type 3)
                  if  ;; label = @8
                    local.get 2
                    i64.load align=4
                    local.tee 8
                    i32.wrap_i64
                    local.set 1
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 8
                            i64.const 32
                            i64.shr_u
                            local.tee 8
                            i32.wrap_i64
                            local.tee 5
                            i32.const 3
                            i32.sub
                            br_table 0 (;@12;) 1 (;@11;) 9 (;@3;)
                          end
                          local.get 1
                          i32.const 57178
                          i32.const 3
                          call $fn_219
                          br_if 1 (;@10;)
                          local.get 0
                          local.get 4
                          i32.const 0
                          local.get 2
                          i32.load offset=12
                          call_indirect (type 5)
                          br 10 (;@1;)
                        end
                        local.get 1
                        i32.const 57738
                        local.get 5
                        call $fn_219
                        i32.eqz
                        br_if 8 (;@2;)
                        local.get 8
                        i64.const 3
                        i64.ne
                        br_if 7 (;@3;)
                        local.get 1
                        i32.const 57734
                        local.get 5
                        call $fn_219
                        br_if 1 (;@9;)
                        br 8 (;@2;)
                      end
                      local.get 1
                      i32.const 57734
                      local.get 5
                      call $fn_219
                      i32.eqz
                      br_if 7 (;@2;)
                      local.get 8
                      i64.const 3
                      i64.ne
                      br_if 6 (;@3;)
                    end
                    local.get 1
                    i32.const 27145
                    local.get 5
                    call $fn_219
                    br_if 5 (;@3;)
                    local.get 2
                    i32.load offset=12
                    local.set 1
                  end
                  local.get 2
                  i32.const 16
                  i32.add
                  local.tee 2
                  local.get 7
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                local.get 4
                i32.const 0
                local.get 1
                call_indirect (type 5)
                br 5 (;@1;)
              end
              local.get 4
              i32.const 1
              i32.const 9
              local.get 6
              i32.const 32
              i32.lt_u
              select
              i32.store
            end
            local.get 0
            local.get 0
            i32.load
            i32.load offset=4
            call_indirect (type 0)
          end
          i32.const 0
          br 2 (;@1;)
        end
        local.get 0
        local.get 4
        i32.const 0
        local.get 2
        i32.load offset=12
        call_indirect (type 5)
        br 1 (;@1;)
      end
      local.get 0
      local.get 4
      local.get 3
      i32.const 44
      i32.add
      local.get 2
      i32.load offset=12
      call_indirect (type 5)
    end
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 4385
  (func $fn_4385 (type 19) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      i32.const 1868288
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1868288
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1868284
      i32.const 0
      i32.store
      i32.const 1868276
      i64.const 0
      i64.store align=4
      i32.const 1868288
      i32.const 257
      i32.store16 align=1
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              i32.const 1868292
              i32.atomic.load8_u
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;) 1 (;@4;)
            end
            i32.const 1868292
            i32.const 0
            i32.const 1
            i32.atomic.rmw8.cmpxchg_u
            br_if 0 (;@4;)
            i32.const 1868276
            i32.load
            local.tee 2
            i32.const 1868280
            i32.load
            local.tee 0
            i32.eq
            if  ;; label = @5
              block  ;; label = @6
                i32.const 1868284
                i32.load
                local.tee 1
                local.get 2
                i32.gt_u
                if  ;; label = @7
                  local.get 0
                  i32.const 5987
                  i32.store offset=12
                  local.get 0
                  i32.const 5988
                  i32.store offset=8
                  local.get 0
                  i32.const 3
                  i32.store offset=4
                  local.get 0
                  i32.const 57178
                  i32.store
                  local.get 0
                  i32.const 16
                  i32.add
                  local.set 0
                  br 1 (;@6;)
                end
                i32.const 268435455
                i32.const 1
                local.get 1
                local.get 2
                i32.sub
                local.tee 0
                i32.const 3
                i32.shr_s
                local.tee 1
                local.get 1
                i32.const 1
                i32.le_u
                select
                local.get 0
                i32.const 2147483632
                i32.ge_u
                select
                local.tee 0
                i32.const 268435456
                i32.ge_u
                br_if 4 (;@2;)
                local.get 0
                i32.const 4
                i32.shl
                local.tee 0
                call $allocate_or_abort_207
                local.tee 1
                i32.const 5987
                i32.store offset=12
                local.get 1
                i32.const 5988
                i32.store offset=8
                local.get 1
                i32.const 3
                i32.store offset=4
                local.get 1
                i32.const 57178
                i32.store
                i32.const 1868284
                local.get 0
                local.get 1
                i32.add
                i32.store
                i32.const 1868280
                local.get 1
                i32.const 16
                i32.add
                local.tee 0
                i32.store
                i32.const 1868276
                local.get 1
                i32.store
                local.get 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                call $free
              end
              i32.const 1868280
              local.get 0
              i32.store
              block  ;; label = @6
                i32.const 1868284
                i32.load
                local.tee 1
                local.get 0
                i32.gt_u
                if  ;; label = @7
                  local.get 0
                  i32.const 5989
                  i32.store offset=12
                  local.get 0
                  i32.const 5990
                  i32.store offset=8
                  local.get 0
                  i32.const 4
                  i32.store offset=4
                  local.get 0
                  i32.const 57545
                  i32.store
                  local.get 0
                  i32.const 16
                  i32.add
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 0
                i32.const 1868276
                i32.load
                local.tee 2
                i32.sub
                local.tee 4
                i32.const 4
                i32.shr_s
                local.tee 3
                i32.const 1
                i32.add
                local.tee 0
                i32.const 268435456
                i32.ge_u
                br_if 5 (;@1;)
                local.get 4
                i32.const 268435455
                local.get 1
                local.get 2
                i32.sub
                local.tee 1
                i32.const 3
                i32.shr_s
                local.tee 5
                local.get 0
                local.get 0
                local.get 5
                i32.lt_u
                select
                local.get 1
                i32.const 2147483632
                i32.ge_u
                select
                local.tee 1
                if (result i32)  ;; label = @7
                  local.get 1
                  i32.const 268435456
                  i32.ge_u
                  br_if 5 (;@2;)
                  local.get 1
                  i32.const 4
                  i32.shl
                  call $allocate_or_abort_207
                else
                  i32.const 0
                end
                local.tee 5
                i32.add
                local.tee 0
                i32.const 5989
                i32.store offset=12
                local.get 0
                i32.const 5990
                i32.store offset=8
                local.get 0
                i32.const 4
                i32.store offset=4
                local.get 0
                i32.const 57545
                i32.store
                local.get 0
                local.get 3
                i32.const 4
                i32.shl
                i32.sub
                local.set 3
                local.get 4
                if  ;; label = @7
                  local.get 3
                  local.get 2
                  local.get 4
                  memory.copy
                end
                i32.const 1868284
                local.get 5
                local.get 1
                i32.const 4
                i32.shl
                i32.add
                local.tee 1
                i32.store
                i32.const 1868280
                local.get 0
                i32.const 16
                i32.add
                local.tee 0
                i32.store
                i32.const 1868276
                local.get 3
                i32.store
                local.get 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                call $free
                i32.const 1868284
                i32.load
                local.set 1
              end
              i32.const 1868280
              local.get 0
              i32.store
              block  ;; label = @6
                local.get 0
                local.get 1
                i32.lt_u
                if  ;; label = @7
                  local.get 0
                  i32.const 5991
                  i32.store offset=12
                  local.get 0
                  i32.const 5992
                  i32.store offset=8
                  local.get 0
                  i32.const 4
                  i32.store offset=4
                  local.get 0
                  i32.const 45574
                  i32.store
                  local.get 0
                  i32.const 16
                  i32.add
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 0
                i32.const 1868276
                i32.load
                local.tee 2
                i32.sub
                local.tee 4
                i32.const 4
                i32.shr_s
                local.tee 3
                i32.const 1
                i32.add
                local.tee 0
                i32.const 268435456
                i32.ge_u
                br_if 5 (;@1;)
                local.get 4
                i32.const 268435455
                local.get 1
                local.get 2
                i32.sub
                local.tee 1
                i32.const 3
                i32.shr_s
                local.tee 5
                local.get 0
                local.get 0
                local.get 5
                i32.lt_u
                select
                local.get 1
                i32.const 2147483632
                i32.ge_u
                select
                local.tee 1
                if (result i32)  ;; label = @7
                  local.get 1
                  i32.const 268435456
                  i32.ge_u
                  br_if 5 (;@2;)
                  local.get 1
                  i32.const 4
                  i32.shl
                  call $allocate_or_abort_207
                else
                  i32.const 0
                end
                local.tee 5
                i32.add
                local.tee 0
                i32.const 5991
                i32.store offset=12
                local.get 0
                i32.const 5992
                i32.store offset=8
                local.get 0
                i32.const 4
                i32.store offset=4
                local.get 0
                i32.const 45574
                i32.store
                local.get 0
                local.get 3
                i32.const 4
                i32.shl
                i32.sub
                local.set 3
                local.get 4
                if  ;; label = @7
                  local.get 3
                  local.get 2
                  local.get 4
                  memory.copy
                end
                i32.const 1868284
                local.get 5
                local.get 1
                i32.const 4
                i32.shl
                i32.add
                local.tee 1
                i32.store
                i32.const 1868280
                local.get 0
                i32.const 16
                i32.add
                local.tee 0
                i32.store
                i32.const 1868276
                local.get 3
                i32.store
                local.get 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                call $free
                i32.const 1868284
                i32.load
                local.set 1
              end
              i32.const 1868280
              local.get 0
              i32.store
              block  ;; label = @6
                local.get 0
                local.get 1
                i32.lt_u
                if  ;; label = @7
                  local.get 0
                  i32.const 5993
                  i32.store offset=12
                  local.get 0
                  i32.const 5994
                  i32.store offset=8
                  local.get 0
                  i32.const 3
                  i32.store offset=4
                  local.get 0
                  i32.const 57734
                  i32.store
                  local.get 0
                  i32.const 16
                  i32.add
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 0
                i32.const 1868276
                i32.load
                local.tee 2
                i32.sub
                local.tee 4
                i32.const 4
                i32.shr_s
                local.tee 3
                i32.const 1
                i32.add
                local.tee 0
                i32.const 268435456
                i32.ge_u
                br_if 5 (;@1;)
                local.get 4
                i32.const 268435455
                local.get 1
                local.get 2
                i32.sub
                local.tee 1
                i32.const 3
                i32.shr_s
                local.tee 5
                local.get 0
                local.get 0
                local.get 5
                i32.lt_u
                select
                local.get 1
                i32.const 2147483632
                i32.ge_u
                select
                local.tee 1
                if (result i32)  ;; label = @7
                  local.get 1
                  i32.const 268435456
                  i32.ge_u
                  br_if 5 (;@2;)
                  local.get 1
                  i32.const 4
                  i32.shl
                  call $allocate_or_abort_207
                else
                  i32.const 0
                end
                local.tee 5
                i32.add
                local.tee 0
                i32.const 5993
                i32.store offset=12
                local.get 0
                i32.const 5994
                i32.store offset=8
                local.get 0
                i32.const 3
                i32.store offset=4
                local.get 0
                i32.const 57734
                i32.store
                local.get 0
                local.get 3
                i32.const 4
                i32.shl
                i32.sub
                local.set 3
                local.get 4
                if  ;; label = @7
                  local.get 3
                  local.get 2
                  local.get 4
                  memory.copy
                end
                i32.const 1868284
                local.get 5
                local.get 1
                i32.const 4
                i32.shl
                i32.add
                local.tee 1
                i32.store
                i32.const 1868280
                local.get 0
                i32.const 16
                i32.add
                local.tee 0
                i32.store
                i32.const 1868276
                local.get 3
                i32.store
                local.get 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                call $free
                i32.const 1868284
                i32.load
                local.set 1
              end
              i32.const 1868280
              local.get 0
              i32.store
              block  ;; label = @6
                local.get 0
                local.get 1
                i32.lt_u
                if  ;; label = @7
                  local.get 0
                  i32.const 5995
                  i32.store offset=12
                  local.get 0
                  i32.const 5996
                  i32.store offset=8
                  local.get 0
                  i32.const 3
                  i32.store offset=4
                  local.get 0
                  i32.const 46823
                  i32.store
                  local.get 0
                  i32.const 16
                  i32.add
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 0
                i32.const 1868276
                i32.load
                local.tee 2
                i32.sub
                local.tee 4
                i32.const 4
                i32.shr_s
                local.tee 3
                i32.const 1
                i32.add
                local.tee 0
                i32.const 268435456
                i32.ge_u
                br_if 5 (;@1;)
                local.get 4
                i32.const 268435455
                local.get 1
                local.get 2
                i32.sub
                local.tee 1
                i32.const 3
                i32.shr_s
                local.tee 5
                local.get 0
                local.get 0
                local.get 5
                i32.lt_u
                select
                local.get 1
                i32.const 2147483632
                i32.ge_u
                select
                local.tee 1
                if (result i32)  ;; label = @7
                  local.get 1
                  i32.const 268435456
                  i32.ge_u
                  br_if 5 (;@2;)
                  local.get 1
                  i32.const 4
                  i32.shl
                  call $allocate_or_abort_207
                else
                  i32.const 0
                end
                local.tee 5
                i32.add
                local.tee 0
                i32.const 5995
                i32.store offset=12
                local.get 0
                i32.const 5996
                i32.store offset=8
                local.get 0
                i32.const 3
                i32.store offset=4
                local.get 0
                i32.const 46823
                i32.store
                local.get 0
                local.get 3
                i32.const 4
                i32.shl
                i32.sub
                local.set 3
                local.get 4
                if  ;; label = @7
                  local.get 3
                  local.get 2
                  local.get 4
                  memory.copy
                end
                i32.const 1868284
                local.get 5
                local.get 1
                i32.const 4
                i32.shl
                i32.add
                local.tee 1
                i32.store
                i32.const 1868280
                local.get 0
                i32.const 16
                i32.add
                local.tee 0
                i32.store
                i32.const 1868276
                local.get 3
                i32.store
                local.get 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                call $free
                i32.const 1868284
                i32.load
                local.set 1
              end
              i32.const 1868280
              local.get 0
              i32.store
              block  ;; label = @6
                local.get 0
                local.get 1
                i32.lt_u
                if  ;; label = @7
                  local.get 0
                  i32.const 5997
                  i32.store offset=12
                  local.get 0
                  i32.const 5998
                  i32.store offset=8
                  local.get 0
                  i32.const 3
                  i32.store offset=4
                  local.get 0
                  i32.const 45388
                  i32.store
                  local.get 0
                  i32.const 16
                  i32.add
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 0
                i32.const 1868276
                i32.load
                local.tee 2
                i32.sub
                local.tee 4
                i32.const 4
                i32.shr_s
                local.tee 3
                i32.const 1
                i32.add
                local.tee 0
                i32.const 268435456
                i32.ge_u
                br_if 5 (;@1;)
                local.get 4
                i32.const 268435455
                local.get 1
                local.get 2
                i32.sub
                local.tee 1
                i32.const 3
                i32.shr_s
                local.tee 5
                local.get 0
                local.get 0
                local.get 5
                i32.lt_u
                select
                local.get 1
                i32.const 2147483632
                i32.ge_u
                select
                local.tee 1
                if (result i32)  ;; label = @7
                  local.get 1
                  i32.const 268435456
                  i32.ge_u
                  br_if 5 (;@2;)
                  local.get 1
                  i32.const 4
                  i32.shl
                  call $allocate_or_abort_207
                else
                  i32.const 0
                end
                local.tee 5
                i32.add
                local.tee 0
                i32.const 5997
                i32.store offset=12
                local.get 0
                i32.const 5998
                i32.store offset=8
                local.get 0
                i32.const 3
                i32.store offset=4
                local.get 0
                i32.const 45388
                i32.store
                local.get 0
                local.get 3
                i32.const 4
                i32.shl
                i32.sub
                local.set 3
                local.get 4
                if  ;; label = @7
                  local.get 3
                  local.get 2
                  local.get 4
                  memory.copy
                end
                i32.const 1868284
                local.get 5
                local.get 1
                i32.const 4
                i32.shl
                i32.add
                local.tee 1
                i32.store
                i32.const 1868280
                local.get 0
                i32.const 16
                i32.add
                local.tee 0
                i32.store
                i32.const 1868276
                local.get 3
                i32.store
                local.get 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                call $free
                i32.const 1868284
                i32.load
                local.set 1
              end
              i32.const 1868280
              local.get 0
              i32.store
              block  ;; label = @6
                local.get 0
                local.get 1
                i32.lt_u
                if  ;; label = @7
                  local.get 0
                  i32.const 5999
                  i32.store offset=12
                  local.get 0
                  i32.const 6000
                  i32.store offset=8
                  local.get 0
                  i32.const 4
                  i32.store offset=4
                  local.get 0
                  i32.const 45387
                  i32.store
                  local.get 0
                  i32.const 16
                  i32.add
                  local.set 1
                  br 1 (;@6;)
                end
                local.get 0
                i32.const 1868276
                i32.load
                local.tee 2
                i32.sub
                local.tee 4
                i32.const 4
                i32.shr_s
                local.tee 3
                i32.const 1
                i32.add
                local.tee 0
                i32.const 268435456
                i32.ge_u
                br_if 5 (;@1;)
                local.get 4
                i32.const 268435455
                local.get 1
                local.get 2
                i32.sub
                local.tee 1
                i32.const 3
                i32.shr_s
                local.tee 5
                local.get 0
                local.get 0
                local.get 5
                i32.lt_u
                select
                local.get 1
                i32.const 2147483632
                i32.ge_u
                select
                local.tee 1
                if (result i32)  ;; label = @7
                  local.get 1
                  i32.const 268435456
                  i32.ge_u
                  br_if 5 (;@2;)
                  local.get 1
                  i32.const 4
                  i32.shl
                  call $allocate_or_abort_207
                else
                  i32.const 0
                end
                local.tee 5
                i32.add
                local.tee 0
                i32.const 5999
                i32.store offset=12
                local.get 0
                i32.const 6000
                i32.store offset=8
                local.get 0
                i32.const 4
                i32.store offset=4
                local.get 0
                i32.const 45387
                i32.store
                local.get 0
                local.get 3
                i32.const 4
                i32.shl
                i32.sub
                local.set 3
                local.get 4
                if  ;; label = @7
                  local.get 3
                  local.get 2
                  local.get 4
                  memory.copy
                end
                i32.const 1868284
                local.get 5
                local.get 1
                i32.const 4
                i32.shl
                i32.add
                i32.store
                i32.const 1868280
                local.get 0
                i32.const 16
                i32.add
                local.tee 1
                i32.store
                i32.const 1868276
                local.get 3
                i32.store
                local.get 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                call $free
              end
              i32.const 1868280
              local.get 1
              i32.store
            end
            i32.const 1868292
            i32.const 2
            i32.atomic.store8
            br 1 (;@3;)
          end
          loop  ;; label = @4
            i32.const 1868292
            i32.atomic.load8_u
            i32.const 2
            i32.ne
            br_if 0 (;@4;)
          end
        end
        i32.const 1868276
        return
      end
      call $fn_237
      unreachable
    end
    call $fn_225
    unreachable)
  ;; Function 4386
  ;; Direct call path from pencil_images_deferred_from_encoded_data
  (func $via_images_deferred_from_encoded_data_4386 (type 2) (param i32 i32)
    (local i32 i64 i64)
    local.get 1
    i64.load32_u offset=12
    local.set 3
    local.get 1
    i64.load32_u offset=16
    local.set 4
    local.get 1
    i32.load
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 0
    local.get 2
    i32.store
    local.get 0
    local.get 1
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 0
    local.get 4
    local.get 3
    i64.const 32
    i64.shl
    i64.or
    i64.store offset=12 align=4)
  ;; Function 4387
  ;; Public source: void SkTIntroSort<SkIcoCodec::MakeFromStream(std::__2::unique_ptr<SkStream, std::__2::default_delete<SkStream>>, SkCodec::Result*)::Entry, SkIcoCodec::MakeFromStream(std::__2::unique_ptr<SkStream, std::__2::default_delete<SkStream>>, SkCodec::Result*)::EntryLessThan>(int, SkIcoCodec::MakeFromStream(std::__2::unique_ptr<SkStream, std::__2::default_delete<SkStream>>, SkCodec::Result*)::Entry*, int, SkIcoCodec::MakeFromStream(std::__2::unique_ptr<SkStream, std::__2::default_delete<SkStream>>, SkCodec::Result*)::EntryLessThan const&) | src/codec/SkIcoCodec.cpp | match: exact
  (func $fn_4387 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i64 i64)
    block  ;; label = @1
      local.get 2
      i32.const 32
      i32.gt_s
      if  ;; label = @2
        loop  ;; label = @3
          local.get 0
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 1
            i32.shr_u
            local.set 5
            local.get 1
            i32.const 8
            i32.sub
            local.set 6
            loop  ;; label = @5
              local.get 6
              local.get 5
              i32.const 3
              i32.shl
              i32.add
              i64.load align=4
              local.set 8
              block  ;; label = @6
                local.get 5
                local.tee 3
                i32.const 1
                i32.shl
                local.tee 0
                local.get 2
                i32.gt_u
                br_if 0 (;@6;)
                local.get 8
                i32.wrap_i64
                local.set 7
                local.get 3
                local.set 4
                loop  ;; label = @7
                  local.get 6
                  local.get 0
                  local.get 2
                  i32.ge_u
                  if (result i32)  ;; label = @8
                    local.get 0
                  else
                    local.get 0
                    local.get 1
                    local.get 0
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 3
                    i32.const 8
                    i32.sub
                    i32.load
                    local.get 3
                    i32.load
                    i32.lt_u
                    i32.or
                  end
                  local.tee 3
                  i32.const 3
                  i32.shl
                  i32.add
                  i64.load align=4
                  local.tee 9
                  i32.wrap_i64
                  local.get 7
                  i32.le_u
                  if  ;; label = @8
                    local.get 4
                    local.set 3
                    br 2 (;@6;)
                  end
                  local.get 6
                  local.get 4
                  i32.const 3
                  i32.shl
                  i32.add
                  local.get 9
                  i64.store align=4
                  local.get 3
                  local.set 4
                  local.get 3
                  i32.const 1
                  i32.shl
                  local.tee 0
                  local.get 2
                  i32.le_u
                  br_if 0 (;@7;)
                end
              end
              local.get 6
              local.get 3
              i32.const 3
              i32.shl
              i32.add
              local.get 8
              i64.store align=4
              local.get 5
              i32.const 1
              i32.sub
              local.tee 5
              br_if 0 (;@5;)
            end
            local.get 1
            i64.load align=4
            local.set 9
            local.get 1
            local.get 1
            local.get 2
            i32.const 1
            i32.sub
            local.tee 4
            i32.const 3
            i32.shl
            i32.add
            local.tee 0
            i64.load align=4
            local.tee 8
            i64.store align=4
            local.get 0
            local.get 9
            i64.store align=4
            local.get 4
            i32.const 1
            i32.ne
            if  ;; label = @5
              loop  ;; label = @6
                i32.const 1
                local.set 2
                i32.const 2
                local.set 0
                loop  ;; label = @7
                  local.get 6
                  local.get 2
                  i32.const 3
                  i32.shl
                  i32.add
                  local.get 6
                  local.get 0
                  local.get 4
                  i32.ge_u
                  if (result i32)  ;; label = @8
                    local.get 0
                  else
                    local.get 0
                    local.get 1
                    local.get 0
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 3
                    i32.const 8
                    i32.sub
                    i32.load
                    local.get 3
                    i32.load
                    i32.lt_u
                    i32.or
                  end
                  local.tee 3
                  i32.const 3
                  i32.shl
                  i32.add
                  i64.load align=4
                  i64.store align=4
                  local.get 3
                  local.set 2
                  local.get 3
                  i32.const 1
                  i32.shl
                  local.tee 0
                  local.get 4
                  i32.le_u
                  br_if 0 (;@7;)
                end
                block  ;; label = @7
                  local.get 3
                  i32.const 2
                  i32.lt_u
                  if  ;; label = @8
                    local.get 3
                    local.set 0
                    br 1 (;@7;)
                  end
                  local.get 8
                  i32.wrap_i64
                  local.set 2
                  loop  ;; label = @8
                    local.get 2
                    local.get 6
                    local.get 3
                    i32.const 1
                    i32.shr_u
                    local.tee 0
                    i32.const 3
                    i32.shl
                    i32.add
                    i64.load align=4
                    local.tee 9
                    i32.wrap_i64
                    i32.le_u
                    if  ;; label = @9
                      local.get 3
                      local.set 0
                      br 2 (;@7;)
                    end
                    local.get 6
                    local.get 3
                    i32.const 3
                    i32.shl
                    i32.add
                    local.get 9
                    i64.store align=4
                    local.get 3
                    i32.const 3
                    i32.gt_u
                    local.get 0
                    local.set 3
                    br_if 0 (;@8;)
                  end
                end
                local.get 6
                local.get 0
                i32.const 3
                i32.shl
                i32.add
                local.get 8
                i64.store align=4
                local.get 1
                i64.load align=4
                local.set 9
                local.get 1
                local.get 1
                local.get 4
                i32.const 1
                i32.sub
                local.tee 4
                i32.const 3
                i32.shl
                i32.add
                local.tee 0
                i64.load align=4
                local.tee 8
                i64.store align=4
                local.get 0
                local.get 9
                i64.store align=4
                local.get 4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 1
            local.get 8
            i64.store align=4
            br 3 (;@1;)
          end
          local.get 1
          local.get 2
          i32.const 2
          i32.shl
          i32.const 4
          i32.sub
          i32.const -8
          i32.and
          i32.add
          local.tee 3
          i64.load align=4
          local.set 8
          local.get 3
          local.get 1
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          i32.const 8
          i32.sub
          local.tee 5
          i64.load align=4
          i64.store align=4
          local.get 5
          local.get 8
          i64.store align=4
          local.get 8
          i32.wrap_i64
          local.set 6
          local.get 1
          local.tee 4
          local.set 3
          loop  ;; label = @4
            local.get 6
            local.get 3
            i64.load align=4
            local.tee 8
            i32.wrap_i64
            i32.gt_u
            if  ;; label = @5
              local.get 3
              local.get 4
              i64.load align=4
              i64.store align=4
              local.get 4
              local.get 8
              i64.store align=4
              local.get 4
              i32.const 8
              i32.add
              local.set 4
            end
            local.get 3
            i32.const 8
            i32.add
            local.tee 3
            local.get 5
            i32.lt_u
            br_if 0 (;@4;)
          end
          local.get 4
          i64.load align=4
          local.set 8
          local.get 4
          local.get 5
          i64.load align=4
          i64.store align=4
          local.get 5
          local.get 8
          i64.store align=4
          local.get 0
          i32.const 1
          i32.sub
          local.tee 0
          local.get 1
          local.get 4
          local.get 1
          i32.sub
          i32.const 3
          i32.shr_s
          local.tee 3
          call $fn_4387
          local.get 1
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          i32.const 3
          i32.shl
          i32.add
          local.set 1
          local.get 2
          local.get 3
          i32.sub
          local.tee 2
          i32.const 33
          i32.ge_s
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.const 3
      i32.shl
      i32.add
      i32.const 8
      i32.sub
      local.set 5
      local.get 1
      i32.const 8
      i32.add
      local.set 3
      local.get 1
      local.set 4
      loop  ;; label = @2
        local.get 3
        local.get 4
        i64.load offset=8 align=4
        local.tee 8
        i32.wrap_i64
        local.tee 6
        local.get 4
        i32.load
        i32.lt_u
        if  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 3
              local.get 3
              i32.const 8
              i32.sub
              local.tee 2
              i64.load align=4
              i64.store align=4
              local.get 1
              local.get 2
              i32.ge_u
              br_if 0 (;@5;)
              local.get 3
              i32.const 16
              i32.sub
              local.set 4
              local.get 2
              local.set 3
              local.get 6
              local.get 4
              i32.load
              i32.lt_u
              br_if 1 (;@4;)
            end
          end
          local.get 2
          local.get 8
          i64.store align=4
        end
        local.tee 4
        i32.const 8
        i32.add
        local.tee 3
        local.get 5
        i32.le_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 4388
  ;; Public source: SkBmpCodec::SkBmpCodec(SkEncodedInfo&&, std::__2::unique_ptr<SkStream, std::__2::default_delete<SkStream>>, unsigned short, SkCodec::SkScanlineOrder) | src/codec/SkBmpCodec.cpp | match: exact
  (func $fn_4388 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    i32.const 13
    local.get 2
    i32.const 1
    call $fn_1445
    local.tee 0
    local.get 4
    i32.store offset=1184
    local.get 0
    local.get 3
    i32.store16 offset=1182
    local.get 0
    i32.const 1830244
    i32.store
    local.get 0
    i32.load offset=4
    local.set 1
    block (result i32)  ;; label = @1
      local.get 3
      i32.const 15
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.const 8
        local.get 3
        i32.const 255
        i32.and
        i32.div_u
        local.tee 2
        i32.add
        i32.const 1
        i32.sub
        local.get 2
        i32.div_u
        br 1 (;@1;)
      end
      local.get 1
      local.get 3
      i32.const 3
      i32.shr_u
      i32.mul
    end
    local.set 3
    local.get 0
    i32.const 0
    i32.store offset=1192
    local.get 0
    local.get 3
    i32.const 3
    i32.add
    i32.const -4
    i32.and
    i32.store offset=1188
    local.get 0)
  ;; Function 4389
  (func $fn_4389 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 7
    global.set 0
    local.get 0
    i32.load offset=1216
    local.tee 5
    i32.load offset=56
    local.tee 11
    i32.const 2
    i32.div_s
    local.set 10
    block  ;; label = @1
      local.get 2
      i32.load offset=16
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=48
      local.tee 12
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 5
        i32.load offset=24
        local.get 10
        i32.add
        local.set 10
        loop  ;; label = @3
          local.get 1
          local.get 0
          i32.load offset=1196
          local.get 0
          i32.load offset=1224
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          local.get 0
          i32.load offset=1224
          i32.ne
          br_if 2 (;@1;)
          local.get 7
          i32.const 12
          i32.add
          local.set 6
          local.get 2
          i32.load
          local.tee 5
          if  ;; label = @4
            local.get 5
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 6
          local.get 5
          i32.store
          local.get 6
          local.get 2
          i64.load offset=4 align=4
          i64.store offset=4 align=4
          local.get 6
          local.get 7
          local.get 2
          i64.load offset=12 align=4
          local.tee 16
          i64.store offset=24 align=4
          local.get 3
          local.get 4
          local.get 16
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          local.get 9
          i32.const -1
          i32.xor
          i32.add
          local.get 9
          local.get 0
          i32.load offset=1184
          select
          i32.mul
          i32.add
          local.set 13
          local.get 0
          i32.load offset=1196
          local.set 14
          i32.const 0
          local.set 8
          local.get 10
          local.set 5
          block  ;; label = @4
            local.get 7
            i32.load offset=16
            i32.const 16
            i32.ne
            if  ;; label = @5
              loop  ;; label = @6
                local.get 13
                local.get 8
                i32.const 2
                i32.shl
                i32.add
                local.tee 6
                i32.const 0
                local.get 6
                i32.load
                local.get 14
                local.get 5
                i32.const 8
                i32.div_s
                local.tee 6
                i32.add
                i32.load8_u
                local.get 6
                i32.const 3
                i32.shl
                local.get 5
                i32.sub
                i32.const 7
                i32.add
                i32.shr_u
                i32.const 1
                i32.and
                select
                i32.store
                local.get 5
                local.get 11
                i32.add
                local.set 5
                local.get 8
                i32.const 1
                i32.add
                local.tee 8
                local.get 12
                i32.ne
                br_if 0 (;@6;)
                br 2 (;@4;)
              end
              unreachable
            end
            loop  ;; label = @5
              local.get 13
              local.get 8
              i32.const 3
              i32.shl
              i32.add
              local.tee 6
              i64.const 0
              local.get 6
              i64.load
              local.get 14
              local.get 5
              i32.const 8
              i32.div_s
              local.tee 6
              i32.add
              i32.load8_u
              local.get 6
              i32.const 3
              i32.shl
              local.get 5
              i32.sub
              i32.const 7
              i32.add
              i32.shr_u
              i32.const 1
              i32.and
              select
              i64.store
              local.get 5
              local.get 11
              i32.add
              local.set 5
              local.get 8
              i32.const 1
              i32.add
              local.tee 8
              local.get 12
              i32.ne
              br_if 0 (;@5;)
            end
          end
          call $fn_211
          drop
          local.get 9
          i32.const 1
          i32.add
          local.tee 9
          local.get 2
          i32.load offset=16
          i32.lt_s
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 1
        local.get 0
        i32.load offset=1196
        local.get 0
        i32.load offset=1224
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        local.get 0
        i32.load offset=1224
        i32.ne
        br_if 1 (;@1;)
        local.get 7
        i32.const 12
        i32.add
        local.set 4
        local.get 2
        i32.load
        local.tee 3
        if  ;; label = @3
          local.get 3
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 4
        local.get 3
        i32.store
        local.get 4
        local.get 2
        i64.load offset=4 align=4
        i64.store offset=4 align=4
        local.get 7
        local.get 2
        i64.load offset=12 align=4
        i64.store offset=24 align=4
        local.get 0
        i32.load offset=1184
        drop
        local.get 4
        call $fn_211
        drop
        local.get 9
        i32.const 1
        i32.add
        local.tee 9
        local.get 2
        i32.load offset=16
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 7
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 4390
  ;; Public source: SkBmpMaskCodec::onGetPixels(SkImageInfo const&, void*, unsigned long, SkCodec::Options const&, int*) | src/codec/SkBmpMaskCodec.cpp | match: exact
  ;; Initial table slot: 5911, 5942
  (func $fn_4390 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i64)
    local.get 4
    i32.load offset=4
    if  ;; label = @1
      i32.const 9
      return
    end
    i32.const 4
    local.set 6
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.get 1
      i64.load offset=12 align=4
      local.tee 7
      i32.wrap_i64
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.get 7
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 4
      local.get 0
      i32.load
      i32.load offset=124
      call_indirect (type 5)
      local.tee 6
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      local.get 0
      i32.load
      i32.load offset=128
      call_indirect (type 10)
      local.tee 0
      local.get 1
      i32.load offset=16
      i32.eq
      if  ;; label = @2
        i32.const 0
        return
      end
      local.get 5
      local.get 0
      i32.store
      i32.const 1
      local.set 6
    end
    local.get 6)
  ;; Function 4391
  ;; Public source: SkBmpBaseCodec::SkBmpBaseCodec(SkEncodedInfo&&, std::__2::unique_ptr<SkStream, std::__2::default_delete<SkStream>>, unsigned short, SkCodec::SkScanlineOrder) | src/codec/SkBmpBaseCodec.cpp | match: exact
  (func $fn_4391 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    call $fn_4388
    local.tee 0
    i32.const 1829620
    i32.store
    local.get 0
    local.get 0
    i32.load offset=1188
    i32.const 0
    call $fn_313
    i32.store offset=1196
    local.get 0)
  ;; Function 4392
  ;; Public source: reset_and_decode_image_config(wuffs_gif__decoder__struct*, wuffs_base__image_config__struct*, wuffs_base__io_buffer__struct*, SkStream*) | src/codec/SkWuffsCodec.cpp | match: close
  (func $fn_4392 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i64 i64)
    block (result i32)  ;; label = @1
      i32.const 845296
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      drop
      local.get 0
      i32.const 0
      i32.const 65000
      memory.fill
      i32.const 845520
      local.get 0
      i32.load offset=7424
      br_if 0 (;@1;)
      drop
      local.get 0
      i32.const 1019964529
      i32.store offset=7424
      local.get 0
      i32.const 1019964529
      i32.store
      local.get 0
      i32.const 1829384
      i32.store offset=7436
      local.get 0
      i32.const 845888
      i32.store offset=7432
      local.get 0
      i32.const 1829396
      i32.store offset=12
      local.get 0
      i32.const 845840
      i32.store offset=8
      i32.const 0
    end
    if  ;; label = @1
      i32.const 8
      return
    end
    local.get 0
    i32.const 1041635331
    i32.const 1
    call $fn_4398
    drop
    block  ;; label = @1
      loop  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        call $fn_4403
        local.tee 4
        i32.eqz
        br_if 1 (;@1;)
        local.get 4
        i32.const 845168
        i32.ne
        if  ;; label = @3
          i32.const 2
          return
        end
        local.get 2
        i32.load offset=8
        local.set 5
        block  ;; label = @3
          local.get 2
          i32.load offset=12
          local.tee 6
          i32.eqz
          if  ;; label = @4
            local.get 5
            local.set 4
            br 1 (;@3;)
          end
          local.get 2
          i64.const -1
          local.get 2
          i64.load offset=16
          local.tee 7
          local.get 6
          i64.extend_i32_u
          i64.add
          local.tee 8
          local.get 7
          local.get 8
          i64.gt_u
          select
          i64.store offset=16
          local.get 5
          local.get 6
          i32.sub
          local.set 4
          block  ;; label = @4
            local.get 5
            local.get 6
            i32.eq
            br_if 0 (;@4;)
            local.get 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.load
            local.tee 5
            local.get 5
            local.get 6
            i32.add
            local.get 4
            memory.copy
          end
          local.get 2
          i32.const 0
          i32.store offset=12
          local.get 2
          local.get 4
          i32.store offset=8
        end
        local.get 3
        local.get 2
        i32.load
        local.get 4
        i32.add
        local.get 2
        i32.load offset=4
        local.get 4
        i32.sub
        local.get 3
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        local.set 4
        local.get 2
        i32.const 0
        i32.store8 offset=24
        local.get 2
        local.get 4
        local.get 2
        i32.load offset=8
        i32.add
        i32.store offset=8
        local.get 4
        br_if 0 (;@2;)
      end
      i32.const 1
      return
    end
    local.get 1
    if  ;; label = @1
      local.get 1
      i64.load32_u offset=8
      local.get 1
      i64.load32_u offset=12
      i64.mul
      i64.const 32
      i64.shr_u
      i64.eqz
      if  ;; label = @2
        local.get 1
        i64.const 2701166728
        i64.store align=4
        i32.const 0
        return
      end
      local.get 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
    end
    i32.const 0)
  ;; Function 4393
  ;; Public source: SkWuffsCodec::decodeFrameConfig() | src/codec/SkWuffsCodec.cpp | match: close
  (func $fn_4393 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64)
    local.get 0
    i32.const 1376
    i32.add
    local.set 5
    local.get 0
    i32.const 1232
    i32.add
    local.set 7
    local.get 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        loop  ;; label = @3
          local.get 0
          i32.load offset=1216
          local.get 7
          local.get 5
          call $fn_4404
          local.tee 4
          i32.const 845168
          i32.eq
          if  ;; label = @4
            local.get 0
            i32.load offset=1384
            local.set 1
            local.get 0
            i32.load offset=1200
            local.set 6
            block  ;; label = @5
              local.get 0
              i32.load offset=1388
              local.tee 3
              i32.eqz
              if  ;; label = @6
                local.get 1
                local.set 2
                br 1 (;@5;)
              end
              local.get 0
              i64.const -1
              local.get 0
              i64.load offset=1392
              local.tee 9
              local.get 3
              i64.extend_i32_u
              i64.add
              local.tee 8
              local.get 8
              local.get 9
              i64.lt_u
              select
              i64.store offset=1392
              local.get 1
              local.get 3
              i32.sub
              local.set 2
              block  ;; label = @6
                local.get 1
                local.get 3
                i32.eq
                br_if 0 (;@6;)
                local.get 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                i32.load
                local.tee 1
                local.get 1
                local.get 3
                i32.add
                local.get 2
                memory.copy
              end
              local.get 0
              i32.const 0
              i32.store offset=1388
              local.get 0
              local.get 2
              i32.store offset=1384
            end
            local.get 6
            local.get 0
            i32.load offset=1376
            local.get 2
            i32.add
            local.get 0
            i32.load offset=1380
            local.get 2
            i32.sub
            local.get 6
            i32.load
            i32.load offset=8
            call_indirect (type 5)
            local.set 1
            local.get 0
            i32.const 0
            i32.store8 offset=1400
            local.get 0
            local.get 1
            local.get 0
            i32.load offset=1384
            i32.add
            i32.store offset=1384
            local.get 1
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
        end
        local.get 4
        br_if 0 (;@2;)
        i32.const 0
        br 1 (;@1;)
      end
      local.get 4
      i32.load8_u
      i32.const 35
      i32.sub
      i32.const 255
      i32.and
      i32.const 2
      i32.lt_u
    end
    i32.store8 offset=1453
    i64.const 0
    local.set 8
    block  ;; label = @1
      local.get 0
      i32.load offset=1216
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load
      local.tee 1
      i32.const 1019964529
      i32.ne
      local.get 1
      i32.const 123397074
      i32.ne
      i32.and
      br_if 0 (;@1;)
      local.get 2
      i64.load offset=104
      local.set 8
    end
    local.get 8
    local.get 0
    i64.load offset=1432
    i64.gt_u
    if  ;; label = @1
      local.get 0
      local.get 8
      i64.store offset=1432
    end
    local.get 4)
  ;; Function 4394
  ;; Public source: SkWuffsCodec::seekFrame(int) | src/codec/SkWuffsCodec.cpp | match: close
  (func $fn_4394 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i64 i64 i64)
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=1453
      i32.const 1
      i32.eq
      if  ;; label = @2
        i32.const 8
        local.set 3
        local.get 0
        i32.load offset=1200
        local.tee 2
        local.get 2
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=1384 align=8
        local.get 0
        i32.const 1400
        i32.add
        i32.const 0
        i32.store8
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=1216
            i32.const 0
            local.get 0
            i32.const 1376
            i32.add
            local.get 0
            i32.load offset=1200
            call $fn_4392
            local.tee 2
            br_table 1 (;@3;) 3 (;@1;) 0 (;@4;)
          end
          local.get 2
          return
        end
        local.get 0
        i32.const 0
        i32.store8 offset=1453
      end
      i32.const 8
      local.set 3
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      if (result i32)  ;; label = @2
        local.get 1
        local.get 0
        i32.load offset=1444
        local.get 0
        i32.load offset=1440
        local.tee 2
        i32.sub
        i32.const 6
        i32.shr_s
        i32.ge_u
        br_if 1 (;@1;)
        local.get 2
        local.get 1
        i32.const 6
        i32.shl
        i32.add
        i32.const 48
        i32.add
      else
        local.get 0
        i32.const 1224
        i32.add
      end
      local.set 4
      local.get 0
      i32.load offset=1200
      local.set 2
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          i64.load
          local.tee 5
          local.get 0
          i64.load offset=1392
          local.tee 6
          i64.lt_u
          br_if 0 (;@3;)
          local.get 5
          local.get 6
          i64.sub
          local.tee 7
          local.get 0
          i64.load32_u offset=1384
          i64.gt_u
          br_if 0 (;@3;)
          local.get 0
          local.get 7
          i64.store32 offset=1388
          br 1 (;@2;)
        end
        local.get 5
        i64.const 4294967295
        i64.gt_u
        br_if 1 (;@1;)
        local.get 2
        local.get 5
        i32.wrap_i64
        local.get 2
        i32.load
        i32.load offset=32
        call_indirect (type 3)
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.const 0
        i32.store8 offset=1400
        local.get 0
        local.get 5
        i64.store offset=1392
        i64.const 0
        local.set 7
        local.get 0
        i64.const 0
        i64.store offset=1384
        local.get 5
        local.set 6
      end
      i32.const 8
      i32.const 0
      local.get 0
      i32.load offset=1216
      local.get 1
      i64.extend_i32_u
      i64.const -1
      local.get 6
      local.get 7
      i64.add
      local.tee 5
      local.get 5
      local.get 6
      i64.lt_u
      select
      call $fn_4399
      select
      local.set 3
    end
    local.get 3)
  ;; Function 4395
  ;; Public source: SkWuffsCodec::onIncrementalDecodeTwoPass() | src/codec/SkWuffsCodec.cpp | match: close
  (func $fn_4395 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 336
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    call $fn_3014
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.load offset=188
                    local.tee 6
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=1440
                      local.get 6
                      i32.const 6
                      i32.shl
                      i32.add
                      local.tee 6
                      i32.load offset=12
                      local.set 4
                      i32.const 1
                      local.set 5
                      i32.const 2
                      i32.const 1
                      local.get 6
                      local.get 6
                      i32.load
                      i32.load offset=8
                      call_indirect (type 1)
                      select
                      local.set 9
                      local.get 2
                      br_if 1 (;@8;)
                      local.get 4
                      i32.const -1
                      i32.eq
                      local.set 5
                      i32.const 0
                      local.set 6
                      br 2 (;@7;)
                    end
                    i32.const 1
                    local.set 5
                    i32.const 2
                    i32.const 1
                    local.get 0
                    i32.load offset=16
                    select
                    local.set 9
                    local.get 2
                    i32.eqz
                    if  ;; label = @9
                      i32.const 0
                      local.set 6
                      br 2 (;@7;)
                    end
                    i32.const 1
                    i32.const 2
                    local.get 2
                    i32.const 845168
                    i32.eq
                    select
                    local.set 6
                    br 1 (;@7;)
                  end
                  i32.const 1
                  i32.const 2
                  local.get 2
                  i32.const 845168
                  i32.eq
                  select
                  local.tee 6
                  local.set 2
                  local.get 4
                  i32.const -1
                  i32.ne
                  br_if 1 (;@6;)
                end
                i32.const 8
                local.set 2
                local.get 0
                i32.load offset=1296
                local.tee 4
                i32.const 196608
                i32.and
                br_if 0 (;@6;)
                local.get 4
                i32.const 10
                i32.shr_u
                i32.const 60
                i32.and
                i32.const 844976
                i32.add
                i32.load
                local.get 4
                i32.const 6
                i32.shr_u
                i32.const 60
                i32.and
                i32.const 844976
                i32.add
                i32.load
                local.get 4
                i32.const 2
                i32.shr_u
                i32.const 60
                i32.and
                i32.const 844976
                i32.add
                i32.load
                local.get 4
                i32.const 15
                i32.and
                i32.const 2
                i32.shl
                i32.const 844976
                i32.add
                i32.load
                i32.add
                i32.add
                i32.add
                local.tee 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                i32.const 7
                i32.and
                br_if 0 (;@6;)
                local.get 4
                i32.const 3
                i32.shr_u
                local.set 7
                local.get 0
                i32.load8_u offset=1418
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 7
                  i64.extend_i32_u
                  local.get 0
                  i32.load offset=1240
                  local.tee 4
                  local.get 0
                  i32.load offset=1232
                  local.tee 3
                  i32.sub
                  local.tee 8
                  i32.const 0
                  local.get 4
                  local.get 8
                  i32.ge_u
                  select
                  i64.extend_i32_u
                  i64.mul
                  i64.const 32
                  i64.shr_u
                  i32.wrap_i64
                  br_if 1 (;@6;)
                  block  ;; label = @8
                    local.get 5
                    i32.eqz
                    br_if 0 (;@8;)
                    block  ;; label = @9
                      local.get 3
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=1236
                      br_if 0 (;@9;)
                      local.get 4
                      local.get 0
                      i32.load offset=4
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 6
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=1244
                      local.get 0
                      i32.load offset=8
                      i32.eq
                      br_if 1 (;@8;)
                    end
                    local.get 0
                    i32.const 160
                    i32.add
                    local.get 0
                    i32.load offset=1408
                    local.get 0
                    i32.load offset=1412
                    local.get 0
                    i32.load offset=180
                    call $fn_1663
                  end
                  local.get 0
                  i32.const 0
                  i32.store8 offset=1418
                end
                local.get 1
                i32.const 320
                i32.add
                local.get 0
                i32.load offset=1216
                call $fn_4401
                block  ;; label = @7
                  local.get 1
                  i32.load offset=320
                  local.tee 10
                  local.get 1
                  i32.load offset=328
                  local.tee 2
                  i32.ge_u
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load offset=324
                  local.tee 12
                  local.get 1
                  i32.load offset=332
                  local.tee 4
                  i32.ge_u
                  br_if 0 (;@7;)
                  local.get 10
                  local.get 0
                  i32.load offset=1316
                  local.get 7
                  i32.div_u
                  local.tee 3
                  i32.gt_u
                  br_if 2 (;@5;)
                  local.get 12
                  local.get 0
                  i32.load offset=1320
                  local.tee 8
                  i32.gt_u
                  br_if 3 (;@4;)
                  local.get 2
                  local.get 3
                  i32.gt_u
                  br_if 4 (;@3;)
                  local.get 4
                  local.get 8
                  i32.gt_u
                  br_if 5 (;@2;)
                  local.get 0
                  i32.load offset=1324
                  local.set 13
                  local.get 0
                  i32.load offset=1312
                  local.set 14
                  local.get 1
                  i32.const 168
                  i32.add
                  local.tee 8
                  local.get 0
                  i32.const 4
                  i32.add
                  call $via_images_deferred_from_encoded_data_3079
                  local.get 1
                  i32.load offset=324
                  local.set 15
                  local.get 1
                  i32.load offset=332
                  local.set 4
                  local.get 1
                  i32.load offset=320
                  local.set 16
                  local.get 1
                  i32.load offset=328
                  local.set 3
                  local.get 8
                  i32.load
                  local.tee 11
                  if  ;; label = @8
                    local.get 11
                    i32.const 1
                    i32.atomic.rmw.add
                    drop
                  end
                  local.get 1
                  i32.const 216
                  i32.add
                  local.tee 2
                  local.get 11
                  i32.store
                  local.get 2
                  local.get 8
                  i64.load offset=4 align=4
                  i64.store offset=4 align=4
                  local.get 2
                  local.get 3
                  local.get 16
                  i32.sub
                  local.tee 11
                  i32.const 0
                  local.get 3
                  local.get 11
                  i32.ge_u
                  select
                  i64.extend_i32_u
                  local.get 4
                  local.get 15
                  i32.sub
                  local.tee 3
                  i32.const 0
                  local.get 3
                  local.get 4
                  i32.le_u
                  select
                  i64.extend_i32_u
                  i64.const 32
                  i64.shl
                  i64.or
                  local.tee 17
                  i64.store offset=12 align=4
                  local.get 1
                  i32.const 80
                  i32.add
                  local.tee 3
                  local.get 2
                  local.get 9
                  call $fn_858
                  local.get 3
                  i32.load
                  local.set 9
                  local.get 3
                  i32.const 0
                  i32.store
                  local.get 1
                  i32.const 300
                  i32.add
                  local.tee 4
                  local.get 9
                  i32.store
                  local.get 4
                  local.get 3
                  i64.load offset=4 align=4
                  i64.store offset=4 align=4
                  local.get 4
                  local.get 17
                  i64.store offset=12 align=4
                  local.get 3
                  call $fn_211
                  drop
                  local.get 2
                  call $fn_211
                  drop
                  local.get 8
                  call $fn_211
                  drop
                  local.get 1
                  i32.const 268
                  i32.add
                  local.tee 3
                  i32.const 0
                  i32.store offset=8
                  local.get 3
                  i64.const 0
                  i64.store align=4
                  local.get 3
                  i64.const 0
                  i64.store offset=16 align=4
                  local.get 3
                  i32.const 0
                  i32.store offset=12
                  local.get 3
                  i64.const 0
                  i64.store offset=24 align=4
                  local.get 3
                  local.tee 8
                  local.get 4
                  local.get 14
                  local.get 12
                  local.get 13
                  i32.mul
                  i32.add
                  local.get 7
                  local.get 10
                  i32.mul
                  i32.add
                  local.get 13
                  i32.const 0
                  i32.const 0
                  call $fn_714
                  drop
                  local.get 2
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store align=4
                  local.get 2
                  i32.const 0
                  i32.store offset=48
                  local.get 2
                  i64.const 4647714815446351872
                  i64.store offset=40 align=4
                  local.get 2
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=16 align=4
                  local.get 2
                  i64.const 4575657221408423936
                  i64.store offset=32 align=4
                  local.get 5
                  if  ;; label = @8
                    local.get 2
                    i32.const 1
                    call $fn_519
                  end
                  local.get 1
                  i32.const 168
                  i32.add
                  call $fn_728
                  local.tee 3
                  i32.const 4
                  i32.add
                  local.get 0
                  i32.const 160
                  i32.add
                  local.get 0
                  i32.load offset=1408
                  local.get 0
                  i32.load offset=1412
                  call $fn_628
                  local.get 0
                  i32.load offset=4
                  local.set 5
                  local.get 0
                  i32.load offset=8
                  local.set 7
                  local.get 1
                  i64.const 0
                  i64.store offset=32 align=4
                  local.get 1
                  local.get 7
                  f32.convert_i32_s
                  f32.store offset=44
                  local.get 1
                  local.get 5
                  f32.convert_i32_s
                  f32.store offset=40
                  local.get 0
                  i64.load offset=172 align=4
                  local.set 17
                  local.get 1
                  i64.const 0
                  i64.store offset=8 align=4
                  local.get 1
                  local.get 17
                  i32.wrap_i64
                  f32.convert_i32_s
                  f32.store offset=16
                  local.get 1
                  local.get 17
                  i64.const 32
                  i64.shr_u
                  i32.wrap_i64
                  f32.convert_i32_s
                  f32.store offset=20
                  local.get 1
                  i32.const 80
                  i32.add
                  local.tee 7
                  local.get 1
                  i32.const 32
                  i32.add
                  local.tee 5
                  local.get 1
                  i32.const 8
                  i32.add
                  local.tee 10
                  call $via_image_filter_make_image_495
                  local.get 1
                  local.get 7
                  i32.const 908636
                  local.get 1
                  i32.load8_u offset=120
                  select
                  local.tee 9
                  v128.load offset=8 align=4
                  v128.store offset=136 align=8
                  local.get 1
                  local.get 9
                  v128.load offset=24 align=4
                  v128.store offset=152 align=8
                  local.get 1
                  local.get 9
                  i64.load align=4
                  i64.store offset=128
                  local.get 3
                  local.get 1
                  i32.const 128
                  i32.add
                  i32.store offset=36
                  local.get 1
                  local.get 0
                  i64.load offset=172 align=4
                  local.tee 17
                  i64.store32 offset=40
                  local.get 1
                  i64.const 0
                  i64.store offset=32 align=4
                  local.get 1
                  local.get 17
                  i64.const 32
                  i64.shr_u
                  i64.store32 offset=44
                  local.get 3
                  local.get 7
                  local.get 5
                  call $fn_1568
                  local.tee 7
                  i32.store offset=40
                  local.get 1
                  i64.const 69784829952
                  i64.store offset=64
                  local.get 1
                  v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                  v128.store offset=48
                  local.get 1
                  v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                  v128.store offset=32
                  local.get 5
                  local.get 1
                  i32.load offset=320
                  f32.convert_i32_u
                  local.get 1
                  i32.load offset=324
                  f32.convert_i32_u
                  call $fn_292
                  local.get 1
                  i64.const 0
                  i64.store offset=24
                  local.get 1
                  i32.const 0
                  i32.store offset=4
                  local.get 1
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=8 align=8
                  local.get 3
                  local.get 8
                  local.get 5
                  i32.const 0
                  local.get 10
                  local.get 2
                  local.get 1
                  i32.const 4
                  i32.add
                  call $fn_3542
                  local.get 1
                  i32.load offset=4
                  local.tee 5
                  if  ;; label = @8
                    local.get 5
                    i32.const 0
                    call $via_image_make_copy_with_default_mipmaps_287
                  end
                  local.get 7
                  call $fn_567
                  local.get 3
                  i32.const 916276
                  i32.store
                  local.get 3
                  i32.const 12
                  i32.add
                  call $fn_211
                  drop
                  local.get 2
                  call $fn_249
                  drop
                  local.get 8
                  call $fn_246
                  local.get 4
                  call $fn_211
                  drop
                end
                block  ;; label = @7
                  local.get 6
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load8_u offset=1452
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=188
                  local.get 0
                  i32.load offset=1444
                  local.get 0
                  i32.load offset=1440
                  i32.sub
                  i32.const 6
                  i32.shr_s
                  i32.const 1
                  i32.sub
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=1420
                  local.set 2
                  local.get 0
                  i32.const 0
                  i32.store offset=1420
                  local.get 2
                  if  ;; label = @8
                    local.get 2
                    local.get 0
                    i32.load offset=1424
                    call_indirect (type 0)
                  end
                  local.get 0
                  i32.const 0
                  i32.store offset=1428
                end
                local.get 6
                local.set 2
              end
              local.get 1
              i32.const 336
              i32.add
              global.set 0
              local.get 2
              return
            end
            global.get 0
            i32.const 16
            i32.sub
            local.tee 0
            global.set 0
            local.get 0
            i32.const 726
            i32.store offset=4
            local.get 0
            i32.const 27229
            i32.store offset=8
            br 3 (;@1;)
          end
          global.get 0
          i32.const 16
          i32.sub
          local.tee 0
          global.set 0
          local.get 0
          i32.const 727
          i32.store offset=4
          local.get 0
          i32.const 55841
          i32.store offset=8
          br 2 (;@1;)
        end
        global.get 0
        i32.const 16
        i32.sub
        local.tee 0
        global.set 0
        local.get 0
        i32.const 728
        i32.store offset=4
        local.get 0
        i32.const 27161
        i32.store offset=8
        br 1 (;@1;)
      end
      global.get 0
      i32.const 16
      i32.sub
      local.tee 0
      global.set 0
      local.get 0
      i32.const 729
      i32.store offset=4
      local.get 0
      i32.const 55773
      i32.store offset=8
    end
    local.get 0
    i32.const 44989
    i32.store
    i32.const 125774
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 4396
  ;; Public source: SkWuffsCodec::onStartIncrementalDecode(SkImageInfo const&, void*, unsigned long, SkCodec::Options const&) | src/codec/SkWuffsCodec.cpp | match: close
  ;; Initial table slot: 5891
  (func $fn_4396 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64)
    local.get 2
    i32.eqz
    if  ;; label = @1
      i32.const 5
      return
    end
    local.get 4
    i32.load offset=4
    if  ;; label = @1
      i32.const 9
      return
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 4
        i32.load offset=8
        call $fn_4394
        local.tee 8
        br_if 0 (;@2;)
        local.get 0
        call $fn_4393
        local.tee 5
        i32.const 845168
        i32.eq
        if  ;; label = @3
          i32.const 1
          return
        end
        local.get 5
        if  ;; label = @3
          i32.const 2
          return
        end
        i32.const -2147482267
        local.set 8
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=4
                    local.tee 5
                    i32.const 2
                    i32.sub
                    br_table 2 (;@6;) 3 (;@5;) 1 (;@7;) 3 (;@5;) 0 (;@8;) 3 (;@5;)
                  end
                  i32.const 4
                  local.set 5
                  i32.const -2130671480
                  local.set 8
                  br 1 (;@6;)
                end
                i32.const -1593800568
                local.set 8
              end
              local.get 0
              i32.load offset=24
              br_if 0 (;@5;)
              local.get 0
              local.get 0
              i32.load offset=4
              local.get 1
              i64.load offset=12 align=4
              local.tee 14
              i32.wrap_i64
              i32.eq
              local.get 0
              i32.load offset=8
              local.get 14
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              i32.eq
              i32.and
              local.tee 6
              i32.store8 offset=1417
              local.get 6
              i32.eqz
              br_if 1 (;@4;)
              local.get 4
              local.set 7
              local.get 5
              local.set 10
              i32.const 0
              local.set 5
              local.get 1
              i32.load offset=16
              local.set 4
              local.get 1
              i32.load offset=12
              local.set 6
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 8
                    if  ;; label = @9
                      local.get 6
                      i64.extend_i32_u
                      local.get 4
                      i64.extend_i32_u
                      i64.mul
                      i64.const 32
                      i64.shr_u
                      i64.eqz
                      br_if 1 (;@8;)
                    end
                    i32.const 0
                    local.set 8
                    local.get 0
                    i32.const 1296
                    i32.add
                    i32.const 0
                    i32.const 80
                    memory.fill
                    br 1 (;@7;)
                  end
                  local.get 0
                  i32.const 1296
                  i32.add
                  i32.const 0
                  i32.const 80
                  memory.fill
                  i32.const 8
                  local.set 11
                  local.get 6
                  local.set 9
                  local.get 4
                  local.set 5
                  local.get 8
                  i32.const 458752
                  i32.and
                  br_if 1 (;@6;)
                end
                i32.const 8
                local.set 11
                local.get 8
                i32.const 10
                i32.shr_u
                i32.const 60
                i32.and
                i32.const 844976
                i32.add
                i32.load
                local.get 8
                i32.const 6
                i32.shr_u
                i32.const 60
                i32.and
                i32.const 844976
                i32.add
                i32.load
                local.get 8
                i32.const 2
                i32.shr_u
                i32.const 60
                i32.and
                i32.const 844976
                i32.add
                i32.load
                local.get 8
                i32.const 15
                i32.and
                i32.const 2
                i32.shl
                i32.const 844976
                i32.add
                i32.load
                i32.add
                i32.add
                i32.add
                local.tee 12
                i32.eqz
                br_if 0 (;@6;)
                local.get 12
                i32.const 7
                i32.and
                br_if 0 (;@6;)
                local.get 6
                local.get 10
                i32.mul
                local.tee 6
                i64.extend_i32_u
                local.get 12
                i32.const 3
                i32.shr_u
                i64.extend_i32_u
                local.get 9
                i64.extend_i32_u
                i64.mul
                i64.lt_u
                br_if 0 (;@6;)
                local.get 0
                local.get 3
                i32.store offset=1324
                local.get 0
                local.get 4
                i32.store offset=1320
                local.get 0
                local.get 6
                i32.store offset=1316
                local.get 0
                local.get 2
                i32.store offset=1312
                local.get 0
                local.get 5
                i32.store offset=1308
                local.get 0
                local.get 9
                i32.store offset=1304
                local.get 0
                i32.const 0
                i32.store offset=1300
                local.get 0
                local.get 8
                i32.store offset=1296
                local.get 0
                block (result i32)  ;; label = @7
                  local.get 7
                  i32.load offset=8
                  local.tee 4
                  if  ;; label = @8
                    i32.const 1
                    local.get 0
                    i32.load offset=1440
                    local.get 4
                    i32.const 6
                    i32.shl
                    i32.add
                    i32.load offset=12
                    i32.const -1
                    i32.ne
                    br_if 1 (;@7;)
                    drop
                  end
                  local.get 1
                  local.get 2
                  local.get 3
                  local.get 7
                  i32.load
                  call $fn_1663
                  i32.const 0
                end
                i32.store8 offset=1416
                i32.const 0
                local.set 11
              end
              local.get 11
              br 2 (;@3;)
            end
            local.get 0
            i32.const 0
            i32.store8 offset=1417
          end
          block (result i32)  ;; label = @4
            global.get 0
            i32.const 32
            i32.sub
            local.tee 8
            global.set 0
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 0
                        i32.load offset=1420
                        local.tee 1
                        if  ;; label = @11
                          local.get 0
                          i32.load offset=1428
                          local.set 4
                          local.get 1
                          local.set 5
                          br 1 (;@10;)
                        end
                        block  ;; label = @11
                          local.get 0
                          i32.load offset=1280
                          local.tee 4
                          i32.const 196608
                          i32.and
                          br_if 0 (;@11;)
                          local.get 4
                          i32.const 10
                          i32.shr_u
                          i32.const 60
                          i32.and
                          i32.const 844976
                          i32.add
                          i32.load
                          local.get 4
                          i32.const 6
                          i32.shr_u
                          i32.const 60
                          i32.and
                          i32.const 844976
                          i32.add
                          i32.load
                          local.get 4
                          i32.const 2
                          i32.shr_u
                          i32.const 60
                          i32.and
                          i32.const 844976
                          i32.add
                          i32.load
                          local.get 4
                          i32.const 15
                          i32.and
                          i32.const 2
                          i32.shl
                          i32.const 844976
                          i32.add
                          i32.load
                          i32.add
                          i32.add
                          i32.add
                          local.tee 5
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 5
                          i32.const 7
                          i32.and
                          br_if 0 (;@11;)
                          local.get 8
                          i32.const 16
                          i32.add
                          local.get 5
                          i32.const 3
                          i32.shr_u
                          i64.extend_i32_u
                          local.tee 14
                          i64.const 0
                          local.get 0
                          i64.load32_u offset=1292
                          local.get 0
                          i64.load32_u offset=1288
                          i64.mul
                          local.tee 15
                          i64.const 0
                          call $fn_534
                          local.get 8
                          i64.load offset=24
                          i64.const 0
                          i64.ne
                          br_if 0 (;@11;)
                          i64.const -1024
                          local.get 14
                          local.get 15
                          i64.mul
                          local.tee 13
                          local.get 13
                          i64.const -1024
                          i64.ge_u
                          select
                          i64.const 1024
                          i64.add
                          local.get 13
                          local.get 4
                          i32.const 262144
                          i32.and
                          select
                          local.tee 13
                          i64.const 4294967295
                          i64.le_u
                          br_if 0 (;@11;)
                          i32.const 8
                          local.set 9
                          br 2 (;@9;)
                        end
                        local.get 13
                        i32.wrap_i64
                        local.tee 4
                        i32.const 1
                        call $fn_313
                        local.tee 5
                        i32.eqz
                        if  ;; label = @11
                          i32.const 8
                          local.set 9
                          br 2 (;@9;)
                        end
                        local.get 0
                        i32.load offset=1420
                        local.set 6
                        local.get 0
                        local.get 5
                        i32.store offset=1420
                        local.get 6
                        if  ;; label = @11
                          local.get 6
                          local.get 0
                          i32.load offset=1424
                          call_indirect (type 0)
                          local.get 0
                          i32.load offset=1420
                          local.set 5
                        end
                        local.get 0
                        local.get 4
                        i32.store offset=1428
                      end
                      local.get 0
                      i32.const 1296
                      i32.add
                      local.tee 10
                      i32.const 0
                      i32.const 80
                      memory.fill
                      i32.const 8
                      local.set 9
                      local.get 0
                      i32.load offset=1280
                      local.tee 6
                      i32.const 196608
                      i32.and
                      br_if 0 (;@9;)
                      local.get 6
                      i32.const 10
                      i32.shr_u
                      i32.const 60
                      i32.and
                      i32.const 844976
                      i32.add
                      i32.load
                      local.get 6
                      i32.const 6
                      i32.shr_u
                      i32.const 60
                      i32.and
                      i32.const 844976
                      i32.add
                      i32.load
                      local.get 6
                      i32.const 2
                      i32.shr_u
                      i32.const 60
                      i32.and
                      i32.const 844976
                      i32.add
                      i32.load
                      local.get 6
                      i32.const 15
                      i32.and
                      i32.const 2
                      i32.shl
                      i32.const 844976
                      i32.add
                      i32.load
                      i32.add
                      i32.add
                      i32.add
                      local.tee 7
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 7
                      i32.const 7
                      i32.and
                      br_if 0 (;@9;)
                      local.get 4
                      i64.extend_i32_u
                      local.set 13
                      local.get 6
                      i32.const 262144
                      i32.and
                      if  ;; label = @10
                        local.get 4
                        i32.const 1024
                        i32.lt_u
                        br_if 1 (;@9;)
                        local.get 0
                        i32.const 1024
                        i32.store offset=1372
                        local.get 0
                        i64.const 4294968320
                        i64.store offset=1364 align=4
                        local.get 0
                        local.get 5
                        i32.store offset=1360
                        local.get 13
                        i64.const 1024
                        i64.sub
                        local.set 13
                        local.get 5
                        i32.const 1024
                        i32.add
                        local.set 5
                      end
                      local.get 8
                      local.get 7
                      i32.const 3
                      i32.shr_u
                      local.tee 4
                      i64.extend_i32_u
                      local.tee 14
                      i64.const 0
                      local.get 0
                      i32.load offset=1288
                      local.tee 6
                      i64.extend_i32_u
                      local.tee 15
                      local.get 0
                      i32.load offset=1292
                      local.tee 7
                      i64.extend_i32_u
                      i64.mul
                      local.tee 16
                      i64.const 0
                      call $fn_534
                      local.get 8
                      i64.load offset=8
                      i64.const 0
                      i64.ne
                      br_if 0 (;@9;)
                      local.get 14
                      local.get 15
                      i64.mul
                      i64.const 32
                      i64.shr_u
                      i32.wrap_i64
                      br_if 0 (;@9;)
                      local.get 14
                      local.get 16
                      i64.mul
                      local.get 13
                      i64.gt_u
                      br_if 0 (;@9;)
                      local.get 10
                      local.get 0
                      i32.const 1280
                      i32.add
                      v128.load align=8
                      v128.store align=8
                      local.get 0
                      local.get 4
                      local.get 6
                      i32.mul
                      local.tee 6
                      i32.store offset=1324
                      local.get 0
                      local.get 7
                      i32.store offset=1320
                      local.get 0
                      local.get 6
                      i32.store offset=1316
                      local.get 0
                      local.get 5
                      i32.store offset=1312
                      block  ;; label = @10
                        local.get 1
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load offset=1232
                        local.tee 9
                        local.get 6
                        local.get 4
                        i32.div_u
                        local.tee 10
                        i32.gt_u
                        br_if 2 (;@8;)
                        local.get 0
                        i32.load offset=1236
                        local.tee 1
                        local.get 7
                        i32.gt_u
                        br_if 3 (;@7;)
                        local.get 0
                        i32.load offset=1240
                        local.tee 11
                        local.get 10
                        i32.gt_u
                        br_if 4 (;@6;)
                        local.get 7
                        local.get 0
                        i32.load offset=1244
                        local.tee 10
                        i32.lt_u
                        br_if 5 (;@5;)
                        local.get 5
                        local.get 1
                        local.get 6
                        i32.mul
                        i32.add
                        local.get 4
                        local.get 9
                        i32.mul
                        i32.add
                        local.set 5
                        local.get 6
                        local.get 4
                        local.get 11
                        local.get 9
                        i32.sub
                        local.tee 7
                        i32.const 0
                        local.get 7
                        local.get 11
                        i32.le_u
                        select
                        i32.mul
                        local.tee 7
                        i32.eq
                        local.get 1
                        local.get 10
                        i32.lt_u
                        i32.and
                        i32.eqz
                        if  ;; label = @11
                          local.get 7
                          i32.eqz
                          br_if 1 (;@10;)
                          local.get 1
                          local.get 10
                          i32.ge_u
                          br_if 1 (;@10;)
                          block  ;; label = @12
                            local.get 10
                            local.get 1
                            i32.sub
                            i32.const 7
                            i32.and
                            local.tee 11
                            i32.eqz
                            if  ;; label = @13
                              local.get 1
                              local.set 4
                              br 1 (;@12;)
                            end
                            i32.const 0
                            local.set 9
                            local.get 1
                            local.set 4
                            loop  ;; label = @13
                              local.get 7
                              if  ;; label = @14
                                local.get 5
                                i32.const 0
                                local.get 7
                                memory.fill
                              end
                              local.get 4
                              i32.const 1
                              i32.add
                              local.set 4
                              local.get 5
                              local.get 6
                              i32.add
                              local.set 5
                              local.get 9
                              i32.const 1
                              i32.add
                              local.tee 9
                              local.get 11
                              i32.ne
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 1
                          local.get 10
                          i32.sub
                          i32.const -8
                          i32.gt_u
                          br_if 1 (;@10;)
                          loop  ;; label = @12
                            local.get 7
                            i32.eqz
                            local.tee 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 5
                              i32.const 0
                              local.get 7
                              memory.fill
                            end
                            local.get 5
                            local.get 6
                            i32.add
                            local.set 5
                            local.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 5
                              i32.const 0
                              local.get 7
                              memory.fill
                            end
                            local.get 5
                            local.get 6
                            i32.add
                            local.set 5
                            local.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 5
                              i32.const 0
                              local.get 7
                              memory.fill
                            end
                            local.get 5
                            local.get 6
                            i32.add
                            local.set 5
                            local.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 5
                              i32.const 0
                              local.get 7
                              memory.fill
                            end
                            local.get 5
                            local.get 6
                            i32.add
                            local.set 5
                            local.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 5
                              i32.const 0
                              local.get 7
                              memory.fill
                            end
                            local.get 5
                            local.get 6
                            i32.add
                            local.set 5
                            local.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 5
                              i32.const 0
                              local.get 7
                              memory.fill
                            end
                            local.get 5
                            local.get 6
                            i32.add
                            local.set 5
                            local.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 5
                              i32.const 0
                              local.get 7
                              memory.fill
                            end
                            local.get 5
                            local.get 6
                            i32.add
                            local.set 5
                            local.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 5
                              i32.const 0
                              local.get 7
                              memory.fill
                            end
                            local.get 5
                            local.get 6
                            i32.add
                            local.set 5
                            local.get 4
                            i32.const 8
                            i32.add
                            local.tee 4
                            local.get 10
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          br 1 (;@10;)
                        end
                        local.get 6
                        local.get 10
                        local.get 1
                        i32.sub
                        i32.mul
                        local.tee 1
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 1
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 5
                        i32.const 0
                        local.get 1
                        memory.fill
                      end
                      i32.const 0
                      local.set 9
                      local.get 0
                      i32.const 0
                      i32.store8 offset=1416
                    end
                    local.get 8
                    i32.const 32
                    i32.add
                    global.set 0
                    local.get 9
                    br 4 (;@4;)
                  end
                  global.get 0
                  i32.const 16
                  i32.sub
                  local.tee 0
                  global.set 0
                  local.get 0
                  i32.const 599
                  i32.store offset=4
                  local.get 0
                  i32.const 27263
                  i32.store offset=8
                  br 6 (;@1;)
                end
                global.get 0
                i32.const 16
                i32.sub
                local.tee 0
                global.set 0
                local.get 0
                i32.const 600
                i32.store offset=4
                local.get 0
                i32.const 55875
                i32.store offset=8
                br 5 (;@1;)
              end
              global.get 0
              i32.const 16
              i32.sub
              local.tee 0
              global.set 0
              local.get 0
              i32.const 601
              i32.store offset=4
              local.get 0
              i32.const 27195
              i32.store offset=8
              br 4 (;@1;)
            end
            global.get 0
            i32.const 16
            i32.sub
            local.tee 0
            global.set 0
            local.get 0
            i32.const 602
            i32.store offset=4
            local.get 0
            i32.const 55807
            i32.store offset=8
            br 3 (;@1;)
          end
        end
        local.tee 8
        br_if 0 (;@2;)
        local.get 0
        i32.const 1
        i32.store8 offset=1418
        local.get 0
        local.get 3
        i32.store offset=1412
        local.get 0
        local.get 2
        i32.store offset=1408
        i32.const 0
        local.set 8
      end
      local.get 8
      return
    end
    local.get 0
    i32.const 44989
    i32.store
    i32.const 125774
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 4397
  ;; Public source: wuffs_gif__decoder__decode_up_to_id_part1 | third_party/externals/wuffs/release/c/wuffs-v0.3.c | match: exact
  (func $fn_4397 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64)
    block (result i32)  ;; label = @1
      local.get 1
      i32.load
      local.tee 6
      i32.eqz
      if  ;; label = @2
        i32.const 0
        br 1 (;@1;)
      end
      local.get 6
      local.get 1
      i32.load offset=8
      i32.add
      local.set 18
      local.get 6
      local.tee 3
      local.get 1
      i32.load offset=12
      i32.add
    end
    local.set 2
    block  ;; label = @1
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block (result i32)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load offset=212
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;) 4 (;@3;) 6 (;@1;)
                end
                local.get 0
                i64.load offset=88
                i64.const 0
                i64.ne
                if  ;; label = @7
                  local.get 0
                  i64.load offset=96
                  i64.eqz
                  br_if 1 (;@6;)
                end
                local.get 0
                i64.const -1
                local.get 1
                i64.load offset=16
                local.tee 20
                local.get 2
                local.get 3
                i32.sub
                i64.extend_i32_s
                i64.add
                local.tee 22
                local.get 20
                local.get 22
                i64.gt_u
                select
                i64.store offset=88
              end
              i32.const 0
              br 1 (;@4;)
            end
            i32.const 1
          end
          local.set 3
          loop  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block (result i32)  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block (result i32)  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                block (result i64)  ;; label = @23
                                                  block  ;; label = @24
                                                    block  ;; label = @25
                                                      block  ;; label = @26
                                                        block  ;; label = @27
                                                          block  ;; label = @28
                                                            block  ;; label = @29
                                                              block  ;; label = @30
                                                                block  ;; label = @31
                                                                  block (result i32)  ;; label = @32
                                                                    block  ;; label = @33
                                                                      block  ;; label = @34
                                                                        block  ;; label = @35
                                                                          block  ;; label = @36
                                                                            block  ;; label = @37
                                                                              local.get 3
                                                                              i32.eqz
                                                                              if  ;; label = @38
                                                                                local.get 2
                                                                                local.get 18
                                                                                i32.eq
                                                                                if  ;; label = @39
                                                                                  i32.const 845168
                                                                                  local.set 4
                                                                                  local.get 18
                                                                                  local.set 2
                                                                                  i32.const 1
                                                                                  br 37 (;@2;)
                                                                                end
                                                                                local.get 2
                                                                                i32.const 1
                                                                                i32.add
                                                                                local.set 3
                                                                                local.get 2
                                                                                i32.load8_u
                                                                                local.tee 7
                                                                                i32.const 33
                                                                                i32.ne
                                                                                if  ;; label = @39
                                                                                  local.get 7
                                                                                  i32.const 44
                                                                                  i32.ne
                                                                                  br_if 2 (;@37;)
                                                                                  local.get 0
                                                                                  i32.load8_u offset=55
                                                                                  i32.const 1
                                                                                  i32.eq
                                                                                  if  ;; label = @40
                                                                                    local.get 0
                                                                                    i32.const 0
                                                                                    i32.store8 offset=55
                                                                                    local.get 0
                                                                                    i64.const -1
                                                                                    local.get 0
                                                                                    i64.load offset=104
                                                                                    i64.const 1
                                                                                    i64.add
                                                                                    local.tee 20
                                                                                    local.get 20
                                                                                    i64.eqz
                                                                                    select
                                                                                    i64.store offset=104
                                                                                  end
                                                                                  local.get 1
                                                                                  local.get 3
                                                                                  local.get 6
                                                                                  i32.sub
                                                                                  i32.store offset=12
                                                                                  br 36 (;@3;)
                                                                                end
                                                                                local.get 1
                                                                                local.get 3
                                                                                local.get 6
                                                                                i32.sub
                                                                                i32.store offset=12
                                                                                i32.const 1
                                                                                local.set 3
                                                                                br 34 (;@4;)
                                                                              end
                                                                              i32.const 0
                                                                              local.set 4
                                                                              i32.const 0
                                                                              local.set 3
                                                                              i32.const 0
                                                                              local.set 2
                                                                              local.get 6
                                                                              if  ;; label = @38
                                                                                local.get 6
                                                                                local.get 1
                                                                                i32.load offset=8
                                                                                i32.add
                                                                                local.set 3
                                                                                local.get 6
                                                                                local.get 1
                                                                                i32.load offset=12
                                                                                i32.add
                                                                                local.set 2
                                                                              end
                                                                              i32.const 0
                                                                              local.set 7
                                                                              block  ;; label = @38
                                                                                block  ;; label = @39
                                                                                  block  ;; label = @40
                                                                                    block  ;; label = @41
                                                                                      local.get 0
                                                                                      i32.load offset=224
                                                                                      br_table 0 (;@41;) 0 (;@41;) 1 (;@40;) 2 (;@39;) 3 (;@38;) 36 (;@5;)
                                                                                    end
                                                                                    i32.const 845168
                                                                                    local.set 5
                                                                                    i32.const 1
                                                                                    local.set 9
                                                                                    local.get 2
                                                                                    local.get 3
                                                                                    i32.eq
                                                                                    br_if 34 (;@6;)
                                                                                    local.get 2
                                                                                    i32.load8_u
                                                                                    local.get 1
                                                                                    local.get 2
                                                                                    local.get 6
                                                                                    i32.sub
                                                                                    i32.const 1
                                                                                    i32.add
                                                                                    i32.store offset=12
                                                                                    i32.const 249
                                                                                    i32.sub
                                                                                    br_table 0 (;@40;) 2 (;@38;) 2 (;@38;) 2 (;@38;) 2 (;@38;) 2 (;@38;) 1 (;@39;) 2 (;@38;)
                                                                                  end
                                                                                  i32.const 0
                                                                                  local.set 3
                                                                                  i32.const 0
                                                                                  local.set 2
                                                                                  local.get 6
                                                                                  if  ;; label = @40
                                                                                    local.get 6
                                                                                    local.get 1
                                                                                    i32.load offset=8
                                                                                    i32.add
                                                                                    local.set 3
                                                                                    local.get 6
                                                                                    local.get 1
                                                                                    i32.load offset=12
                                                                                    i32.add
                                                                                    local.set 2
                                                                                  end
                                                                                  block  ;; label = @40
                                                                                    block  ;; label = @41
                                                                                      block  ;; label = @42
                                                                                        block  ;; label = @43
                                                                                          local.get 0
                                                                                          i32.load offset=236
                                                                                          br_table 0 (;@43;) 0 (;@43;) 1 (;@42;) 2 (;@41;) 3 (;@40;) 32 (;@11;) 33 (;@10;) 34 (;@9;)
                                                                                        end
                                                                                        i32.const 845168
                                                                                        local.set 4
                                                                                        i32.const 1
                                                                                        local.set 7
                                                                                        local.get 2
                                                                                        local.get 3
                                                                                        i32.eq
                                                                                        if  ;; label = @43
                                                                                          local.get 3
                                                                                          local.set 2
                                                                                          br 34 (;@9;)
                                                                                        end
                                                                                        local.get 2
                                                                                        i32.load8_u
                                                                                        local.set 7
                                                                                        local.get 2
                                                                                        i32.const 1
                                                                                        i32.add
                                                                                        local.set 2
                                                                                        i32.const 846064
                                                                                        local.get 7
                                                                                        i32.const 4
                                                                                        i32.ne
                                                                                        br_if 34 (;@8;)
                                                                                        drop
                                                                                      end
                                                                                      i32.const 845168
                                                                                      local.set 4
                                                                                      i32.const 2
                                                                                      local.set 7
                                                                                      local.get 2
                                                                                      local.get 3
                                                                                      i32.eq
                                                                                      if  ;; label = @42
                                                                                        local.get 3
                                                                                        local.set 2
                                                                                        br 33 (;@9;)
                                                                                      end
                                                                                      local.get 0
                                                                                      local.get 2
                                                                                      i32.load8_u
                                                                                      local.tee 5
                                                                                      i32.const 1
                                                                                      i32.and
                                                                                      i32.store8 offset=76
                                                                                      local.get 2
                                                                                      i32.const 1
                                                                                      i32.add
                                                                                      local.set 2
                                                                                      local.get 5
                                                                                      i32.const 2
                                                                                      i32.shr_u
                                                                                      i32.const 7
                                                                                      i32.and
                                                                                      local.tee 5
                                                                                      i32.const 2
                                                                                      i32.eq
                                                                                      if  ;; label = @42
                                                                                        local.get 0
                                                                                        i32.const 1
                                                                                        i32.store8 offset=78
                                                                                        br 1 (;@41;)
                                                                                      end
                                                                                      local.get 5
                                                                                      i32.const 3
                                                                                      i32.sub
                                                                                      i32.const 1
                                                                                      i32.le_u
                                                                                      if  ;; label = @42
                                                                                        local.get 0
                                                                                        i32.const 2
                                                                                        i32.store8 offset=78
                                                                                        br 1 (;@41;)
                                                                                      end
                                                                                      local.get 0
                                                                                      i32.const 0
                                                                                      i32.store8 offset=78
                                                                                    end
                                                                                    local.get 3
                                                                                    local.get 2
                                                                                    i32.sub
                                                                                    i32.const 2
                                                                                    i32.ge_s
                                                                                    if  ;; label = @41
                                                                                      local.get 2
                                                                                      i64.load16_u align=1
                                                                                      local.set 22
                                                                                      local.get 2
                                                                                      i32.const 2
                                                                                      i32.add
                                                                                      local.set 2
                                                                                      br 29 (;@12;)
                                                                                    end
                                                                                    local.get 0
                                                                                    i64.const 0
                                                                                    i64.store offset=64936
                                                                                  end
                                                                                  i32.const 845168
                                                                                  local.set 4
                                                                                  i32.const 4
                                                                                  local.set 7
                                                                                  local.get 2
                                                                                  local.get 3
                                                                                  i32.eq
                                                                                  if  ;; label = @40
                                                                                    local.get 3
                                                                                    local.set 2
                                                                                    br 31 (;@9;)
                                                                                  end
                                                                                  local.get 0
                                                                                  i64.load offset=64936
                                                                                  local.set 20
                                                                                  loop  ;; label = @40
                                                                                    local.get 0
                                                                                    local.get 20
                                                                                    i64.const 72057594037927935
                                                                                    i64.and
                                                                                    local.tee 22
                                                                                    i64.store offset=64936
                                                                                    local.get 0
                                                                                    local.get 2
                                                                                    i64.load8_u
                                                                                    local.get 20
                                                                                    i64.const 56
                                                                                    i64.shr_u
                                                                                    local.tee 24
                                                                                    i64.shl
                                                                                    local.get 22
                                                                                    i64.or
                                                                                    local.tee 22
                                                                                    i64.store offset=64936
                                                                                    local.get 2
                                                                                    i32.const 1
                                                                                    i32.add
                                                                                    local.set 2
                                                                                    local.get 24
                                                                                    i64.const 8
                                                                                    i64.eq
                                                                                    br_if 28 (;@12;)
                                                                                    local.get 0
                                                                                    local.get 22
                                                                                    local.get 20
                                                                                    i64.const -72057594037927936
                                                                                    i64.and
                                                                                    i64.const 576460752303423488
                                                                                    i64.add
                                                                                    i64.or
                                                                                    local.tee 20
                                                                                    i64.store offset=64936
                                                                                    local.get 2
                                                                                    local.get 3
                                                                                    i32.ne
                                                                                    br_if 0 (;@40;)
                                                                                  end
                                                                                  local.get 3
                                                                                  local.set 2
                                                                                  br 30 (;@9;)
                                                                                end
                                                                                i32.const 0
                                                                                local.set 3
                                                                                i32.const 0
                                                                                local.set 13
                                                                                i32.const 0
                                                                                local.set 2
                                                                                local.get 6
                                                                                if  ;; label = @39
                                                                                  local.get 6
                                                                                  local.get 1
                                                                                  i32.load offset=8
                                                                                  i32.add
                                                                                  local.set 3
                                                                                  local.get 6
                                                                                  local.set 13
                                                                                  local.get 6
                                                                                  local.get 1
                                                                                  i32.load offset=12
                                                                                  i32.add
                                                                                  local.set 2
                                                                                end
                                                                                block  ;; label = @39
                                                                                  block  ;; label = @40
                                                                                    local.get 0
                                                                                    i32.load offset=232
                                                                                    local.tee 19
                                                                                    if  ;; label = @41
                                                                                      local.get 0
                                                                                      i32.load8_u offset=64921
                                                                                      local.set 14
                                                                                      local.get 0
                                                                                      i32.load8_u offset=64922
                                                                                      local.set 9
                                                                                      local.get 0
                                                                                      i32.load8_u offset=64923
                                                                                      local.set 15
                                                                                      local.get 0
                                                                                      i32.load8_u offset=64924
                                                                                      local.set 8
                                                                                      local.get 0
                                                                                      i32.load8_u offset=64920
                                                                                      local.set 7
                                                                                      i32.const 0
                                                                                      local.set 10
                                                                                      block  ;; label = @42
                                                                                        block  ;; label = @43
                                                                                          block  ;; label = @44
                                                                                            local.get 19
                                                                                            i32.const 1
                                                                                            i32.sub
                                                                                            br_table 4 (;@40;) 0 (;@44;) 9 (;@35;) 15 (;@29;) 2 (;@42;) 16 (;@28;) 1 (;@43;) 17 (;@27;) 23 (;@21;) 26 (;@18;) 30 (;@14;)
                                                                                          end
                                                                                          local.get 0
                                                                                          i64.load offset=64928
                                                                                          local.set 20
                                                                                          br 4 (;@39;)
                                                                                        end
                                                                                        local.get 0
                                                                                        i64.load offset=64928
                                                                                        br 19 (;@23;)
                                                                                      end
                                                                                      local.get 0
                                                                                      i64.load offset=64928
                                                                                      local.set 20
                                                                                      br 16 (;@25;)
                                                                                    end
                                                                                    i32.const 845072
                                                                                    local.set 5
                                                                                    i32.const 0
                                                                                    local.set 14
                                                                                    i32.const 0
                                                                                    local.set 9
                                                                                    i32.const 0
                                                                                    local.set 15
                                                                                    i32.const 0
                                                                                    local.set 8
                                                                                    local.get 0
                                                                                    i32.load offset=36
                                                                                    br_if 23 (;@17;)
                                                                                  end
                                                                                  i32.const 845168
                                                                                  local.set 4
                                                                                  i32.const 1
                                                                                  local.set 10
                                                                                  local.get 2
                                                                                  local.get 3
                                                                                  i32.eq
                                                                                  br_if 23 (;@16;)
                                                                                  local.get 2
                                                                                  i32.load8_u
                                                                                  local.set 7
                                                                                  i32.const 1
                                                                                  local.set 11
                                                                                  local.get 2
                                                                                  i32.const 1
                                                                                  i32.add
                                                                                  local.set 2
                                                                                  i32.const 0
                                                                                  local.set 5
                                                                                  i32.const 1
                                                                                  local.set 12
                                                                                  i32.const 1
                                                                                  local.set 16
                                                                                  i32.const 1
                                                                                  local.set 17
                                                                                  block  ;; label = @40
                                                                                    local.get 7
                                                                                    br_table 23 (;@17;) 0 (;@40;) 0 (;@40;) 0 (;@40;) 0 (;@40;) 0 (;@40;) 0 (;@40;) 0 (;@40;) 0 (;@40;) 0 (;@40;) 0 (;@40;) 4 (;@36;) 0 (;@40;)
                                                                                  end
                                                                                  local.get 0
                                                                                  local.get 7
                                                                                  i64.extend_i32_u
                                                                                  local.tee 20
                                                                                  i64.store offset=64928
                                                                                end
                                                                                local.get 3
                                                                                local.get 2
                                                                                i32.sub
                                                                                i64.extend_i32_s
                                                                                local.tee 22
                                                                                local.get 20
                                                                                i64.lt_u
                                                                                if  ;; label = @39
                                                                                  local.get 0
                                                                                  local.get 20
                                                                                  local.get 22
                                                                                  i64.sub
                                                                                  i64.store offset=64928
                                                                                  i32.const 845168
                                                                                  local.set 4
                                                                                  i32.const 2
                                                                                  local.set 10
                                                                                  br 23 (;@16;)
                                                                                end
                                                                                local.get 2
                                                                                local.get 20
                                                                                i32.wrap_i64
                                                                                i32.add
                                                                                local.set 3
                                                                                br 19 (;@19;)
                                                                              end
                                                                              i32.const 0
                                                                              local.set 5
                                                                              i32.const 0
                                                                              local.set 3
                                                                              i32.const 0
                                                                              local.set 2
                                                                              local.get 6
                                                                              if  ;; label = @38
                                                                                local.get 6
                                                                                local.get 1
                                                                                i32.load offset=8
                                                                                i32.add
                                                                                local.set 3
                                                                                local.get 6
                                                                                local.get 1
                                                                                i32.load offset=12
                                                                                i32.add
                                                                                local.set 2
                                                                              end
                                                                              i32.const 1
                                                                              local.set 8
                                                                              block  ;; label = @38
                                                                                local.get 0
                                                                                i32.load offset=228
                                                                                br_table 4 (;@34;) 4 (;@34;) 0 (;@38;) 7 (;@31;)
                                                                              end
                                                                              local.get 0
                                                                              i64.load offset=64912
                                                                              local.set 21
                                                                              br 4 (;@33;)
                                                                            end
                                                                            local.get 0
                                                                            i32.load8_u offset=55
                                                                            i32.const 1
                                                                            i32.eq
                                                                            if  ;; label = @37
                                                                              local.get 0
                                                                              i32.const 0
                                                                              i32.store8 offset=55
                                                                              local.get 0
                                                                              i64.const -1
                                                                              local.get 0
                                                                              i64.load offset=104
                                                                              i64.const 1
                                                                              i64.add
                                                                              local.tee 20
                                                                              local.get 20
                                                                              i64.eqz
                                                                              select
                                                                              i64.store offset=104
                                                                            end
                                                                            local.get 0
                                                                            i32.const 96
                                                                            i32.store8 offset=32
                                                                            i32.const 0
                                                                            local.set 4
                                                                            i32.const 0
                                                                            local.set 7
                                                                            local.get 3
                                                                            local.set 2
                                                                            br 35 (;@1;)
                                                                          end
                                                                          i32.const 0
                                                                          local.set 4
                                                                          br 5 (;@30;)
                                                                        end
                                                                        i32.const 1
                                                                        local.set 4
                                                                        br 4 (;@30;)
                                                                      end
                                                                      i32.const 0
                                                                      br 1 (;@32;)
                                                                    end
                                                                    i32.const 1
                                                                  end
                                                                  local.set 4
                                                                  block  ;; label = @32
                                                                    loop  ;; label = @33
                                                                      local.get 4
                                                                      i32.eqz
                                                                      if  ;; label = @34
                                                                        local.get 2
                                                                        local.get 3
                                                                        i32.eq
                                                                        if  ;; label = @35
                                                                          i32.const 1
                                                                          local.set 4
                                                                          br 3 (;@32;)
                                                                        end
                                                                        local.get 2
                                                                        i32.const 1
                                                                        i32.add
                                                                        local.set 7
                                                                        local.get 2
                                                                        i64.load8_u
                                                                        local.tee 21
                                                                        i64.eqz
                                                                        if  ;; label = @35
                                                                          i32.const 0
                                                                          local.set 4
                                                                          local.get 7
                                                                          local.set 2
                                                                          br 4 (;@31;)
                                                                        end
                                                                        local.get 0
                                                                        local.get 21
                                                                        i64.store offset=64912
                                                                        local.get 7
                                                                        local.set 2
                                                                        i32.const 1
                                                                        local.set 4
                                                                        br 1 (;@33;)
                                                                      end
                                                                      local.get 3
                                                                      local.get 2
                                                                      i32.sub
                                                                      i64.extend_i32_s
                                                                      local.tee 20
                                                                      local.get 21
                                                                      i64.ge_u
                                                                      if  ;; label = @34
                                                                        local.get 2
                                                                        local.get 21
                                                                        i32.wrap_i64
                                                                        i32.add
                                                                        local.set 2
                                                                        i32.const 0
                                                                        local.set 4
                                                                        br 1 (;@33;)
                                                                      end
                                                                    end
                                                                    local.get 0
                                                                    local.get 21
                                                                    local.get 20
                                                                    i64.sub
                                                                    i64.store offset=64912
                                                                    i32.const 2
                                                                    local.set 4
                                                                  end
                                                                  i32.const 845168
                                                                  local.set 5
                                                                  i32.const 0
                                                                  local.set 8
                                                                  local.get 3
                                                                  local.set 2
                                                                end
                                                                local.get 0
                                                                local.get 4
                                                                i32.store offset=228
                                                                block  ;; label = @31
                                                                  local.get 6
                                                                  i32.eqz
                                                                  if  ;; label = @32
                                                                    local.get 1
                                                                    i32.load offset=12
                                                                    local.set 2
                                                                    br 1 (;@31;)
                                                                  end
                                                                  local.get 1
                                                                  local.get 2
                                                                  local.get 6
                                                                  i32.sub
                                                                  local.tee 2
                                                                  i32.store offset=12
                                                                end
                                                                i32.const 4
                                                                local.set 9
                                                                i32.const 0
                                                                local.set 4
                                                                i32.const 0
                                                                local.set 7
                                                                local.get 2
                                                                local.get 6
                                                                i32.add
                                                                local.tee 3
                                                                local.set 2
                                                                local.get 8
                                                                br_if 25 (;@5;)
                                                                br 24 (;@6;)
                                                              end
                                                              loop  ;; label = @30
                                                                block  ;; label = @31
                                                                  block  ;; label = @32
                                                                    local.get 4
                                                                    i32.eqz
                                                                    if  ;; label = @33
                                                                      local.get 5
                                                                      i32.const 255
                                                                      i32.and
                                                                      i32.const 10
                                                                      i32.gt_u
                                                                      br_if 1 (;@32;)
                                                                      local.get 11
                                                                      local.set 8
                                                                      local.get 12
                                                                      local.set 15
                                                                      local.get 16
                                                                      local.set 9
                                                                      local.get 17
                                                                      local.set 14
                                                                      local.get 5
                                                                      local.set 7
                                                                      i32.const 1
                                                                      local.set 4
                                                                      br 3 (;@30;)
                                                                    end
                                                                    local.get 2
                                                                    local.get 3
                                                                    i32.eq
                                                                    if  ;; label = @33
                                                                      i32.const 845168
                                                                      local.set 4
                                                                      i32.const 3
                                                                      local.set 10
                                                                      br 17 (;@16;)
                                                                    end
                                                                    local.get 2
                                                                    i32.load8_u
                                                                    local.set 5
                                                                    i32.const 0
                                                                    local.set 16
                                                                    i32.const 0
                                                                    local.set 17
                                                                    local.get 14
                                                                    i32.const 1
                                                                    i32.and
                                                                    if  ;; label = @33
                                                                      local.get 5
                                                                      local.get 7
                                                                      i32.const 255
                                                                      i32.and
                                                                      i32.const 846265
                                                                      i32.add
                                                                      i32.load8_u
                                                                      i32.eq
                                                                      local.set 17
                                                                    end
                                                                    local.get 9
                                                                    i32.const 1
                                                                    i32.and
                                                                    if  ;; label = @33
                                                                      local.get 5
                                                                      local.get 7
                                                                      i32.const 255
                                                                      i32.and
                                                                      i32.const 846276
                                                                      i32.add
                                                                      i32.load8_u
                                                                      i32.eq
                                                                      local.set 16
                                                                    end
                                                                    i32.const 0
                                                                    local.set 11
                                                                    i32.const 0
                                                                    local.set 12
                                                                    local.get 15
                                                                    i32.const 1
                                                                    i32.and
                                                                    if  ;; label = @33
                                                                      local.get 5
                                                                      local.get 7
                                                                      i32.const 255
                                                                      i32.and
                                                                      i32.const 846287
                                                                      i32.add
                                                                      i32.load8_u
                                                                      i32.eq
                                                                      local.set 12
                                                                    end
                                                                    local.get 8
                                                                    i32.const 1
                                                                    i32.and
                                                                    if  ;; label = @33
                                                                      local.get 5
                                                                      local.get 7
                                                                      i32.const 255
                                                                      i32.and
                                                                      i32.const 846298
                                                                      i32.add
                                                                      i32.load8_u
                                                                      i32.eq
                                                                      local.set 11
                                                                    end
                                                                    local.get 7
                                                                    i32.const 1
                                                                    i32.add
                                                                    local.set 5
                                                                    local.get 2
                                                                    i32.const 1
                                                                    i32.add
                                                                    local.set 2
                                                                    br 1 (;@31;)
                                                                  end
                                                                  local.get 16
                                                                  local.get 17
                                                                  i32.or
                                                                  if  ;; label = @32
                                                                    local.get 11
                                                                    local.set 8
                                                                    local.get 12
                                                                    local.set 15
                                                                    local.get 16
                                                                    local.set 9
                                                                    local.get 17
                                                                    local.set 14
                                                                    local.get 5
                                                                    local.set 7
                                                                    br 3 (;@29;)
                                                                  end
                                                                  i32.const 0
                                                                  local.set 9
                                                                  block  ;; label = @32
                                                                    block  ;; label = @33
                                                                      local.get 0
                                                                      i32.load8_u offset=32
                                                                      i32.const 31
                                                                      i32.gt_u
                                                                      if  ;; label = @34
                                                                        local.get 11
                                                                        local.set 8
                                                                        br 1 (;@33;)
                                                                      end
                                                                      local.get 12
                                                                      if  ;; label = @34
                                                                        i32.const 1229144912
                                                                        local.set 3
                                                                        local.get 0
                                                                        i32.load8_u offset=33
                                                                        br_if 2 (;@32;)
                                                                      end
                                                                      local.get 11
                                                                      i32.eqz
                                                                      if  ;; label = @34
                                                                        i32.const 0
                                                                        local.set 8
                                                                        br 1 (;@33;)
                                                                      end
                                                                      i32.const 1
                                                                      local.set 8
                                                                      i32.const 1481461792
                                                                      local.set 3
                                                                      local.get 0
                                                                      i32.load8_u offset=34
                                                                      br_if 1 (;@32;)
                                                                    end
                                                                    local.get 2
                                                                    local.set 3
                                                                    local.get 12
                                                                    local.set 15
                                                                    i32.const 0
                                                                    local.set 14
                                                                    local.get 5
                                                                    local.set 7
                                                                    br 13 (;@19;)
                                                                  end
                                                                  local.get 0
                                                                  local.get 3
                                                                  i32.store offset=36
                                                                  local.get 1
                                                                  i64.load offset=16
                                                                  local.set 20
                                                                  local.get 0
                                                                  i32.const 16
                                                                  i32.store8 offset=32
                                                                  local.get 0
                                                                  i64.const -1
                                                                  local.get 20
                                                                  local.get 2
                                                                  local.get 13
                                                                  i32.sub
                                                                  i64.extend_i32_s
                                                                  i64.add
                                                                  local.tee 22
                                                                  local.get 20
                                                                  local.get 22
                                                                  i64.gt_u
                                                                  select
                                                                  i64.store offset=40
                                                                  i32.const 845072
                                                                  local.set 5
                                                                  br 14 (;@17;)
                                                                end
                                                                i32.const 0
                                                                local.set 4
                                                                br 0 (;@30;)
                                                              end
                                                              unreachable
                                                            end
                                                            i32.const 845168
                                                            local.set 4
                                                            i32.const 4
                                                            local.set 10
                                                            local.get 2
                                                            local.get 3
                                                            i32.eq
                                                            br_if 12 (;@16;)
                                                            local.get 2
                                                            i32.const 1
                                                            i32.add
                                                            local.set 5
                                                            local.get 2
                                                            i32.load8_u
                                                            local.tee 7
                                                            i32.const 3
                                                            i32.ne
                                                            br_if 2 (;@26;)
                                                            local.get 5
                                                            local.set 2
                                                            i32.const 3
                                                            local.set 7
                                                          end
                                                          i32.const 845168
                                                          local.set 4
                                                          i32.const 6
                                                          local.set 10
                                                          local.get 2
                                                          local.get 3
                                                          i32.eq
                                                          br_if 11 (;@16;)
                                                          local.get 2
                                                          i32.const 1
                                                          i32.add
                                                          local.set 5
                                                          local.get 2
                                                          i32.load8_u
                                                          i32.const 1
                                                          i32.ne
                                                          br_if 3 (;@24;)
                                                          local.get 5
                                                          local.set 2
                                                        end
                                                        local.get 3
                                                        local.get 2
                                                        i32.sub
                                                        i32.const 2
                                                        i32.lt_s
                                                        br_if 4 (;@22;)
                                                        local.get 2
                                                        i32.const 2
                                                        i32.add
                                                        local.set 3
                                                        local.get 2
                                                        i32.load16_u align=1
                                                        local.set 4
                                                        br 6 (;@20;)
                                                      end
                                                      local.get 0
                                                      local.get 7
                                                      i64.extend_i32_u
                                                      local.tee 20
                                                      i64.store offset=64928
                                                      local.get 5
                                                      local.set 2
                                                    end
                                                    local.get 3
                                                    local.get 2
                                                    i32.sub
                                                    i64.extend_i32_s
                                                    local.tee 22
                                                    local.get 20
                                                    i64.lt_u
                                                    if  ;; label = @25
                                                      local.get 0
                                                      local.get 20
                                                      local.get 22
                                                      i64.sub
                                                      i64.store offset=64928
                                                      i32.const 845168
                                                      local.set 4
                                                      i32.const 5
                                                      local.set 10
                                                      br 9 (;@16;)
                                                    end
                                                    local.get 2
                                                    local.get 20
                                                    i32.wrap_i64
                                                    i32.add
                                                    local.set 3
                                                    br 5 (;@19;)
                                                  end
                                                  local.get 0
                                                  i64.const 2
                                                  i64.store offset=64928
                                                  local.get 5
                                                  local.set 2
                                                  i64.const 2
                                                end
                                                local.tee 20
                                                local.get 3
                                                local.get 2
                                                i32.sub
                                                i64.extend_i32_s
                                                local.tee 22
                                                i64.gt_u
                                                if  ;; label = @23
                                                  local.get 0
                                                  local.get 20
                                                  local.get 22
                                                  i64.sub
                                                  i64.store offset=64928
                                                  i32.const 845168
                                                  local.set 4
                                                  i32.const 7
                                                  local.set 10
                                                  br 7 (;@16;)
                                                end
                                                local.get 2
                                                local.get 20
                                                i32.wrap_i64
                                                i32.add
                                                local.set 3
                                                br 3 (;@19;)
                                              end
                                              local.get 0
                                              i64.const 0
                                              i64.store offset=64928
                                            end
                                            i32.const 845168
                                            local.set 4
                                            i32.const 9
                                            local.set 10
                                            local.get 2
                                            local.get 3
                                            i32.eq
                                            br_if 4 (;@16;)
                                            local.get 0
                                            i64.load offset=64928
                                            local.set 20
                                            loop  ;; label = @21
                                              local.get 0
                                              local.get 20
                                              i64.const 72057594037927935
                                              i64.and
                                              local.tee 22
                                              i64.store offset=64928
                                              local.get 0
                                              local.get 2
                                              i64.load8_u
                                              local.get 20
                                              i64.const 56
                                              i64.shr_u
                                              local.tee 24
                                              i64.shl
                                              local.get 22
                                              i64.or
                                              local.tee 22
                                              i64.store offset=64928
                                              local.get 2
                                              i32.const 1
                                              i32.add
                                              local.set 2
                                              local.get 24
                                              i64.const 8
                                              i64.eq
                                              if  ;; label = @22
                                                local.get 22
                                                i32.wrap_i64
                                                local.set 4
                                                local.get 2
                                                local.set 3
                                                br 2 (;@20;)
                                              end
                                              local.get 0
                                              local.get 22
                                              local.get 20
                                              i64.const -72057594037927936
                                              i64.and
                                              i64.const 576460752303423488
                                              i64.add
                                              i64.or
                                              local.tee 20
                                              i64.store offset=64928
                                              local.get 2
                                              local.get 3
                                              i32.ne
                                              br_if 0 (;@21;)
                                            end
                                            br 4 (;@16;)
                                          end
                                          local.get 0
                                          i32.const 1
                                          i32.store8 offset=60
                                          local.get 0
                                          local.get 4
                                          i32.store offset=64
                                          local.get 4
                                          i32.const 1
                                          i32.sub
                                          i32.const 65534
                                          i32.gt_u
                                          br_if 0 (;@19;)
                                          local.get 0
                                          local.get 4
                                          i32.const 1
                                          i32.add
                                          i32.store offset=64
                                        end
                                        local.get 1
                                        local.get 3
                                        local.get 6
                                        i32.sub
                                        i32.store offset=12
                                      end
                                      i32.const 0
                                      local.set 4
                                      i32.const 0
                                      local.set 3
                                      i32.const 0
                                      local.set 2
                                      local.get 6
                                      if  ;; label = @18
                                        local.get 6
                                        local.get 1
                                        i32.load offset=8
                                        i32.add
                                        local.set 3
                                        local.get 6
                                        local.get 1
                                        i32.load offset=12
                                        i32.add
                                        local.set 2
                                      end
                                      i32.const 1
                                      local.set 13
                                      i32.const 0
                                      local.set 5
                                      block  ;; label = @18
                                        block (result i32)  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                local.get 0
                                                i32.load offset=228
                                                br_table 1 (;@21;) 1 (;@21;) 0 (;@22;) 4 (;@18;)
                                              end
                                              local.get 0
                                              i64.load offset=64912
                                              local.set 23
                                              br 1 (;@20;)
                                            end
                                            i32.const 0
                                            br 1 (;@19;)
                                          end
                                          i32.const 1
                                        end
                                        local.set 4
                                        block (result i32)  ;; label = @19
                                          loop  ;; label = @20
                                            local.get 4
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 2
                                              local.get 3
                                              i32.eq
                                              if  ;; label = @22
                                                i32.const 845168
                                                local.set 4
                                                i32.const 1
                                                br 3 (;@19;)
                                              end
                                              local.get 2
                                              i32.const 1
                                              i32.add
                                              local.set 10
                                              local.get 2
                                              i64.load8_u
                                              local.tee 23
                                              i64.eqz
                                              if  ;; label = @22
                                                i32.const 0
                                                local.set 4
                                                local.get 10
                                                local.set 2
                                                br 4 (;@18;)
                                              end
                                              local.get 0
                                              local.get 23
                                              i64.store offset=64912
                                              local.get 10
                                              local.set 2
                                              i32.const 1
                                              local.set 4
                                              br 1 (;@20;)
                                            end
                                            local.get 3
                                            local.get 2
                                            i32.sub
                                            i64.extend_i32_s
                                            local.tee 20
                                            local.get 23
                                            i64.ge_u
                                            if  ;; label = @21
                                              local.get 2
                                              local.get 23
                                              i32.wrap_i64
                                              i32.add
                                              local.set 2
                                              i32.const 0
                                              local.set 4
                                              br 1 (;@20;)
                                            end
                                          end
                                          local.get 0
                                          local.get 23
                                          local.get 20
                                          i64.sub
                                          i64.store offset=64912
                                          i32.const 845168
                                          local.set 4
                                          i32.const 2
                                        end
                                        local.set 5
                                        i32.const 0
                                        local.set 13
                                        local.get 3
                                        local.set 2
                                      end
                                      local.get 0
                                      local.get 5
                                      i32.store offset=228
                                      block  ;; label = @18
                                        local.get 6
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 1
                                          i32.load offset=12
                                          local.set 2
                                          br 1 (;@18;)
                                        end
                                        local.get 1
                                        local.get 2
                                        local.get 6
                                        i32.sub
                                        local.tee 2
                                        i32.store offset=12
                                      end
                                      i32.const 10
                                      local.set 10
                                      i32.const 0
                                      local.set 5
                                      local.get 2
                                      local.get 6
                                      i32.add
                                      local.tee 2
                                      local.get 13
                                      i32.eqz
                                      br_if 2 (;@15;)
                                      drop
                                    end
                                    local.get 0
                                    i32.const 0
                                    i32.store offset=232
                                    br 3 (;@13;)
                                  end
                                  local.get 3
                                end
                                local.set 2
                                local.get 10
                                i32.const 0
                                local.get 4
                                i32.load8_u
                                i32.const 36
                                i32.eq
                                select
                                local.set 10
                              end
                              local.get 0
                              local.get 7
                              i32.store8 offset=64920
                              local.get 0
                              local.get 10
                              i32.store offset=232
                              local.get 0
                              local.get 8
                              i32.const 1
                              i32.and
                              i32.store8 offset=64924
                              local.get 0
                              local.get 15
                              i32.const 1
                              i32.and
                              i32.store8 offset=64923
                              local.get 0
                              local.get 9
                              i32.const 1
                              i32.and
                              i32.store8 offset=64922
                              local.get 0
                              local.get 14
                              i32.const 1
                              i32.and
                              i32.store8 offset=64921
                              local.get 4
                              local.set 5
                            end
                            block  ;; label = @13
                              local.get 6
                              i32.eqz
                              if  ;; label = @14
                                local.get 1
                                i32.load offset=12
                                local.set 2
                                br 1 (;@13;)
                              end
                              local.get 1
                              local.get 2
                              local.get 6
                              i32.sub
                              local.tee 2
                              i32.store offset=12
                            end
                            i32.const 3
                            local.set 9
                            br 5 (;@7;)
                          end
                          local.get 0
                          local.get 22
                          i64.const 65535
                          i64.and
                          i64.const 7056000
                          i64.mul
                          i64.store offset=80
                        end
                        i32.const 845168
                        local.set 4
                        i32.const 5
                        local.set 7
                        local.get 2
                        local.get 3
                        i32.eq
                        if  ;; label = @11
                          local.get 3
                          local.set 2
                          br 2 (;@9;)
                        end
                        local.get 0
                        local.get 2
                        i32.load8_u
                        i32.store8 offset=77
                        local.get 2
                        i32.const 1
                        i32.add
                        local.set 2
                      end
                      local.get 2
                      local.set 8
                      i32.const 845168
                      local.set 4
                      i32.const 6
                      local.set 7
                      local.get 8
                      local.get 3
                      local.tee 2
                      i32.eq
                      br_if 0 (;@9;)
                      local.get 8
                      i32.const 1
                      i32.add
                      local.set 2
                      i32.const 0
                      local.set 7
                      i32.const 0
                      local.set 4
                      i32.const 846064
                      local.get 8
                      i32.load8_u
                      br_if 1 (;@8;)
                      drop
                    end
                    local.get 0
                    local.get 7
                    i32.store offset=236
                    local.get 4
                  end
                  local.set 5
                  block  ;; label = @8
                    local.get 6
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      i32.load offset=12
                      local.set 2
                      br 1 (;@8;)
                    end
                    local.get 1
                    local.get 2
                    local.get 6
                    i32.sub
                    local.tee 2
                    i32.store offset=12
                  end
                  i32.const 2
                  local.set 9
                end
                local.get 2
                local.get 6
                i32.add
                local.set 3
                i32.const 0
                local.set 4
                i32.const 0
                local.set 7
                local.get 3
                local.set 2
                local.get 5
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 9
              i32.const 0
              local.get 5
              i32.load8_u
              i32.const 36
              i32.eq
              select
              local.set 7
              local.get 5
              local.set 4
              local.get 3
              local.set 2
            end
            local.get 0
            local.get 7
            i32.store offset=224
            block  ;; label = @5
              local.get 6
              i32.eqz
              if  ;; label = @6
                local.get 1
                i32.load offset=12
                local.set 2
                br 1 (;@5;)
              end
              local.get 1
              local.get 2
              local.get 6
              i32.sub
              local.tee 2
              i32.store offset=12
            end
            local.get 2
            local.get 6
            i32.add
            local.set 2
            i32.const 2
            local.get 4
            br_if 2 (;@2;)
            drop
            i32.const 0
            local.set 3
            br 0 (;@4;)
          end
          unreachable
        end
        i32.const 0
        local.set 4
        i32.const 0
        local.set 3
        i32.const 0
        local.set 2
        local.get 6
        if  ;; label = @3
          local.get 6
          local.get 1
          i32.load offset=8
          i32.add
          local.set 3
          local.get 6
          local.get 1
          i32.load offset=12
          i32.add
          local.set 2
        end
        i32.const 1
        local.set 9
        i32.const 0
        local.set 5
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
                                    local.get 0
                                    i32.load offset=240
                                    br_table 0 (;@16;) 0 (;@16;) 1 (;@15;) 3 (;@13;) 4 (;@12;) 6 (;@10;) 7 (;@9;) 9 (;@7;) 10 (;@6;) 13 (;@3;)
                                  end
                                  local.get 3
                                  local.get 2
                                  i32.sub
                                  i32.const 2
                                  i32.ge_s
                                  if  ;; label = @16
                                    local.get 2
                                    i32.load16_u align=1
                                    local.set 4
                                    local.get 2
                                    i32.const 2
                                    i32.add
                                    local.set 2
                                    br 2 (;@14;)
                                  end
                                  local.get 0
                                  i64.const 0
                                  i64.store offset=64944
                                end
                                i32.const 2
                                local.set 5
                                local.get 2
                                local.get 3
                                i32.eq
                                if  ;; label = @15
                                  br 11 (;@4;)
                                end
                                local.get 0
                                i64.load offset=64944
                                local.set 20
                                loop  ;; label = @15
                                  local.get 0
                                  local.get 20
                                  i64.const 72057594037927935
                                  i64.and
                                  local.tee 21
                                  i64.store offset=64944
                                  local.get 0
                                  local.get 2
                                  i64.load8_u
                                  local.get 20
                                  i64.const 56
                                  i64.shr_u
                                  local.tee 23
                                  i64.shl
                                  local.get 21
                                  i64.or
                                  local.tee 21
                                  i64.store offset=64944
                                  local.get 2
                                  i32.const 1
                                  i32.add
                                  local.set 2
                                  local.get 23
                                  i64.const 8
                                  i64.eq
                                  if  ;; label = @16
                                    local.get 21
                                    i32.wrap_i64
                                    local.set 4
                                    br 2 (;@14;)
                                  end
                                  local.get 0
                                  local.get 21
                                  local.get 20
                                  i64.const -72057594037927936
                                  i64.and
                                  i64.const 576460752303423488
                                  i64.add
                                  i64.or
                                  local.tee 20
                                  i64.store offset=64944
                                  local.get 2
                                  local.get 3
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                                br 10 (;@4;)
                              end
                              local.get 0
                              local.get 4
                              i32.store offset=112
                            end
                            local.get 3
                            local.get 2
                            i32.sub
                            i32.const 2
                            i32.ge_s
                            if  ;; label = @13
                              local.get 2
                              i32.load16_u align=1
                              local.set 4
                              local.get 2
                              i32.const 2
                              i32.add
                              local.set 2
                              br 2 (;@11;)
                            end
                            local.get 0
                            i64.const 0
                            i64.store offset=64944
                          end
                          i32.const 4
                          local.set 5
                          local.get 2
                          local.get 3
                          i32.eq
                          if  ;; label = @12
                            br 8 (;@4;)
                          end
                          local.get 0
                          i64.load offset=64944
                          local.set 20
                          loop  ;; label = @12
                            local.get 0
                            local.get 20
                            i64.const 72057594037927935
                            i64.and
                            local.tee 21
                            i64.store offset=64944
                            local.get 0
                            local.get 2
                            i64.load8_u
                            local.get 20
                            i64.const 56
                            i64.shr_u
                            local.tee 23
                            i64.shl
                            local.get 21
                            i64.or
                            local.tee 21
                            i64.store offset=64944
                            local.get 2
                            i32.const 1
                            i32.add
                            local.set 2
                            local.get 23
                            i64.const 8
                            i64.eq
                            if  ;; label = @13
                              local.get 21
                              i32.wrap_i64
                              local.set 4
                              br 2 (;@11;)
                            end
                            local.get 0
                            local.get 21
                            local.get 20
                            i64.const -72057594037927936
                            i64.and
                            i64.const 576460752303423488
                            i64.add
                            i64.or
                            local.tee 20
                            i64.store offset=64944
                            local.get 2
                            local.get 3
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          br 7 (;@4;)
                        end
                        local.get 0
                        local.get 4
                        i32.store offset=116
                      end
                      local.get 3
                      local.get 2
                      i32.sub
                      i32.const 2
                      i32.ge_s
                      if  ;; label = @10
                        local.get 2
                        i32.load16_u align=1
                        local.set 4
                        local.get 2
                        i32.const 2
                        i32.add
                        local.set 2
                        br 2 (;@8;)
                      end
                      local.get 0
                      i64.const 0
                      i64.store offset=64944
                    end
                    i32.const 6
                    local.set 5
                    local.get 2
                    local.get 3
                    i32.eq
                    if  ;; label = @9
                      br 5 (;@4;)
                    end
                    local.get 0
                    i64.load offset=64944
                    local.set 20
                    loop  ;; label = @9
                      local.get 0
                      local.get 20
                      i64.const 72057594037927935
                      i64.and
                      local.tee 21
                      i64.store offset=64944
                      local.get 0
                      local.get 2
                      i64.load8_u
                      local.get 20
                      i64.const 56
                      i64.shr_u
                      local.tee 23
                      i64.shl
                      local.get 21
                      i64.or
                      local.tee 21
                      i64.store offset=64944
                      local.get 2
                      i32.const 1
                      i32.add
                      local.set 2
                      local.get 23
                      i64.const 8
                      i64.eq
                      if  ;; label = @10
                        local.get 21
                        i32.wrap_i64
                        local.set 4
                        br 2 (;@8;)
                      end
                      local.get 0
                      local.get 21
                      local.get 20
                      i64.const -72057594037927936
                      i64.and
                      i64.const 576460752303423488
                      i64.add
                      i64.or
                      local.tee 20
                      i64.store offset=64944
                      local.get 2
                      local.get 3
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    br 4 (;@4;)
                  end
                  local.get 0
                  local.get 0
                  i32.load offset=112
                  local.get 4
                  i32.add
                  i32.store offset=120
                end
                local.get 3
                local.get 2
                i32.sub
                i32.const 2
                i32.ge_s
                if  ;; label = @7
                  local.get 2
                  i32.const 2
                  i32.add
                  local.set 3
                  local.get 2
                  i32.load16_u align=1
                  local.set 4
                  br 2 (;@5;)
                end
                local.get 0
                i64.const 0
                i64.store offset=64944
              end
              i32.const 8
              local.set 5
              local.get 2
              local.get 3
              i32.eq
              if  ;; label = @6
                br 2 (;@4;)
              end
              local.get 0
              i64.load offset=64944
              local.set 20
              loop  ;; label = @6
                local.get 0
                local.get 20
                i64.const 72057594037927935
                i64.and
                local.tee 21
                i64.store offset=64944
                local.get 0
                local.get 2
                i64.load8_u
                local.get 20
                i64.const 56
                i64.shr_u
                local.tee 23
                i64.shl
                local.get 21
                i64.or
                local.tee 21
                i64.store offset=64944
                local.get 2
                i32.const 1
                i32.add
                local.set 2
                local.get 23
                i64.const 8
                i64.eq
                if  ;; label = @7
                  local.get 21
                  i32.wrap_i64
                  local.set 4
                  local.get 2
                  local.set 3
                  br 2 (;@5;)
                end
                local.get 0
                local.get 21
                local.get 20
                i64.const -72057594037927936
                i64.and
                i64.const 576460752303423488
                i64.add
                i64.or
                local.tee 20
                i64.store offset=64944
                local.get 2
                local.get 3
                i32.ne
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            local.get 0
            local.get 0
            i32.load offset=116
            local.tee 2
            i32.store offset=132
            local.get 0
            local.get 0
            i32.load offset=112
            i32.store offset=128
            local.get 0
            local.get 2
            local.get 4
            i32.add
            local.tee 2
            i32.store offset=124
            block (result i32)  ;; label = @5
              i32.const 0
              local.get 0
              i64.load offset=96
              i64.const 0
              i64.ne
              br_if 0 (;@5;)
              drop
              i32.const 0
              local.get 0
              i32.load8_u offset=52
              br_if 0 (;@5;)
              drop
              local.get 0
              local.get 0
              i32.load offset=24
              local.tee 5
              local.get 0
              i32.load offset=120
              local.tee 7
              local.get 5
              local.get 7
              i32.gt_u
              select
              i32.store offset=24
              local.get 0
              local.get 0
              i32.load offset=28
              local.tee 5
              local.get 2
              local.get 2
              local.get 5
              i32.lt_u
              select
              i32.store offset=28
              i32.const 0
            end
            local.set 4
            i32.const 0
            local.set 5
            local.get 3
            local.set 2
            br 1 (;@3;)
          end
          i32.const 845168
          local.set 4
          i32.const 0
          local.set 9
          local.get 3
          local.set 2
        end
        local.get 0
        local.get 5
        i32.store offset=240
        block  ;; label = @3
          local.get 6
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.load offset=12
            local.set 2
            br 1 (;@3;)
          end
          local.get 1
          local.get 2
          local.get 6
          i32.sub
          local.tee 2
          i32.store offset=12
        end
        local.get 2
        local.get 6
        i32.add
        local.set 2
        i32.const 0
        local.set 7
        local.get 9
        if  ;; label = @3
          i32.const 0
          local.set 4
          br 2 (;@1;)
        end
        i32.const 3
      end
      i32.const 0
      local.get 4
      i32.load8_u
      i32.const 36
      i32.eq
      select
      local.set 7
    end
    local.get 0
    local.get 7
    i32.store offset=212
    local.get 6
    if  ;; label = @1
      local.get 1
      local.get 2
      local.get 6
      i32.sub
      i32.store offset=12
    end
    local.get 4)
  ;; Function 4398
  ;; Public source: wuffs_gif__decoder__set_quirk_enabled | third_party/externals/wuffs/release/c/wuffs-v0.3.c | match: exact
  ;; Initial table slot: 5875
  (func $fn_4398 (type 5) (param i32 i32 i32) (result i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      i32.const 1019964529
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.const 1041635328
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=32
      br_if 0 (;@1;)
      local.get 1
      i32.const 1041635328
      i32.sub
      local.tee 1
      i32.const 6
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.add
      local.get 2
      i32.store8 offset=48
    end
    i32.const 0)
  ;; Function 4399
  ;; Public source: wuffs_gif__decoder__restart_frame | third_party/externals/wuffs/release/c/wuffs-v0.3.c | match: exact
  ;; Initial table slot: 5874
  (func $fn_4399 (type 222) (param i32 i64 i64) (result i32)
    (local i32)
    local.get 0
    i32.eqz
    if  ;; label = @1
      i32.const 845296
      return
    end
    local.get 0
    i32.load
    local.tee 3
    i32.const 1019964529
    i32.ne
    if  ;; label = @1
      i32.const 845472
      i32.const 845584
      local.get 3
      i32.const 123397074
      i32.eq
      select
      return
    end
    local.get 0
    i32.load8_u offset=32
    i32.const 32
    i32.lt_u
    if  ;; label = @1
      i32.const 845264
      return
    end
    local.get 2
    i64.eqz
    if  ;; label = @1
      i32.const 845232
      return
    end
    local.get 0
    local.get 1
    i64.store offset=104
    local.get 0
    local.get 1
    i64.store offset=96
    local.get 0
    local.get 2
    i64.store offset=88
    local.get 0
    i32.const 0
    i32.store8 offset=55
    local.get 0
    i64.const 0
    i64.store offset=80
    local.get 0
    i32.const 0
    i32.store8 offset=78
    local.get 0
    i32.const 0
    i32.store16 offset=76
    local.get 0
    i32.const 40
    i32.store8 offset=32
    i32.const 0)
