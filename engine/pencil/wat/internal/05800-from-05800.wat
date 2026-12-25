  ;; Function 5800
  ;; Public source: SkCanvasPriv::GetDstClipAndMatrixCounts(SkCanvas::ImageSetEntry const*, int, int*, int*) | src/core/SkCanvasPriv.cpp | match: exact
  (func $fn_5800 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 v128 v128)
    block (result i32)  ;; label = @1
      local.get 1
      i32.const 0
      i32.le_s
      if  ;; label = @2
        i32.const 0
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.const 4
          i32.lt_u
          if  ;; label = @4
            i32.const -1
            local.set 4
            br 1 (;@3;)
          end
          local.get 1
          i32.const 2147483644
          i32.and
          local.set 6
          v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
          local.set 10
          loop  ;; label = @4
            local.get 0
            local.get 5
            i32.const 52
            i32.mul
            i32.add
            local.tee 4
            i32.const 192
            i32.add
            local.get 4
            i32.const 140
            i32.add
            local.get 4
            i32.const 88
            i32.add
            local.get 4
            v128.load32_zero offset=36
            v128.load32_lane 1
            v128.load32_lane 2
            v128.load32_lane 3
            local.get 10
            i32x4.max_s
            local.set 10
            local.get 9
            local.get 4
            i32.const 204
            i32.add
            local.get 4
            i32.const 152
            i32.add
            local.get 4
            i32.const 100
            i32.add
            local.get 4
            v128.load8_splat offset=48
            v128.load8_lane 1
            v128.load8_lane 2
            v128.load8_lane 3
            i32.const 2
            i8x16.shl
            i16x8.extend_low_i8x16_u
            i32x4.extend_low_i16x8_u
            i32x4.add
            local.set 9
            local.get 5
            i32.const 4
            i32.add
            local.tee 5
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 9
          local.get 9
          local.get 9
          i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
          i32x4.add
          local.tee 9
          local.get 9
          local.get 9
          i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
          i32x4.add
          i32x4.extract_lane 0
          local.set 5
          local.get 10
          local.get 10
          local.get 9
          i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
          i32x4.max_s
          local.tee 9
          local.get 9
          local.get 9
          i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
          i32x4.max_s
          i32x4.extract_lane 0
          local.set 4
          local.get 1
          local.get 6
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 0
          local.get 6
          i32.const 52
          i32.mul
          i32.add
          local.tee 7
          i32.load offset=36
          local.tee 8
          local.get 4
          local.get 4
          local.get 8
          i32.lt_s
          select
          local.set 4
          local.get 5
          local.get 7
          i32.load8_u offset=48
          i32.const 2
          i32.shl
          i32.const 4
          i32.and
          i32.add
          local.set 5
          local.get 6
          i32.const 1
          i32.add
          local.tee 6
          local.get 1
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.const 1
      i32.add
    end
    local.set 4
    local.get 2
    local.get 5
    i32.store
    local.get 3
    local.get 4
    i32.store)
  ;; Function 5801
  ;; Public source: SkCanvasPriv::WriteLattice(void*, SkCanvas::Lattice const&) | src/core/SkCanvasPriv.cpp | match: exact
  (func $fn_5801 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load offset=12
    local.set 4
    block (result i32)  ;; label = @1
      local.get 1
      i32.load offset=8
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.load offset=16
        local.set 3
        i32.const 0
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=16
      local.tee 3
      i32.const 1
      i32.add
      local.get 4
      i32.const 1
      i32.add
      i32.mul
    end
    local.tee 5
    i32.const 2
    i32.shl
    local.tee 8
    local.get 5
    i32.const 3
    i32.add
    local.tee 11
    i32.const -4
    i32.and
    local.tee 10
    i32.add
    local.get 3
    local.get 4
    i32.add
    i32.const 2
    i32.shl
    i32.add
    i32.const 28
    i32.add
    local.set 9
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.store offset=28
      local.get 2
      i32.const 0
      i32.store offset=24
      local.get 2
      local.get 9
      i32.store offset=20
      local.get 2
      local.get 0
      i32.store offset=16
      local.get 2
      i32.const 0
      i32.store offset=12
      local.get 9
      local.tee 3
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 12
        i32.add
        i32.const 4
        call $fn_247
        local.get 2
        i32.load offset=20
        local.set 3
        local.get 2
        i32.load offset=16
        local.set 0
      end
      i32.const 4
      local.set 6
      local.get 2
      i32.const 4
      i32.store offset=24
      local.get 0
      local.get 4
      i32.store
      local.get 1
      i32.load
      local.set 7
      local.get 3
      local.get 1
      i32.load offset=12
      i32.const 2
      i32.shl
      local.tee 0
      i32.const 4
      i32.add
      local.tee 4
      i32.lt_u
      if  ;; label = @2
        local.get 2
        i32.const 12
        i32.add
        local.get 4
        call $fn_247
      end
      local.get 2
      local.get 4
      i32.store offset=24
      local.get 0
      if  ;; label = @2
        local.get 0
        if  ;; label = @3
          local.get 2
          i32.load offset=16
          i32.const 4
          i32.add
          local.get 7
          local.get 0
          memory.copy
        end
        local.get 2
        i32.load offset=24
        local.set 6
      end
      local.get 1
      i32.load offset=16
      local.set 0
      local.get 6
      i32.const 4
      i32.add
      local.tee 4
      local.get 2
      i32.load offset=20
      local.tee 3
      i32.gt_u
      if  ;; label = @2
        local.get 2
        i32.const 12
        i32.add
        local.get 4
        call $fn_247
        local.get 2
        i32.load offset=20
        local.set 3
      end
      local.get 2
      i32.load offset=16
      local.set 7
      local.get 2
      local.get 4
      i32.store offset=24
      local.get 6
      local.get 7
      i32.add
      local.get 0
      i32.store
      local.get 1
      i32.load offset=4
      local.set 7
      local.get 3
      local.get 1
      i32.load offset=16
      i32.const 2
      i32.shl
      local.tee 6
      local.get 4
      i32.add
      local.tee 0
      i32.lt_u
      if  ;; label = @2
        local.get 2
        i32.const 12
        i32.add
        local.get 0
        call $fn_247
      end
      local.get 2
      local.get 0
      i32.store offset=24
      local.get 6
      if  ;; label = @2
        local.get 6
        if  ;; label = @3
          local.get 2
          i32.load offset=16
          local.get 4
          i32.add
          local.get 7
          local.get 6
          memory.copy
        end
        local.get 2
        i32.load offset=24
        local.set 0
      end
      local.get 0
      i32.const 4
      i32.add
      local.tee 4
      local.get 2
      i32.load offset=20
      local.tee 3
      i32.gt_u
      if  ;; label = @2
        local.get 2
        i32.const 12
        i32.add
        local.get 4
        call $fn_247
        local.get 2
        i32.load offset=20
        local.set 3
      end
      local.get 2
      i32.load offset=16
      local.set 6
      local.get 2
      local.get 4
      i32.store offset=24
      local.get 0
      local.get 6
      i32.add
      local.get 5
      i32.store
      local.get 1
      i32.load offset=8
      local.set 7
      local.get 3
      local.get 4
      local.get 10
      i32.add
      local.tee 0
      i32.lt_u
      if  ;; label = @2
        local.get 2
        i32.const 12
        i32.add
        local.get 0
        call $fn_247
        local.get 2
        i32.load offset=16
        local.set 6
      end
      local.get 2
      local.get 0
      i32.store offset=24
      local.get 4
      local.get 6
      i32.add
      local.set 3
      local.get 5
      local.get 10
      i32.ne
      if  ;; label = @2
        local.get 3
        local.get 11
        i32.const -4
        i32.and
        i32.add
        i32.const 4
        i32.sub
        i32.const 0
        i32.store
      end
      local.get 5
      if  ;; label = @2
        local.get 5
        if  ;; label = @3
          local.get 3
          local.get 7
          local.get 5
          memory.copy
        end
        local.get 2
        i32.load offset=24
        local.set 0
      end
      local.get 1
      i32.load offset=24
      local.set 3
      local.get 0
      local.get 8
      i32.add
      local.tee 5
      local.get 2
      i32.load offset=20
      i32.gt_u
      if  ;; label = @2
        local.get 2
        i32.const 12
        i32.add
        local.get 5
        call $fn_247
      end
      local.get 2
      local.get 5
      i32.store offset=24
      local.get 8
      if  ;; label = @2
        local.get 8
        if  ;; label = @3
          local.get 2
          i32.load offset=16
          local.get 0
          i32.add
          local.get 3
          local.get 8
          memory.copy
        end
        local.get 2
        i32.load offset=24
        local.set 5
      end
      local.get 1
      i32.load offset=20
      local.set 1
      local.get 5
      i32.const 16
      i32.add
      local.tee 0
      local.get 2
      i32.load offset=20
      i32.gt_u
      if  ;; label = @2
        local.get 2
        i32.const 12
        i32.add
        local.get 0
        call $fn_247
      end
      local.get 2
      local.get 0
      i32.store offset=24
      local.get 2
      i32.load offset=16
      local.get 5
      i32.add
      local.get 1
      v128.load align=1
      v128.store align=1
      local.get 2
      i32.load offset=12
      local.set 0
      local.get 2
      i32.const 0
      i32.store offset=12
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      call $free_if_nonzero_208
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 9)
  ;; Function 5802
  ;; Public source: SkCanvasPriv::ReadLattice(SkReadBuffer&, SkCanvas::Lattice*) | src/core/SkCanvasPriv.cpp | match: exact
  (func $fn_5802 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 1
    local.get 0
    call $fn_269
    local.tee 2
    i32.store offset=12
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      local.get 2
      i32.const 4
      call $fn_823
      i32.store
      local.get 1
      local.get 0
      call $fn_269
      local.tee 2
      i32.store offset=16
      local.get 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      local.get 2
      i32.const 4
      call $fn_823
      i32.store offset=4
      local.get 0
      call $fn_269
      local.set 2
      local.get 1
      i32.const 0
      i32.store offset=24
      local.get 1
      i32.const 0
      i32.store offset=8
      local.get 2
      if  ;; label = @2
        local.get 2
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 2
        i64.extend_i32_u
        local.get 1
        i64.load32_s offset=16
        i64.const 1
        i64.add
        local.get 1
        i64.load32_s offset=12
        i64.const 1
        i64.add
        i64.mul
        i64.ne
        br_if 1 (;@1;)
        local.get 1
        local.get 0
        local.get 2
        i32.const 1
        call $fn_823
        i32.store offset=8
        local.get 1
        local.get 0
        local.get 2
        i32.const 4
        call $fn_823
        i32.store offset=24
      end
      local.get 1
      local.get 0
      i32.const 16
      call $fn_906
      i32.store offset=20
      local.get 0
      i32.load8_u offset=97
      i32.const 1
      i32.xor
      local.set 3
    end
    local.get 3
    i32.const 1
    i32.and)
  ;; Function 5803
  (func $fn_5803 (type 0) (param i32)
    local.get 0
    i32.load
    local.get 0
    i32.load offset=4
    call $fn_578)
  ;; Function 5804
  ;; Public source: SkAutoCanvasMatrixPaint::SkAutoCanvasMatrixPaint(SkCanvas*, SkMatrix const*, SkPaint const*, SkRect const&) | src/core/SkCanvasPriv.cpp | match: exact
  (func $fn_5804 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    local.get 1
    i32.store
    local.get 0
    local.get 1
    i32.load offset=2620
    i32.store offset=4
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          if  ;; label = @4
            local.get 5
            local.get 4
            v128.load align=4
            v128.store align=8
            local.get 2
            br_if 1 (;@3;)
            local.get 1
            local.get 5
            local.get 3
            call $fn_1344
            drop
            br 3 (;@1;)
          end
          local.get 2
          i32.eqz
          br_if 2 (;@1;)
          local.get 1
          local.get 1
          i32.load offset=2620
          i32.const 1
          i32.add
          i32.store offset=2620
          local.get 1
          i32.load offset=2596
          local.tee 3
          local.get 3
          i32.load offset=76
          i32.const 1
          i32.add
          i32.store offset=76
          br 1 (;@2;)
        end
        local.get 2
        local.get 5
        local.get 5
        call $fn_259
        drop
        local.get 1
        local.get 5
        local.get 3
        call $fn_1344
        drop
      end
      local.get 1
      local.get 2
      call $canvas_concat_matrix_469
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 5805
  ;; Initial table slot: 1260, 3243
  (func $fn_5805 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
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
    block  ;; label = @1
      local.get 0
      i32.load offset=8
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
  ;; Function 5806
  ;; Initial table slot: 1259, 3242
  (func $fn_5806 (type 1) (param i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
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
    block  ;; label = @1
      local.get 0
      i32.load offset=8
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
  ;; Function 5807
  ;; Public source: SkPathData::asRRect() const | src/core/SkPathData.cpp | match: exact
  (func $fn_5807 (type 2) (param i32 i32)
    (local i32 i64 i64)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    block (result i32)  ;; label = @1
      local.get 1
      i32.load8_u offset=90
      i32.const 2
      i32.eq
      if  ;; label = @2
        local.get 2
        local.get 1
        i64.load offset=36 align=4
        local.tee 4
        i64.store offset=32 align=4
        local.get 1
        i64.load offset=52 align=4
        local.set 3
        local.get 2
        local.get 4
        i64.store offset=16
        local.get 2
        local.get 3
        i64.store offset=24 align=4
        local.get 2
        local.get 3
        i64.store offset=8
        local.get 2
        i32.const 40
        i32.add
        local.get 1
        i32.const 60
        i32.add
        local.get 2
        i32.const 16
        i32.add
        local.get 2
        i32.const 8
        i32.add
        call $fn_3594
        local.get 2
        local.get 1
        i32.load8_u offset=92
        i32.store8 offset=92
        local.get 2
        local.get 1
        i32.load8_u offset=91
        i32.store8 offset=93
        local.get 0
        local.get 2
        v128.load offset=72 align=4
        v128.store offset=32 align=4
        local.get 0
        local.get 2
        v128.load offset=56 align=4
        v128.store offset=16 align=4
        local.get 0
        local.get 2
        v128.load offset=40 align=4
        v128.store align=4
        local.get 0
        local.get 2
        i64.load offset=88 align=4
        i64.store offset=48 align=4
        i32.const 1
        br 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store8
      i32.const 0
    end
    i32.store8 offset=56
    local.get 2
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 5808
  ;; Initial table slot: 1256, 6493
  (func $fn_5808 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    local.get 0
    i32.load offset=4
    local.get 2
    i32.add
    i32.store offset=4
    i32.const 1)
  ;; Function 5809
  (func $fn_5809 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=97
      br_if 0 (;@1;)
      i32.const 180
      call $allocate_or_abort_207
      local.tee 2
      i32.const 0
      i32.store offset=24
      local.get 2
      i64.const 4294967296
      i64.store offset=16 align=4
      local.get 2
      i64.const 1
      i64.store offset=8 align=4
      local.get 2
      i64.const 0
      i64.store align=4
      local.get 2
      i32.const 28
      i32.add
      i32.const 0
      call $fn_524
      drop
      local.get 2
      i32.const 36
      i32.add
      i32.const 0
      i32.store offset=8
      local.get 2
      i64.const 0
      i64.store offset=36 align=4
      local.get 2
      i64.const 0
      i64.store offset=52 align=4
      local.get 2
      i32.const 0
      i32.store offset=48
      local.get 2
      i64.const 0
      i64.store offset=60 align=4
      local.get 2
      i32.const 0
      i32.store offset=148
      local.get 2
      i64.const 0
      i64.store offset=140 align=4
      local.get 2
      i64.const 4294967296
      i64.store offset=132 align=4
      local.get 2
      i64.const 1
      i64.store offset=124 align=4
      local.get 2
      i64.const 0
      i64.store offset=116 align=4
      local.get 2
      i64.const 4294967296
      i64.store offset=108 align=4
      local.get 2
      i64.const 1
      i64.store offset=100 align=4
      local.get 2
      i64.const 0
      i64.store offset=92 align=4
      local.get 2
      i64.const 4294967296
      i64.store offset=84 align=4
      local.get 2
      i64.const 1
      i64.store offset=76 align=4
      local.get 2
      i64.const 0
      i64.store offset=68 align=4
      local.get 2
      local.get 1
      i64.load offset=16 align=4
      i64.store offset=168 align=4
      local.get 2
      local.get 1
      i32.load offset=24
      i32.store offset=176
      local.get 2
      local.get 1
      v128.load align=4
      v128.store offset=152 align=4
      local.get 0
      local.get 1
      i32.load offset=8
      i32.store offset=24
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=97
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 0
          call $fn_269
          local.tee 1
          i32.const 1701799456
          i32.eq
          br_if 1 (;@2;)
          local.get 0
          call $fn_269
          local.set 11
          i32.const 0
          local.set 14
          global.get 0
          i32.const -64
          i32.add
          local.tee 6
          global.set 0
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load offset=84
                local.tee 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                local.get 0
                i32.load offset=88
                local.get 3
                call_indirect (type 3)
                br_if 0 (;@6;)
                local.get 11
                i32.eqz
                br_if 2 (;@4;)
                br 1 (;@5;)
              end
              block  ;; label = @6
                local.get 1
                i32.const 1886286879
                i32.le_s
                if  ;; label = @7
                  local.get 1
                  i32.const 1768776038
                  i32.gt_s
                  br_if 1 (;@6;)
                  local.get 1
                  i32.const 1651273570
                  i32.ne
                  if  ;; label = @8
                    local.get 1
                    i32.const 1685217655
                    i32.ne
                    br_if 3 (;@5;)
                    local.get 0
                    local.get 0
                    i32.load offset=92
                    local.tee 1
                    i32.const 1
                    i32.sub
                    i32.store offset=92
                    local.get 1
                    i32.const 1
                    i32.le_s
                    if  ;; label = @9
                      local.get 0
                      i32.load8_u offset=97
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        i32.const 1
                        i32.store8 offset=97
                        local.get 0
                        local.get 0
                        i32.load offset=4
                        i32.store
                      end
                    end
                    block  ;; label = @9
                      local.get 11
                      i32.const 0
                      i32.ge_s
                      if  ;; label = @10
                        local.get 2
                        i32.load offset=84
                        i32.eqz
                        br_if 1 (;@9;)
                      end
                      local.get 0
                      i32.load8_u offset=97
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        i32.const 1
                        i32.store8 offset=97
                        local.get 0
                        local.get 0
                        i32.load offset=4
                        i32.store
                      end
                    end
                    block  ;; label = @9
                      local.get 11
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load8_u offset=97
                      i32.const 1
                      i32.and
                      br_if 0 (;@9;)
                      local.get 2
                      i32.const 80
                      i32.add
                      local.set 7
                      loop  ;; label = @10
                        local.get 6
                        local.get 0
                        i32.const 2
                        call $fn_459
                        local.tee 1
                        i32.store offset=8
                        local.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 0
                          i32.load8_u offset=97
                          i32.eqz
                          if  ;; label = @12
                            local.get 0
                            i32.const 1
                            i32.store8 offset=97
                            local.get 0
                            local.get 0
                            i32.load offset=4
                            i32.store
                          end
                        end
                        block  ;; label = @11
                          local.get 0
                          i32.load8_u offset=97
                          local.tee 3
                          i32.const 1
                          i32.eq
                          if  ;; label = @12
                            local.get 2
                            i32.load offset=84
                            local.tee 1
                            if  ;; label = @13
                              local.get 7
                              i32.load
                              local.tee 5
                              local.get 1
                              i32.const 2
                              i32.shl
                              i32.add
                              local.set 1
                              loop  ;; label = @14
                                block  ;; label = @15
                                  local.get 5
                                  i32.load
                                  local.tee 8
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 8
                                  i32.const -1
                                  i32.atomic.rmw.add offset=4
                                  i32.const 1
                                  i32.ne
                                  br_if 0 (;@15;)
                                  local.get 8
                                  local.get 8
                                  i32.load
                                  i32.load offset=8
                                  call_indirect (type 0)
                                end
                                local.get 5
                                i32.const 4
                                i32.add
                                local.tee 5
                                local.get 1
                                i32.lt_u
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 2
                            i32.const 0
                            i32.store offset=84
                            br 1 (;@11;)
                          end
                          local.get 7
                          local.get 6
                          i32.const 8
                          i32.add
                          call $fn_311
                          drop
                        end
                        block  ;; label = @11
                          local.get 6
                          i32.load offset=8
                          local.tee 1
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 1
                          i32.const -1
                          i32.atomic.rmw.add offset=4
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 1
                          local.get 1
                          i32.load
                          i32.load offset=8
                          call_indirect (type 0)
                        end
                        local.get 3
                        br_if 1 (;@9;)
                        local.get 14
                        i32.const 1
                        i32.add
                        local.tee 14
                        local.get 11
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 0
                    local.get 0
                    i32.load offset=92
                    i32.const 1
                    i32.add
                    i32.store offset=92
                    br 4 (;@4;)
                  end
                  block  ;; label = @8
                    local.get 11
                    i32.const 0
                    i32.ge_s
                    if  ;; label = @9
                      local.get 2
                      i32.load offset=96
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    local.get 0
                    i32.load8_u offset=97
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.const 1
                      i32.store8 offset=97
                      local.get 0
                      local.get 0
                      i32.load offset=4
                      i32.store
                    end
                  end
                  local.get 11
                  i32.eqz
                  br_if 3 (;@4;)
                  local.get 0
                  i32.load8_u offset=97
                  i32.const 1
                  i32.and
                  br_if 3 (;@4;)
                  local.get 2
                  i32.const 92
                  i32.add
                  local.set 22
                  loop  ;; label = @8
                    global.get 0
                    i32.const 144
                    i32.sub
                    local.tee 4
                    global.set 0
                    local.get 4
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store offset=120 align=8
                    local.get 0
                    local.get 4
                    i32.const 120
                    i32.add
                    call $fn_518
                    local.get 4
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store offset=80 align=8
                    local.get 4
                    i32.const 0
                    i32.store8 offset=96
                    local.get 4
                    i32.const 0
                    i32.store offset=100
                    local.get 4
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store offset=64 align=8
                    i32.const 1
                    local.set 18
                    block  ;; label = @9
                      block  ;; label = @10
                        loop  ;; label = @11
                          local.get 0
                          call $fn_269
                          local.tee 17
                          if  ;; label = @12
                            i32.const 0
                            local.set 5
                            local.get 0
                            call $fn_269
                            local.set 20
                            local.get 17
                            i32.const 0
                            i32.le_s
                            br_if 2 (;@10;)
                            local.get 20
                            i32.const 255
                            i32.and
                            local.tee 8
                            i32.const 3
                            i32.gt_u
                            br_if 2 (;@10;)
                            i32.const 0
                            local.set 13
                            i32.const 0
                            local.set 9
                            local.get 20
                            i32.const 65280
                            i32.and
                            local.tee 21
                            if  ;; label = @13
                              local.get 0
                              call $fn_269
                              local.tee 9
                              i32.const 0
                              i32.lt_s
                              br_if 3 (;@10;)
                            end
                            local.get 0
                            local.get 4
                            i32.const 56
                            i32.add
                            call $fn_1109
                            local.get 4
                            i32.const 36
                            i32.add
                            call $via_font_make_default_1372
                            local.set 15
                            global.get 0
                            i32.const 16
                            i32.sub
                            local.tee 19
                            global.set 0
                            local.get 15
                            block (result f32)  ;; label = @13
                              local.get 0
                              call $fn_269
                              local.tee 12
                              i32.const 0
                              i32.lt_s
                              if  ;; label = @14
                                local.get 12
                                i32.const 16
                                i32.shr_u
                                i32.const 255
                                i32.and
                                f32.convert_i32_u
                                br 1 (;@13;)
                              end
                              local.get 0
                              call $fn_293
                            end
                            f32.store offset=4
                            local.get 12
                            i32.const 1073741824
                            i32.and
                            if  ;; label = @13
                              local.get 15
                              local.get 0
                              call $fn_293
                              f32.store offset=8
                            end
                            local.get 12
                            i32.const 536870912
                            i32.and
                            if  ;; label = @13
                              local.get 15
                              local.get 0
                              call $fn_293
                              f32.store offset=12
                            end
                            block  ;; label = @13
                              local.get 12
                              i32.const 268435456
                              i32.and
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 19
                              i32.const 12
                              i32.add
                              local.set 16
                              global.get 0
                              i32.const 16
                              i32.sub
                              local.tee 7
                              global.set 0
                              local.get 0
                              i32.load8_u offset=97
                              local.set 3
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 0
                                      i32.load
                                      local.tee 10
                                      i32.const 3
                                      i32.and
                                      i32.eqz
                                      local.get 0
                                      i32.load offset=4
                                      local.tee 5
                                      local.get 10
                                      i32.sub
                                      i32.const 3
                                      i32.gt_u
                                      i32.and
                                      local.tee 1
                                      br_if 0 (;@17;)
                                      local.get 3
                                      i32.const 1
                                      i32.and
                                      br_if 0 (;@17;)
                                      local.get 0
                                      i32.const 1
                                      i32.store8 offset=97
                                      local.get 0
                                      local.get 5
                                      i32.store
                                      br 1 (;@16;)
                                    end
                                    local.get 1
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 3
                                    i32.const 1
                                    i32.and
                                    br_if 0 (;@16;)
                                    local.get 10
                                    i32.load
                                    local.set 1
                                    local.get 0
                                    local.get 10
                                    i32.const 4
                                    i32.add
                                    local.tee 10
                                    i32.store
                                    local.get 1
                                    br_if 1 (;@15;)
                                  end
                                  local.get 16
                                  i32.const 0
                                  i32.store
                                  br 1 (;@14;)
                                end
                                local.get 1
                                i32.const 0
                                i32.gt_s
                                if  ;; label = @15
                                  local.get 0
                                  i32.load offset=32
                                  local.get 1
                                  i32.lt_s
                                  if  ;; label = @16
                                    local.get 0
                                    i32.const 1
                                    i32.store8 offset=97
                                    local.get 0
                                    local.get 5
                                    i32.store
                                    local.get 16
                                    i32.const 0
                                    i32.store
                                    br 2 (;@14;)
                                  end
                                  local.get 0
                                  i32.load offset=28
                                  local.get 1
                                  i32.const 2
                                  i32.shl
                                  i32.add
                                  i32.const 4
                                  i32.sub
                                  i32.load
                                  local.tee 1
                                  if  ;; label = @16
                                    local.get 1
                                    i32.const 1
                                    i32.atomic.rmw.add offset=4
                                    drop
                                  end
                                  local.get 16
                                  local.get 1
                                  i32.store
                                  br 1 (;@14;)
                                end
                                block  ;; label = @15
                                  block  ;; label = @16
                                    i32.const 3
                                    local.get 1
                                    i32.sub
                                    i32.const -4
                                    i32.and
                                    local.tee 3
                                    i32.const 0
                                    local.get 1
                                    i32.sub
                                    local.tee 1
                                    i32.lt_u
                                    br_if 0 (;@16;)
                                    local.get 3
                                    local.get 5
                                    local.get 10
                                    i32.sub
                                    i32.gt_u
                                    br_if 0 (;@16;)
                                    local.get 0
                                    local.get 3
                                    local.get 10
                                    i32.add
                                    i32.store
                                    local.get 0
                                    i32.load offset=72
                                    br_if 1 (;@15;)
                                  end
                                  local.get 0
                                  i32.const 1
                                  i32.store8 offset=97
                                  local.get 0
                                  local.get 5
                                  i32.store
                                  local.get 16
                                  i32.const 0
                                  i32.store
                                  br 1 (;@14;)
                                end
                                local.get 16
                                local.get 7
                                i32.const 4
                                i32.add
                                local.get 10
                                local.get 1
                                i32.const 0
                                call $fn_1360
                                local.tee 1
                                local.get 0
                                i32.load offset=76
                                local.get 0
                                i32.load offset=72
                                call_indirect (type 4)
                                local.get 1
                                i32.const 908796
                                i32.store
                                local.get 1
                                i32.load offset=4
                                local.tee 3
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 3
                                i32.const -1
                                i32.atomic.rmw.add
                                i32.const 1
                                i32.ne
                                br_if 0 (;@14;)
                                local.get 3
                                i32.load offset=4
                                local.tee 1
                                if  ;; label = @15
                                  local.get 3
                                  i32.load offset=12
                                  local.get 3
                                  i32.load offset=8
                                  local.get 1
                                  call_indirect (type 2)
                                end
                                local.get 3
                                call $free
                              end
                              local.get 7
                              i32.const 16
                              i32.add
                              global.set 0
                              local.get 15
                              local.get 16
                              call $via_font_set_typeface_1537
                              local.get 19
                              i32.load offset=12
                              local.tee 1
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 1
                              i32.const -1
                              i32.atomic.rmw.add offset=4
                              i32.const 1
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 1
                              local.get 1
                              i32.load
                              i32.load offset=8
                              call_indirect (type 0)
                            end
                            local.get 15
                            local.get 12
                            i32.const 3
                            i32.and
                            i32.store8 offset=18
                            local.get 15
                            local.get 12
                            i32.const 4
                            i32.shr_u
                            i32.const 63
                            i32.and
                            i32.store8 offset=16
                            local.get 15
                            local.get 12
                            i32.const 2
                            i32.shr_u
                            i32.const 3
                            i32.and
                            local.tee 1
                            i32.const 0
                            local.get 1
                            i32.const 3
                            i32.ne
                            select
                            i32.store8 offset=17
                            local.get 0
                            i32.load8_u offset=97
                            drop
                            local.get 19
                            i32.const 16
                            i32.add
                            global.set 0
                            local.get 18
                            local.get 17
                            i64.extend_i32_u
                            local.get 20
                            i32.const 3
                            i32.and
                            i32.const 316432
                            i32.add
                            i32.load8_u
                            i32.const 2
                            i32.shl
                            i64.extend_i32_u
                            i64.mul
                            local.tee 23
                            i64.const 32
                            i64.shr_u
                            i64.eqz
                            i32.and
                            local.set 5
                            local.get 21
                            if  ;; label = @13
                              local.get 17
                              i32.const 2
                              i32.shl
                              local.set 13
                              local.get 17
                              i32.const 1073741824
                              i32.lt_u
                              local.get 5
                              i32.and
                              local.set 5
                            end
                            local.get 9
                            local.get 13
                            i32.add
                            local.tee 7
                            local.get 23
                            i32.wrap_i64
                            local.tee 3
                            local.get 17
                            i32.const 1
                            i32.shl
                            local.tee 19
                            i32.add
                            local.tee 10
                            i32.add
                            local.tee 1
                            local.get 10
                            i32.ge_u
                            local.get 10
                            local.get 19
                            i32.ge_u
                            local.get 5
                            i32.and
                            local.get 7
                            local.get 13
                            i32.ge_u
                            i32.and
                            i32.and
                            local.set 18
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 0
                                i32.load8_u offset=97
                                br_if 0 (;@14;)
                                local.get 18
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 1
                                local.get 0
                                i32.load offset=4
                                local.get 0
                                i32.load
                                i32.sub
                                i32.gt_u
                                br_if 0 (;@14;)
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          local.get 8
                                          i32.const 1
                                          i32.sub
                                          br_table 1 (;@18;) 2 (;@17;) 3 (;@16;) 0 (;@19;)
                                        end
                                        local.get 4
                                        local.get 4
                                        i64.load offset=56 align=4
                                        local.tee 23
                                        i64.store
                                        local.get 4
                                        local.get 23
                                        i64.store offset=136 align=4
                                        local.get 4
                                        i32.const -64
                                        i32.sub
                                        local.get 15
                                        i32.const 0
                                        local.get 17
                                        local.get 9
                                        local.get 4
                                        local.get 4
                                        i32.const 120
                                        i32.add
                                        call $fn_1226
                                        br 3 (;@15;)
                                      end
                                      local.get 4
                                      local.get 4
                                      f32.load offset=60
                                      f32.store offset=140
                                      local.get 4
                                      i32.const 0
                                      i32.store offset=136
                                      local.get 4
                                      local.get 4
                                      i64.load offset=136 align=4
                                      i64.store offset=8
                                      local.get 4
                                      i32.const -64
                                      i32.sub
                                      local.get 15
                                      i32.const 1
                                      local.get 17
                                      local.get 9
                                      local.get 4
                                      i32.const 8
                                      i32.add
                                      local.get 4
                                      i32.const 120
                                      i32.add
                                      call $fn_1226
                                      br 2 (;@15;)
                                    end
                                    local.get 4
                                    i64.const 0
                                    i64.store offset=16
                                    local.get 4
                                    i64.const 0
                                    i64.store offset=136 align=4
                                    local.get 4
                                    i32.const -64
                                    i32.sub
                                    local.get 15
                                    i32.const 2
                                    local.get 17
                                    local.get 9
                                    local.get 4
                                    i32.const 16
                                    i32.add
                                    local.get 4
                                    i32.const 120
                                    i32.add
                                    call $fn_1226
                                    br 1 (;@15;)
                                  end
                                  local.get 4
                                  i64.const 0
                                  i64.store offset=24
                                  local.get 4
                                  i64.const 0
                                  i64.store offset=136 align=4
                                  local.get 4
                                  i32.const -64
                                  i32.sub
                                  local.get 15
                                  i32.const 3
                                  local.get 17
                                  local.get 9
                                  local.get 4
                                  i32.const 24
                                  i32.add
                                  local.get 4
                                  i32.const 120
                                  i32.add
                                  call $fn_1226
                                end
                                local.get 4
                                i32.load offset=104
                                local.tee 1
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 4
                                i32.load offset=108
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 21
                                if  ;; label = @15
                                  local.get 4
                                  i32.load offset=116
                                  i32.eqz
                                  br_if 1 (;@14;)
                                  local.get 4
                                  i32.load offset=112
                                  i32.eqz
                                  br_if 1 (;@14;)
                                end
                                local.get 0
                                local.get 1
                                local.get 19
                                i32.const 1
                                call $fn_751
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 0
                                local.get 4
                                i32.load offset=108
                                local.get 3
                                i32.const 1
                                call $fn_751
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 21
                                i32.eqz
                                if  ;; label = @15
                                  i32.const 1
                                  local.set 5
                                  br 2 (;@13;)
                                end
                                local.get 0
                                local.get 4
                                i32.load offset=116
                                local.get 13
                                i32.const 1
                                call $fn_751
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 0
                                local.get 4
                                i32.load offset=112
                                local.get 9
                                i32.const 1
                                call $fn_751
                                i32.eqz
                                br_if 0 (;@14;)
                                i32.const 0
                                local.set 13
                                local.get 4
                                i32.load offset=116
                                local.set 1
                                loop  ;; label = @15
                                  local.get 1
                                  local.get 13
                                  i32.const 2
                                  i32.shl
                                  i32.add
                                  i32.load
                                  local.get 9
                                  i32.ge_u
                                  br_if 1 (;@14;)
                                  i32.const 1
                                  local.set 5
                                  local.get 17
                                  local.get 13
                                  i32.const 1
                                  i32.add
                                  local.tee 13
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                                br 1 (;@13;)
                              end
                              i32.const 0
                              local.set 5
                              local.get 6
                              i32.const 0
                              i32.store offset=8
                            end
                            block  ;; label = @13
                              local.get 15
                              i32.load
                              local.tee 1
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 1
                              i32.const -1
                              i32.atomic.rmw.add offset=4
                              i32.const 1
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 1
                              local.get 1
                              i32.load
                              i32.load offset=8
                              call_indirect (type 0)
                            end
                            local.get 5
                            br_if 1 (;@11;)
                            br 3 (;@9;)
                          end
                        end
                        local.get 4
                        i32.load offset=92
                        i32.eqz
                        if  ;; label = @11
                          i32.const 0
                          local.set 5
                          br 1 (;@10;)
                        end
                        local.get 4
                        i32.load8_u offset=96
                        i32.const 1
                        i32.eq
                        if  ;; label = @11
                          block  ;; label = @12
                            local.get 4
                            i32.load offset=64
                            local.get 4
                            i32.load offset=100
                            i32.add
                            local.tee 1
                            i32.load8_u offset=32
                            i32.const 3
                            i32.and
                            i32.eqz
                            if  ;; label = @13
                              local.get 4
                              i32.const 36
                              i32.add
                              local.get 1
                              call $fn_1371
                              br 1 (;@12;)
                            end
                            local.get 4
                            i32.const 36
                            i32.add
                            local.get 1
                            call $fn_1535
                          end
                          local.get 4
                          i32.const 76
                          i32.add
                          local.get 4
                          i32.const 36
                          i32.add
                          call $fn_338
                          local.get 4
                          i32.const 0
                          i32.store8 offset=96
                        end
                        local.get 4
                        i32.load offset=64
                        local.tee 5
                        local.get 4
                        i32.load offset=100
                        i32.add
                        local.tee 1
                        local.get 1
                        i32.load offset=32
                        i32.const 4
                        i32.or
                        i32.store offset=32
                        local.get 4
                        i32.const 0
                        i32.store offset=64
                        local.get 5
                        i32.const 1
                        i32.store
                        local.get 5
                        local.get 4
                        v128.load offset=76 align=4
                        v128.store offset=4 align=4
                        loop  ;; label = @11
                          i32.const 928840
                          i32.const 1
                          i32.atomic.rmw.add
                          local.tee 1
                          i32.eqz
                          br_if 0 (;@11;)
                        end
                        local.get 5
                        i64.const 0
                        i64.store offset=24 align=4
                        local.get 5
                        local.get 1
                        i32.store offset=20
                        local.get 4
                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                        v128.store offset=76 align=4
                        local.get 4
                        i32.const 0
                        i32.store offset=92
                        local.get 4
                        i64.const 0
                        i64.store offset=68 align=4
                        local.get 4
                        i32.const 0
                        i32.store offset=100
                      end
                      local.get 6
                      local.get 5
                      i32.store offset=8
                    end
                    local.get 4
                    i32.const -64
                    i32.sub
                    call $fn_1536
                    local.get 4
                    i32.const 144
                    i32.add
                    global.set 0
                    local.get 6
                    i32.load offset=8
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load8_u offset=97
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        i32.const 1
                        i32.store8 offset=97
                        local.get 0
                        local.get 0
                        i32.load offset=4
                        i32.store
                      end
                    end
                    block  ;; label = @9
                      local.get 0
                      i32.load8_u offset=97
                      local.tee 3
                      i32.const 1
                      i32.eq
                      if  ;; label = @10
                        local.get 2
                        i32.load offset=96
                        local.tee 1
                        if  ;; label = @11
                          local.get 22
                          i32.load
                          local.tee 5
                          local.get 1
                          i32.const 2
                          i32.shl
                          i32.add
                          local.set 1
                          loop  ;; label = @12
                            block  ;; label = @13
                              local.get 5
                              i32.load
                              local.tee 7
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 7
                              i32.const -1
                              i32.atomic.rmw.add
                              i32.const 1
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 7
                              call $fn_756
                              call $free_if_nonzero_208
                            end
                            local.get 5
                            i32.const 4
                            i32.add
                            local.tee 5
                            local.get 1
                            i32.lt_u
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 2
                        i32.const 0
                        i32.store offset=96
                        br 1 (;@9;)
                      end
                      local.get 6
                      i32.load offset=8
                      local.set 1
                      local.get 6
                      i32.const 0
                      i32.store offset=8
                      local.get 6
                      local.get 1
                      i32.store offset=60
                      local.get 22
                      local.get 6
                      i32.const 60
                      i32.add
                      call $fn_311
                      drop
                      local.get 6
                      i32.load offset=60
                      local.tee 1
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 1
                      i32.const -1
                      i32.atomic.rmw.add
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 1
                      call $fn_756
                      call $free_if_nonzero_208
                    end
                    block  ;; label = @9
                      local.get 6
                      i32.load offset=8
                      local.tee 1
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 1
                      i32.const -1
                      i32.atomic.rmw.add
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 1
                      call $fn_756
                      call $free_if_nonzero_208
                    end
                    local.get 3
                    br_if 4 (;@4;)
                    local.get 14
                    i32.const 1
                    i32.add
                    local.tee 14
                    local.get 11
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  br 3 (;@4;)
                end
                block  ;; label = @7
                  local.get 1
                  i32.const 1919246691
                  i32.le_s
                  if  ;; label = @8
                    local.get 1
                    i32.const 1886286880
                    i32.eq
                    br_if 1 (;@7;)
                    local.get 1
                    i32.const 1886677024
                    i32.ne
                    br_if 3 (;@5;)
                    local.get 11
                    i32.eqz
                    br_if 4 (;@4;)
                    local.get 0
                    call $fn_269
                    local.tee 7
                    i32.const 0
                    i32.lt_s
                    br_if 3 (;@5;)
                    local.get 7
                    i32.eqz
                    br_if 4 (;@4;)
                    local.get 0
                    i32.load8_u offset=97
                    i32.const 1
                    i32.and
                    br_if 4 (;@4;)
                    i32.const 0
                    local.set 5
                    loop  ;; label = @9
                      local.get 6
                      i32.const 8
                      i32.add
                      local.tee 10
                      local.get 0
                      call $fn_3277
                      local.get 6
                      i32.load8_u offset=16
                      i32.const 1
                      i32.ne
                      br_if 5 (;@4;)
                      global.get 0
                      i32.const 32
                      i32.sub
                      local.tee 8
                      global.set 0
                      block  ;; label = @10
                        local.get 2
                        i32.load offset=16
                        local.tee 1
                        local.get 2
                        i32.load offset=20
                        i32.const 1
                        i32.shr_u
                        i32.lt_s
                        if  ;; label = @11
                          local.get 2
                          i32.load offset=12
                          local.get 1
                          i32.const 3
                          i32.shl
                          i32.add
                          local.set 3
                          local.get 10
                          i32.load
                          local.set 1
                          local.get 10
                          i32.const 0
                          i32.store
                          local.get 3
                          local.get 1
                          i32.store
                          local.get 3
                          local.get 10
                          i32.load16_u offset=4
                          i32.store16 offset=4
                          br 1 (;@10;)
                        end
                        local.get 1
                        i32.const 536870911
                        i32.ge_u
                        if  ;; label = @11
                          call $fn_230
                          local.get 2
                          i32.load offset=16
                          local.set 1
                        end
                        local.get 8
                        i64.const 536870911
                        i64.store offset=24
                        local.get 8
                        i32.const 8
                        i32.store offset=16
                        local.get 8
                        i32.const 8
                        i32.add
                        local.get 8
                        i32.const 16
                        i32.add
                        local.get 1
                        i32.const 1
                        i32.add
                        f64.const 0x1.8p+0 (;=1.5;)
                        call $fn_220
                        local.get 8
                        i32.load offset=8
                        local.get 2
                        i32.load offset=16
                        i32.const 3
                        i32.shl
                        i32.add
                        local.set 3
                        local.get 10
                        i32.load
                        local.set 1
                        local.get 10
                        i32.const 0
                        i32.store
                        local.get 3
                        local.get 1
                        i32.store
                        local.get 3
                        local.get 10
                        i32.load16_u offset=4
                        i32.store16 offset=4
                        local.get 8
                        i64.load offset=8
                        local.set 23
                        block  ;; label = @11
                          local.get 2
                          i32.load offset=16
                          i32.const 3
                          i32.shl
                          local.tee 1
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 1
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 23
                          i32.wrap_i64
                          local.get 2
                          i32.load offset=12
                          local.get 1
                          memory.copy
                        end
                        local.get 2
                        i32.load8_u offset=20
                        i32.const 1
                        i32.and
                        if  ;; label = @11
                          local.get 2
                          i32.load offset=12
                          call $free_if_nonzero_208
                        end
                        local.get 2
                        local.get 23
                        i64.store32 offset=12
                        local.get 2
                        local.get 23
                        i64.const 34
                        i64.shr_u
                        i32.wrap_i64
                        i32.const 1
                        i32.or
                        i32.store offset=20
                      end
                      local.get 2
                      local.get 2
                      i32.load offset=16
                      i32.const 1
                      i32.add
                      i32.store offset=16
                      local.get 8
                      i32.const 32
                      i32.add
                      global.set 0
                      local.get 6
                      i32.load8_u offset=16
                      i32.const 1
                      i32.eq
                      if  ;; label = @10
                        local.get 10
                        call $fn_217
                        drop
                      end
                      local.get 5
                      i32.const 1
                      i32.add
                      local.tee 5
                      local.get 7
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    br 4 (;@4;)
                  end
                  block  ;; label = @8
                    local.get 1
                    i32.const 1919246692
                    i32.ne
                    if  ;; label = @9
                      local.get 1
                      i32.const 1936487783
                      i32.eq
                      br_if 1 (;@8;)
                      local.get 1
                      i32.const 1986359924
                      i32.ne
                      br_if 4 (;@5;)
                      block  ;; label = @10
                        local.get 11
                        i32.const 0
                        i32.ge_s
                        if  ;; label = @11
                          local.get 2
                          i32.load offset=108
                          i32.eqz
                          br_if 1 (;@10;)
                        end
                        local.get 0
                        i32.load8_u offset=97
                        i32.eqz
                        if  ;; label = @11
                          local.get 0
                          i32.const 1
                          i32.store8 offset=97
                          local.get 0
                          local.get 0
                          i32.load offset=4
                          i32.store
                        end
                      end
                      local.get 11
                      i32.eqz
                      br_if 5 (;@4;)
                      local.get 0
                      i32.load8_u offset=97
                      i32.const 1
                      i32.and
                      br_if 5 (;@4;)
                      local.get 2
                      i32.const 104
                      i32.add
                      local.set 21
                      loop  ;; label = @10
                        local.get 6
                        i32.const 8
                        i32.add
                        local.set 12
                        global.get 0
                        i32.const 32
                        i32.sub
                        local.tee 9
                        global.set 0
                        local.get 0
                        i32.load offset=24
                        local.get 0
                        call $fn_269
                        local.set 7
                        local.get 0
                        call $fn_269
                        local.tee 16
                        local.get 0
                        call $fn_269
                        local.tee 5
                        i32.or
                        local.set 3
                        i32.const 1
                        i32.sub
                        local.tee 8
                        i32.const 84
                        i32.gt_u
                        if (result i32)  ;; label = @11
                          i32.const 0
                        else
                          local.get 0
                          call $fn_269
                          local.tee 1
                          local.get 3
                          i32.or
                          local.set 3
                          local.get 1
                          i32.const 0
                          i32.gt_s
                        end
                        local.set 1
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 7
                            i32.const 255
                            i32.and
                            local.tee 10
                            i32.const 2
                            i32.gt_u
                            br_if 0 (;@12;)
                            local.get 3
                            i32.const 0
                            i32.lt_s
                            br_if 0 (;@12;)
                            local.get 10
                            i32.const 2
                            i32.eq
                            br_if 0 (;@12;)
                            local.get 1
                            local.get 0
                            i32.load8_u offset=97
                            i32.or
                            i32.const 1
                            i32.and
                            br_if 0 (;@12;)
                            local.get 9
                            local.get 7
                            i32.const 512
                            i32.and
                            local.tee 3
                            i32.const 9
                            i32.shr_u
                            i32.store8 offset=29
                            local.get 9
                            local.get 7
                            i32.const 256
                            i32.and
                            local.tee 7
                            i32.const 8
                            i32.shr_u
                            i32.store8 offset=28
                            local.get 9
                            local.get 10
                            i32.store offset=16
                            local.get 9
                            local.get 16
                            i32.const 0
                            local.get 16
                            i32.const 0
                            i32.gt_s
                            select
                            local.tee 10
                            i32.store offset=20
                            local.get 9
                            local.get 5
                            i32.const 0
                            local.get 5
                            i32.const 0
                            i32.gt_s
                            select
                            local.tee 1
                            i32.store offset=24
                            local.get 10
                            i32.const 3
                            i32.shl
                            local.tee 20
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 1
                            i32.const 1
                            i32.shl
                            local.tee 22
                            local.get 10
                            i32.const 2
                            i32.shl
                            i32.const 0
                            local.get 3
                            select
                            local.tee 3
                            i32.add
                            local.tee 19
                            local.get 20
                            i32.const 0
                            local.get 7
                            select
                            local.tee 1
                            i32.add
                            local.tee 10
                            local.get 20
                            i32.add
                            local.tee 7
                            i32.const -53
                            i32.gt_u
                            br_if 0 (;@12;)
                            local.get 7
                            local.get 10
                            i32.lt_u
                            br_if 0 (;@12;)
                            local.get 10
                            local.get 19
                            i32.lt_u
                            br_if 0 (;@12;)
                            local.get 16
                            i32.const 536870911
                            i32.gt_s
                            br_if 0 (;@12;)
                            local.get 19
                            local.get 22
                            i32.lt_u
                            br_if 0 (;@12;)
                            local.get 7
                            local.get 0
                            i32.load offset=4
                            local.get 0
                            i32.load
                            i32.sub
                            i32.gt_u
                            br_if 0 (;@12;)
                            local.get 9
                            i64.const 0
                            i64.store offset=8 align=4
                            local.get 9
                            i32.const 8
                            i32.add
                            local.get 9
                            i32.const 16
                            i32.add
                            call $via_vertices_make_3587
                            block  ;; label = @13
                              local.get 9
                              i32.load offset=8
                              local.tee 7
                              i32.eqz
                              if  ;; label = @14
                                local.get 12
                                i32.const 0
                                i32.store
                                br 1 (;@13;)
                              end
                              local.get 0
                              local.get 7
                              i32.load offset=8
                              local.get 20
                              i32.const 1
                              call $fn_751
                              drop
                              block  ;; label = @14
                                local.get 8
                                i32.const 84
                                i32.gt_u
                                br_if 0 (;@14;)
                                local.get 9
                                i32.const 0
                                i32.store offset=4
                                local.get 0
                                local.get 9
                                i32.const 4
                                i32.add
                                call $fn_2461
                                drop
                                local.get 9
                                i32.load offset=4
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 12
                                i32.const 0
                                i32.store
                                br 1 (;@13;)
                              end
                              local.get 0
                              local.get 7
                              i32.load offset=16
                              local.get 1
                              i32.const 1
                              call $fn_751
                              drop
                              local.get 0
                              local.get 7
                              i32.load offset=20
                              local.get 3
                              i32.const 1
                              call $fn_751
                              drop
                              local.get 0
                              local.get 9
                              i32.load offset=12
                              local.tee 13
                              if (result i32)  ;; label = @14
                                local.get 13
                              else
                                local.get 7
                                i32.load offset=12
                              end
                              local.get 22
                              i32.const 1
                              call $fn_751
                              drop
                              local.get 0
                              i32.load8_u offset=97
                              i32.const 1
                              i32.eq
                              if  ;; label = @14
                                local.get 12
                                i32.const 0
                                i32.store
                                br 1 (;@13;)
                              end
                              block  ;; label = @14
                                local.get 5
                                i32.const 0
                                i32.le_s
                                br_if 0 (;@14;)
                                local.get 13
                                i32.eqz
                                if  ;; label = @15
                                  local.get 7
                                  i32.load offset=12
                                  local.set 13
                                end
                                i32.const 0
                                local.set 3
                                loop  ;; label = @15
                                  local.get 13
                                  local.get 3
                                  i32.const 1
                                  i32.shl
                                  i32.add
                                  i32.load16_u
                                  local.get 16
                                  i32.lt_s
                                  if  ;; label = @16
                                    local.get 5
                                    local.get 3
                                    i32.const 1
                                    i32.add
                                    local.tee 3
                                    i32.ne
                                    br_if 1 (;@15;)
                                    br 2 (;@14;)
                                  end
                                end
                                local.get 12
                                i32.const 0
                                i32.store
                                br 1 (;@13;)
                              end
                              local.get 12
                              local.get 9
                              i32.const 8
                              i32.add
                              call $via_vertices_make_2664
                            end
                            local.get 9
                            i32.load offset=12
                            local.set 1
                            local.get 9
                            i32.const 0
                            i32.store offset=12
                            local.get 1
                            if  ;; label = @13
                              local.get 1
                              call $free
                            end
                            block  ;; label = @13
                              local.get 9
                              i32.load offset=8
                              local.tee 1
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 1
                              i32.const -1
                              i32.atomic.rmw.add
                              i32.const 1
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 1
                              call $free
                            end
                            local.get 12
                            i32.load
                            br_if 1 (;@11;)
                          end
                          local.get 0
                          i32.load8_u offset=97
                          i32.eqz
                          if  ;; label = @12
                            local.get 0
                            i32.const 1
                            i32.store8 offset=97
                            local.get 0
                            local.get 0
                            i32.load offset=4
                            i32.store
                          end
                          local.get 12
                          i32.const 0
                          i32.store
                        end
                        local.get 9
                        i32.const 32
                        i32.add
                        global.set 0
                        local.get 6
                        i32.load offset=8
                        i32.eqz
                        if  ;; label = @11
                          local.get 0
                          i32.load8_u offset=97
                          i32.eqz
                          if  ;; label = @12
                            local.get 0
                            i32.const 1
                            i32.store8 offset=97
                            local.get 0
                            local.get 0
                            i32.load offset=4
                            i32.store
                          end
                        end
                        block  ;; label = @11
                          local.get 0
                          i32.load8_u offset=97
                          local.tee 3
                          i32.const 1
                          i32.eq
                          if  ;; label = @12
                            local.get 2
                            i32.load offset=108
                            local.tee 1
                            if  ;; label = @13
                              local.get 21
                              i32.load
                              local.tee 5
                              local.get 1
                              i32.const 2
                              i32.shl
                              i32.add
                              local.set 1
                              loop  ;; label = @14
                                block  ;; label = @15
                                  local.get 5
                                  i32.load
                                  local.tee 7
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 7
                                  i32.const -1
                                  i32.atomic.rmw.add
                                  i32.const 1
                                  i32.ne
                                  br_if 0 (;@15;)
                                  local.get 7
                                  call $free
                                end
                                local.get 5
                                i32.const 4
                                i32.add
                                local.tee 5
                                local.get 1
                                i32.lt_u
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 2
                            i32.const 0
                            i32.store offset=108
                            br 1 (;@11;)
                          end
                          local.get 6
                          i32.load offset=8
                          local.set 1
                          local.get 6
                          i32.const 0
                          i32.store offset=8
                          local.get 6
                          local.get 1
                          i32.store offset=60
                          local.get 21
                          local.get 6
                          i32.const 60
                          i32.add
                          call $fn_311
                          drop
                          local.get 6
                          i32.load offset=60
                          local.tee 1
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 1
                          i32.const -1
                          i32.atomic.rmw.add
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 1
                          call $free
                        end
                        block  ;; label = @11
                          local.get 6
                          i32.load offset=8
                          local.tee 1
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 1
                          i32.const -1
                          i32.atomic.rmw.add
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 1
                          call $free
                        end
                        local.get 3
                        br_if 6 (;@4;)
                        local.get 14
                        i32.const 1
                        i32.add
                        local.tee 14
                        local.get 11
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      br 5 (;@4;)
                    end
                    local.get 0
                    i32.load offset=4
                    local.get 0
                    i32.load
                    i32.sub
                    local.get 11
                    i32.lt_u
                    if  ;; label = @9
                      local.get 0
                      i32.load8_u offset=97
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        i32.const 1
                        i32.store8 offset=97
                        local.get 0
                        local.get 0
                        i32.load offset=4
                        i32.store
                      end
                    end
                    local.get 0
                    i32.load8_u offset=97
                    br_if 4 (;@4;)
                    local.get 6
                    i32.const 8
                    i32.add
                    i32.const 0
                    local.get 11
                    call $fn_395
                    block  ;; label = @9
                      local.get 0
                      local.get 6
                      i32.load offset=8
                      i32.load offset=12
                      local.get 11
                      i32.const 1
                      call $fn_751
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      i32.load offset=24
                      if  ;; label = @10
                        local.get 0
                        i32.load8_u offset=97
                        i32.eqz
                        if  ;; label = @11
                          local.get 0
                          i32.const 1
                          i32.store8 offset=97
                          local.get 0
                          local.get 0
                          i32.load offset=4
                          i32.store
                        end
                      end
                      local.get 0
                      i32.load8_u offset=97
                      br_if 0 (;@9;)
                      local.get 6
                      i32.load offset=8
                      local.set 1
                      local.get 6
                      i32.const 0
                      i32.store offset=8
                      local.get 2
                      i32.load offset=24
                      local.set 3
                      local.get 2
                      local.get 1
                      i32.store offset=24
                      block  ;; label = @10
                        local.get 3
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 3
                        i32.const -1
                        i32.atomic.rmw.add
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 3
                        i32.load offset=4
                        local.tee 1
                        if  ;; label = @11
                          local.get 3
                          i32.load offset=12
                          local.get 3
                          i32.load offset=8
                          local.get 1
                          call_indirect (type 2)
                        end
                        local.get 3
                        call $free
                      end
                    end
                    local.get 6
                    i32.load offset=8
                    local.tee 3
                    i32.eqz
                    br_if 4 (;@4;)
                    local.get 3
                    i32.const -1
                    i32.atomic.rmw.add
                    i32.const 1
                    i32.ne
                    br_if 4 (;@4;)
                    local.get 3
                    i32.load offset=4
                    local.tee 1
                    if  ;; label = @9
                      local.get 3
                      i32.load offset=12
                      local.get 3
                      i32.load offset=8
                      local.get 1
                      call_indirect (type 2)
                    end
                    local.get 3
                    call $free
                    br 4 (;@4;)
                  end
                  block  ;; label = @8
                    local.get 11
                    i32.const 0
                    i32.ge_s
                    if  ;; label = @9
                      local.get 2
                      i32.load offset=132
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    local.get 0
                    i32.load8_u offset=97
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.const 1
                      i32.store8 offset=97
                      local.get 0
                      local.get 0
                      i32.load offset=4
                      i32.store
                    end
                  end
                  local.get 11
                  i32.eqz
                  br_if 3 (;@4;)
                  local.get 0
                  i32.load8_u offset=97
                  i32.const 1
                  i32.and
                  br_if 3 (;@4;)
                  local.get 2
                  i32.const 128
                  i32.add
                  local.set 7
                  loop  ;; label = @8
                    local.get 6
                    i32.const 8
                    i32.add
                    local.set 3
                    block  ;; label = @9
                      local.get 0
                      i32.load offset=64
                      local.tee 1
                      if  ;; label = @10
                        local.get 3
                        local.get 0
                        local.get 0
                        i32.load offset=68
                        local.get 1
                        call_indirect (type 4)
                        br 1 (;@9;)
                      end
                      local.get 3
                      i32.const 0
                      i32.store
                    end
                    local.get 6
                    i32.load offset=8
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load8_u offset=97
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        i32.const 1
                        i32.store8 offset=97
                        local.get 0
                        local.get 0
                        i32.load offset=4
                        i32.store
                      end
                    end
                    block  ;; label = @9
                      local.get 0
                      i32.load8_u offset=97
                      local.tee 3
                      i32.const 1
                      i32.eq
                      if  ;; label = @10
                        local.get 2
                        i32.load offset=132
                        local.tee 1
                        if  ;; label = @11
                          local.get 7
                          i32.load
                          local.tee 5
                          local.get 1
                          i32.const 2
                          i32.shl
                          i32.add
                          local.set 1
                          loop  ;; label = @12
                            block  ;; label = @13
                              local.get 5
                              i32.load
                              local.tee 8
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 8
                              i32.const -1
                              i32.atomic.rmw.add offset=4
                              i32.const 1
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 8
                              local.get 8
                              i32.load
                              i32.load offset=8
                              call_indirect (type 0)
                            end
                            local.get 5
                            i32.const 4
                            i32.add
                            local.tee 5
                            local.get 1
                            i32.lt_u
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 2
                        i32.const 0
                        i32.store offset=132
                        br 1 (;@9;)
                      end
                      local.get 6
                      i32.load offset=8
                      local.set 1
                      local.get 6
                      i32.const 0
                      i32.store offset=8
                      local.get 6
                      local.get 1
                      i32.store offset=60
                      local.get 7
                      local.get 6
                      i32.const 60
                      i32.add
                      call $fn_311
                      drop
                      local.get 6
                      i32.load offset=60
                      local.tee 1
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 1
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 1
                      local.get 1
                      i32.load
                      i32.load offset=8
                      call_indirect (type 0)
                    end
                    block  ;; label = @9
                      local.get 6
                      i32.load offset=8
                      local.tee 1
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 1
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 1
                      local.get 1
                      i32.load
                      i32.load offset=8
                      call_indirect (type 0)
                    end
                    local.get 3
                    br_if 4 (;@4;)
                    local.get 14
                    i32.const 1
                    i32.add
                    local.tee 14
                    local.get 11
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  br 3 (;@4;)
                end
                local.get 11
                i32.const 0
                i32.lt_s
                br_if 1 (;@5;)
                local.get 11
                i32.eqz
                br_if 2 (;@4;)
                local.get 0
                i32.load8_u offset=97
                i32.const 1
                i32.and
                br_if 2 (;@4;)
                i32.const 0
                local.set 5
                loop  ;; label = @7
                  local.get 6
                  i32.const 8
                  i32.add
                  local.tee 3
                  local.get 0
                  call $fn_5148
                  global.get 0
                  i32.const 32
                  i32.sub
                  local.tee 7
                  global.set 0
                  block  ;; label = @8
                    local.get 2
                    i32.load offset=4
                    local.tee 18
                    local.get 2
                    i32.load offset=8
                    i32.const 1
                    i32.shr_u
                    i32.lt_s
                    if  ;; label = @9
                      local.get 2
                      i32.load
                      local.get 18
                      i32.const 52
                      i32.mul
                      i32.add
                      local.get 3
                      call $fn_643
                      drop
                      br 1 (;@8;)
                    end
                    local.get 18
                    i32.const 82595524
                    i32.ge_u
                    if  ;; label = @9
                      call $fn_230
                      local.get 2
                      i32.load offset=4
                      local.set 18
                    end
                    local.get 7
                    i64.const 82595524
                    i64.store offset=24
                    local.get 7
                    i32.const 52
                    i32.store offset=16
                    local.get 7
                    i32.const 8
                    i32.add
                    local.get 7
                    i32.const 16
                    i32.add
                    local.get 18
                    i32.const 1
                    i32.add
                    f64.const 0x1.8p+0 (;=1.5;)
                    call $fn_220
                    local.get 7
                    i32.load offset=8
                    local.get 2
                    i32.load offset=4
                    i32.const 52
                    i32.mul
                    i32.add
                    local.get 3
                    call $fn_643
                    drop
                    local.get 7
                    i64.load offset=8
                    local.set 23
                    block  ;; label = @9
                      local.get 2
                      i32.load offset=4
                      i32.const 52
                      i32.mul
                      local.tee 1
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 1
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 23
                      i32.wrap_i64
                      local.get 2
                      i32.load
                      local.get 1
                      memory.copy
                    end
                    local.get 2
                    i32.load8_u offset=8
                    i32.const 1
                    i32.and
                    if  ;; label = @9
                      local.get 2
                      i32.load
                      call $free_if_nonzero_208
                    end
                    local.get 2
                    local.get 23
                    i64.store32
                    local.get 2
                    local.get 23
                    i64.const 32
                    i64.shr_u
                    i32.wrap_i64
                    i32.const 52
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
                  local.get 7
                  i32.const 32
                  i32.add
                  global.set 0
                  local.get 3
                  call $fn_249
                  drop
                  local.get 0
                  i32.load8_u offset=97
                  br_if 3 (;@4;)
                  local.get 5
                  i32.const 1
                  i32.add
                  local.tee 5
                  local.get 11
                  i32.ne
                  br_if 0 (;@7;)
                end
                br 2 (;@4;)
              end
              local.get 1
              i32.const 1768776039
              i32.ne
              if  ;; label = @6
                local.get 1
                i32.const 1885566066
                i32.ne
                br_if 1 (;@5;)
                local.get 0
                local.get 0
                i32.load offset=92
                local.tee 1
                i32.const 1
                i32.sub
                i32.store offset=92
                local.get 1
                i32.const 1
                i32.le_s
                if  ;; label = @7
                  local.get 0
                  i32.load8_u offset=97
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    i32.const 1
                    i32.store8 offset=97
                    local.get 0
                    local.get 0
                    i32.load offset=4
                    i32.store
                  end
                end
                block  ;; label = @7
                  local.get 11
                  i32.const 0
                  i32.ge_s
                  if  ;; label = @8
                    local.get 2
                    i32.load offset=72
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  local.get 0
                  i32.load8_u offset=97
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    i32.const 1
                    i32.store8 offset=97
                    local.get 0
                    local.get 0
                    i32.load offset=4
                    i32.store
                  end
                end
                block  ;; label = @7
                  local.get 11
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load8_u offset=97
                  i32.const 1
                  i32.and
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const 68
                  i32.add
                  local.set 7
                  loop  ;; label = @8
                    local.get 6
                    i32.const 8
                    i32.add
                    local.get 0
                    call $fn_2114
                    local.get 6
                    i32.load offset=8
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load8_u offset=97
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        i32.const 1
                        i32.store8 offset=97
                        local.get 0
                        local.get 0
                        i32.load offset=4
                        i32.store
                      end
                    end
                    block  ;; label = @9
                      local.get 0
                      i32.load8_u offset=97
                      local.tee 3
                      i32.const 1
                      i32.eq
                      if  ;; label = @10
                        local.get 2
                        i32.load offset=72
                        local.tee 1
                        if  ;; label = @11
                          local.get 7
                          i32.load
                          local.tee 5
                          local.get 1
                          i32.const 2
                          i32.shl
                          i32.add
                          local.set 1
                          loop  ;; label = @12
                            block  ;; label = @13
                              local.get 5
                              i32.load
                              local.tee 8
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 8
                              i32.const -1
                              i32.atomic.rmw.add offset=4
                              i32.const 1
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 8
                              local.get 8
                              i32.load
                              i32.load offset=8
                              call_indirect (type 0)
                            end
                            local.get 5
                            i32.const 4
                            i32.add
                            local.tee 5
                            local.get 1
                            i32.lt_u
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 2
                        i32.const 0
                        i32.store offset=72
                        br 1 (;@9;)
                      end
                      local.get 6
                      i32.load offset=8
                      local.set 1
                      local.get 6
                      i32.const 0
                      i32.store offset=8
                      local.get 6
                      local.get 1
                      i32.store offset=60
                      local.get 7
                      local.get 6
                      i32.const 60
                      i32.add
                      call $fn_311
                      drop
                      local.get 6
                      i32.load offset=60
                      local.tee 1
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 1
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 1
                      local.get 1
                      i32.load
                      i32.load offset=8
                      call_indirect (type 0)
                    end
                    block  ;; label = @9
                      local.get 6
                      i32.load offset=8
                      local.tee 1
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 1
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 1
                      local.get 1
                      i32.load
                      i32.load offset=8
                      call_indirect (type 0)
                    end
                    local.get 3
                    br_if 1 (;@7;)
                    local.get 14
                    i32.const 1
                    i32.add
                    local.tee 14
                    local.get 11
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 0
                local.get 0
                i32.load offset=92
                i32.const 1
                i32.add
                i32.store offset=92
                br 2 (;@4;)
              end
              block  ;; label = @6
                local.get 11
                i32.const 0
                i32.ge_s
                if  ;; label = @7
                  local.get 2
                  i32.load offset=120
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 0
                i32.load8_u offset=97
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  i32.const 1
                  i32.store8 offset=97
                  local.get 0
                  local.get 0
                  i32.load offset=4
                  i32.store
                end
              end
              local.get 11
              i32.eqz
              br_if 1 (;@4;)
              local.get 0
              i32.load8_u offset=97
              i32.const 1
              i32.and
              br_if 1 (;@4;)
              local.get 2
              i32.const 116
              i32.add
              local.set 7
              loop  ;; label = @6
                local.get 6
                i32.const 8
                i32.add
                local.get 0
                call $fn_3275
                local.get 6
                i32.load offset=8
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  i32.load8_u offset=97
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    i32.const 1
                    i32.store8 offset=97
                    local.get 0
                    local.get 0
                    i32.load offset=4
                    i32.store
                  end
                end
                block  ;; label = @7
                  local.get 0
                  i32.load8_u offset=97
                  local.tee 3
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 2
                    i32.load offset=120
                    local.tee 1
                    if  ;; label = @9
                      local.get 7
                      i32.load
                      local.tee 5
                      local.get 1
                      i32.const 2
                      i32.shl
                      i32.add
                      local.set 1
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 5
                          i32.load
                          local.tee 8
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 8
                          i32.const -1
                          i32.atomic.rmw.add offset=4
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 8
                          local.get 8
                          i32.load
                          i32.load offset=8
                          call_indirect (type 0)
                        end
                        local.get 5
                        i32.const 4
                        i32.add
                        local.tee 5
                        local.get 1
                        i32.lt_u
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 2
                    i32.const 0
                    i32.store offset=120
                    br 1 (;@7;)
                  end
                  local.get 6
                  i32.load offset=8
                  local.set 1
                  local.get 6
                  i32.const 0
                  i32.store offset=8
                  local.get 6
                  local.get 1
                  i32.store offset=60
                  local.get 7
                  local.get 6
                  i32.const 60
                  i32.add
                  call $fn_311
                  drop
                  local.get 6
                  i32.load offset=60
                  local.tee 1
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 1
                  local.get 1
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                block  ;; label = @7
                  local.get 6
                  i32.load offset=8
                  local.tee 1
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 1
                  local.get 1
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                local.get 3
                br_if 2 (;@4;)
                local.get 14
                i32.const 1
                i32.add
                local.tee 14
                local.get 11
                i32.ne
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            local.get 0
            i32.load8_u offset=97
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=97
              local.get 0
              local.get 0
              i32.load offset=4
              i32.store
            end
          end
          local.get 6
          i32.const -64
          i32.sub
          global.set 0
          local.get 0
          i32.load8_u offset=97
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.load offset=24
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load8_u offset=97
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.store8 offset=97
          local.get 0
          local.get 0
          i32.load offset=4
          i32.store
        end
      end
      local.get 0
      i32.load8_u offset=97
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      call $via_picture_serialize_1804
      call $free
      i32.const 0
      local.set 2
    end
    local.get 2)
  ;; Function 5810
  (func $fn_5810 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.load offset=24
    i32.load offset=16
    local.set 2
    local.get 1
    i32.const 1919246692
    local.get 1
    i32.load
    i32.load offset=36
    call_indirect (type 2)
    local.get 1
    local.get 2
    local.get 1
    i32.load
    i32.load offset=36
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load offset=24
    local.tee 2
    i32.load offset=12
    local.get 2
    i32.load offset=16
    local.get 1
    i32.load
    i32.load offset=12
    call_indirect (type 4)
    block  ;; label = @1
      local.get 0
      i32.load offset=72
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 1885566066
      local.get 1
      i32.load
      i32.load offset=36
      call_indirect (type 2)
      local.get 1
      local.get 2
      local.get 1
      i32.load
      i32.load offset=36
      call_indirect (type 2)
      local.get 0
      i32.load offset=72
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=68
      local.tee 3
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 3
        i32.load
        local.tee 4
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 5
        local.get 4
        i32.store offset=12
        local.get 5
        i32.const 12
        i32.add
        local.get 1
        call $fn_3567
        block  ;; label = @3
          local.get 5
          i32.load offset=12
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          local.get 4
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 3
        i32.const 4
        i32.add
        local.tee 3
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=84
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 1685217655
      local.get 1
      i32.load
      i32.load offset=36
      call_indirect (type 2)
      local.get 1
      local.get 2
      local.get 1
      i32.load
      i32.load offset=36
      call_indirect (type 2)
      local.get 0
      i32.load offset=84
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=80
      local.tee 2
      local.set 3
      local.get 6
      i32.const 3
      i32.and
      local.tee 4
      if  ;; label = @2
        loop  ;; label = @3
          local.get 1
          local.get 3
          i32.load
          local.get 1
          i32.load
          i32.load offset=44
          call_indirect (type 2)
          local.get 3
          i32.const 4
          i32.add
          local.set 3
          local.get 7
          i32.const 1
          i32.add
          local.tee 7
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 6
      i32.const 1
      i32.sub
      i32.const 1073741823
      i32.and
      i32.const 3
      i32.lt_u
      br_if 0 (;@1;)
      local.get 2
      local.get 6
      i32.const 2
      i32.shl
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 1
        local.get 3
        i32.load
        local.get 1
        i32.load
        i32.load offset=44
        call_indirect (type 2)
        local.get 1
        local.get 3
        i32.load offset=4
        local.get 1
        i32.load
        i32.load offset=44
        call_indirect (type 2)
        local.get 1
        local.get 3
        i32.load offset=8
        local.get 1
        i32.load
        i32.load offset=44
        call_indirect (type 2)
        local.get 1
        local.get 3
        i32.load offset=12
        local.get 1
        i32.load
        i32.load offset=44
        call_indirect (type 2)
        local.get 3
        i32.const 16
        i32.add
        local.tee 3
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 1
    i32.const 0
    call $via_picture_serialize_5811
    local.get 1
    i32.const 1701799456
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 2)
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5811
  ;; Direct call path from pencil_picture_serialize
  (func $via_picture_serialize_5811 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    block  ;; label = @1
      local.get 2
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 4
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 1
        i32.const 1886286880
        local.get 1
        i32.load
        i32.load offset=36
        call_indirect (type 2)
        local.get 1
        local.get 4
        local.get 1
        i32.load
        i32.load offset=36
        call_indirect (type 2)
        local.get 0
        i32.load offset=4
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 6
        local.set 5
        local.get 4
        i32.const 3
        i32.and
        local.tee 7
        if  ;; label = @3
          loop  ;; label = @4
            local.get 1
            local.get 5
            local.get 1
            i32.load
            i32.load offset=116
            call_indirect (type 2)
            local.get 5
            i32.const 52
            i32.add
            local.set 5
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 4
        i32.const 1
        i32.sub
        i32.const 1073741823
        i32.and
        i32.const 3
        i32.lt_u
        br_if 0 (;@2;)
        local.get 6
        local.get 4
        i32.const 52
        i32.mul
        i32.add
        local.set 3
        loop  ;; label = @3
          local.get 1
          local.get 5
          local.get 1
          i32.load
          i32.load offset=116
          call_indirect (type 2)
          local.get 1
          local.get 5
          i32.const 52
          i32.add
          local.get 1
          i32.load
          i32.load offset=116
          call_indirect (type 2)
          local.get 1
          local.get 5
          i32.const 104
          i32.add
          local.get 1
          i32.load
          i32.load offset=116
          call_indirect (type 2)
          local.get 1
          local.get 5
          i32.const 156
          i32.add
          local.get 1
          i32.load
          i32.load offset=116
          call_indirect (type 2)
          local.get 5
          i32.const 208
          i32.add
          local.tee 5
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=16
      local.tee 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.const 1886677024
      local.get 1
      i32.load
      i32.load offset=36
      call_indirect (type 2)
      local.get 1
      local.get 3
      local.get 1
      i32.load
      i32.load offset=36
      call_indirect (type 2)
      local.get 1
      local.get 3
      local.get 1
      i32.load
      i32.load offset=28
      call_indirect (type 2)
      local.get 0
      i32.load offset=16
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.tee 6
      local.set 5
      local.get 4
      i32.const 3
      i32.and
      local.tee 7
      if  ;; label = @2
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 1
          local.get 5
          local.get 1
          i32.load
          i32.load offset=100
          call_indirect (type 2)
          local.get 5
          i32.const 8
          i32.add
          local.set 5
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.const 1
      i32.sub
      i32.const 536870911
      i32.and
      i32.const 3
      i32.lt_u
      br_if 0 (;@1;)
      local.get 6
      local.get 4
      i32.const 3
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 1
        local.get 5
        local.get 1
        i32.load
        i32.load offset=100
        call_indirect (type 2)
        local.get 1
        local.get 5
        i32.const 8
        i32.add
        local.get 1
        i32.load
        i32.load offset=100
        call_indirect (type 2)
        local.get 1
        local.get 5
        i32.const 16
        i32.add
        local.get 1
        i32.load
        i32.load offset=100
        call_indirect (type 2)
        local.get 1
        local.get 5
        i32.const 24
        i32.add
        local.get 1
        i32.load
        i32.load offset=100
        call_indirect (type 2)
        local.get 5
        i32.const 32
        i32.add
        local.tee 5
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=96
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 1651273570
      local.get 1
      i32.load
      i32.load offset=36
      call_indirect (type 2)
      local.get 1
      local.get 3
      local.get 1
      i32.load
      i32.load offset=36
      call_indirect (type 2)
      local.get 0
      i32.load offset=96
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=92
      local.tee 5
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      local.set 10
      loop  ;; label = @2
        local.get 1
        local.get 5
        i32.load
        local.tee 3
        i32.const 4
        i32.add
        local.get 1
        i32.load
        i32.load offset=88
        call_indirect (type 2)
        local.get 3
        i32.const 32
        i32.add
        local.set 3
        loop  ;; label = @3
          local.get 1
          local.get 3
          i32.load offset=20
          local.get 1
          i32.load
          i32.load offset=28
          call_indirect (type 2)
          i32.const 0
          local.set 4
          local.get 1
          local.get 3
          i32.load offset=32
          local.tee 6
          i32.const 3
          i32.and
          local.tee 7
          local.get 6
          i32.const 8
          i32.and
          if  ;; label = @4
            local.get 3
            local.get 3
            i32.load offset=20
            local.tee 4
            i32.const 1
            i32.shl
            i32.const 3
            i32.add
            i32.const -4
            i32.and
            i32.add
            local.get 4
            local.get 7
            i32.const 316432
            i32.add
            i32.load8_u
            i32.mul
            i32.const 2
            i32.shl
            i32.add
            i32.load offset=36
            local.set 4
          end
          i32.const 256
          i32.const 0
          local.get 4
          select
          i32.or
          local.get 1
          i32.load
          i32.load offset=28
          call_indirect (type 2)
          local.get 4
          if  ;; label = @4
            local.get 1
            local.get 4
            local.get 1
            i32.load
            i32.load offset=28
            call_indirect (type 2)
          end
          local.get 1
          local.get 3
          i32.const 24
          i32.add
          local.get 1
          i32.load
          i32.load offset=64
          call_indirect (type 2)
          local.get 1
          local.get 3
          i32.load8_u offset=18
          local.get 3
          i32.load8_u offset=17
          i32.const 2
          i32.shl
          local.get 3
          i32.load8_u offset=16
          i32.const 4
          i32.shl
          i32.or
          i32.or
          local.tee 6
          local.get 3
          f32.load offset=4
          local.tee 17
          i32.trunc_sat_f32_s
          local.tee 7
          i32.const 16
          i32.shl
          i32.or
          i32.const -2147483648
          i32.or
          local.get 6
          local.get 17
          local.get 7
          f32.convert_i32_s
          f32.eq
          select
          local.get 6
          local.get 7
          i32.const 256
          i32.lt_u
          select
          local.tee 6
          i32.const 1073741824
          i32.or
          local.get 6
          local.get 3
          f32.load offset=8
          f32.const 0x1p+0 (;=1;)
          f32.ne
          select
          local.tee 6
          i32.const 536870912
          i32.or
          local.get 6
          local.get 3
          f32.load offset=12
          f32.const 0x0p+0 (;=0;)
          f32.ne
          select
          local.tee 6
          i32.const 268435456
          i32.or
          local.get 6
          local.get 3
          i32.load
          select
          local.tee 6
          local.get 1
          i32.load
          i32.load offset=28
          call_indirect (type 2)
          local.get 6
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 1
            local.get 3
            f32.load offset=4
            local.get 1
            i32.load
            i32.load offset=20
            call_indirect (type 20)
          end
          local.get 6
          i32.const 1073741824
          i32.and
          if  ;; label = @4
            local.get 1
            local.get 3
            f32.load offset=8
            local.get 1
            i32.load
            i32.load offset=20
            call_indirect (type 20)
          end
          local.get 6
          i32.const 536870912
          i32.and
          if  ;; label = @4
            local.get 1
            local.get 3
            f32.load offset=12
            local.get 1
            i32.load
            i32.load offset=20
            call_indirect (type 20)
          end
          local.get 6
          i32.const 268435456
          i32.and
          if  ;; label = @4
            local.get 1
            local.get 3
            i32.load
            local.get 1
            i32.load
            i32.load offset=112
            call_indirect (type 2)
          end
          local.get 1
          local.get 3
          i32.const 36
          i32.add
          local.tee 6
          local.get 3
          i32.load offset=20
          i32.const 1
          i32.shl
          local.get 1
          i32.load
          i32.load offset=12
          call_indirect (type 4)
          local.get 1
          local.get 6
          local.get 3
          i32.load offset=20
          local.tee 7
          i32.const 1
          i32.shl
          i32.const 3
          i32.add
          i32.const -4
          i32.and
          i32.add
          local.get 7
          local.get 3
          i32.load offset=32
          i32.const 3
          i32.and
          i32.const 316432
          i32.add
          i32.load8_u
          i32.mul
          i32.const 2
          i32.shl
          local.get 1
          i32.load
          i32.load offset=12
          call_indirect (type 4)
          local.get 4
          if  ;; label = @4
            local.get 3
            i32.load offset=20
            local.set 4
            i32.const 0
            local.set 7
            local.get 1
            local.get 3
            i32.load offset=32
            local.tee 8
            i32.const 8
            i32.and
            if (result i32)  ;; label = @5
              local.get 6
              local.get 4
              i32.const 1
              i32.shl
              i32.const 3
              i32.add
              i32.const -4
              i32.and
              i32.add
              local.get 4
              local.get 8
              i32.const 3
              i32.and
              i32.const 316432
              i32.add
              i32.load8_u
              i32.mul
              i32.const 2
              i32.shl
              i32.add
              i32.const 4
              i32.add
            else
              i32.const 0
            end
            local.get 4
            i32.const 2
            i32.shl
            local.get 1
            i32.load
            i32.load offset=12
            call_indirect (type 4)
            i32.const 0
            local.set 4
            local.get 3
            i32.load offset=32
            local.tee 8
            i32.const 8
            i32.and
            if  ;; label = @5
              local.get 6
              local.get 3
              i32.load offset=20
              local.tee 4
              i32.const 1
              i32.shl
              i32.const 3
              i32.add
              i32.const -4
              i32.and
              i32.add
              local.get 4
              local.get 8
              i32.const 3
              i32.and
              i32.const 316432
              i32.add
              i32.load8_u
              i32.mul
              i32.const 2
              i32.shl
              i32.add
              local.tee 8
              local.get 4
              i32.const 2
              i32.shl
              i32.add
              i32.const 4
              i32.add
              local.set 7
              local.get 8
              i32.load
              local.set 4
            end
            local.get 1
            local.get 7
            local.get 4
            local.get 1
            i32.load
            i32.load offset=12
            call_indirect (type 4)
          end
          local.get 3
          i32.load offset=32
          local.tee 4
          i32.const 4
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 3
            i32.load offset=20
            local.tee 7
            i32.const 1
            i32.shl
            i32.const 3
            i32.add
            i32.const -4
            i32.and
            local.set 8
            block (result i32)  ;; label = @5
              local.get 4
              i32.const 8
              i32.and
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 6
                local.get 7
                local.get 4
                i32.const 3
                i32.and
                i32.const 316432
                i32.add
                i32.load8_u
                i32.mul
                i32.const 2
                i32.shl
                br 1 (;@5;)
              end
              local.get 7
              i32.const 2
              i32.shl
              local.tee 11
              local.get 6
              local.get 8
              i32.add
              local.get 7
              local.get 4
              i32.const 3
              i32.and
              i32.const 316432
              i32.add
              i32.load8_u
              local.tee 4
              i32.mul
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.tee 6
              i32.add
              i32.const 4
              i32.add
              i32.const 0
              local.get 6
              select
              local.set 6
              local.get 4
              local.get 11
              i32.mul
            end
            local.set 4
            local.get 3
            local.get 4
            local.get 8
            i32.add
            local.get 6
            i32.add
            i32.const 39
            i32.add
            i32.const -4
            i32.and
            i32.add
            local.set 3
            br 1 (;@3;)
          end
        end
        local.get 1
        i32.const 0
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 2)
        local.get 5
        i32.const 4
        i32.add
        local.tee 5
        local.get 10
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 2
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=132
      local.set 2
      local.get 1
      i32.const 1936487783
      local.get 1
      i32.load
      i32.load offset=36
      call_indirect (type 2)
      local.get 1
      local.get 2
      local.get 1
      i32.load
      i32.load offset=36
      call_indirect (type 2)
      block  ;; label = @2
        local.get 0
        i32.load offset=132
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=128
        local.tee 4
        local.set 5
        local.get 2
        i32.const 3
        i32.and
        local.tee 6
        if  ;; label = @3
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 5
            i32.load
            local.tee 7
            local.get 1
            local.get 7
            i32.load
            i32.load offset=20
            call_indirect (type 2)
            local.get 5
            i32.const 4
            i32.add
            local.set 5
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 2
        i32.const 1
        i32.sub
        i32.const 1073741823
        i32.and
        i32.const 3
        i32.lt_u
        br_if 0 (;@2;)
        local.get 4
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.set 2
        loop  ;; label = @3
          local.get 5
          i32.load
          local.tee 3
          local.get 1
          local.get 3
          i32.load
          i32.load offset=20
          call_indirect (type 2)
          local.get 5
          i32.load offset=4
          local.tee 3
          local.get 1
          local.get 3
          i32.load
          i32.load offset=20
          call_indirect (type 2)
          local.get 5
          i32.load offset=8
          local.tee 3
          local.get 1
          local.get 3
          i32.load
          i32.load offset=20
          call_indirect (type 2)
          local.get 5
          i32.load offset=12
          local.tee 3
          local.get 1
          local.get 3
          i32.load
          i32.load offset=20
          call_indirect (type 2)
          local.get 5
          i32.const 16
          i32.add
          local.tee 5
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=108
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 1986359924
        local.get 1
        i32.load
        i32.load offset=36
        call_indirect (type 2)
        local.get 1
        local.get 2
        local.get 1
        i32.load
        i32.load offset=36
        call_indirect (type 2)
        local.get 0
        i32.load offset=108
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=104
        local.tee 5
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.set 14
        loop  ;; label = @3
          local.get 9
          local.get 5
          i32.load
          i32.store offset=12
          i32.const 0
          local.set 6
          local.get 9
          i32.load offset=12
          local.tee 7
          i32.load offset=40
          local.tee 4
          i32.const 536870912
          i32.lt_u
          local.get 7
          i32.load offset=44
          local.tee 3
          i32.const 0
          i32.ge_s
          i32.and
          local.set 2
          local.get 7
          i32.load offset=20
          local.set 10
          local.get 7
          i32.load offset=16
          local.set 11
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 7
              i32.load offset=48
              local.tee 12
              i32.const 2
              i32.ne
              if (result i32)  ;; label = @6
                local.get 3
                i32.const 1
                i32.shl
              else
                local.get 3
                i32.eqz
                if  ;; label = @7
                  local.get 4
                  local.tee 3
                  i32.const 65536
                  i32.gt_s
                  br_if 2 (;@5;)
                end
                local.get 3
                i32.const 3
                i32.lt_s
                br_if 1 (;@5;)
                local.get 2
                local.get 3
                i32.const 2
                i32.sub
                i64.extend_i32_u
                i64.const 6
                i64.mul
                local.tee 18
                i64.const 32
                i64.shr_u
                i64.eqz
                i32.and
                local.set 2
                local.get 18
                i32.wrap_i64
              end
              local.set 7
              local.get 7
              local.get 4
              i32.const 2
              i32.shl
              i32.const 0
              local.get 10
              select
              local.tee 8
              i32.add
              local.tee 15
              local.get 4
              i32.const 3
              i32.shl
              local.tee 3
              i32.const 0
              local.get 11
              select
              local.tee 13
              i32.add
              local.tee 4
              local.get 3
              i32.add
              local.tee 16
              i32.const -53
              i32.gt_u
              br_if 0 (;@5;)
              local.get 3
              local.get 16
              i32.gt_u
              br_if 0 (;@5;)
              local.get 4
              local.get 13
              i32.lt_u
              br_if 0 (;@5;)
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              i32.const 0
              local.set 4
              i32.const 0
              local.set 2
              i32.const 0
              local.get 8
              local.get 15
              i32.gt_u
              br_if 1 (;@4;)
              drop
              local.get 3
              local.set 6
              local.get 8
              local.set 4
              local.get 7
              local.set 2
              local.get 13
              br 1 (;@4;)
            end
            i32.const 0
            local.set 4
            i32.const 0
            local.set 2
            i32.const 0
          end
          local.set 3
          local.get 1
          local.get 12
          i32.const 256
          i32.or
          local.get 12
          local.get 11
          select
          local.tee 7
          i32.const 512
          i32.or
          local.get 7
          local.get 10
          select
          local.get 1
          i32.load
          i32.load offset=36
          call_indirect (type 2)
          local.get 1
          local.get 9
          i32.load offset=12
          i32.load offset=40
          local.get 1
          i32.load
          i32.load offset=28
          call_indirect (type 2)
          local.get 1
          local.get 9
          i32.load offset=12
          i32.load offset=44
          local.get 1
          i32.load
          i32.load offset=28
          call_indirect (type 2)
          local.get 1
          local.get 9
          i32.load offset=12
          i32.load offset=8
          local.get 6
          local.get 1
          i32.load
          i32.load offset=12
          call_indirect (type 4)
          local.get 1
          local.get 9
          i32.load offset=12
          i32.load offset=16
          local.get 3
          local.get 1
          i32.load
          i32.load offset=12
          call_indirect (type 4)
          local.get 1
          local.get 9
          i32.load offset=12
          i32.load offset=20
          local.get 4
          local.get 1
          i32.load
          i32.load offset=12
          call_indirect (type 4)
          local.get 1
          local.get 9
          i32.load offset=12
          i32.load offset=12
          local.get 2
          local.get 1
          i32.load
          i32.load offset=12
          call_indirect (type 4)
          local.get 5
          i32.const 4
          i32.add
          local.tee 5
          local.get 14
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=120
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 1768776039
      local.get 1
      i32.load
      i32.load offset=36
      call_indirect (type 2)
      local.get 1
      local.get 2
      local.get 1
      i32.load
      i32.load offset=36
      call_indirect (type 2)
      local.get 0
      i32.load offset=120
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=116
      local.tee 0
      local.set 5
      local.get 2
      i32.const 3
      i32.and
      local.tee 4
      if  ;; label = @2
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 1
          local.get 5
          i32.load
          local.get 1
          i32.load
          i32.load offset=108
          call_indirect (type 2)
          local.get 5
          i32.const 4
          i32.add
          local.set 5
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.const 1
      i32.sub
      i32.const 1073741823
      i32.and
      i32.const 3
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      local.set 0
      loop  ;; label = @2
        local.get 1
        local.get 5
        i32.load
        local.get 1
        i32.load
        i32.load offset=108
        call_indirect (type 2)
        local.get 1
        local.get 5
        i32.load offset=4
        local.get 1
        i32.load
        i32.load offset=108
        call_indirect (type 2)
        local.get 1
        local.get 5
        i32.load offset=8
        local.get 1
        i32.load
        i32.load offset=108
        call_indirect (type 2)
        local.get 1
        local.get 5
        i32.load offset=12
        local.get 1
        i32.load
        i32.load offset=108
        call_indirect (type 2)
        local.get 5
        i32.const 16
        i32.add
        local.tee 5
        local.get 0
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 9
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5812
  ;; Public source: SkPathData::asOval() const | src/core/SkPathData.cpp | match: exact
  (func $fn_5812 (type 2) (param i32 i32)
    (local v128 i32)
    local.get 1
    i32.load8_u offset=90
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      v128.load offset=60 align=4
      local.set 2
      local.get 1
      i32.load8_u offset=92
      local.set 3
      local.get 0
      local.get 1
      i32.load8_u offset=91
      i32.store8 offset=17
      local.get 0
      local.get 3
      i32.store8 offset=16
      local.get 0
      local.get 2
      v128.store align=4
      local.get 0
      i32.const 1
      i32.store8 offset=20
      return
    end
    local.get 0
    i32.const 0
    i32.store8
    local.get 0
    i32.const 0
    i32.store8 offset=20)
  ;; Function 5813
  ;; Direct call path from pencil_picture_serialize
  (func $via_picture_serialize_5813 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 0
    i64.const 4294967296
    i64.store offset=16 align=4
    local.get 0
    i64.const 1
    i64.store offset=8 align=4
    local.get 0
    i64.const 0
    i64.store align=4
    local.get 0
    i32.const 28
    i32.add
    i32.const 0
    call $fn_524
    drop
    local.get 0
    i32.const 36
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
    local.get 1
    i32.load offset=2780
    local.set 7
    local.get 1
    i32.load offset=2784
    local.set 3
    local.get 0
    i64.const 0
    i64.store offset=68 align=4
    local.get 6
    i64.const 1073741823
    i64.store offset=24
    local.get 6
    i32.const 4
    i32.store offset=16
    local.get 6
    i32.const 8
    i32.add
    local.get 6
    i32.const 16
    i32.add
    local.get 3
    f64.const 0x1p+0 (;=1;)
    call $fn_220
    local.get 6
    i32.load offset=12
    local.set 5
    local.get 0
    local.get 6
    i32.load offset=8
    i32.store offset=68
    local.get 0
    local.get 3
    i32.store offset=72
    local.get 0
    local.get 5
    i32.const 1
    i32.shr_u
    i32.const 1
    i32.or
    i32.store offset=76
    local.get 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 4
        i32.const 2
        i32.shl
        local.tee 5
        local.get 0
        i32.load offset=68
        i32.add
        local.get 5
        local.get 7
        i32.add
        i32.load
        local.tee 5
        if  ;; label = @3
          local.get 5
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          local.get 0
          i32.load offset=72
          local.set 3
        end
        local.get 5
        i32.store
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 3
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 1
    i32.load offset=2792
    local.set 7
    local.get 1
    i32.load offset=2796
    local.set 3
    local.get 0
    i64.const 0
    i64.store offset=80 align=4
    local.get 6
    i64.const 1073741823
    i64.store offset=24
    local.get 6
    i32.const 4
    i32.store offset=16
    local.get 6
    i32.const 8
    i32.add
    local.get 6
    i32.const 16
    i32.add
    local.get 3
    f64.const 0x1p+0 (;=1;)
    call $fn_220
    local.get 6
    i32.load offset=12
    local.set 4
    local.get 0
    local.get 6
    i32.load offset=8
    i32.store offset=80
    local.get 0
    local.get 3
    i32.store offset=84
    local.get 0
    local.get 4
    i32.const 1
    i32.shr_u
    i32.const 1
    i32.or
    i32.store offset=88
    local.get 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      i32.const 0
      local.set 4
      loop  ;; label = @2
        local.get 4
        i32.const 2
        i32.shl
        local.tee 5
        local.get 0
        i32.load offset=80
        i32.add
        local.get 5
        local.get 7
        i32.add
        i32.load
        local.tee 5
        if  ;; label = @3
          local.get 5
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          local.get 0
          i32.load offset=84
          local.set 3
        end
        local.get 5
        i32.store
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 3
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 1
    i32.load offset=2804
    local.set 7
    local.get 1
    i32.load offset=2808
    local.set 3
    local.get 0
    i64.const 0
    i64.store offset=92 align=4
    local.get 6
    i64.const 1073741823
    i64.store offset=24
    local.get 6
    i32.const 4
    i32.store offset=16
    local.get 6
    i32.const 8
    i32.add
    local.get 6
    i32.const 16
    i32.add
    local.get 3
    f64.const 0x1p+0 (;=1;)
    call $fn_220
    local.get 6
    i32.load offset=12
    local.set 4
    local.get 0
    local.get 6
    i32.load offset=8
    i32.store offset=92
    local.get 0
    local.get 3
    i32.store offset=96
    local.get 0
    local.get 4
    i32.const 1
    i32.shr_u
    i32.const 1
    i32.or
    i32.store offset=100
    local.get 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      i32.const 0
      local.set 4
      loop  ;; label = @2
        local.get 4
        i32.const 2
        i32.shl
        local.tee 5
        local.get 0
        i32.load offset=92
        i32.add
        local.get 5
        local.get 7
        i32.add
        i32.load
        local.tee 5
        if  ;; label = @3
          local.get 5
          i32.const 1
          i32.atomic.rmw.add
          drop
          local.get 0
          i32.load offset=96
          local.set 3
        end
        local.get 5
        i32.store
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 3
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 1
    i32.load offset=2816
    local.set 7
    local.get 1
    i32.load offset=2820
    local.set 3
    local.get 0
    i64.const 0
    i64.store offset=104 align=4
    local.get 6
    i64.const 1073741823
    i64.store offset=24
    local.get 6
    i32.const 4
    i32.store offset=16
    local.get 6
    i32.const 8
    i32.add
    local.get 6
    i32.const 16
    i32.add
    local.get 3
    f64.const 0x1p+0 (;=1;)
    call $fn_220
    local.get 6
    i32.load offset=12
    local.set 4
    local.get 0
    local.get 6
    i32.load offset=8
    i32.store offset=104
    local.get 0
    local.get 3
    i32.store offset=108
    local.get 0
    local.get 4
    i32.const 1
    i32.shr_u
    i32.const 1
    i32.or
    i32.store offset=112
    local.get 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      i32.const 0
      local.set 4
      loop  ;; label = @2
        local.get 4
        i32.const 2
        i32.shl
        local.tee 5
        local.get 0
        i32.load offset=104
        i32.add
        local.get 5
        local.get 7
        i32.add
        i32.load
        local.tee 5
        if  ;; label = @3
          local.get 5
          i32.const 1
          i32.atomic.rmw.add
          drop
          local.get 0
          i32.load offset=108
          local.set 3
        end
        local.get 5
        i32.store
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 3
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 1
    i32.load offset=2768
    local.set 7
    local.get 1
    i32.load offset=2772
    local.set 3
    local.get 0
    i64.const 0
    i64.store offset=116 align=4
    local.get 6
    i64.const 1073741823
    i64.store offset=24
    local.get 6
    i32.const 4
    i32.store offset=16
    local.get 6
    i32.const 8
    i32.add
    local.get 6
    i32.const 16
    i32.add
    local.get 3
    f64.const 0x1p+0 (;=1;)
    call $fn_220
    local.get 6
    i32.load offset=12
    local.set 4
    local.get 0
    local.get 6
    i32.load offset=8
    i32.store offset=116
    local.get 0
    local.get 3
    i32.store offset=120
    local.get 0
    local.get 4
    i32.const 1
    i32.shr_u
    i32.const 1
    i32.or
    i32.store offset=124
    local.get 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      i32.const 0
      local.set 4
      loop  ;; label = @2
        local.get 4
        i32.const 2
        i32.shl
        local.tee 5
        local.get 0
        i32.load offset=116
        i32.add
        local.get 5
        local.get 7
        i32.add
        i32.load
        local.tee 5
        if  ;; label = @3
          local.get 5
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          local.get 0
          i32.load offset=120
          local.set 3
        end
        local.get 5
        i32.store
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 3
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 1
    i32.load offset=2828
    local.set 7
    local.get 1
    i32.load offset=2832
    local.set 3
    local.get 0
    i64.const 0
    i64.store offset=128 align=4
    local.get 6
    i64.const 1073741823
    i64.store offset=24
    local.get 6
    i32.const 4
    i32.store offset=16
    local.get 6
    i32.const 8
    i32.add
    local.get 6
    i32.const 16
    i32.add
    local.get 3
    f64.const 0x1p+0 (;=1;)
    call $fn_220
    local.get 6
    i32.load offset=12
    local.set 4
    local.get 0
    local.get 6
    i32.load offset=8
    i32.store offset=128
    local.get 0
    local.get 3
    i32.store offset=132
    local.get 0
    local.get 4
    i32.const 1
    i32.shr_u
    i32.const 1
    i32.or
    i32.store offset=136
    local.get 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      i32.const 0
      local.set 4
      loop  ;; label = @2
        local.get 4
        i32.const 2
        i32.shl
        local.tee 5
        local.get 0
        i32.load offset=128
        i32.add
        local.get 5
        local.get 7
        i32.add
        i32.load
        local.tee 5
        if  ;; label = @3
          local.get 5
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          local.get 0
          i32.load offset=132
          local.set 3
        end
        local.get 5
        i32.store
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 3
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 0
    i32.store offset=148
    local.get 0
    i64.const 0
    i64.store offset=140 align=4
    local.get 0
    local.get 2
    i64.load align=4
    i64.store offset=152 align=4
    local.get 0
    local.get 2
    v128.load offset=8 align=4
    v128.store offset=160 align=4
    local.get 0
    local.get 2
    i32.load offset=24
    i32.store offset=176
    block  ;; label = @1
      local.get 1
      i32.load offset=2760
      i32.eqz
      if  ;; label = @2
        local.get 6
        i32.const 16
        i32.add
        call $fn_717
        br 1 (;@1;)
      end
      local.get 6
      i32.const 16
      i32.add
      local.get 1
      i32.const 2748
      i32.add
      call $via_picture_serialize_2656
    end
    local.get 6
    i32.load offset=16
    local.set 3
    local.get 6
    i32.const 0
    i32.store offset=16
    local.get 0
    i32.load offset=24
    local.set 2
    local.get 0
    local.get 3
    i32.store offset=24
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 2
        i32.load offset=4
        local.tee 3
        if  ;; label = @3
          local.get 2
          i32.load offset=12
          local.get 2
          i32.load offset=8
          local.get 3
          call_indirect (type 2)
        end
        local.get 2
        call $free
      end
      local.get 6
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
      i32.load offset=4
      local.tee 3
      if  ;; label = @2
        local.get 2
        i32.load offset=12
        local.get 2
        i32.load offset=8
        local.get 3
        call_indirect (type 2)
      end
      local.get 2
      call $free
    end
    i32.const 0
    local.set 4
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.const 2724
      i32.add
      local.tee 7
      local.get 0
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        local.get 0
        i32.load
        local.tee 3
        local.get 2
        i32.const 52
        i32.mul
        i32.add
        local.set 2
        loop  ;; label = @3
          local.get 3
          call $fn_249
          i32.const 52
          i32.add
          local.tee 3
          local.get 2
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      i32.const 0
      local.set 3
      local.get 0
      i32.const 0
      i32.store offset=4
      local.get 7
      i32.load offset=4
      local.tee 2
      local.get 0
      i32.load offset=8
      i32.const 1
      i32.shr_u
      i32.gt_s
      if  ;; label = @2
        local.get 2
        i32.const 82595525
        i32.ge_u
        if  ;; label = @3
          call $fn_230
          local.get 0
          i32.load offset=4
          local.set 4
        end
        local.get 5
        i64.const 82595524
        i64.store offset=24
        local.get 5
        i32.const 52
        i32.store offset=16
        local.get 5
        i32.const 8
        i32.add
        local.get 5
        i32.const 16
        i32.add
        local.get 2
        local.get 4
        i32.add
        f64.const 0x1p+0 (;=1;)
        call $fn_220
        local.get 5
        i32.load offset=12
        local.set 8
        local.get 5
        i32.load offset=8
        local.set 2
        block  ;; label = @3
          local.get 0
          i32.load offset=4
          i32.const 52
          i32.mul
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.eqz
          br_if 0 (;@3;)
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
        if  ;; label = @3
          local.get 0
          i32.load
          call $free_if_nonzero_208
        end
        local.get 0
        local.get 2
        i32.store
        local.get 0
        local.get 8
        i32.const 52
        i32.div_u
        i32.const 1
        i32.shl
        i32.const 1
        i32.or
        i32.store offset=8
        local.get 7
        i32.load offset=4
        local.set 2
      end
      local.get 0
      local.get 2
      i32.store offset=4
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 7
      i32.load
      local.set 2
      loop  ;; label = @2
        local.get 3
        i32.const 52
        i32.mul
        local.tee 4
        local.get 0
        i32.load
        i32.add
        local.get 2
        local.get 4
        i32.add
        call $fn_286
        drop
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 0
        i32.load offset=4
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0
    local.get 1
    i32.load offset=2736
    local.set 3
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load offset=16
    local.tee 5
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 4
      local.get 5
      i32.const 3
      i32.shl
      i32.add
      local.set 5
      loop  ;; label = @2
        local.get 4
        call $fn_217
        i32.const 8
        i32.add
        local.tee 4
        local.get 5
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    i32.const 0
    local.set 4
    local.get 0
    i32.const 0
    i32.store offset=16
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        local.get 0
        i32.load offset=20
        i32.const 1
        i32.shr_u
        i32.gt_s
        if  ;; label = @3
          local.get 3
          i32.const 536870912
          i32.ge_u
          if  ;; label = @4
            call $fn_230
            local.get 0
            i32.load offset=16
            local.set 4
          end
          local.get 2
          i64.const 536870911
          i64.store offset=24
          local.get 2
          i32.const 8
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
          local.set 7
          local.get 2
          i32.load offset=8
          local.set 4
          block  ;; label = @4
            local.get 0
            i32.load offset=16
            i32.const 3
            i32.shl
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            local.get 0
            i32.load offset=12
            local.get 5
            memory.copy
          end
          local.get 0
          i32.load8_u offset=20
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 0
            i32.load offset=12
            call $free_if_nonzero_208
          end
          local.get 0
          local.get 4
          i32.store offset=12
          local.get 0
          local.get 7
          i32.const 2
          i32.shr_u
          i32.const 1
          i32.or
          i32.store offset=20
          local.get 0
          local.get 3
          i32.store offset=16
          br 1 (;@2;)
        end
        local.get 0
        local.get 3
        i32.store offset=16
        local.get 3
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
      end
      i32.const 0
      local.set 4
      loop  ;; label = @2
        local.get 0
        i32.load offset=12
        local.get 4
        i32.const 3
        i32.shl
        i32.add
        i32.const 0
        call $fn_524
        drop
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 0
        i32.load offset=16
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=2740
      local.tee 2
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        i32.const 0
        local.set 4
        loop  ;; label = @3
          local.get 1
          i32.load offset=2744
          local.get 4
          i32.const 4
          i32.shl
          i32.add
          local.tee 3
          i32.load
          if  ;; label = @4
            local.get 3
            i32.load offset=12
            local.tee 2
            i32.const 0
            i32.le_s
            br_if 3 (;@1;)
            local.get 2
            local.get 0
            i32.load offset=16
            i32.gt_s
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=12
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            i32.const 8
            i32.sub
            local.get 3
            i32.const 4
            i32.add
            call $fn_731
            local.get 1
            i32.load offset=2740
            local.set 2
          end
          local.get 4
          i32.const 1
          i32.add
          local.tee 4
          local.get 2
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 6
      i32.const 32
      i32.add
      global.set 0
      local.get 0
      return
    end
    unreachable)
  ;; Function 5814
  ;; Public source: SkBinaryWriteBuffer::writeColor4f(SkRGBA4f<(SkAlphaType)3> const&) | src/core/SkWriteBuffer.cpp | match: exact
  ;; Initial table slot: 1236, 1243
  (func $fn_5814 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 0
    i32.load offset=48
    local.tee 3
    i32.const 16
    i32.add
    local.tee 2
    local.get 0
    i32.load offset=44
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 36
      i32.add
      local.get 2
      call $fn_247
    end
    local.get 0
    local.get 2
    i32.store offset=48
    local.get 0
    i32.load offset=40
    local.get 3
    i32.add
    local.get 1
    v128.load align=1
    v128.store align=1)
  ;; Function 5815
  (func $fn_5815 (type 6) (param i32 i32 i32 i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 f32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
    global.get 0
    i32.const 208
    i32.sub
    local.tee 13
    global.set 0
    block  ;; label = @1
      local.get 1
      local.get 1
      i32.const 16
      i32.add
      call $fn_5873
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      f32.load offset=16
      local.tee 10
      f32.const 0x0p+0 (;=0;)
      f32.eq
      local.set 14
      local.get 1
      f32.load offset=20
      local.tee 11
      f32.const 0x0p+0 (;=0;)
      f32.eq
      local.set 18
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 1
          f32.load offset=24
          local.tee 8
          f32.const 0x0p+0 (;=0;)
          f32.ne
          br_if 0 (;@3;)
          local.get 1
          f32.load offset=28
          f32.const 0x0p+0 (;=0;)
          f32.ne
          br_if 0 (;@3;)
          local.get 14
          local.get 18
          i32.and
          br 1 (;@2;)
        end
        i32.const 0
      end
      local.set 15
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 1
          f32.load offset=32
          local.tee 9
          local.get 8
          f32.ne
          br_if 0 (;@3;)
          local.get 1
          f32.load offset=28
          local.tee 4
          local.get 1
          f32.load offset=36
          f32.ne
          br_if 0 (;@3;)
          local.get 8
          local.get 10
          f32.eq
          local.get 4
          local.get 11
          f32.eq
          i32.and
          br 1 (;@2;)
        end
        i32.const 0
      end
      local.set 16
      block  ;; label = @2
        local.get 9
        local.get 1
        f32.load offset=40
        local.tee 12
        f32.eq
        if  ;; label = @3
          local.get 1
          f32.load offset=44
          local.get 1
          f32.load offset=36
          f32.eq
          br_if 1 (;@2;)
        end
        i32.const 0
        local.set 16
      end
      block (result i32)  ;; label = @2
        i32.const 0
        local.get 10
        local.get 12
        f32.ne
        br_if 0 (;@2;)
        drop
        i32.const 0
        local.get 11
        local.get 1
        f32.load offset=28
        f32.ne
        br_if 0 (;@2;)
        drop
        i32.const 0
        local.get 8
        local.get 9
        f32.ne
        br_if 0 (;@2;)
        drop
        local.get 1
        f32.load offset=44
        local.get 1
        f32.load offset=36
        f32.eq
      end
      local.set 19
      local.get 1
      i32.load offset=48
      local.tee 20
      i32.const 5
      i32.gt_u
      br_if 0 (;@1;)
      local.get 1
      f32.load offset=36
      f32.const 0x0p+0 (;=0;)
      f32.eq
      local.tee 21
      local.get 9
      f32.const 0x0p+0 (;=0;)
      f32.eq
      local.tee 22
      local.get 12
      f32.const 0x0p+0 (;=0;)
      f32.eq
      local.tee 23
      local.get 1
      f32.load offset=44
      f32.const 0x0p+0 (;=0;)
      f32.eq
      local.tee 24
      i32.and
      i32.and
      i32.and
      local.get 15
      i32.and
      local.set 15
      local.get 23
      local.get 24
      i32.or
      local.get 21
      local.get 22
      i32.or
      i32.and
      local.get 8
      f32.const 0x0p+0 (;=0;)
      f32.eq
      local.get 1
      f32.load offset=28
      f32.const 0x0p+0 (;=0;)
      f32.eq
      i32.or
      i32.and
      local.get 14
      local.get 18
      i32.or
      i32.and
      local.set 14
      local.get 1
      f32.load offset=12
      local.set 4
      local.get 1
      f32.load offset=4
      local.set 6
      local.get 1
      f32.load offset=8
      local.set 5
      local.get 1
      f32.load
      local.set 7
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 20
                    i32.const 1
                    i32.sub
                    br_table 1 (;@7;) 2 (;@6;) 3 (;@5;) 4 (;@4;) 5 (;@3;) 0 (;@8;)
                  end
                  local.get 5
                  local.get 7
                  f32.gt
                  i32.const -1
                  i32.xor
                  local.get 4
                  local.get 6
                  f32.gt
                  i32.const -1
                  i32.xor
                  i32.or
                  local.get 15
                  i32.and
                  local.get 16
                  i32.and
                  local.get 14
                  i32.and
                  br_if 5 (;@2;)
                  br 6 (;@1;)
                end
                local.get 5
                local.get 7
                f32.gt
                local.get 4
                local.get 6
                f32.gt
                i32.and
                local.get 15
                i32.and
                local.get 16
                i32.and
                local.get 14
                i32.and
                br_if 4 (;@2;)
                br 5 (;@1;)
              end
              local.get 5
              local.get 7
              f32.gt
              i32.const -1
              i32.xor
              local.get 4
              local.get 6
              f32.gt
              i32.const -1
              i32.xor
              i32.or
              local.get 15
              i32.or
              local.get 16
              i32.const -1
              i32.xor
              i32.or
              local.get 14
              i32.or
              i32.const 1
              i32.and
              br_if 4 (;@1;)
              local.get 10
              local.get 5
              f64.promote_f32
              local.get 7
              f64.promote_f32
              f64.sub
              f64.const 0x1p-1 (;=0.5;)
              f64.mul
              f32.demote_f64
              local.tee 5
              f32.ne
              br_if 4 (;@1;)
              local.get 11
              local.get 4
              f64.promote_f32
              local.get 6
              f64.promote_f32
              f64.sub
              f64.const 0x1p-1 (;=0.5;)
              f64.mul
              f32.demote_f64
              local.tee 4
              f32.ne
              br_if 4 (;@1;)
              local.get 5
              local.get 8
              f32.ne
              br_if 4 (;@1;)
              local.get 1
              f32.load offset=28
              local.get 4
              f32.ne
              br_if 4 (;@1;)
              local.get 5
              local.get 9
              f32.ne
              br_if 4 (;@1;)
              local.get 1
              f32.load offset=36
              local.get 4
              f32.ne
              br_if 4 (;@1;)
              local.get 5
              local.get 12
              f32.ne
              br_if 4 (;@1;)
              local.get 1
              f32.load offset=44
              local.get 4
              f32.eq
              br_if 3 (;@2;)
              br 4 (;@1;)
            end
            local.get 5
            local.get 7
            f32.gt
            i32.const -1
            i32.xor
            local.get 4
            local.get 6
            f32.gt
            i32.const -1
            i32.xor
            i32.or
            local.get 15
            i32.or
            local.get 16
            i32.const -1
            i32.xor
            i32.or
            local.get 14
            i32.or
            i32.const 1
            i32.and
            i32.eqz
            br_if 2 (;@2;)
            br 3 (;@1;)
          end
          local.get 19
          local.get 5
          local.get 7
          f32.gt
          i32.eqz
          local.get 4
          local.get 6
          f32.gt
          i32.eqz
          i32.or
          local.get 15
          i32.or
          local.get 16
          i32.or
          local.get 14
          i32.or
          i32.eqz
          i32.and
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 5
        local.get 7
        f32.gt
        i32.eqz
        local.get 4
        local.get 6
        f32.gt
        i32.eqz
        i32.or
        local.get 15
        i32.or
        local.get 16
        i32.or
        local.get 14
        i32.or
        local.get 19
        i32.or
        br_if 1 (;@1;)
      end
      i32.const 1
      local.set 17
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 17
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 13
        local.get 13
        i32.const 48
        i32.add
        local.get 1
        local.get 2
        local.get 3
        call $fn_2136
        local.tee 1
        i64.load
        local.tee 25
        i64.store offset=40
        local.get 13
        local.get 1
        i64.load offset=8
        local.tee 26
        i64.store offset=32
        local.get 13
        local.get 1
        i64.load offset=16
        local.tee 27
        i64.store offset=24
        local.get 13
        local.get 25
        i64.store offset=16
        local.get 13
        local.get 26
        i64.store offset=8
        local.get 13
        local.get 27
        i64.store
        local.get 0
        local.get 13
        i32.const 16
        i32.add
        local.get 13
        i32.const 8
        i32.add
        local.get 13
        call $fn_3576
        local.get 0
        i32.load
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const 2
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        local.get 2
        i32.atomic.store8 offset=88
        local.get 0
        local.get 2
        i32.store8 offset=92
        local.get 0
        i32.const 2
        i32.store8 offset=90
        local.get 0
        local.get 3
        i32.store8 offset=91
      end
      local.get 13
      i32.const 208
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 5816
  ;; Public source: SkWriter32::writeString(char const*, unsigned long) | src/core/SkWriter32.cpp | match: close
  (func $fn_5816 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.const 126303
    local.get 1
    select
    local.set 6
    local.get 2
    i32.const 0
    local.get 1
    select
    local.tee 1
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 6
      call $fn_218
      local.set 1
    end
    local.get 1
    i32.const 5
    i32.add
    block  ;; label = @1
      local.get 1
      i32.const 8
      i32.add
      local.tee 8
      i32.const -4
      i32.and
      local.tee 9
      local.get 0
      i32.load offset=12
      local.tee 10
      i32.add
      local.tee 4
      local.get 0
      i32.load offset=8
      local.tee 3
      i32.le_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      i32.const 0
      local.set 2
      local.get 0
      i32.const 0
      i32.store offset=4
      local.get 0
      local.get 4
      local.get 3
      i32.const 1
      i32.shr_u
      local.get 3
      i32.add
      local.tee 3
      local.get 3
      local.get 4
      i32.lt_u
      select
      i32.const 4096
      i32.add
      local.tee 3
      i32.store offset=8
      local.get 0
      i32.load offset=16
      local.tee 11
      i32.eq
      local.set 5
      local.get 3
      if  ;; label = @2
        local.get 0
        i32.load
        local.get 0
        i32.const 0
        i32.store
        local.get 3
        call $fn_588
        local.set 2
      end
      local.get 0
      i32.load
      local.set 3
      local.get 0
      local.get 2
      i32.store
      local.get 3
      if  ;; label = @2
        local.get 3
        call $free_if_nonzero_208
        local.get 0
        i32.load
        local.set 2
      end
      local.get 0
      local.get 2
      i32.store offset=4
      local.get 11
      i32.const 0
      i32.ne
      local.get 5
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=16
      local.get 3
      memory.copy
    end
    local.get 0
    local.get 4
    i32.store offset=12
    local.get 0
    i32.load offset=4
    local.get 10
    i32.add
    local.set 0
    local.get 9
    i32.ne
    if  ;; label = @1
      local.get 0
      local.get 8
      i32.const -4
      i32.and
      i32.add
      i32.const 4
      i32.sub
      i32.const 0
      i32.store
    end
    local.get 0
    local.get 1
    i32.store
    local.get 0
    i32.const 4
    i32.add
    local.set 0
    local.get 1
    if  ;; label = @1
      local.get 0
      local.get 6
      local.get 1
      memory.copy
    end
    local.get 0
    local.get 1
    i32.add
    i32.const 0
    i32.store8)
  ;; Function 5817
  ;; Initial table slot: 1214, 1215
  (func $fn_5817 (type 54) (param i32 f32 f32) (result f32)
    local.get 2)
  ;; Function 5818
  (func $fn_5818 (type 63) (param f32) (result i32)
    block  ;; label = @1
      i32.const 1853400
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853400
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1853400
      i32.const 257
      i32.store16 align=1
    end
    block  ;; label = @1
      i32.const 1853404
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853404
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1853404
      i32.const 257
      i32.store16 align=1
    end
    block  ;; label = @1
      i32.const 1853408
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853408
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1853408
      i32.const 257
      i32.store16 align=1
    end
    i32.const 915084
    i32.const 915028
    i32.const 915056
    local.get 0
    f32.const 0x1p+0 (;=1;)
    f32.eq
    select
    local.get 0
    f32.const 0x0p+0 (;=0;)
    f32.eq
    select)
  ;; Function 5819
  (func $fn_5819 (type 6) (param i32 i32 i32 i32)
    (local i32 f32 i64 i64 i64 v128)
    global.get 0
    i32.const 208
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 1
      f32.load
      local.tee 5
      local.get 5
      f32.sub
      local.get 1
      f32.load offset=4
      f32.mul
      local.get 1
      f32.load offset=8
      f32.mul
      local.get 1
      f32.load offset=12
      f32.mul
      local.tee 5
      local.get 5
      f32.ne
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 4
      local.get 4
      i32.const 120
      i32.add
      local.get 1
      local.get 2
      local.get 3
      call $fn_2157
      local.tee 1
      i64.load
      local.tee 6
      i64.store offset=112
      local.get 4
      local.get 1
      i64.load offset=8
      local.tee 7
      i64.store offset=104
      local.get 4
      local.get 1
      i64.load offset=16
      local.tee 8
      i64.store offset=96
      local.get 1
      v128.load offset=24 align=4
      local.set 9
      local.get 4
      i32.const 1
      i32.store8 offset=88
      local.get 4
      local.get 9
      v128.store offset=72 align=8
      local.get 1
      i32.load8_u offset=48
      local.set 1
      local.get 4
      local.get 4
      i32.load offset=88
      i32.store offset=32
      local.get 4
      i32.const 1
      i32.store8 offset=68
      local.get 4
      local.get 1
      i32.store offset=64
      local.get 4
      local.get 6
      i64.store offset=56
      local.get 4
      local.get 7
      i64.store offset=48
      local.get 4
      local.get 8
      i64.store offset=40
      local.get 4
      local.get 4
      v128.load offset=72 align=8
      v128.store offset=16 align=8
      local.get 4
      local.get 4
      i64.load offset=64 align=4
      i64.store offset=8
      local.get 0
      local.get 4
      i32.const 56
      i32.add
      local.get 4
      i32.const 48
      i32.add
      local.get 4
      i32.const 40
      i32.add
      local.get 4
      i32.const 16
      i32.add
      local.get 4
      i32.const 8
      i32.add
      call $fn_2122
    end
    local.get 4
    i32.const 208
    i32.add
    global.set 0)
  ;; Function 5820
  ;; Public source: SkDescriptor::addEntry(unsigned int, unsigned long, void const*) | src/core/SkDescriptor.cpp | match: exact
  (func $fn_5820 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    local.get 0
    i32.load offset=4
    local.tee 5
    i32.add
    local.tee 4
    local.get 2
    i32.store offset=4
    local.get 4
    local.get 1
    i32.store
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 8
      i32.add
      local.get 3
      local.get 2
      memory.copy
    end
    local.get 0
    local.get 2
    local.get 5
    i32.add
    i32.const 8
    i32.add
    i32.store offset=4
    local.get 0
    local.get 0
    i32.load offset=8
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 4
    i32.const 8
    i32.add)
  ;; Function 5821
  (func $fn_5821 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.load
        local.tee 4
        if  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.load offset=44
            local.tee 8
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i64.load offset=20 align=4
            local.tee 10
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            local.tee 5
            i32.const 2
            i32.lt_s
            local.get 10
            i32.wrap_i64
            local.tee 6
            i32.const 1
            i32.le_s
            i32.and
            br_if 0 (;@4;)
            local.get 8
            i32.load offset=20
            i32.const 1
            local.get 6
            i32.const 1
            i32.shr_s
            local.tee 6
            local.get 6
            i32.const 1
            i32.le_s
            select
            i32.ne
            br_if 0 (;@4;)
            local.get 8
            i32.load offset=24
            i32.const 1
            local.get 5
            i32.const 1
            i32.shr_s
            local.tee 5
            local.get 5
            i32.const 1
            i32.le_s
            select
            i32.ne
            br_if 0 (;@4;)
            i32.const 1
            local.set 3
            local.get 4
            i32.load offset=48
            local.tee 5
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=16
            local.set 6
            local.get 1
            i32.load offset=12
            local.set 9
            i32.const 0
            local.set 4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 8
                local.get 4
                i32.const 40
                i32.mul
                i32.add
                local.tee 3
                i32.load offset=12
                local.get 9
                i32.ne
                br_if 0 (;@6;)
                local.get 3
                i32.load offset=16
                local.get 6
                i32.ne
                br_if 0 (;@6;)
                i32.const 1
                local.set 3
                local.get 5
                local.get 4
                i32.const 1
                i32.add
                local.tee 4
                i32.ne
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
            end
            i32.const 0
            local.set 3
          end
          local.get 3
          i32.eqz
          br_if 1 (;@2;)
          local.get 2
          i32.load
          local.set 3
        end
        local.get 2
        i32.const 0
        i32.store
        local.get 7
        local.get 3
        i32.store offset=12
        local.get 0
        local.get 1
        local.get 7
        i32.const 12
        i32.add
        local.get 1
        i32.load
        i32.load offset=120
        call_indirect (type 4)
        local.get 7
        i32.load offset=12
        local.tee 2
        if  ;; label = @3
          local.get 2
          i32.const 0
          call $via_image_make_copy_with_default_mipmaps_287
        end
        local.get 0
        i32.load
        br_if 1 (;@1;)
      end
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
      local.get 0
      local.get 1
      i32.store
    end
    local.get 7
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5822
  (func $fn_5822 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i64.const 0
    i64.store offset=32
    local.get 2
    i32.const 40
    i32.add
    local.tee 7
    local.tee 4
    i64.const 0
    i64.store offset=4 align=4
    local.get 4
    i32.const 0
    i32.store
    local.get 4
    i64.const 0
    i64.store offset=12 align=4
    local.get 2
    i64.const 0
    i64.store offset=64 align=4
    local.get 2
    i32.const 72
    i32.add
    local.tee 4
    i64.const 0
    i64.store offset=4 align=4
    local.get 4
    i32.const 0
    i32.store
    local.get 4
    i64.const 0
    i64.store offset=12 align=4
    local.get 1
    local.get 2
    i32.const 32
    i32.add
    local.get 1
    i32.load
    i32.load offset=40
    call_indirect (type 3)
    local.set 3
    local.get 4
    call $fn_211
    drop
    block  ;; label = @1
      local.get 3
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
        local.get 0
        local.get 1
        i32.store
        br 1 (;@1;)
      end
      local.get 1
      i32.const 8
      i32.add
      local.tee 4
      local.get 4
      i32.load offset=4
      local.tee 3
      i32.const 30
      i32.ge_u
      if  ;; label = @2
        unreachable
      end
      local.get 1
      i64.load32_s offset=20
      local.get 3
      i32.const 2
      i32.shl
      i32.const 129996
      i32.add
      i64.load32_s
      i64.mul
      local.tee 10
      i32.wrap_i64
      i32.const 0
      local.get 10
      i64.const 2147483648
      i64.lt_u
      select
      local.tee 8
      call $fn_857
      local.tee 3
      i32.const -1
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 1
      local.get 1
      i32.load
      i32.load offset=80
      call_indirect (type 1)
      local.set 9
      local.get 2
      i32.const 28
      i32.add
      i32.const 0
      local.get 3
      call $fn_395
      local.get 2
      i32.const 0
      i32.store offset=4
      local.get 2
      i32.const 8
      i32.add
      local.tee 3
      local.get 4
      local.get 2
      i32.const 4
      i32.add
      call $fn_1343
      local.get 1
      i64.load32_s offset=20
      local.set 10
      local.get 2
      i32.load offset=28
      i32.load offset=12
      local.set 6
      local.get 4
      i32.load offset=4
      local.tee 5
      i32.const 30
      i32.ge_u
      if  ;; label = @2
        unreachable
      end
      local.get 5
      i32.const 2
      i32.shl
      i32.const 129996
      i32.add
      i32.load
      local.set 5
      local.get 2
      local.get 6
      i32.store offset=64
      local.get 2
      local.get 10
      local.get 5
      i64.extend_i32_s
      i64.mul
      local.tee 10
      i32.wrap_i64
      i32.const 0
      local.get 10
      i64.const 2147483648
      i64.lt_u
      select
      i32.store offset=68
      local.get 3
      i32.load
      local.tee 5
      if  ;; label = @2
        local.get 5
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 2
      i32.const 72
      i32.add
      local.tee 6
      local.get 5
      i32.store
      local.get 6
      local.get 3
      i64.load offset=4 align=4
      i64.store offset=4 align=4
      local.get 2
      local.get 2
      i64.load offset=20 align=4
      i64.store offset=84 align=4
      local.get 2
      local.get 2
      i64.load offset=64
      i64.store offset=32
      local.get 7
      local.get 6
      call $fn_390
      local.get 2
      local.get 2
      i64.load offset=84 align=4
      i64.store offset=52 align=4
      local.get 6
      call $fn_211
      drop
      local.get 3
      call $fn_211
      drop
      block  ;; label = @2
        local.get 2
        i32.load offset=4
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        call $free
      end
      block  ;; label = @2
        local.get 1
        local.get 9
        local.get 7
        local.get 2
        i32.load offset=32
        local.get 2
        i32.load offset=36
        i32.const 0
        i32.const 0
        i32.const 1
        local.get 1
        i32.load
        i32.load offset=48
        call_indirect (type 15)
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 2
        local.get 2
        i32.load offset=28
        i32.store
        local.get 2
        i32.const 0
        i32.store offset=28
        local.get 0
        local.get 4
        local.get 2
        local.get 8
        call $fn_3581
        local.get 2
        i32.load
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
        i32.load offset=4
        local.tee 1
        if  ;; label = @3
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
      i32.load offset=28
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
    local.get 7
    call $fn_211
    drop
    local.get 2
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 5823
  ;; Public source: SkImage::peekPixels(SkPixmap*) const | src/image/SkImage.cpp | match: exact
  (func $fn_5823 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i64.const 0
    i64.store offset=4 align=4
    local.get 2
    i32.const 12
    i32.add
    local.tee 3
    i64.const 0
    i64.store offset=4 align=4
    local.get 3
    i32.const 0
    i32.store
    local.get 3
    i64.const 0
    i64.store offset=12 align=4
    local.get 0
    local.get 1
    local.get 2
    i32.const 4
    i32.add
    local.get 1
    select
    local.get 0
    i32.load
    i32.load offset=40
    call_indirect (type 3)
    local.get 3
    call $fn_211
    drop
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 5824
  (func $fn_5824 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 0
    i32.store offset=12
    local.get 0
    i32.const 1
    i32.sub
    i32.const 2
    i32.le_u
    if  ;; label = @1
      local.get 1
      i32.load offset=4
      local.set 0
      local.get 1
      i32.load
      local.set 1
      loop  ;; label = @2
        local.get 2
        local.get 1
        i32.const 1
        i32.shl
        i32.const 6
        i32.add
        i32.const -8
        i32.and
        local.get 0
        i32.const 3
        i32.add
        i32.const 2
        i32.shr_u
        i32.mul
        i32.add
        local.set 2
        i32.const 1
        local.get 0
        i32.const 2
        i32.div_s
        local.tee 0
        local.get 0
        i32.const 1
        i32.le_s
        select
        local.set 0
        i32.const 1
        local.get 1
        i32.const 2
        i32.div_s
        local.tee 1
        local.get 1
        i32.const 1
        i32.le_s
        select
        local.set 1
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 5825
  (func $fn_5825 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 1
    i32.const 1
    i32.atomic.rmw.add offset=4
    drop
    local.get 5
    local.get 1
    i32.store offset=24
    local.get 5
    i32.const 28
    i32.add
    local.get 5
    i32.const 24
    i32.add
    i32.const 0
    i32.const 0
    local.get 3
    local.get 4
    call $fn_2659
    block  ;; label = @1
      local.get 5
      i32.load offset=24
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      local.get 3
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 0
      local.get 5
      i32.load offset=28
      if (result i32)  ;; label = @2
        local.get 1
        i32.load offset=12
        local.tee 0
        i32.const 29
        i32.gt_u
        br_if 1 (;@1;)
        block  ;; label = @3
          i32.const 1
          local.get 0
          i32.shl
          i32.const 1064304637
          i32.and
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=4
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.const 16
          i32.add
          local.set 1
          local.get 0
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 1
          local.get 0
          i32.store
          local.get 5
          local.get 5
          i32.load offset=28
          i32.store offset=12
          local.get 5
          i32.const 0
          i32.store offset=28
          local.get 5
          i32.const 20
          i32.add
          i32.const 6
          local.get 1
          local.get 5
          i32.const 12
          i32.add
          call $via_shader_make_blend_1495
          local.get 5
          i32.load offset=20
          local.set 1
          local.get 5
          i32.const 0
          i32.store offset=20
          local.get 5
          i32.load offset=28
          local.set 0
          local.get 5
          local.get 1
          i32.store offset=28
          block  ;; label = @4
            local.get 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 0
              local.get 0
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 5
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
          block  ;; label = @4
            local.get 5
            i32.load offset=12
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
          local.get 5
          i32.load offset=16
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
        local.get 5
        i32.load offset=28
      else
        i32.const 0
      end
      i32.store
      local.get 5
      i32.const 32
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 5826
  ;; Initial table slot: 1205, 3718
  (func $fn_5826 (type 6) (param i32 i32 i32 i32)
    local.get 2
    i32.eqz
    if  ;; label = @1
      call $fn_1811
      local.set 2
    end
    local.get 0
    local.get 2
    local.get 2
    i32.load
    i32.load offset=12
    call_indirect (type 1)
    local.get 3
    i32.const 0
    call $fn_5213)
  ;; Function 5827
  (func $fn_5827 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 1
    i32.const 12
    i32.add
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load
        local.tee 3
        i32.load offset=32
        local.get 1
        i64.load offset=24 align=4
        local.tee 7
        i32.wrap_i64
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=36
        local.get 7
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        call $fn_1111
        local.set 6
        local.get 1
        i32.load
        local.tee 3
        br_if 0 (;@2;)
        i32.const 0
        local.set 3
        br 1 (;@1;)
      end
      local.get 3
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 4
    local.get 3
    i32.store offset=12
    local.get 0
    local.get 5
    local.get 6
    local.get 4
    i32.const 12
    i32.add
    call $fn_1806
    local.set 0
    block  ;; label = @1
      local.get 4
      i32.load offset=12
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      local.get 3
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    i32.const 914856
    i32.store
    local.get 0
    i32.const 56
    i32.add
    local.get 1
    call $fn_320
    drop
    local.get 2
    i32.load
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 0
      call $fn_468
    end
    local.get 0
    local.get 1
    i32.store offset=88
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 5828
  ;; Initial table slot: 1183, 3140
  (func $fn_5828 (type 36) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 9
    i32.const 0
    local.get 8
    call_indirect (type 2))
  ;; Function 5829
  ;; Initial table slot: 1188
  (func $fn_5829 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i64.load offset=20 align=4
    local.set 8
    local.get 3
    i32.const 28
    i32.add
    local.tee 4
    local.get 0
    i32.const 8
    i32.add
    i32.const 4
    call $fn_824
    local.get 4
    i32.load
    local.set 6
    local.get 4
    i32.const 0
    i32.store
    local.get 3
    i32.const 8
    i32.add
    local.tee 5
    local.get 6
    i32.store
    local.get 5
    local.get 4
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 5
    local.get 8
    i64.store offset=12 align=4
    local.get 4
    call $fn_211
    drop
    local.get 3
    i32.const 0
    i32.store offset=4
    local.get 4
    local.get 5
    local.get 3
    i32.const 4
    i32.add
    call $fn_1343
    block  ;; label = @1
      local.get 3
      i32.load offset=4
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      call $free
    end
    local.get 5
    call $fn_211
    drop
    local.get 3
    i32.load offset=32
    local.tee 5
    i32.const 30
    i32.ge_u
    if  ;; label = @1
      unreachable
    end
    block  ;; label = @1
      local.get 2
      local.get 3
      i32.const 28
      i32.add
      local.get 3
      i64.load32_s offset=40
      local.get 5
      i32.const 2
      i32.shl
      i32.const 129996
      i32.add
      i64.load32_s
      i64.mul
      local.tee 8
      i32.wrap_i64
      i32.const 0
      local.get 8
      i64.const 2147483648
      i64.lt_u
      select
      call $via_image_encode_to_bytes_623
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 2
      i32.const 12
      i32.add
      local.get 2
      i32.load offset=4
      local.get 2
      i32.load offset=8
      i32.const 0
      i32.const 0
      i32.const 0
      local.get 0
      i32.load
      i32.load offset=48
      call_indirect (type 15)
      i32.eqz
      if  ;; label = @2
        local.get 2
        call $fn_5110
        br 1 (;@1;)
      end
      local.get 2
      i32.load
      local.tee 0
      if  ;; label = @2
        local.get 0
        i32.const 2
        i32.store8 offset=85
      end
      i32.const 1
      local.set 7
    end
    local.get 3
    i32.const 28
    i32.add
    call $fn_211
    drop
    local.get 3
    i32.const 48
    i32.add
    global.set 0
    local.get 7)
  ;; Function 5830
  ;; Public source: SkImageShader::appendStages(SkStageRec const&, SkShaders::MatrixRec const&) const::$_3::operator()((anonymous namespace)::MipLevelHelper const*) const | src/shaders/SkImageShader.cpp | match: exact
  (func $fn_5830 (type 2) (param i32 i32)
    (local i32 i32 f32 f32 f32 f32)
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 3
      i32.load8_u offset=4
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 3
        f32.load offset=8
        local.set 4
        local.get 0
        i32.load offset=4
        i32.load
        local.tee 2
        local.get 3
        f32.load offset=12
        local.tee 5
        f32.neg
        f32.store offset=428
        local.get 2
        i32.const 0
        i32.store offset=412
        local.get 2
        i32.const 0
        i32.store offset=404
        local.get 2
        i32.const 0
        i32.store offset=396
        local.get 2
        local.get 4
        f32.const 0x1.555556p-3 (;=0.166667;)
        f32.mul
        local.tee 6
        f32.store offset=392
        local.get 2
        local.get 6
        f32.store offset=384
        local.get 2
        local.get 6
        local.get 5
        f32.add
        f32.store offset=444
        local.get 2
        local.get 4
        f32.const -0x1.555556p-3 (;=-0.166667;)
        f32.mul
        local.get 5
        f32.sub
        f32.store offset=432
        local.get 2
        local.get 4
        f32.const 0x1p-1 (;=0.5;)
        f32.mul
        local.tee 6
        local.get 5
        local.get 5
        f32.add
        local.tee 7
        f32.add
        f32.store offset=416
        local.get 2
        local.get 6
        local.get 5
        f32.add
        f32.store offset=408
        local.get 2
        local.get 4
        f32.const -0x1p-1 (;=-0.5;)
        f32.mul
        local.get 5
        f32.sub
        f32.store offset=400
        local.get 2
        local.get 4
        f32.const -0x1.555556p-2 (;=-0.333333;)
        f32.mul
        f32.const 0x1p+0 (;=1;)
        f32.add
        f32.store offset=388
        local.get 2
        local.get 5
        local.get 4
        f32.const 0x1.8p+0 (;=1.5;)
        f32.mul
        local.tee 6
        f32.const -0x1p+1 (;=-2;)
        f32.add
        f32.add
        f32.store offset=440
        local.get 2
        f32.const 0x1p+1 (;=2;)
        local.get 6
        f32.sub
        local.get 5
        f32.sub
        f32.store offset=436
        local.get 2
        local.get 4
        f32.const -0x1.4p+1 (;=-2.5;)
        f32.mul
        f32.const 0x1.8p+1 (;=3;)
        f32.add
        local.get 7
        f32.sub
        f32.store offset=424
        local.get 2
        local.get 5
        local.get 4
        local.get 4
        f32.add
        f32.const -0x1.8p+1 (;=-3;)
        f32.add
        f32.add
        f32.store offset=420
        local.get 0
        i32.load offset=8
        i32.load
        i32.const 211
        local.get 0
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 0
        i32.load offset=12
        local.tee 2
        i32.load
        i32.load
        i32.const 212
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load
        i32.load
        i32.const 216
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load offset=8
        local.get 1
        call $fn_671
        local.get 2
        i32.load
        i32.load
        i32.const 220
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 0
        i32.load offset=12
        local.tee 2
        i32.load
        i32.load
        i32.const 213
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load
        i32.load
        i32.const 216
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load offset=8
        local.get 1
        call $fn_671
        local.get 2
        i32.load
        i32.load
        i32.const 220
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 0
        i32.load offset=12
        local.tee 2
        i32.load
        i32.load
        i32.const 214
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load
        i32.load
        i32.const 216
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load offset=8
        local.get 1
        call $fn_671
        local.get 2
        i32.load
        i32.load
        i32.const 220
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 0
        i32.load offset=12
        local.tee 2
        i32.load
        i32.load
        i32.const 215
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load
        i32.load
        i32.const 216
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load offset=8
        local.get 1
        call $fn_671
        local.get 2
        i32.load
        i32.load
        i32.const 220
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 0
        i32.load offset=12
        local.tee 2
        i32.load
        i32.load
        i32.const 212
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load
        i32.load
        i32.const 217
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load offset=8
        local.get 1
        call $fn_671
        local.get 2
        i32.load
        i32.load
        i32.const 220
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 0
        i32.load offset=12
        local.tee 2
        i32.load
        i32.load
        i32.const 213
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load
        i32.load
        i32.const 217
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load offset=8
        local.get 1
        call $fn_671
        local.get 2
        i32.load
        i32.load
        i32.const 220
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 0
        i32.load offset=12
        local.tee 2
        i32.load
        i32.load
        i32.const 214
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load
        i32.load
        i32.const 217
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load offset=8
        local.get 1
        call $fn_671
        local.get 2
        i32.load
        i32.load
        i32.const 220
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 0
        i32.load offset=12
        local.tee 2
        i32.load
        i32.load
        i32.const 215
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load
        i32.load
        i32.const 217
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load offset=8
        local.get 1
        call $fn_671
        local.get 2
        i32.load
        i32.load
        i32.const 220
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 0
        i32.load offset=12
        local.tee 2
        i32.load
        i32.load
        i32.const 212
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load
        i32.load
        i32.const 218
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load offset=8
        local.get 1
        call $fn_671
        local.get 2
        i32.load
        i32.load
        i32.const 220
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 0
        i32.load offset=12
        local.tee 2
        i32.load
        i32.load
        i32.const 213
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load
        i32.load
        i32.const 218
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load offset=8
        local.get 1
        call $fn_671
        local.get 2
        i32.load
        i32.load
        i32.const 220
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 0
        i32.load offset=12
        local.tee 2
        i32.load
        i32.load
        i32.const 214
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load
        i32.load
        i32.const 218
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load offset=8
        local.get 1
        call $fn_671
        local.get 2
        i32.load
        i32.load
        i32.const 220
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 0
        i32.load offset=12
        local.tee 2
        i32.load
        i32.load
        i32.const 215
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load
        i32.load
        i32.const 218
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load offset=8
        local.get 1
        call $fn_671
        local.get 2
        i32.load
        i32.load
        i32.const 220
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 0
        i32.load offset=12
        local.tee 2
        i32.load
        i32.load
        i32.const 212
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load
        i32.load
        i32.const 219
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load offset=8
        local.get 1
        call $fn_671
        local.get 2
        i32.load
        i32.load
        i32.const 220
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 0
        i32.load offset=12
        local.tee 2
        i32.load
        i32.load
        i32.const 213
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load
        i32.load
        i32.const 219
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load offset=8
        local.get 1
        call $fn_671
        local.get 2
        i32.load
        i32.load
        i32.const 220
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 0
        i32.load offset=12
        local.tee 2
        i32.load
        i32.load
        i32.const 214
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load
        i32.load
        i32.const 219
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load offset=8
        local.get 1
        call $fn_671
        local.get 2
        i32.load
        i32.load
        i32.const 220
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 0
        i32.load offset=12
        local.tee 2
        i32.load
        i32.load
        i32.const 215
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load
        i32.load
        i32.const 219
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        br 1 (;@1;)
      end
      local.get 3
      i32.load offset=16
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.load offset=8
        i32.load
        i32.const 206
        local.get 0
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 0
        i32.load offset=12
        local.tee 2
        i32.load
        i32.load
        i32.const 207
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load
        i32.load
        i32.const 209
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load offset=8
        local.get 1
        call $fn_671
        local.get 2
        i32.load
        i32.load
        i32.const 220
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 0
        i32.load offset=12
        local.tee 2
        i32.load
        i32.load
        i32.const 208
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load
        i32.load
        i32.const 209
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load offset=8
        local.get 1
        call $fn_671
        local.get 2
        i32.load
        i32.load
        i32.const 220
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 0
        i32.load offset=12
        local.tee 2
        i32.load
        i32.load
        i32.const 207
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load
        i32.load
        i32.const 210
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load offset=8
        local.get 1
        call $fn_671
        local.get 2
        i32.load
        i32.load
        i32.const 220
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 0
        i32.load offset=12
        local.tee 2
        i32.load
        i32.load
        i32.const 208
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.load
        i32.load
        i32.const 210
        local.get 2
        i32.load offset=4
        i32.load
        call $via_image_encode_to_bytes_227
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=16
      local.get 1
      call $fn_671
      return
    end
    local.get 2
    i32.load offset=8
    local.get 1
    call $fn_671
    local.get 2
    i32.load
    i32.load
    i32.const 220
    local.get 2
    i32.load offset=4
    i32.load
    call $via_image_encode_to_bytes_227
    local.get 0
    i32.load offset=8
    i32.load
    i32.const 1
    i32.const 0
    call $via_image_encode_to_bytes_227)
  ;; Function 5831
  ;; Public source: (anonymous namespace)::MipLevelHelper::allocAndInit(SkArenaAlloc*, SkSamplingOptions const&, SkTileMode, SkTileMode) | src/shaders/SkImageShader.cpp | match: exact
  (func $fn_5831 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 f32 f32 f32 f32)
    i32.const 0
    local.get 1
    i32.load offset=4
    local.tee 5
    i32.sub
    i32.const 3
    i32.and
    local.tee 6
    i32.const 84
    i32.or
    local.get 1
    i32.load offset=8
    local.get 5
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 1
      i32.const 84
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 1
      i32.load offset=4
      local.tee 5
      i32.sub
      i32.const 3
      i32.and
      local.set 6
    end
    local.get 1
    local.get 5
    local.get 6
    i32.add
    local.tee 5
    i32.const 84
    i32.add
    i32.store offset=4
    local.get 5
    i32.const 0
    i32.const 84
    memory.fill
    local.get 0
    local.get 5
    i32.store offset=68
    local.get 5
    local.get 0
    i32.load
    i32.store
    local.get 0
    i32.load offset=12
    local.tee 6
    i32.const 30
    i32.ge_u
    if  ;; label = @1
      unreachable
    end
    local.get 0
    i32.load offset=68
    local.tee 5
    local.get 0
    i32.load offset=4
    local.get 6
    i32.const 2
    i32.shl
    i32.const 129760
    i32.add
    i32.load
    i32.shr_u
    i32.store offset=4
    local.get 5
    local.get 0
    i32.load offset=20
    f32.convert_i32_s
    f32.store offset=8
    local.get 5
    local.get 0
    i32.load offset=24
    f32.convert_i32_s
    f32.store offset=12
    local.get 2
    i32.load8_u offset=4
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 2
      f32.load offset=8
      local.set 8
      local.get 2
      f32.load offset=12
      local.set 7
      local.get 5
      i32.const 0
      i32.store offset=44
      local.get 5
      i32.const 0
      i32.store offset=36
      local.get 5
      i32.const 0
      i32.store offset=28
      local.get 5
      local.get 7
      f32.neg
      f32.store offset=60
      local.get 5
      local.get 8
      f32.const 0x1.555556p-3 (;=0.166667;)
      f32.mul
      local.tee 9
      f32.store offset=24
      local.get 5
      local.get 9
      f32.store offset=16
      local.get 5
      local.get 9
      local.get 7
      f32.add
      f32.store offset=76
      local.get 5
      local.get 8
      f32.const -0x1.555556p-3 (;=-0.166667;)
      f32.mul
      local.get 7
      f32.sub
      f32.store offset=64
      local.get 5
      local.get 8
      f32.const 0x1p-1 (;=0.5;)
      f32.mul
      local.tee 9
      local.get 7
      local.get 7
      f32.add
      local.tee 10
      f32.add
      f32.store offset=48
      local.get 5
      local.get 9
      local.get 7
      f32.add
      f32.store offset=40
      local.get 5
      local.get 8
      f32.const -0x1p-1 (;=-0.5;)
      f32.mul
      local.get 7
      f32.sub
      f32.store offset=32
      local.get 5
      local.get 8
      f32.const -0x1.555556p-2 (;=-0.333333;)
      f32.mul
      f32.const 0x1p+0 (;=1;)
      f32.add
      f32.store offset=20
      local.get 5
      local.get 7
      local.get 8
      f32.const 0x1.8p+0 (;=1.5;)
      f32.mul
      local.tee 9
      f32.const -0x1p+1 (;=-2;)
      f32.add
      f32.add
      f32.store offset=72
      local.get 5
      f32.const 0x1p+1 (;=2;)
      local.get 9
      f32.sub
      local.get 7
      f32.sub
      f32.store offset=68
      local.get 5
      local.get 8
      f32.const -0x1.4p+1 (;=-2.5;)
      f32.mul
      f32.const 0x1.8p+1 (;=3;)
      f32.add
      local.get 10
      f32.sub
      f32.store offset=56
      local.get 5
      local.get 7
      local.get 8
      local.get 8
      f32.add
      f32.const -0x1.8p+1 (;=-3;)
      f32.add
      f32.add
      f32.store offset=52
    end
    i32.const 0
    local.get 1
    i32.load offset=4
    local.tee 5
    i32.sub
    i32.const 3
    i32.and
    local.tee 6
    i32.const 12
    i32.or
    local.get 1
    i32.load offset=8
    local.get 5
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 1
      i32.const 12
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 1
      i32.load offset=4
      local.tee 5
      i32.sub
      i32.const 3
      i32.and
      local.set 6
    end
    local.get 1
    local.get 5
    local.get 6
    i32.add
    local.tee 5
    i32.const 12
    i32.add
    i32.store offset=4
    local.get 5
    i32.const -1
    i32.store offset=8
    local.get 5
    i64.const 0
    i64.store align=4
    local.get 0
    local.get 5
    i32.store offset=72
    i32.const 0
    local.get 1
    i32.load offset=4
    local.tee 5
    i32.sub
    i32.const 3
    i32.and
    local.tee 6
    i32.const 12
    i32.or
    local.get 1
    i32.load offset=8
    local.get 5
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 1
      i32.const 12
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 1
      i32.load offset=4
      local.tee 5
      i32.sub
      i32.const 3
      i32.and
      local.set 6
    end
    local.get 1
    local.get 5
    local.get 6
    i32.add
    local.tee 5
    i32.const 12
    i32.add
    i32.store offset=4
    local.get 5
    i32.const -1
    i32.store offset=8
    local.get 5
    i64.const 0
    i64.store align=4
    local.get 0
    local.get 5
    i32.store offset=76
    local.get 0
    i32.load offset=72
    local.tee 6
    local.get 0
    i32.load offset=20
    f32.convert_i32_s
    local.tee 7
    f32.store
    local.get 6
    f32.const 0x1p+0 (;=1;)
    local.get 7
    f32.div
    f32.store offset=4
    local.get 5
    local.get 0
    i32.load offset=24
    f32.convert_i32_s
    local.tee 7
    f32.store
    local.get 5
    f32.const 0x1p+0 (;=1;)
    local.get 7
    f32.div
    f32.store offset=4
    block  ;; label = @1
      local.get 2
      i32.load8_u offset=4
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=16
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=68
      i32.const 1
      i32.store8 offset=80
      local.get 5
      i32.const 1
      i32.store offset=8
      local.get 6
      i32.const 1
      i32.store offset=8
    end
    block  ;; label = @1
      local.get 3
      i32.const 3
      i32.ne
      local.get 4
      i32.const 3
      i32.ne
      i32.and
      br_if 0 (;@1;)
      local.get 1
      i32.const 0
      local.get 1
      i32.load offset=4
      local.tee 5
      i32.sub
      i32.const 3
      i32.and
      local.tee 2
      i32.const 80
      i32.or
      local.get 1
      i32.load offset=8
      local.get 5
      i32.sub
      i32.gt_u
      if (result i32)  ;; label = @2
        local.get 1
        i32.const 80
        i32.const 4
        call $fn_232
        i32.const 0
        local.get 1
        i32.load offset=4
        local.tee 5
        i32.sub
        i32.const 3
        i32.and
      else
        local.get 2
      end
      local.get 5
      i32.add
      local.tee 1
      i32.const 80
      i32.add
      i32.store offset=4
      local.get 1
      i32.const 0
      i32.const 80
      memory.fill
      local.get 0
      local.get 1
      i32.store offset=80
      local.get 1
      local.get 0
      i32.load offset=72
      f32.load
      local.tee 7
      f32.store offset=64
      local.get 1
      local.get 0
      i32.load offset=76
      f32.load
      local.tee 8
      f32.store offset=68
      local.get 0
      i32.load offset=68
      i32.load8_u offset=80
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 8
      f32.store offset=76
      local.get 1
      local.get 7
      f32.store offset=72
    end)
  ;; Function 5832
  (func $fn_5832 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 7
    global.set 0
    local.get 1
    i32.load offset=20
    local.set 8
    local.get 1
    i32.load offset=24
    local.set 10
    local.get 7
    i64.const 0
    i64.store offset=64 align=4
    local.get 7
    local.get 10
    f32.convert_i32_s
    local.tee 11
    f32.store offset=76
    local.get 7
    local.get 8
    f32.convert_i32_s
    local.tee 12
    f32.store offset=72
    local.get 7
    i32.const 80
    i32.add
    local.tee 9
    local.get 4
    local.get 5
    call $via_image_filter_make_image_495
    local.get 7
    local.get 9
    i32.const 908636
    local.get 7
    i32.load8_u offset=120
    select
    local.tee 9
    v128.load offset=8 align=4
    v128.store offset=32 align=8
    local.get 7
    local.get 9
    v128.load offset=24 align=4
    v128.store offset=48 align=8
    local.get 7
    local.get 9
    i64.load align=4
    i64.store offset=24
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            f32.load
            local.tee 13
            local.get 4
            f32.load offset=8
            local.tee 14
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            f32.load offset=4
            local.tee 15
            local.get 4
            f32.load offset=12
            local.tee 16
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            local.get 12
            local.get 14
            f32.ge
            i32.eqz
            br_if 0 (;@4;)
            local.get 13
            f32.const 0x0p+0 (;=0;)
            f32.ge
            i32.eqz
            br_if 0 (;@4;)
            local.get 8
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 10
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 15
            f32.const 0x0p+0 (;=0;)
            f32.ge
            i32.eqz
            br_if 0 (;@4;)
            local.get 11
            local.get 16
            f32.ge
            br_if 1 (;@3;)
          end
          local.get 4
          local.get 7
          i32.const -64
          i32.sub
          call $fn_329
          i32.eqz
          if  ;; label = @4
            local.get 0
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=4
            local.get 0
            i32.const 0
            i32.store offset=16
            br 2 (;@2;)
          end
          local.get 7
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=80 align=8
          local.get 7
          i32.const 24
          i32.add
          local.get 7
          i32.const 80
          i32.add
          local.get 4
          call $fn_259
          drop
          local.get 5
          local.get 7
          v128.load offset=80 align=8
          v128.store align=4
        end
        local.get 1
        i32.load offset=12
        local.tee 8
        i32.const 30
        i32.ge_u
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 6
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
            local.get 7
            local.get 1
            i32.store offset=20
            local.get 7
            i32.const 80
            i32.add
            local.get 7
            i32.const 20
            i32.add
            local.get 4
            i32.const 0
            i32.const 0
            local.get 3
            local.get 7
            i32.const 24
            i32.add
            call $fn_2660
            local.get 7
            i32.load offset=80
            local.set 4
            local.get 7
            i32.const 0
            i32.store offset=80
            local.get 7
            i32.load offset=20
            local.tee 1
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 1 (;@3;)
            local.get 1
            local.get 1
            i32.load
            i32.load offset=8
            call_indirect (type 0)
            br 1 (;@3;)
          end
          local.get 7
          i32.const 80
          i32.add
          local.get 1
          i32.const 0
          i32.const 0
          local.get 3
          local.get 7
          i32.const 24
          i32.add
          call $fn_2120
          local.get 7
          i32.load offset=80
          local.set 4
        end
        local.get 4
        i32.eqz
        if  ;; label = @3
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          local.get 0
          i32.const 0
          i32.store offset=16
          br 1 (;@2;)
        end
        block  ;; label = @3
          i32.const 1064304637
          local.get 8
          i32.shr_u
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=4
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          i32.const 16
          i32.add
          local.set 3
          local.get 1
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 3
          local.get 1
          i32.store
          local.get 7
          local.get 4
          i32.store offset=12
          local.get 7
          i32.const 80
          i32.add
          i32.const 6
          local.get 3
          local.get 7
          i32.const 12
          i32.add
          call $via_shader_make_blend_1495
          local.get 7
          i32.load offset=80
          local.set 4
          local.get 7
          i32.const 0
          i32.store offset=80
          block  ;; label = @4
            local.get 7
            i32.load offset=12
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
          local.get 7
          i32.load offset=16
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
        local.get 0
        local.get 5
        v128.load align=4
        v128.store align=4
        local.get 0
        local.get 4
        i32.store offset=16
      end
      local.get 7
      i32.const 128
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 5833
  (func $fn_5833 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    local.get 4
    i32.load8_u offset=4
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store
      return
    end
    local.get 1
    i32.load
    local.tee 6
    i32.eqz
    if  ;; label = @1
      local.get 0
      call $fn_1807
      return
    end
    local.get 6
    i32.load offset=20
    local.set 7
    local.get 6
    i32.load offset=24
    local.set 8
    i32.const 64
    call $allocate_or_abort_207
    local.set 1
    local.get 6
    i32.const 1
    i32.atomic.rmw.add offset=4
    drop
    local.get 1
    i32.const 1
    i32.store offset=4
    local.get 1
    i32.const 939912
    i32.store
    local.get 1
    local.get 6
    i32.store offset=8
    local.get 1
    i32.const 914652
    i32.store
    local.get 1
    local.get 4
    i64.load align=4
    i64.store offset=12 align=4
    local.get 1
    local.get 4
    v128.load offset=8 align=4
    v128.store offset=20 align=4
    local.get 1
    local.get 2
    i32.const 0
    local.get 6
    i32.load offset=20
    i32.const 1
    i32.ne
    select
    local.get 2
    local.get 2
    i32.const 3
    i32.ne
    select
    i32.store offset=36
    local.get 6
    i32.load offset=24
    local.set 2
    local.get 1
    i32.const 1
    i32.store16 offset=60
    local.get 1
    local.get 8
    f32.convert_i32_s
    f32.store offset=56
    local.get 1
    local.get 7
    f32.convert_i32_s
    f32.store offset=52
    local.get 1
    i64.const 0
    i64.store offset=44 align=4
    local.get 1
    local.get 3
    i32.const 0
    local.get 2
    i32.const 1
    i32.ne
    select
    local.get 3
    local.get 3
    i32.const 3
    i32.ne
    select
    i32.store offset=40
    local.get 0
    local.get 1
    local.get 5
    i32.const 908636
    local.get 5
    select
    call $fn_701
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
    end)
  ;; Function 5834
  ;; Public source: SkLatticeIter::SkLatticeIter(SkCanvas::Lattice const&, SkRect const&) | src/core/SkLatticeIter.cpp | match: exact
  (func $fn_5834 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 9
    global.set 0
    local.get 0
    i64.const 4294967296
    i64.store offset=64 align=4
    local.get 0
    i64.const 1
    i64.store offset=56 align=4
    local.get 0
    i64.const 0
    i64.store offset=48 align=4
    local.get 0
    i64.const 4294967296
    i64.store offset=40 align=4
    local.get 0
    i64.const 1
    i64.store offset=32 align=4
    local.get 0
    i64.const 0
    i64.store offset=24 align=4
    local.get 0
    i64.const 4294967296
    i64.store offset=16 align=4
    local.get 0
    i64.const 1
    i64.store offset=8 align=4
    local.get 0
    i64.const 0
    i64.store align=4
    local.get 1
    i32.load offset=16
    local.set 22
    local.get 1
    i32.load
    local.set 7
    local.get 1
    i32.load offset=20
    local.tee 20
    i32.load
    local.set 6
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=12
        local.tee 21
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 6
        local.get 7
        i32.load
        i32.ne
        br_if 0 (;@2;)
        local.get 7
        i32.const 4
        i32.add
        local.set 7
        i32.const 1
        local.set 18
        local.get 21
        i32.const 1
        i32.sub
        br 1 (;@1;)
      end
      local.get 21
    end
    local.set 5
    local.get 1
    i32.load offset=4
    local.set 10
    local.get 20
    i32.load offset=4
    local.set 13
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 22
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 13
        local.get 10
        i32.load
        i32.ne
        br_if 0 (;@2;)
        local.get 10
        i32.const 4
        i32.add
        local.set 10
        i32.const 1
        local.set 19
        local.get 22
        i32.const 1
        i32.sub
        br 1 (;@1;)
      end
      local.get 22
    end
    local.set 11
    local.get 20
    i32.load offset=8
    local.set 15
    block  ;; label = @1
      local.get 5
      i32.eqz
      if  ;; label = @2
        local.get 15
        local.get 6
        i32.sub
        i32.const 0
        local.get 18
        select
        local.set 8
        br 1 (;@1;)
      end
      local.get 18
      if  ;; label = @2
        local.get 7
        i32.load
        local.get 6
        i32.sub
        local.set 8
        i32.const 1
        local.set 3
      end
      local.get 3
      local.get 5
      i32.ge_s
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 15
        local.set 4
        local.get 5
        local.get 3
        i32.const 1
        i32.add
        local.tee 12
        i32.gt_s
        if (result i32)  ;; label = @3
          local.get 7
          local.get 12
          i32.const 2
          i32.shl
          i32.add
          i32.load
        else
          local.get 4
        end
        local.get 8
        local.get 7
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.sub
        i32.add
        local.set 8
        local.get 3
        i32.const 2
        i32.add
        local.tee 3
        local.get 5
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 20
    i32.load offset=12
    local.set 20
    block  ;; label = @1
      local.get 11
      i32.eqz
      if  ;; label = @2
        local.get 20
        local.get 13
        i32.sub
        i32.const 0
        local.get 19
        select
        local.set 14
        br 1 (;@1;)
      end
      i32.const 0
      local.set 3
      local.get 19
      if  ;; label = @2
        local.get 10
        i32.load
        local.get 13
        i32.sub
        local.set 14
        i32.const 1
        local.set 3
      end
      local.get 3
      local.get 11
      i32.ge_s
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 20
        local.set 4
        local.get 11
        local.get 3
        i32.const 1
        i32.add
        local.tee 16
        i32.gt_s
        if (result i32)  ;; label = @3
          local.get 10
          local.get 16
          i32.const 2
          i32.shl
          i32.add
          i32.load
        else
          local.get 4
        end
        local.get 14
        local.get 10
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.sub
        i32.add
        local.set 14
        local.get 3
        i32.const 2
        i32.add
        local.tee 3
        local.get 11
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 5
    i32.const 2
    i32.add
    local.set 12
    i32.const 0
    local.set 3
    i32.const 0
    local.set 4
    local.get 5
    i32.const -1
    i32.ge_s
    if  ;; label = @1
      local.get 12
      i32.const 1073741824
      i32.ge_u
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=4
        local.set 3
      end
      local.get 9
      i64.const 1073741823
      i64.store offset=24
      local.get 9
      i32.const 4
      i32.store offset=16
      local.get 9
      i32.const 8
      i32.add
      local.get 9
      i32.const 16
      i32.add
      local.get 3
      local.get 12
      i32.add
      f64.const 0x1p+0 (;=1;)
      call $fn_220
      local.get 9
      i32.load offset=12
      local.set 16
      local.get 9
      i32.load offset=8
      local.set 3
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        i32.const 2
        i32.shl
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        i32.load
        local.get 4
        memory.copy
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
      local.get 16
      i32.const 1
      i32.shr_u
      i32.const 1
      i32.or
      i32.store offset=8
      local.get 0
      i32.load offset=32
      i32.const 1
      i32.shr_u
      local.set 4
    end
    local.get 15
    local.get 6
    local.get 8
    i32.add
    i32.sub
    local.set 16
    local.get 0
    i32.const 0
    i32.store offset=28
    local.get 0
    local.get 12
    i32.store offset=4
    block  ;; label = @1
      local.get 4
      local.get 12
      i32.ge_s
      if  ;; label = @2
        local.get 0
        i32.load offset=24
        local.set 4
        br 1 (;@1;)
      end
      i32.const 0
      local.set 3
      local.get 12
      i32.const 1073741824
      i32.ge_u
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=28
        local.set 3
      end
      local.get 9
      i64.const 1073741823
      i64.store offset=24
      local.get 9
      i32.const 4
      i32.store offset=16
      local.get 9
      i32.const 8
      i32.add
      local.get 9
      i32.const 16
      i32.add
      local.get 3
      local.get 12
      i32.add
      f64.const 0x1p+0 (;=1;)
      call $fn_220
      local.get 9
      i32.load offset=12
      local.set 17
      local.get 9
      i32.load offset=8
      local.set 4
      block  ;; label = @2
        local.get 0
        i32.load offset=28
        i32.const 2
        i32.shl
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 0
        i32.load offset=24
        local.get 3
        memory.copy
      end
      local.get 0
      i32.load8_u offset=32
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        i32.load offset=24
        call $free_if_nonzero_208
      end
      local.get 0
      local.get 4
      i32.store offset=24
      local.get 0
      local.get 17
      i32.const 1
      i32.shr_u
      i32.const 1
      i32.or
      i32.store offset=32
      local.get 0
      i32.load
      local.set 3
    end
    local.get 0
    local.get 12
    i32.store offset=28
    block  ;; label = @1
      local.get 2
      f32.load offset=8
      local.tee 28
      local.get 2
      f32.load
      local.tee 25
      f32.sub
      local.tee 26
      local.get 16
      f32.convert_i32_s
      local.tee 27
      f32.ge
      if  ;; label = @2
        local.get 3
        local.get 6
        i32.store
        local.get 4
        local.get 25
        f32.store
        local.get 5
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 26
        local.get 27
        f32.sub
        local.get 8
        f32.convert_i32_s
        f32.div
        local.set 26
        i32.const 0
        local.set 8
        local.get 5
        i32.const 1
        i32.ne
        if  ;; label = @3
          f32.const 0x1p+0 (;=1;)
          local.get 26
          local.get 18
          select
          local.set 27
          local.get 26
          f32.const 0x1p+0 (;=1;)
          local.get 18
          select
          local.set 29
          local.get 5
          i32.const 2147483646
          i32.and
          local.set 23
          i32.const 0
          local.set 12
          loop  ;; label = @4
            local.get 3
            local.get 8
            i32.const 2
            i32.shl
            local.tee 17
            i32.const 4
            i32.or
            local.tee 16
            i32.add
            local.get 7
            local.get 17
            i32.add
            i32.load
            local.tee 17
            i32.store
            local.get 4
            local.get 16
            i32.add
            local.get 25
            local.get 29
            local.get 17
            local.get 6
            i32.sub
            f32.convert_i32_s
            f32.mul
            f32.add
            local.tee 25
            f32.store
            local.get 3
            local.get 8
            i32.const 2
            i32.add
            local.tee 8
            i32.const 2
            i32.shl
            local.tee 24
            i32.add
            local.get 7
            local.get 16
            i32.add
            i32.load
            local.tee 6
            i32.store
            local.get 4
            local.get 24
            i32.add
            local.get 25
            local.get 27
            local.get 6
            local.get 17
            i32.sub
            f32.convert_i32_s
            f32.mul
            f32.add
            local.tee 25
            f32.store
            local.get 12
            i32.const 2
            i32.add
            local.tee 12
            local.get 23
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 5
        i32.const 1
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        local.get 8
        i32.const 2
        i32.shl
        local.tee 8
        i32.const 4
        i32.add
        local.tee 12
        i32.add
        local.get 7
        local.get 8
        i32.add
        i32.load
        local.tee 7
        i32.store
        local.get 4
        local.get 12
        i32.add
        local.get 25
        local.get 26
        f32.const 0x1p+0 (;=1;)
        local.get 18
        select
        local.get 7
        local.get 6
        i32.sub
        f32.convert_i32_s
        f32.mul
        f32.add
        f32.store
        br 1 (;@1;)
      end
      local.get 3
      local.get 6
      i32.store
      local.get 4
      local.get 25
      f32.store
      local.get 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 26
      local.get 27
      f32.div
      local.set 26
      i32.const 0
      local.set 8
      local.get 5
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 5
        i32.const 2147483646
        i32.and
        local.set 23
        i32.const 0
        local.set 12
        loop  ;; label = @3
          local.get 3
          local.get 8
          i32.const 2
          i32.shl
          local.tee 17
          i32.const 4
          i32.or
          local.tee 16
          i32.add
          local.get 7
          local.get 17
          i32.add
          i32.load
          local.tee 17
          i32.store
          local.get 4
          local.get 16
          i32.add
          local.get 25
          f32.const 0x0p+0 (;=0;)
          local.get 26
          local.get 17
          local.get 6
          i32.sub
          f32.convert_i32_s
          f32.mul
          local.get 18
          select
          f32.add
          local.tee 25
          f32.store
          local.get 3
          local.get 8
          i32.const 2
          i32.add
          local.tee 8
          i32.const 2
          i32.shl
          local.tee 24
          i32.add
          local.get 7
          local.get 16
          i32.add
          i32.load
          local.tee 6
          i32.store
          local.get 4
          local.get 24
          i32.add
          local.get 25
          local.get 26
          local.get 6
          local.get 17
          i32.sub
          f32.convert_i32_s
          f32.mul
          f32.const 0x0p+0 (;=0;)
          local.get 18
          select
          f32.add
          local.tee 25
          f32.store
          local.get 12
          i32.const 2
          i32.add
          local.tee 12
          local.get 23
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 8
      i32.const 2
      i32.shl
      local.tee 8
      i32.const 4
      i32.add
      local.tee 12
      i32.add
      local.get 7
      local.get 8
      i32.add
      i32.load
      local.tee 7
      i32.store
      local.get 4
      local.get 12
      i32.add
      local.get 25
      f32.const 0x0p+0 (;=0;)
      local.get 26
      local.get 7
      local.get 6
      i32.sub
      f32.convert_i32_s
      f32.mul
      local.get 18
      select
      f32.add
      f32.store
    end
    local.get 3
    local.get 5
    i32.const 1
    i32.add
    local.tee 7
    i32.const 2
    i32.shl
    local.tee 5
    i32.add
    local.get 15
    i32.store
    local.get 4
    local.get 5
    i32.add
    local.get 28
    f32.store
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 11
    i32.const 2
    i32.add
    local.tee 4
    local.get 0
    i32.load offset=20
    i32.const 1
    i32.shr_u
    i32.gt_s
    if  ;; label = @1
      i32.const 0
      local.set 3
      local.get 4
      i32.const 1073741824
      i32.ge_u
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=16
        local.set 3
      end
      local.get 9
      i64.const 1073741823
      i64.store offset=24
      local.get 9
      i32.const 4
      i32.store offset=16
      local.get 9
      i32.const 8
      i32.add
      local.get 9
      i32.const 16
      i32.add
      local.get 3
      local.get 4
      i32.add
      f64.const 0x1p+0 (;=1;)
      call $fn_220
      local.get 9
      i32.load offset=12
      local.set 15
      local.get 9
      i32.load offset=8
      local.set 3
      block  ;; label = @2
        local.get 0
        i32.load offset=16
        i32.const 2
        i32.shl
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        i32.load offset=12
        local.get 5
        memory.copy
      end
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
      local.get 3
      i32.store offset=12
      local.get 0
      local.get 15
      i32.const 1
      i32.shr_u
      i32.const 1
      i32.or
      i32.store offset=20
    end
    local.get 20
    local.get 13
    local.get 14
    i32.add
    i32.sub
    local.set 15
    local.get 0
    i32.const 0
    i32.store offset=40
    local.get 0
    local.get 4
    i32.store offset=16
    block  ;; label = @1
      local.get 4
      local.get 0
      i32.load offset=44
      i32.const 1
      i32.shr_u
      i32.le_s
      if  ;; label = @2
        local.get 0
        i32.load offset=36
        local.set 3
        br 1 (;@1;)
      end
      i32.const 0
      local.set 3
      local.get 4
      i32.const 1073741824
      i32.ge_u
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=40
        local.set 3
      end
      local.get 9
      i64.const 1073741823
      i64.store offset=24
      local.get 9
      i32.const 4
      i32.store offset=16
      local.get 9
      i32.const 8
      i32.add
      local.get 9
      i32.const 16
      i32.add
      local.get 3
      local.get 4
      i32.add
      f64.const 0x1p+0 (;=1;)
      call $fn_220
      local.get 9
      i32.load offset=12
      local.set 6
      local.get 9
      i32.load offset=8
      local.set 3
      block  ;; label = @2
        local.get 0
        i32.load offset=40
        i32.const 2
        i32.shl
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        i32.load offset=36
        local.get 5
        memory.copy
      end
      local.get 0
      i32.load8_u offset=44
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        i32.load offset=36
        call $free_if_nonzero_208
      end
      local.get 0
      local.get 3
      i32.store offset=36
      local.get 0
      local.get 6
      i32.const 1
      i32.shr_u
      i32.const 1
      i32.or
      i32.store offset=44
    end
    local.get 0
    local.get 4
    i32.store offset=40
    local.get 0
    i32.load offset=12
    local.set 4
    block  ;; label = @1
      local.get 2
      f32.load offset=12
      local.tee 28
      local.get 2
      f32.load offset=4
      local.tee 25
      f32.sub
      local.tee 26
      local.get 15
      f32.convert_i32_s
      local.tee 27
      f32.ge
      if  ;; label = @2
        local.get 4
        local.get 13
        i32.store
        local.get 3
        local.get 25
        f32.store
        local.get 11
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 26
        local.get 27
        f32.sub
        local.get 14
        f32.convert_i32_s
        f32.div
        local.set 26
        i32.const 0
        local.set 6
        local.get 11
        i32.const 1
        i32.ne
        if  ;; label = @3
          f32.const 0x1p+0 (;=1;)
          local.get 26
          local.get 19
          select
          local.set 27
          local.get 26
          f32.const 0x1p+0 (;=1;)
          local.get 19
          select
          local.set 29
          local.get 11
          i32.const 2147483646
          i32.and
          local.set 15
          i32.const 0
          local.set 8
          loop  ;; label = @4
            local.get 4
            local.get 6
            i32.const 2
            i32.shl
            local.tee 5
            i32.const 4
            i32.or
            local.tee 2
            i32.add
            local.get 5
            local.get 10
            i32.add
            i32.load
            local.tee 5
            i32.store
            local.get 2
            local.get 3
            i32.add
            local.get 25
            local.get 29
            local.get 5
            local.get 13
            i32.sub
            f32.convert_i32_s
            f32.mul
            f32.add
            local.tee 25
            f32.store
            local.get 4
            local.get 6
            i32.const 2
            i32.add
            local.tee 6
            i32.const 2
            i32.shl
            local.tee 14
            i32.add
            local.get 2
            local.get 10
            i32.add
            i32.load
            local.tee 13
            i32.store
            local.get 3
            local.get 14
            i32.add
            local.get 25
            local.get 27
            local.get 13
            local.get 5
            i32.sub
            f32.convert_i32_s
            f32.mul
            f32.add
            local.tee 25
            f32.store
            local.get 8
            i32.const 2
            i32.add
            local.tee 8
            local.get 15
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 11
        i32.const 1
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 4
        local.get 6
        i32.const 2
        i32.shl
        local.tee 2
        i32.const 4
        i32.add
        local.tee 5
        i32.add
        local.get 2
        local.get 10
        i32.add
        i32.load
        local.tee 2
        i32.store
        local.get 3
        local.get 5
        i32.add
        local.get 25
        local.get 26
        f32.const 0x1p+0 (;=1;)
        local.get 19
        select
        local.get 2
        local.get 13
        i32.sub
        f32.convert_i32_s
        f32.mul
        f32.add
        f32.store
        br 1 (;@1;)
      end
      local.get 4
      local.get 13
      i32.store
      local.get 3
      local.get 25
      f32.store
      local.get 11
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 26
      local.get 27
      f32.div
      local.set 26
      i32.const 0
      local.set 6
      local.get 11
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 11
        i32.const 2147483646
        i32.and
        local.set 15
        i32.const 0
        local.set 8
        loop  ;; label = @3
          local.get 4
          local.get 6
          i32.const 2
          i32.shl
          local.tee 5
          i32.const 4
          i32.or
          local.tee 2
          i32.add
          local.get 5
          local.get 10
          i32.add
          i32.load
          local.tee 5
          i32.store
          local.get 2
          local.get 3
          i32.add
          local.get 25
          f32.const 0x0p+0 (;=0;)
          local.get 26
          local.get 5
          local.get 13
          i32.sub
          f32.convert_i32_s
          f32.mul
          local.get 19
          select
          f32.add
          local.tee 25
          f32.store
          local.get 4
          local.get 6
          i32.const 2
          i32.add
          local.tee 6
          i32.const 2
          i32.shl
          local.tee 14
          i32.add
          local.get 2
          local.get 10
          i32.add
          i32.load
          local.tee 13
          i32.store
          local.get 3
          local.get 14
          i32.add
          local.get 25
          local.get 26
          local.get 13
          local.get 5
          i32.sub
          f32.convert_i32_s
          f32.mul
          f32.const 0x0p+0 (;=0;)
          local.get 19
          select
          f32.add
          local.tee 25
          f32.store
          local.get 8
          i32.const 2
          i32.add
          local.tee 8
          local.get 15
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 11
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      local.get 6
      i32.const 2
      i32.shl
      local.tee 2
      i32.const 4
      i32.add
      local.tee 5
      i32.add
      local.get 2
      local.get 10
      i32.add
      i32.load
      local.tee 2
      i32.store
      local.get 3
      local.get 5
      i32.add
      local.get 25
      f32.const 0x0p+0 (;=0;)
      local.get 26
      local.get 2
      local.get 13
      i32.sub
      f32.convert_i32_s
      f32.mul
      local.get 19
      select
      f32.add
      f32.store
    end
    local.get 4
    local.get 11
    i32.const 1
    i32.add
    local.tee 2
    i32.const 2
    i32.shl
    local.tee 5
    i32.add
    local.get 20
    i32.store
    local.get 3
    local.get 5
    i32.add
    local.get 28
    f32.store
    local.get 0
    local.get 2
    local.get 7
    i32.mul
    local.tee 2
    i32.store offset=84
    local.get 0
    local.get 2
    i32.store offset=80
    local.get 0
    i64.const 0
    i64.store offset=72 align=4
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=8
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 48
        i32.add
        local.get 2
        call $fn_3481
        drop
        local.get 0
        i32.const 60
        i32.add
        local.get 0
        i32.load offset=80
        call $fn_408
        drop
        i32.const 0
        local.set 14
        block  ;; label = @3
          local.get 11
          local.get 21
          i32.or
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=24
          local.get 21
          i32.const 1
          i32.add
          local.tee 2
          i32.const 0
          local.get 11
          local.get 22
          i32.ne
          select
          local.tee 4
          i32.const 2
          i32.shl
          i32.add
          local.set 10
          local.get 1
          i32.load offset=8
          local.get 4
          i32.add
          local.set 7
          local.get 18
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 3
            loop  ;; label = @5
              local.get 2
              local.get 3
              i32.add
              local.set 1
              local.get 0
              i32.load offset=60
              local.set 4
              local.get 0
              i32.load offset=48
              local.set 5
              local.get 3
              i32.const 0
              i32.lt_s
              local.set 21
              loop  ;; label = @6
                local.get 21
                br_if 5 (;@1;)
                local.get 3
                local.get 0
                i32.load offset=52
                i32.ge_s
                br_if 5 (;@1;)
                local.get 3
                local.get 5
                i32.add
                local.get 7
                i32.load8_u
                local.tee 22
                i32.store8
                i32.const 0
                local.set 6
                local.get 22
                i32.const 2
                i32.eq
                if  ;; label = @7
                  local.get 10
                  i32.load
                  local.set 6
                end
                local.get 3
                local.get 0
                i32.load offset=64
                i32.ge_s
                br_if 5 (;@1;)
                local.get 4
                local.get 3
                i32.const 2
                i32.shl
                i32.add
                local.get 6
                i32.store
                local.get 7
                i32.const 1
                i32.add
                local.set 7
                local.get 10
                i32.const 4
                i32.add
                local.set 10
                local.get 3
                i32.const 1
                i32.add
                local.tee 3
                local.get 1
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 11
              local.get 14
              i32.ne
              local.get 14
              i32.const 1
              i32.add
              local.set 14
              local.get 1
              local.set 3
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 7
            i32.const 1
            i32.add
            local.set 7
            local.get 10
            i32.const 4
            i32.add
            local.set 10
            local.get 21
            if  ;; label = @5
              local.get 0
              i32.load offset=60
              local.set 1
              local.get 0
              i32.load offset=48
              local.set 2
              i32.const 1
              local.set 6
              loop  ;; label = @6
                local.get 3
                i32.const 0
                i32.lt_s
                br_if 5 (;@1;)
                local.get 3
                local.get 0
                i32.load offset=52
                i32.ge_s
                br_if 5 (;@1;)
                local.get 2
                local.get 3
                i32.add
                local.get 7
                i32.load8_u
                local.tee 4
                i32.store8
                i32.const 0
                local.set 13
                local.get 4
                i32.const 2
                i32.eq
                if  ;; label = @7
                  local.get 10
                  i32.load
                  local.set 13
                end
                local.get 3
                local.get 0
                i32.load offset=64
                i32.ge_s
                br_if 5 (;@1;)
                local.get 1
                local.get 3
                i32.const 2
                i32.shl
                i32.add
                local.get 13
                i32.store
                local.get 7
                i32.const 1
                i32.add
                local.set 7
                local.get 10
                i32.const 4
                i32.add
                local.set 10
                local.get 3
                i32.const 1
                i32.add
                local.set 3
                local.get 6
                local.get 21
                i32.ne
                local.get 6
                i32.const 1
                i32.add
                local.set 6
                br_if 0 (;@6;)
              end
            end
            local.get 11
            local.get 14
            i32.eq
            local.get 14
            i32.const 1
            i32.add
            local.set 14
            i32.eqz
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load offset=52
        local.tee 1
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=48
        local.set 2
        local.get 0
        i32.load offset=84
        local.set 7
        i32.const 0
        local.set 3
        local.get 1
        i32.const 1
        i32.ne
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.add
          local.set 4
          local.get 1
          i32.const 2147483646
          i32.and
          local.set 11
          i32.const 0
          local.set 10
          loop  ;; label = @4
            local.get 2
            local.get 3
            i32.add
            i32.load8_u
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 0
              local.get 7
              i32.const 1
              i32.sub
              local.tee 7
              i32.store offset=84
            end
            local.get 3
            local.get 4
            i32.add
            i32.load8_u
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 0
              local.get 7
              i32.const 1
              i32.sub
              local.tee 7
              i32.store offset=84
            end
            local.get 3
            i32.const 2
            i32.add
            local.set 3
            local.get 10
            i32.const 2
            i32.add
            local.tee 10
            local.get 11
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 1
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 3
        i32.add
        i32.load8_u
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 7
        i32.const 1
        i32.sub
        i32.store offset=84
      end
      local.get 9
      i32.const 32
      i32.add
      global.set 0
      local.get 0
      return
    end
    unreachable)
  ;; Function 5835
  (func $fn_5835 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i64.const 0
    i64.store align=4
    local.get 4
    local.get 3
    i32.const 1
    i32.shr_u
    i32.const 1
    i32.and
    i32.store8 offset=13
    local.get 4
    local.get 3
    i32.const 1
    i32.and
    i32.store8 offset=12
    local.get 4
    local.get 2
    i32.store offset=8
    local.get 4
    local.get 1
    i32.store offset=4
    local.get 4
    i32.const 0
    i32.store
    local.get 0
    local.get 4
    call $via_vertices_make_3587
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 5836
  ;; Public source: void SkTIntroSort<Edge, EdgeLT>(int, Edge*, int, EdgeLT const&) | src/core/SkRegion_path.cpp | match: exact
  (func $fn_5836 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.const 32
      i32.gt_s
      if  ;; label = @2
        loop  ;; label = @3
          local.get 0
          i32.eqz
          if  ;; label = @4
            local.get 1
            local.set 3
            local.get 2
            local.tee 4
            i32.const 2
            i32.ge_u
            if  ;; label = @5
              local.get 3
              i32.const 20
              i32.sub
              local.set 9
              local.get 4
              i32.const 1
              i32.shr_u
              local.set 5
              loop  ;; label = @6
                local.get 3
                local.get 5
                i32.const 20
                i32.mul
                i32.add
                local.tee 0
                i32.const 16
                i32.sub
                i32.load
                local.set 6
                local.get 0
                i32.const 12
                i32.sub
                i32.load
                local.set 10
                local.get 0
                i32.const 8
                i32.sub
                i64.load align=4
                local.set 14
                local.get 0
                i32.const 20
                i32.sub
                i32.load
                local.set 11
                block  ;; label = @7
                  local.get 5
                  local.tee 0
                  i32.const 1
                  i32.shl
                  local.tee 2
                  local.get 4
                  i32.gt_u
                  br_if 0 (;@7;)
                  local.get 10
                  local.get 6
                  local.get 6
                  local.get 10
                  i32.gt_s
                  select
                  local.set 13
                  local.get 0
                  local.set 1
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 3
                      local.get 2
                      local.get 4
                      i32.ge_u
                      if (result i32)  ;; label = @10
                        local.get 2
                      else
                        block (result i32)  ;; label = @11
                          local.get 3
                          local.get 2
                          i32.const 20
                          i32.mul
                          i32.add
                          local.tee 0
                          i32.const 20
                          i32.sub
                          i32.load
                          local.tee 7
                          local.get 0
                          i32.load
                          local.tee 12
                          i32.eq
                          if  ;; label = @12
                            local.get 0
                            i32.const 12
                            i32.sub
                            i32.load
                            local.tee 7
                            local.get 0
                            i32.const 16
                            i32.sub
                            i32.load
                            local.tee 12
                            local.get 7
                            local.get 12
                            i32.lt_s
                            select
                            local.get 0
                            i32.load offset=8
                            local.tee 7
                            local.get 0
                            i32.load offset=4
                            local.tee 0
                            local.get 0
                            local.get 7
                            i32.gt_s
                            select
                            i32.lt_s
                            br 1 (;@11;)
                          end
                          local.get 7
                          local.get 12
                          i32.lt_s
                        end
                        local.get 2
                        i32.or
                      end
                      local.tee 0
                      i32.const 20
                      i32.mul
                      i32.add
                      local.tee 2
                      i32.const 20
                      i32.sub
                      local.tee 7
                      i32.load
                      local.tee 12
                      local.get 11
                      i32.eq
                      if  ;; label = @10
                        local.get 13
                        local.get 2
                        i32.const 12
                        i32.sub
                        i32.load
                        local.tee 12
                        local.get 2
                        i32.const 16
                        i32.sub
                        i32.load
                        local.tee 2
                        local.get 2
                        local.get 12
                        i32.gt_s
                        select
                        i32.lt_s
                        br_if 1 (;@9;)
                        local.get 1
                        local.set 0
                        br 3 (;@7;)
                      end
                      local.get 11
                      local.get 12
                      i32.lt_s
                      br_if 0 (;@9;)
                      local.get 1
                      local.set 0
                      br 2 (;@7;)
                    end
                    local.get 9
                    local.get 1
                    i32.const 20
                    i32.mul
                    i32.add
                    local.tee 1
                    local.get 7
                    v128.load align=4
                    v128.store align=4
                    local.get 1
                    local.get 7
                    i32.load offset=16
                    i32.store offset=16
                    local.get 0
                    local.set 1
                    local.get 0
                    i32.const 1
                    i32.shl
                    local.tee 2
                    local.get 4
                    i32.le_u
                    br_if 0 (;@8;)
                  end
                end
                local.get 3
                local.get 0
                i32.const 20
                i32.mul
                i32.add
                local.tee 0
                i32.const 8
                i32.sub
                local.get 14
                i64.store align=4
                local.get 0
                i32.const 12
                i32.sub
                local.get 10
                i32.store
                local.get 0
                i32.const 16
                i32.sub
                local.get 6
                i32.store
                local.get 0
                i32.const 20
                i32.sub
                local.get 11
                i32.store
                local.get 5
                i32.const 1
                i32.sub
                local.tee 5
                br_if 0 (;@6;)
              end
            end
            local.get 4
            i32.const 1
            i32.sub
            local.tee 4
            if  ;; label = @5
              global.get 0
              i32.const 32
              i32.sub
              local.set 5
              local.get 3
              i32.const 20
              i32.sub
              local.set 6
              loop  ;; label = @6
                local.get 5
                local.get 3
                i32.load offset=16
                i32.store offset=24
                local.get 5
                local.get 3
                v128.load align=4
                v128.store offset=8 align=8
                local.get 3
                local.get 3
                local.get 4
                i32.const 20
                i32.mul
                i32.add
                local.tee 0
                i32.load offset=16
                i32.store offset=16
                local.get 3
                local.get 0
                i64.load offset=8 align=4
                i64.store offset=8 align=4
                local.get 3
                local.get 0
                i64.load align=4
                i64.store align=4
                local.get 0
                local.get 5
                i32.load offset=24
                i32.store offset=16
                local.get 0
                local.get 5
                i64.load offset=16
                i64.store offset=8 align=4
                local.get 0
                local.get 5
                i64.load offset=8
                i64.store align=4
                local.get 3
                i64.load offset=12 align=4
                local.set 14
                local.get 3
                i32.load offset=8
                local.set 10
                local.get 3
                i32.load offset=4
                local.set 11
                local.get 3
                i32.load
                local.set 7
                i32.const 2
                local.set 2
                i32.const 1
                local.set 1
                block  ;; label = @7
                  local.get 4
                  i32.const 1
                  i32.eq
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    local.get 6
                    local.get 1
                    i32.const 20
                    i32.mul
                    i32.add
                    local.tee 1
                    local.get 6
                    local.get 2
                    local.get 4
                    i32.ge_u
                    if (result i32)  ;; label = @9
                      local.get 2
                    else
                      block (result i32)  ;; label = @10
                        local.get 3
                        local.get 2
                        i32.const 20
                        i32.mul
                        i32.add
                        local.tee 0
                        i32.const 20
                        i32.sub
                        i32.load
                        local.tee 9
                        local.get 0
                        i32.load
                        local.tee 13
                        i32.eq
                        if  ;; label = @11
                          local.get 0
                          i32.const 12
                          i32.sub
                          i32.load
                          local.tee 9
                          local.get 0
                          i32.const 16
                          i32.sub
                          i32.load
                          local.tee 13
                          local.get 9
                          local.get 13
                          i32.lt_s
                          select
                          local.get 0
                          i32.load offset=8
                          local.tee 9
                          local.get 0
                          i32.load offset=4
                          local.tee 0
                          local.get 0
                          local.get 9
                          i32.gt_s
                          select
                          i32.lt_s
                          br 1 (;@10;)
                        end
                        local.get 9
                        local.get 13
                        i32.lt_s
                      end
                      local.get 2
                      i32.or
                    end
                    local.tee 0
                    i32.const 20
                    i32.mul
                    i32.add
                    local.tee 2
                    v128.load align=4
                    v128.store align=4
                    local.get 1
                    local.get 2
                    i32.load offset=16
                    i32.store offset=16
                    local.get 0
                    local.set 1
                    local.get 0
                    i32.const 1
                    i32.shl
                    local.tee 2
                    local.get 4
                    i32.le_u
                    br_if 0 (;@8;)
                  end
                  local.get 0
                  i32.const 2
                  i32.lt_u
                  br_if 0 (;@7;)
                  local.get 10
                  local.get 11
                  local.get 10
                  local.get 11
                  i32.lt_s
                  select
                  local.set 13
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 7
                      local.get 3
                      local.get 0
                      i32.const 1
                      i32.shr_u
                      local.tee 1
                      i32.const 20
                      i32.mul
                      i32.add
                      local.tee 2
                      i32.const 20
                      i32.sub
                      local.tee 9
                      i32.load
                      local.tee 12
                      i32.eq
                      if  ;; label = @10
                        local.get 2
                        i32.const 12
                        i32.sub
                        i32.load
                        local.tee 12
                        local.get 2
                        i32.const 16
                        i32.sub
                        i32.load
                        local.tee 2
                        local.get 2
                        local.get 12
                        i32.gt_s
                        select
                        local.get 13
                        i32.lt_s
                        br_if 1 (;@9;)
                        local.get 0
                        local.set 1
                        br 3 (;@7;)
                      end
                      local.get 7
                      local.get 12
                      i32.gt_s
                      br_if 0 (;@9;)
                      local.get 0
                      local.set 1
                      br 2 (;@7;)
                    end
                    local.get 6
                    local.get 0
                    i32.const 20
                    i32.mul
                    i32.add
                    local.tee 2
                    local.get 9
                    v128.load align=4
                    v128.store align=4
                    local.get 2
                    local.get 9
                    i32.load offset=16
                    i32.store offset=16
                    local.get 0
                    i32.const 3
                    i32.gt_u
                    local.get 1
                    local.set 0
                    br_if 0 (;@8;)
                  end
                end
                local.get 3
                local.get 1
                i32.const 20
                i32.mul
                i32.add
                local.tee 0
                i32.const 8
                i32.sub
                local.get 14
                i64.store align=4
                local.get 0
                i32.const 12
                i32.sub
                local.get 10
                i32.store
                local.get 0
                i32.const 16
                i32.sub
                local.get 11
                i32.store
                local.get 0
                i32.const 20
                i32.sub
                local.get 7
                i32.store
                local.get 4
                i32.const 1
                i32.sub
                local.tee 4
                br_if 0 (;@6;)
              end
            end
            br 3 (;@1;)
          end
          local.get 1
          local.get 2
          i32.const 1
          i32.sub
          i32.const 1
          i32.shr_u
          i32.const 20
          i32.mul
          i32.add
          local.tee 4
          i32.load
          local.set 10
          local.get 4
          i32.load offset=4
          local.set 6
          local.get 4
          i32.load offset=8
          local.set 11
          local.get 8
          local.get 4
          i32.load offset=16
          i32.store offset=24
          local.get 8
          local.get 4
          v128.load align=4
          v128.store offset=8 align=8
          local.get 4
          local.get 1
          local.get 2
          i32.const 20
          i32.mul
          i32.add
          i32.const 20
          i32.sub
          local.tee 5
          i32.load offset=16
          i32.store offset=16
          local.get 4
          local.get 5
          i64.load offset=8 align=4
          i64.store offset=8 align=4
          local.get 4
          local.get 5
          i64.load align=4
          i64.store align=4
          local.get 5
          local.get 8
          i32.load offset=24
          i32.store offset=16
          local.get 5
          local.get 8
          i64.load offset=16
          i64.store offset=8 align=4
          local.get 5
          local.get 8
          i64.load offset=8
          i64.store align=4
          local.get 11
          local.get 6
          local.get 6
          local.get 11
          i32.gt_s
          select
          local.set 11
          local.get 1
          local.tee 4
          local.set 6
          loop  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 10
                local.get 6
                i32.load
                local.tee 7
                i32.eq
                if  ;; label = @7
                  local.get 6
                  i32.load offset=8
                  local.tee 7
                  local.get 6
                  i32.load offset=4
                  local.tee 9
                  local.get 7
                  local.get 9
                  i32.lt_s
                  select
                  local.get 11
                  i32.lt_s
                  br_if 1 (;@6;)
                  br 2 (;@5;)
                end
                local.get 7
                local.get 10
                i32.ge_s
                br_if 1 (;@5;)
              end
              local.get 8
              local.get 6
              i32.load offset=16
              i32.store offset=24
              local.get 8
              local.get 6
              v128.load align=4
              v128.store offset=8 align=8
              local.get 6
              local.get 4
              i32.load offset=16
              i32.store offset=16
              local.get 6
              local.get 4
              i64.load offset=8 align=4
              i64.store offset=8 align=4
              local.get 6
              local.get 4
              i64.load align=4
              i64.store align=4
              local.get 4
              local.get 8
              i32.load offset=24
              i32.store offset=16
              local.get 4
              local.get 8
              i64.load offset=16
              i64.store offset=8 align=4
              local.get 4
              local.get 8
              i64.load offset=8
              i64.store align=4
              local.get 4
              i32.const 20
              i32.add
              local.set 4
            end
            local.get 6
            i32.const 20
            i32.add
            local.tee 6
            local.get 5
            i32.lt_u
            br_if 0 (;@4;)
          end
          local.get 8
          local.get 4
          i32.load offset=16
          i32.store offset=24
          local.get 8
          local.get 4
          v128.load align=4
          v128.store offset=8 align=8
          local.get 4
          local.get 5
          i32.load offset=16
          i32.store offset=16
          local.get 4
          local.get 5
          i64.load offset=8 align=4
          i64.store offset=8 align=4
          local.get 4
          local.get 5
          i64.load align=4
          i64.store align=4
          local.get 5
          local.get 8
          i32.load offset=24
          i32.store offset=16
          local.get 5
          local.get 8
          i64.load offset=16
          i64.store offset=8 align=4
          local.get 5
          local.get 8
          i64.load offset=8
          i64.store align=4
          local.get 0
          i32.const 1
          i32.sub
          local.tee 0
          local.get 1
          local.get 4
          local.get 1
          i32.sub
          i32.const 20
          i32.div_s
          local.tee 4
          local.get 3
          call $fn_5836
          local.get 1
          local.get 4
          i32.const 1
          i32.add
          local.tee 4
          i32.const 20
          i32.mul
          i32.add
          local.set 1
          local.get 2
          local.get 4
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
      i32.const 20
      i32.mul
      i32.add
      i32.const 20
      i32.sub
      local.set 7
      local.get 1
      i32.const 20
      i32.add
      local.set 4
      local.get 1
      local.set 0
      loop  ;; label = @2
        local.get 0
        local.set 2
        local.get 4
        local.set 0
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.load offset=20
            local.tee 5
            local.get 2
            i32.load
            local.tee 3
            i32.eq
            if  ;; label = @5
              local.get 2
              i32.load offset=28
              local.tee 6
              local.get 2
              i32.load offset=24
              local.tee 10
              local.get 6
              local.get 10
              i32.lt_s
              select
              local.tee 11
              local.get 2
              i32.load offset=8
              local.tee 3
              local.get 2
              i32.load offset=4
              local.tee 4
              local.get 3
              local.get 4
              i32.lt_s
              select
              i32.lt_s
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 3
            local.get 5
            i32.le_s
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=28
            local.tee 6
            local.get 2
            i32.load offset=24
            local.tee 10
            local.get 6
            local.get 10
            i32.lt_s
            select
            local.set 11
          end
          local.get 2
          i64.load offset=32 align=4
          local.set 14
          local.get 0
          local.get 0
          i32.const 20
          i32.sub
          local.tee 4
          v128.load align=4
          v128.store align=4
          local.get 0
          local.get 4
          i32.load offset=16
          i32.store offset=16
          local.get 0
          local.set 3
          block  ;; label = @4
            local.get 1
            local.get 4
            i32.ge_u
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 4
              local.set 2
              block  ;; label = @6
                local.get 3
                i32.const 40
                i32.sub
                i32.load
                local.tee 9
                local.get 5
                i32.eq
                if  ;; label = @7
                  local.get 11
                  local.get 3
                  i32.const 32
                  i32.sub
                  i32.load
                  local.tee 9
                  local.get 3
                  i32.const 36
                  i32.sub
                  i32.load
                  local.tee 13
                  local.get 9
                  local.get 13
                  i32.lt_s
                  select
                  i32.lt_s
                  br_if 1 (;@6;)
                  br 3 (;@4;)
                end
                local.get 5
                local.get 9
                i32.lt_s
                br_if 0 (;@6;)
                br 2 (;@4;)
              end
              local.get 2
              local.get 2
              i32.const 20
              i32.sub
              local.tee 4
              v128.load align=4
              v128.store align=4
              local.get 2
              local.get 4
              i32.load offset=16
              i32.store offset=16
              local.get 2
              local.set 3
              local.get 1
              local.get 4
              i32.lt_u
              br_if 0 (;@5;)
            end
          end
          local.get 4
          local.get 5
          i32.store
          local.get 3
          i32.const 8
          i32.sub
          local.get 14
          i64.store align=4
          local.get 3
          i32.const 12
          i32.sub
          local.get 6
          i32.store
          local.get 3
          i32.const 16
          i32.sub
          local.get 10
          i32.store
        end
        local.get 0
        i32.const 20
        i32.add
        local.tee 4
        local.get 7
        i32.le_u
        br_if 0 (;@2;)
      end
    end
    local.get 8
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 5837
  ;; Public source: check_inverse_on_empty_return(SkRegion*, SkPath const&, SkRegion const&) | src/core/SkRegion_path.cpp | match: likely
  (func $fn_5837 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    i32.const 2
    i32.and
    if  ;; label = @1
      local.get 0
      local.get 2
      call $fn_1530
      local.get 0
      i32.load offset=16
      i32.const -1
      i32.ne
      return
    end
    local.get 0
    call $fn_970)
  ;; Function 5838
  ;; Public source: SkRgnBuilder::~SkRgnBuilder() | src/core/SkRegion_path.cpp | match: exact
  ;; Initial table slot: 1147
  (func $fn_5838 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 914516
    i32.store
    local.get 0
    i32.load offset=12
    call $free_if_nonzero_208
    local.get 0
    call $fn_410)
  ;; Function 5839
  ;; Public source: SkScan::PathRequiresTiling(SkIRect const&) | src/core/SkScan_Path.cpp | match: likely
  (func $fn_5839 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 1
    global.set 0
    local.get 1
    i32.const 28
    i32.add
    local.tee 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 2
    i32.const -1
    i32.store offset=16
    local.get 1
    i32.const 8
    i32.add
    local.get 0
    call $fn_1126
    local.set 0
    local.get 1
    v128.const i32x4 0xffffc001 0xffffc001 0x00003fff 0x00003fff
    v128.store offset=48
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=8
        local.tee 3
        i64.extend_i32_s
        local.get 0
        i32.load
        local.tee 4
        i64.extend_i32_s
        i64.sub
        local.tee 7
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=12
        local.tee 5
        i64.extend_i32_s
        local.get 0
        i32.load offset=4
        local.tee 6
        i64.extend_i32_s
        i64.sub
        local.tee 8
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 7
        local.get 8
        i64.or
        i64.const 2147483647
        i64.gt_u
        br_if 0 (;@2;)
        local.get 5
        i32.const 16383
        i32.gt_s
        br_if 0 (;@2;)
        local.get 3
        i32.const 16383
        i32.gt_s
        br_if 0 (;@2;)
        local.get 4
        i32.const -16383
        i32.lt_s
        br_if 0 (;@2;)
        i32.const 0
        local.get 6
        i32.const -16384
        i32.gt_s
        br_if 1 (;@1;)
        drop
      end
      local.get 2
      local.get 0
      local.get 1
      i32.const 48
      i32.add
      i32.const 1
      call $fn_2059
      i32.const 1
    end
    local.get 0
    call $via_picture_recorder_finish_368
    local.get 2
    call $via_picture_recorder_finish_368
    local.get 1
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 5840
  ;; Public source: walk_simple_edges(SkEdge*, SkBlitter*, int, int) | src/core/SkScan_Path.cpp | match: close
  (func $fn_5840 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      local.get 0
      i32.load offset=20
      local.tee 2
      local.get 0
      i32.load offset=4
      local.tee 6
      i32.load offset=20
      local.tee 7
      local.get 2
      local.get 7
      i32.gt_s
      select
      local.tee 5
      i32.gt_s
      br_if 0 (;@1;)
      local.get 3
      i32.const 1
      i32.sub
      local.set 13
      loop  ;; label = @2
        local.get 3
        local.get 5
        i32.le_s
        br_if 1 (;@1;)
        local.get 6
        i32.load offset=4
        local.set 7
        loop  ;; label = @3
          local.get 13
          local.get 6
          i32.load offset=24
          local.tee 2
          local.get 0
          i32.load offset=24
          local.tee 8
          local.get 2
          local.get 8
          i32.lt_s
          select
          local.tee 2
          local.get 2
          local.get 13
          i32.gt_s
          select
          local.tee 10
          local.get 5
          i32.lt_s
          br_if 2 (;@1;)
          local.get 10
          local.get 5
          i32.sub
          local.set 11
          local.get 6
          i32.load offset=12
          local.set 2
          local.get 0
          i32.load offset=12
          local.set 8
          block  ;; label = @4
            local.get 0
            i32.load offset=16
            local.tee 12
            local.get 6
            i32.load offset=16
            local.tee 14
            i32.or
            i32.eqz
            if  ;; label = @5
              local.get 8
              i32.const 32768
              i32.add
              i32.const 16
              i32.shr_s
              local.tee 4
              local.get 2
              i32.const 32768
              i32.add
              i32.const 16
              i32.shr_s
              local.tee 9
              local.get 4
              local.get 9
              i32.gt_s
              select
              local.tee 12
              local.get 4
              local.get 9
              local.get 4
              local.get 9
              i32.lt_s
              select
              local.tee 4
              i32.gt_s
              if  ;; label = @6
                local.get 1
                local.get 4
                local.get 5
                local.get 12
                local.get 4
                i32.sub
                local.get 11
                i32.const 1
                i32.add
                local.get 1
                i32.load
                i32.load offset=20
                call_indirect (type 9)
              end
              local.get 10
              i32.const 1
              i32.add
              local.set 5
              br 1 (;@4;)
            end
            loop  ;; label = @5
              local.get 8
              i32.const 32768
              i32.add
              i32.const 16
              i32.shr_s
              local.tee 4
              local.get 2
              i32.const 32768
              i32.add
              i32.const 16
              i32.shr_s
              local.tee 9
              local.get 4
              local.get 9
              i32.gt_s
              select
              local.tee 15
              local.get 4
              local.get 9
              local.get 4
              local.get 9
              i32.lt_s
              select
              local.tee 4
              i32.gt_s
              if  ;; label = @6
                local.get 1
                local.get 4
                local.get 5
                local.get 15
                local.get 4
                i32.sub
                local.get 1
                i32.load
                i32.load offset=8
                call_indirect (type 6)
              end
              local.get 5
              i32.const 1
              i32.add
              local.set 5
              local.get 2
              local.get 14
              i32.add
              local.set 2
              local.get 8
              local.get 12
              i32.add
              local.set 8
              local.get 11
              i32.const 0
              i32.gt_s
              local.get 11
              i32.const 1
              i32.sub
              local.set 11
              br_if 0 (;@5;)
            end
          end
          local.get 0
          local.get 8
          i32.store offset=12
          local.get 6
          local.get 2
          i32.store offset=12
          block (result i32)  ;; label = @4
            local.get 7
            local.get 0
            i32.load offset=24
            local.get 10
            i32.ne
            br_if 0 (;@4;)
            drop
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=30
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              local.get 0
              i32.load
              i32.load offset=8
              call_indirect (type 1)
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              br 1 (;@4;)
            end
            local.get 7
            i32.load offset=20
            local.tee 0
            local.get 3
            i32.ge_s
            br_if 3 (;@1;)
            local.get 0
            local.get 5
            i32.ne
            br_if 3 (;@1;)
            local.get 7
            local.tee 0
            i32.load offset=4
          end
          local.set 2
          block  ;; label = @4
            local.get 10
            local.get 6
            i32.load offset=24
            i32.ne
            br_if 0 (;@4;)
            local.get 6
            i32.load8_u offset=30
            if  ;; label = @5
              local.get 6
              local.get 6
              i32.load
              i32.load offset=8
              call_indirect (type 1)
              br_if 1 (;@4;)
            end
            local.get 2
            i32.load offset=20
            local.tee 7
            local.get 3
            i32.ge_s
            br_if 3 (;@1;)
            local.get 2
            local.set 6
            local.get 5
            local.get 7
            i32.eq
            br_if 2 (;@2;)
            br 3 (;@1;)
          end
          local.get 2
          local.set 7
          local.get 3
          local.get 5
          i32.gt_s
          br_if 0 (;@3;)
        end
      end
    end)
  ;; Function 5841
  ;; Public source: SkPathRaw::isRect() const | src/core/SkPathRaw.cpp | match: exact
  (func $fn_5841 (type 2) (param i32 i32)
    (local i32 i64 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    local.get 2
    local.get 1
    i64.load align=4
    local.tee 3
    i64.store offset=24
    local.get 2
    local.get 1
    i64.load offset=8 align=4
    local.tee 4
    i64.store offset=16
    local.get 1
    i32.load8_u offset=48
    local.set 1
    local.get 2
    local.get 3
    i64.store offset=8
    local.get 2
    local.get 4
    i64.store
    local.get 2
    i32.const 32
    i32.add
    local.get 2
    i32.const 8
    i32.add
    local.get 2
    local.get 1
    i32.const 0
    call $fn_2670
    i32.const 1
    local.set 1
    block  ;; label = @1
      local.get 2
      i32.load8_u offset=60
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 2
        v128.load offset=32 align=4
        v128.store align=4
        br 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store8
      i32.const 0
      local.set 1
    end
    local.get 0
    local.get 1
    i32.store8 offset=16
    local.get 2
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 5842
  ;; Public source: SkAAClip::Builder::Blitter::blitAntiH(int, int, unsigned char const*, short const*) | src/core/SkAAClip.cpp | match: exact
  ;; Initial table slot: 1133
  (func $fn_5842 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=28
    local.get 2
    i32.gt_s
    if  ;; label = @1
      local.get 0
      local.get 2
      i32.store offset=28
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 5
      i32.const -2147483646
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 5
      i32.sub
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      local.get 0
      i32.load offset=20
      local.tee 5
      local.get 2
      i32.const 1
      i32.sub
      i32.const 0
      local.get 0
      i32.load offset=24
      local.get 5
      i32.sub
      call $fn_874
    end
    local.get 0
    local.get 2
    i32.store offset=12
    local.get 4
    i32.load16_s
    local.tee 5
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 5
        i32.const 65535
        i32.and
        local.tee 6
        local.get 1
        local.get 0
        i32.load offset=20
        local.tee 7
        i32.sub
        i32.const 0
        local.get 1
        local.get 7
        i32.lt_s
        select
        i32.add
        local.get 0
        i32.load offset=24
        local.tee 8
        local.get 1
        local.get 6
        i32.add
        local.tee 5
        i32.sub
        i32.const 0
        local.get 5
        local.get 8
        i32.gt_s
        select
        i32.add
        local.tee 8
        if  ;; label = @3
          local.get 0
          i32.load offset=16
          local.get 1
          local.get 7
          local.get 1
          local.get 7
          i32.gt_s
          select
          local.get 2
          local.get 3
          i32.load8_u
          local.get 8
          call $fn_874
        end
        local.get 3
        local.get 6
        i32.add
        local.set 3
        local.get 5
        local.set 1
        local.get 4
        local.get 6
        i32.const 1
        i32.shl
        i32.add
        local.tee 4
        i32.load16_s
        local.tee 5
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
      end
    end)
  ;; Function 5843
  ;; Public source: SkAAClip::Builder::Blitter::~Blitter() | src/core/SkAAClip.cpp | match: exact
  ;; Initial table slot: 1131, 1141
  (func $fn_5843 (type 0) (param i32)
    local.get 0
    call $fn_410
    call $free)
  ;; Function 5844
  (func $fn_5844 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 0
    v128.load align=4
    v128.store offset=32 align=8
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 32
          i32.add
          local.tee 4
          local.get 4
          local.get 1
          call $fn_248
          i32.eqz
          if  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                br_table 0 (;@6;) 1 (;@5;) 3 (;@3;)
              end
              local.get 0
              i32.load offset=16
              drop
              br 4 (;@1;)
            end
            block  ;; label = @5
              local.get 0
              i32.load offset=16
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.const 1
              i32.atomic.rmw.sub
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=16
              call $free_if_nonzero_208
            end
            local.get 0
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=4
            local.get 0
            i32.const 0
            i32.store offset=16
            br 3 (;@1;)
          end
          local.get 3
          i32.load offset=32
          local.tee 4
          local.get 0
          i32.load
          i32.ne
          br_if 1 (;@2;)
          local.get 3
          i32.load offset=36
          local.get 0
          i32.load offset=4
          i32.ne
          br_if 1 (;@2;)
          local.get 3
          i32.load offset=40
          local.get 0
          i32.load offset=8
          i32.ne
          br_if 1 (;@2;)
          local.get 3
          i32.load offset=44
          local.get 0
          i32.load offset=12
          i32.ne
          br_if 1 (;@2;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;)
            end
            block  ;; label = @5
              local.get 0
              i32.load offset=16
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.const 1
              i32.atomic.rmw.sub
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=16
              call $free_if_nonzero_208
            end
            local.get 0
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=4
            local.get 0
            i32.const 0
            i32.store offset=16
            br 3 (;@1;)
          end
          local.get 0
          i32.load offset=16
          drop
          br 2 (;@1;)
        end
        unreachable
      end
      block  ;; label = @2
        local.get 2
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 4
        local.get 3
        i32.load offset=36
        local.get 3
        i32.load offset=40
        local.get 3
        i32.load offset=44
        call $fn_932
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 3
        i32.const 32
        i32.add
        call $fn_3596
        drop
        br 1 (;@1;)
      end
      local.get 3
      i32.const 0
      i32.store offset=28
      local.get 3
      i32.const 12
      i32.add
      local.tee 4
      local.get 1
      call $fn_3596
      drop
      local.get 0
      local.get 4
      local.get 2
      call $fn_2666
      local.get 3
      i32.load offset=28
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.atomic.rmw.sub
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=28
      call $free_if_nonzero_208
    end
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 5845
  ;; Public source: SkAAClip::operator=(SkAAClip const&) | src/core/SkAAClip.cpp | match: likely
  (func $fn_5845 (type 2) (param i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.eq
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=16
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const 1
        i32.atomic.rmw.sub
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=16
        call $free_if_nonzero_208
      end
      local.get 0
      local.get 1
      v128.load align=4
      v128.store align=4
      local.get 0
      local.get 1
      i32.load offset=16
      local.tee 0
      i32.store offset=16
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.atomic.rmw.add
      drop
    end)
  ;; Function 5846
  ;; Public source: SkAAClip::Builder::finish(SkAAClip*) | src/core/SkAAClip.cpp | match: close
  (func $fn_5846 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128)
    local.get 0
    i32.const 0
    call $fn_5847
    drop
    block  ;; label = @1
      local.get 0
      i32.load offset=28
      local.tee 8
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 0
        i32.load offset=20
        local.tee 2
        local.get 8
        i32.const 12
        i32.mul
        i32.add
        local.set 5
        loop  ;; label = @3
          local.get 2
          i32.load offset=8
          i32.load offset=12
          local.get 3
          i32.add
          local.set 3
          local.get 2
          i32.const 12
          i32.add
          local.tee 2
          local.get 5
          i32.lt_u
          br_if 0 (;@3;)
        end
        local.get 3
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        local.get 1
        i32.load offset=16
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 1
        i32.atomic.rmw.sub
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=16
        call $free_if_nonzero_208
      end
      local.get 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 1
      i32.const 0
      i32.store offset=16
      return
    end
    local.get 0
    i32.load offset=4
    local.set 6
    local.get 0
    local.get 0
    i32.load offset=44
    local.tee 7
    i32.store offset=4
    local.get 8
    i32.const 3
    i32.shl
    local.tee 9
    local.get 3
    i32.add
    i32.const 12
    i32.add
    i32.const 2
    call $fn_313
    local.tee 4
    i32.const 1
    i32.atomic.store
    local.get 4
    local.get 3
    i32.store offset=8
    local.get 4
    local.get 8
    i32.store offset=4
    local.get 4
    i32.const 12
    i32.add
    local.set 8
    local.get 5
    local.get 0
    i32.load offset=20
    local.tee 2
    i32.gt_u
    if  ;; label = @1
      local.get 6
      local.get 7
      i32.sub
      local.set 10
      local.get 8
      local.get 9
      i32.add
      local.tee 9
      local.set 6
      local.get 8
      local.set 3
      loop  ;; label = @2
        local.get 2
        i32.load
        local.set 7
        local.get 3
        local.get 6
        local.get 9
        i32.sub
        i32.store offset=4
        local.get 3
        local.get 7
        local.get 10
        i32.add
        i32.store
        local.get 2
        i32.load offset=8
        local.tee 11
        i32.load offset=12
        local.tee 7
        if  ;; label = @3
          local.get 6
          local.get 11
          i32.load offset=4
          local.get 7
          memory.copy
        end
        local.get 3
        i32.const 8
        i32.add
        local.set 3
        local.get 6
        local.get 7
        i32.add
        local.set 6
        local.get 2
        i32.const 12
        i32.add
        local.tee 2
        local.get 5
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=16
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 1
      i32.atomic.rmw.sub
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=16
      call $free_if_nonzero_208
    end
    local.get 1
    local.get 0
    v128.load align=4
    v128.store align=4
    local.get 1
    local.get 4
    i32.store offset=16
    local.get 1
    local.get 1
    i32.load offset=4
    local.get 8
    local.get 4
    i32.load offset=4
    i32.const 3
    i32.shl
    i32.add
    i32.const 8
    i32.sub
    i32.load
    i32.add
    i32.const 1
    i32.add
    i32.store offset=12
    block (result i32)  ;; label = @1
      i32.const 0
      local.set 2
      i32.const 0
      local.get 1
      i32.load offset=16
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      drop
      local.get 7
      i32.const 12
      i32.add
      local.set 4
      local.get 1
      i32.load offset=8
      local.get 1
      i32.load
      i32.sub
      local.set 8
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 7
                i32.load offset=4
                local.tee 5
                i32.const 0
                i32.gt_s
                if  ;; label = @7
                  local.get 4
                  local.get 5
                  i32.const 3
                  i32.shl
                  i32.add
                  local.set 9
                  local.get 4
                  local.set 6
                  loop  ;; label = @8
                    local.get 9
                    local.get 6
                    i32.load offset=4
                    i32.add
                    local.set 0
                    local.get 8
                    local.set 3
                    block  ;; label = @9
                      loop  ;; label = @10
                        local.get 0
                        i32.load8_u offset=1
                        br_if 1 (;@9;)
                        local.get 0
                        i32.load8_u
                        local.set 10
                        local.get 0
                        i32.const 2
                        i32.add
                        local.set 0
                        local.get 3
                        local.get 10
                        i32.sub
                        local.tee 3
                        i32.const 0
                        i32.gt_s
                        br_if 0 (;@10;)
                      end
                      local.get 2
                      i32.const 1
                      i32.add
                      local.set 2
                      local.get 6
                      i32.const 8
                      i32.add
                      local.tee 6
                      local.get 9
                      i32.lt_u
                      br_if 1 (;@8;)
                    end
                  end
                  local.get 2
                  local.get 5
                  i32.eq
                  br_if 1 (;@6;)
                  local.get 2
                  i32.eqz
                  br_if 5 (;@2;)
                  local.get 4
                  local.get 2
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 11
                  i32.const 8
                  i32.sub
                  i32.load
                  i32.const 1
                  i32.add
                  local.set 3
                  local.get 2
                  local.get 5
                  i32.ge_s
                  br_if 4 (;@3;)
                  local.get 5
                  local.get 2
                  local.tee 0
                  i32.sub
                  local.tee 6
                  i32.const 4
                  i32.gt_u
                  br_if 2 (;@5;)
                  br 3 (;@4;)
                end
                local.get 5
                br_if 4 (;@2;)
              end
              local.get 7
              i32.const 1
              i32.atomic.rmw.sub
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 1
                i32.load offset=16
                call $free_if_nonzero_208
              end
              local.get 1
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=4
              local.get 1
              i32.const 0
              i32.store offset=16
              i32.const 0
              br 4 (;@1;)
            end
            local.get 4
            i32.const 24
            i32.add
            local.set 13
            local.get 4
            i32.const 16
            i32.add
            local.set 14
            local.get 4
            i32.const 8
            i32.add
            local.set 15
            local.get 2
            local.get 6
            local.get 6
            i32.const 3
            i32.and
            local.tee 0
            i32.const 4
            local.get 0
            select
            i32.sub
            local.tee 12
            i32.add
            local.set 0
            local.get 3
            i32x4.splat
            local.set 17
            i32.const 0
            local.set 6
            loop  ;; label = @5
              local.get 4
              local.get 2
              local.get 6
              i32.add
              i32.const 3
              i32.shl
              local.tee 9
              i32.add
              local.tee 10
              local.get 10
              v128.load align=4
              local.get 10
              v128.load offset=16 align=4
              i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
              local.get 17
              i32x4.sub
              local.tee 16
              v128.store32_lane 0
              local.get 9
              local.get 15
              i32.add
              local.get 16
              v128.store32_lane 1
              local.get 9
              local.get 14
              i32.add
              local.get 16
              v128.store32_lane 2
              local.get 9
              local.get 13
              i32.add
              local.get 16
              v128.store32_lane 3
              local.get 6
              i32.const 4
              i32.add
              local.tee 6
              local.get 12
              i32.ne
              br_if 0 (;@5;)
            end
          end
          loop  ;; label = @4
            local.get 4
            local.get 0
            i32.const 3
            i32.shl
            i32.add
            local.tee 6
            local.get 6
            i32.load
            local.get 3
            i32.sub
            i32.store
            local.get 0
            i32.const 1
            i32.add
            local.tee 0
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 7
        i32.load offset=8
        local.get 5
        local.get 2
        i32.sub
        local.tee 5
        i32.const 3
        i32.shl
        i32.add
        local.tee 0
        if  ;; label = @3
          local.get 4
          local.get 11
          local.get 0
          memory.copy
        end
        local.get 1
        local.get 1
        i32.load offset=4
        local.get 3
        i32.add
        i32.store offset=4
        local.get 7
        local.get 5
        i32.store offset=4
      end
      local.get 4
      local.get 5
      i32.const 3
      i32.shl
      i32.add
      local.tee 4
      local.set 0
      loop  ;; label = @2
        local.get 0
        i32.const 8
        i32.sub
        local.set 2
        local.get 4
        local.get 0
        i32.const 4
        i32.sub
        i32.load
        i32.add
        local.set 0
        local.get 8
        local.set 3
        block  ;; label = @3
          loop  ;; label = @4
            local.get 0
            i32.load8_u offset=1
            br_if 1 (;@3;)
            local.get 0
            i32.load8_u
            local.set 6
            local.get 0
            i32.const 2
            i32.add
            local.set 0
            local.get 3
            local.get 6
            i32.sub
            local.tee 3
            i32.const 0
            i32.gt_s
            br_if 0 (;@4;)
          end
          local.get 2
          local.set 0
          br 1 (;@2;)
        end
      end
      local.get 4
      local.get 2
      i32.sub
      i32.const 3
      i32.shr_s
      local.tee 0
      i32.const 2
      i32.ge_s
      if  ;; label = @2
        local.get 7
        i32.load offset=8
        local.tee 3
        if  ;; label = @3
          local.get 4
          i32.const 1
          local.get 0
          i32.sub
          i32.const 3
          i32.shl
          i32.add
          local.get 4
          local.get 3
          memory.copy
        end
        local.get 1
        local.get 1
        i32.load offset=4
        local.get 2
        i32.load
        i32.add
        i32.const 1
        i32.add
        i32.store offset=12
        local.get 7
        local.get 7
        i32.load offset=4
        local.get 0
        i32.sub
        i32.const 1
        i32.add
        i32.store offset=4
      end
      i32.const 1
    end
    if (result i32)  ;; label = @1
      block (result i32)  ;; label = @2
        i32.const 0
        local.get 1
        local.tee 9
        i32.load offset=16
        local.tee 11
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 11
        i32.const 12
        i32.add
        local.tee 5
        local.get 11
        i32.load offset=4
        local.tee 13
        i32.const 3
        i32.shl
        i32.add
        local.set 10
        local.get 5
        local.set 7
        local.get 1
        i32.load offset=8
        local.tee 14
        local.get 1
        i32.load
        local.tee 15
        i32.sub
        local.tee 8
        local.set 6
        local.get 8
        local.set 3
        block  ;; label = @3
          loop  ;; label = @4
            local.get 7
            local.get 10
            i32.ge_u
            br_if 1 (;@3;)
            local.get 10
            local.get 7
            i32.load offset=4
            i32.add
            local.set 0
            i32.const 0
            local.set 4
            local.get 8
            local.set 2
            loop  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load8_u offset=1
                if  ;; label = @7
                  local.get 0
                  local.set 1
                  br 1 (;@6;)
                end
                local.get 4
                local.get 0
                i32.load8_u
                local.tee 12
                i32.add
                local.set 4
                local.get 0
                i32.const 2
                i32.add
                local.tee 1
                local.set 0
                local.get 2
                local.get 12
                i32.sub
                local.tee 2
                i32.const 0
                i32.gt_s
                br_if 1 (;@5;)
              end
            end
            local.get 4
            local.set 0
            block  ;; label = @5
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              i32.const 0
              local.set 0
              local.get 2
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              loop  ;; label = @6
                i32.const 0
                local.get 0
                local.get 1
                i32.load8_u
                local.tee 12
                i32.add
                local.get 1
                i32.load8_u offset=1
                select
                local.set 0
                local.get 1
                i32.const 2
                i32.add
                local.set 1
                local.get 2
                local.get 12
                i32.sub
                local.tee 2
                i32.const 0
                i32.gt_s
                br_if 0 (;@6;)
              end
            end
            local.get 7
            i32.const 8
            i32.add
            local.set 7
            local.get 0
            local.get 3
            local.get 0
            local.get 3
            i32.lt_s
            select
            local.tee 3
            local.get 4
            local.get 6
            local.get 4
            local.get 6
            i32.lt_s
            select
            local.tee 6
            i32.or
            br_if 0 (;@4;)
          end
          i32.const 1
          br 1 (;@2;)
        end
        local.get 6
        local.get 8
        i32.eq
        if  ;; label = @3
          local.get 11
          i32.const 1
          i32.atomic.rmw.sub
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 9
            i32.load offset=16
            call $free_if_nonzero_208
          end
          local.get 9
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          local.get 9
          i32.const 0
          i32.store offset=16
          i32.const 0
          br 1 (;@2;)
        end
        local.get 9
        local.get 14
        local.get 3
        i32.sub
        i32.store offset=8
        local.get 9
        local.get 6
        local.get 15
        i32.add
        i32.store
        block  ;; label = @3
          local.get 13
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 3
          i32.eqz
          if  ;; label = @4
            local.get 6
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
            loop  ;; label = @5
              local.get 10
              local.get 5
              i32.load offset=4
              local.tee 3
              i32.add
              local.set 1
              i32.const 0
              local.set 2
              local.get 6
              local.set 0
              block  ;; label = @6
                loop  ;; label = @7
                  local.get 1
                  i32.load8_u
                  local.tee 8
                  local.get 0
                  i32.le_u
                  if  ;; label = @8
                    local.get 2
                    i32.const 2
                    i32.add
                    local.set 2
                    local.get 1
                    i32.const 2
                    i32.add
                    local.set 1
                    local.get 0
                    local.get 8
                    i32.sub
                    local.tee 0
                    br_if 1 (;@7;)
                    br 2 (;@6;)
                  end
                end
                local.get 1
                local.get 8
                local.get 0
                i32.sub
                i32.store8
                local.get 5
                i32.load offset=4
                local.set 3
              end
              local.get 5
              local.get 2
              local.get 3
              i32.add
              i32.store offset=4
              local.get 5
              i32.const 8
              i32.add
              local.tee 5
              local.get 10
              i32.lt_u
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 6
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            loop  ;; label = @5
              local.get 10
              local.get 5
              i32.load offset=4
              i32.add
              local.set 2
              local.get 8
              local.set 0
              local.get 6
              local.set 4
              i32.const 0
              local.set 7
              block  ;; label = @6
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.const 2
                    i32.add
                    local.set 1
                    local.get 0
                    local.get 2
                    i32.load8_u
                    local.tee 9
                    i32.sub
                    local.set 0
                    local.get 4
                    local.get 9
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 7
                    i32.const 2
                    i32.add
                    local.set 7
                    local.get 1
                    local.set 2
                    local.get 4
                    local.get 9
                    i32.sub
                    local.tee 4
                    br_if 1 (;@7;)
                    br 2 (;@6;)
                  end
                end
                local.get 2
                local.get 9
                local.get 4
                i32.sub
                i32.store8
              end
              local.get 0
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 1
                  i32.load8_u
                  local.set 2
                  local.get 1
                  i32.const 2
                  i32.add
                  local.set 1
                  local.get 0
                  local.get 2
                  i32.sub
                  local.tee 0
                  i32.const 0
                  i32.gt_s
                  br_if 0 (;@7;)
                end
              end
              local.get 3
              local.set 0
              block  ;; label = @6
                loop  ;; label = @7
                  local.get 1
                  i32.const 2
                  i32.sub
                  local.tee 1
                  i32.load8_u
                  local.tee 2
                  local.get 0
                  i32.le_s
                  if  ;; label = @8
                    local.get 0
                    local.get 2
                    i32.sub
                    local.tee 0
                    i32.const 0
                    i32.gt_s
                    br_if 1 (;@7;)
                    br 2 (;@6;)
                  end
                end
                local.get 1
                local.get 2
                local.get 0
                i32.sub
                i32.store8
              end
              local.get 5
              local.get 5
              i32.load offset=4
              local.get 7
              i32.add
              i32.store offset=4
              local.get 5
              i32.const 8
              i32.add
              local.tee 5
              local.get 10
              i32.lt_u
              br_if 0 (;@5;)
            end
            i32.const 1
            br 2 (;@2;)
          end
          local.get 8
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            loop  ;; label = @5
              local.get 10
              local.get 5
              i32.load offset=4
              i32.add
              local.set 1
              local.get 8
              local.set 2
              loop  ;; label = @6
                local.get 1
                i32.load8_u
                local.set 4
                local.get 1
                i32.const 2
                i32.add
                local.tee 0
                local.set 1
                local.get 2
                local.get 4
                i32.sub
                local.tee 2
                i32.const 0
                i32.gt_s
                br_if 0 (;@6;)
              end
              local.get 3
              local.set 1
              block  ;; label = @6
                loop  ;; label = @7
                  local.get 0
                  i32.const 2
                  i32.sub
                  local.tee 0
                  i32.load8_u
                  local.tee 2
                  local.get 1
                  i32.le_s
                  if  ;; label = @8
                    local.get 1
                    local.get 2
                    i32.sub
                    local.tee 1
                    i32.const 0
                    i32.gt_s
                    br_if 1 (;@7;)
                    br 2 (;@6;)
                  end
                end
                local.get 0
                local.get 2
                local.get 1
                i32.sub
                i32.store8
              end
              local.get 5
              i32.const 8
              i32.add
              local.tee 5
              local.get 10
              i32.lt_u
              br_if 0 (;@5;)
              br 2 (;@3;)
            end
            unreachable
          end
          loop  ;; label = @4
            local.get 10
            local.get 5
            i32.load offset=4
            i32.add
            local.set 0
            local.get 3
            local.set 1
            loop  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.const 2
                i32.sub
                local.tee 0
                i32.load8_u
                local.tee 8
                local.get 1
                i32.gt_s
                if  ;; label = @7
                  local.get 0
                  local.get 8
                  local.get 1
                  i32.sub
                  i32.store8
                  br 1 (;@6;)
                end
                local.get 1
                local.get 8
                i32.sub
                local.tee 1
                i32.const 0
                i32.gt_s
                br_if 1 (;@5;)
              end
            end
            local.get 5
            i32.const 8
            i32.add
            local.tee 5
            local.get 10
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        i32.const 0
      end
    else
      i32.const 0
    end
    drop)
  ;; Function 5847
  ;; Public source: SkAAClip::Builder::flushRow(bool) | src/core/SkAAClip.cpp | match: exact
  (func $fn_5847 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 16
    i32.add
    local.set 7
    block  ;; label = @1
      local.get 0
      i32.load offset=28
      local.tee 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=40
      local.tee 4
      local.get 0
      i32.load offset=20
      local.get 2
      i32.const 12
      i32.mul
      i32.add
      local.tee 3
      i32.const 8
      i32.sub
      local.tee 6
      i32.load
      local.tee 5
      i32.gt_s
      if  ;; label = @2
        local.get 4
        local.get 5
        i32.sub
        local.set 4
        local.get 3
        i32.const 4
        i32.sub
        i32.load
        local.set 3
        loop  ;; label = @3
          local.get 3
          i32.const 2
          call $fn_499
          local.get 3
          i32.load offset=4
          local.get 3
          i32.load offset=12
          i32.add
          local.tee 5
          i32.const 1
          i32.sub
          i32.const 0
          i32.store8
          local.get 5
          i32.const 2
          i32.sub
          i32.const 255
          local.get 4
          local.get 4
          i32.const 255
          i32.ge_s
          select
          local.tee 5
          i32.store8
          local.get 4
          local.get 5
          i32.sub
          local.tee 4
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
        end
        local.get 6
        local.get 0
        i32.load offset=40
        i32.store
      end
      local.get 2
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        i32.const 2
        i32.sub
        local.tee 3
        local.get 0
        i32.load offset=28
        local.tee 6
        i32.ge_s
        br_if 0 (;@2;)
        local.get 6
        local.get 2
        i32.const 1
        i32.sub
        local.tee 4
        i32.le_u
        br_if 0 (;@2;)
        block (result i32)  ;; label = @3
          i32.const 0
          local.get 0
          i32.load offset=20
          local.tee 2
          local.get 3
          i32.const 12
          i32.mul
          i32.add
          local.tee 5
          i32.load offset=8
          local.tee 3
          i32.load offset=12
          local.tee 6
          local.get 2
          local.get 4
          i32.const 12
          i32.mul
          i32.add
          local.tee 2
          i32.load offset=8
          local.tee 8
          i32.load offset=12
          i32.ne
          br_if 0 (;@3;)
          drop
          i32.const 1
          local.get 6
          i32.eqz
          br_if 0 (;@3;)
          drop
          local.get 3
          i32.load offset=4
          local.get 8
          i32.load offset=4
          local.get 3
          i32.load
          local.get 6
          i32.mul
          call $fn_219
          i32.eqz
        end
        if  ;; label = @3
          local.get 5
          local.get 2
          i32.load
          i32.store
          local.get 2
          i32.load offset=8
          local.set 0
          local.get 1
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store offset=12
            local.get 2
            return
          end
          local.get 0
          if  ;; label = @4
            local.get 0
            call $fn_264
            call $free
          end
          local.get 7
          local.get 4
          call $via_path_contains_1066
          i32.const 0
          return
        end
        br 1 (;@1;)
      end
      unreachable
    end
    local.get 1
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 7
    call $fn_238
    local.get 0
    i32.load offset=20
    local.get 0
    i32.load offset=28
    i32.const 12
    i32.mul
    i32.add
    local.tee 1
    i32.const 4
    i32.sub
    i32.const 16
    call $allocate_or_abort_207
    local.tee 0
    i32.const 0
    i32.store offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    i32.const 1
    i32.store
    local.get 0
    i32.store
    local.get 1
    i32.const 12
    i32.sub)
  ;; Function 5848
  ;; Public source: SkPathPriv::FindLastMoveToIndex(SkSpan<SkPathVerb const, 4294967295ul>, unsigned long) | src/core/SkPathPriv.cpp | match: exact
  (func $fn_5848 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 2
    i32.eqz
    if  ;; label = @1
      i32.const -1
      return
    end
    local.get 1
    i32.const 1
    i32.sub
    local.set 1
    local.get 2
    local.get 0
    i32.load
    local.tee 2
    i32.add
    local.set 0
    loop  ;; label = @1
      local.get 0
      i32.const 1
      i32.sub
      local.tee 0
      i32.load8_u
      local.tee 3
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 126514
        i32.add
        i32.load8_u
        i32.sub
        local.set 1
        local.get 0
        local.get 2
        i32.ne
        br_if 1 (;@1;)
      end
    end
    local.get 1)
  ;; Function 5849
  ;; Initial table slot: 1395
  (func $fn_5849 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 1120
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load8_u offset=41
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u offset=40
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        i32.const 0
        call $fn_3597
        br 1 (;@1;)
      end
      local.get 3
      i32.const 1100
      i32.add
      local.tee 4
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 4
      i32.const -1
      i32.store offset=16
      local.get 3
      i64.const 0
      i64.store offset=1080
      local.get 3
      i64.const 4398046511104
      i64.store offset=48
      local.get 3
      i32.const 914296
      i32.store offset=8
      local.get 3
      i64.const 0
      i64.store offset=12 align=4
      local.get 3
      i32.const 0
      i32.store offset=1088
      local.get 4
      local.get 1
      i32.const 0
      i32.const 20
      local.get 1
      i32.load8_u offset=40
      select
      i32.add
      call $fn_723
      drop
      local.get 3
      local.get 1
      i32.const 20
      i32.add
      i32.store offset=24
      local.get 3
      local.get 2
      i32.store offset=20
      local.get 3
      local.get 1
      v128.load offset=20 align=4
      v128.store offset=28 align=4
      local.get 0
      local.get 4
      local.get 3
      i32.const 8
      i32.add
      local.tee 0
      i32.const 1
      call $fn_3597
      local.get 0
      call $fn_654
      drop
      local.get 4
      call $via_picture_recorder_finish_368
    end
    local.get 3
    i32.const 1120
    i32.add
    global.set 0)
  ;; Function 5850
  ;; Public source: SkPathPriv::IsAxisAligned(SkSpan<SkPoint const, 4294967295ul>) | src/core/SkPathPriv.cpp | match: exact
  (func $fn_5850 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 2
    i32.const 2
    i32.lt_u
    if  ;; label = @1
      i32.const 1
      return
    end
    local.get 0
    i32.load
    local.set 3
    i32.const 1
    local.set 0
    loop  ;; label = @1
      block  ;; label = @2
        local.get 3
        local.get 0
        i32.const 3
        i32.shl
        i32.add
        local.tee 1
        i32.const 8
        i32.sub
        f32.load
        local.get 1
        f32.load
        f32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.const 4
        i32.sub
        f32.load
        local.get 1
        f32.load offset=4
        f32.eq
        br_if 0 (;@2;)
        i32.const 0
        return
      end
      local.get 0
      i32.const 1
      i32.add
      local.tee 0
      local.get 2
      i32.ne
      br_if 0 (;@1;)
    end
    i32.const 1)
  ;; Function 5851
  ;; Public source: RunBasedAdditiveBlitter::~RunBasedAdditiveBlitter() | match: likely
  ;; Initial table slot: 1106, 1116
  (func $fn_5851 (type 0) (param i32)
    local.get 0
    i32.const 914128
    i32.store
    local.get 0
    call $fn_1053
    local.get 0
    call $fn_410
    call $free)
  ;; Function 5852
  ;; Public source: void SkTIntroSort<SkAnalyticEdge*, bool (SkAnalyticEdge const*, SkAnalyticEdge const*)>(int, SkAnalyticEdge**, int, bool  const(&)(SkAnalyticEdge const*, SkAnalyticEdge const*)) | src/core/SkScan_AAAPath.cpp | match: exact
  (func $fn_5852 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    local.get 2
    i32.const 32
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.get 2
          local.get 3
          call $fn_3599
          return
        end
        local.get 1
        local.get 2
        i32.const 1
        i32.shl
        i32.const 2
        i32.sub
        i32.const -4
        i32.and
        i32.add
        local.tee 4
        i32.load
        local.set 7
        local.get 4
        local.get 1
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.const 4
        i32.sub
        local.tee 6
        i32.load
        i32.store
        local.get 6
        local.get 7
        i32.store
        local.get 1
        local.tee 5
        local.set 4
        loop  ;; label = @3
          local.get 4
          i32.load
          local.get 7
          local.get 3
          call_indirect (type 3)
          if  ;; label = @4
            local.get 4
            i32.load
            local.set 8
            local.get 4
            local.get 5
            i32.load
            i32.store
            local.get 5
            local.get 8
            i32.store
            local.get 5
            i32.const 4
            i32.add
            local.set 5
          end
          local.get 4
          i32.const 4
          i32.add
          local.tee 4
          local.get 6
          i32.lt_u
          br_if 0 (;@3;)
        end
        local.get 5
        i32.load
        local.set 4
        local.get 5
        local.get 6
        i32.load
        i32.store
        local.get 6
        local.get 4
        i32.store
        local.get 0
        i32.const 1
        i32.sub
        local.tee 0
        local.get 1
        local.get 5
        local.get 1
        i32.sub
        i32.const 2
        i32.shr_s
        local.tee 4
        local.get 3
        call $fn_5852
        local.get 1
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        i32.const 2
        i32.shl
        i32.add
        local.set 1
        local.get 2
        local.get 4
        i32.sub
        local.tee 2
        i32.const 33
        i32.ge_s
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.const 2
    i32.ge_s
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.const 4
      i32.sub
      local.set 6
      local.get 1
      i32.const 4
      i32.add
      local.set 5
      local.get 1
      local.set 4
      loop  ;; label = @2
        local.get 4
        i32.load offset=4
        local.get 4
        i32.load
        local.get 3
        call_indirect (type 3)
        if  ;; label = @3
          local.get 4
          i32.load offset=4
          local.set 2
          local.get 5
          local.set 4
          loop  ;; label = @4
            block  ;; label = @5
              local.get 4
              local.get 4
              i32.const 4
              i32.sub
              local.tee 0
              i32.load
              i32.store
              local.get 0
              local.get 1
              i32.le_u
              br_if 0 (;@5;)
              local.get 4
              i32.const 8
              i32.sub
              local.set 7
              local.get 0
              local.set 4
              local.get 2
              local.get 7
              i32.load
              local.get 3
              call_indirect (type 3)
              br_if 1 (;@4;)
            end
          end
          local.get 0
          local.get 2
          i32.store
        end
        local.get 5
        local.tee 4
        i32.const 4
        i32.add
        local.tee 5
        local.get 6
        i32.le_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 5853
  ;; Public source: SkScan::AAAFillPath(SkPathRaw const&, SkBlitter*, SkIRect const&, SkIRect const&, bool) | src/core/SkScan_AAAPath.cpp | match: exact
  (func $fn_5853 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 i64 i64 v128)
    global.get 0
    i32.const 1120
    i32.sub
    local.tee 5
    global.set 0
    local.get 2
    i32.load offset=4
    local.set 6
    local.get 2
    i32.load offset=12
    local.set 7
    block  ;; label = @1
      local.get 2
      i32.load offset=8
      local.tee 10
      i64.extend_i32_s
      local.get 2
      i32.load
      local.tee 11
      i64.extend_i32_s
      i64.sub
      local.tee 17
      i64.const 0
      i64.le_s
      br_if 0 (;@1;)
      local.get 7
      i64.extend_i32_s
      local.get 6
      i64.extend_i32_s
      i64.sub
      local.tee 18
      i64.const 0
      i64.le_s
      br_if 0 (;@1;)
      local.get 17
      local.get 18
      i64.or
      i64.const 2147483647
      i64.gt_u
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=8
      local.tee 8
      local.get 10
      i32.ge_s
      local.get 3
      i32.load offset=4
      local.tee 9
      local.get 6
      i32.le_s
      local.get 3
      i32.load
      local.tee 12
      local.get 11
      i32.le_s
      local.get 8
      i64.extend_i32_s
      local.get 12
      i64.extend_i32_s
      i64.sub
      local.tee 17
      i64.const 0
      i64.gt_s
      local.get 3
      i32.load offset=12
      local.tee 8
      i64.extend_i32_s
      local.get 9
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
      i32.and
      i32.and
      i32.and
      local.get 7
      local.get 8
      i32.le_s
      i32.and
      local.set 8
    end
    local.get 0
    i32.load8_u offset=40
    i32.const 2
    i32.and
    local.set 9
    block  ;; label = @1
      block  ;; label = @2
        local.get 10
        local.get 11
        i32.sub
        local.tee 10
        i32.const 32
        i32.gt_s
        br_if 0 (;@2;)
        local.get 4
        br_if 0 (;@2;)
        local.get 7
        local.get 6
        i32.sub
        i64.extend_i32_s
        local.get 10
        i32.const 3
        i32.add
        i32.const -4
        i32.and
        i64.extend_i32_s
        i64.mul
        i64.const 1024
        i64.gt_s
        br_if 0 (;@2;)
        local.get 9
        br_if 0 (;@2;)
        local.get 5
        i32.const 4
        i32.add
        local.tee 4
        local.get 0
        call $fn_5841
        block  ;; label = @3
          local.get 5
          i32.load8_u offset=20
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 5
          local.get 3
          v128.load align=4
          f32x4.convert_i32x4_s
          v128.store offset=1104
          local.get 4
          local.get 5
          i32.const 1104
          i32.add
          call $fn_329
          i32.eqz
          br_if 2 (;@1;)
          local.get 5
          f32.load offset=12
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
          local.get 5
          f32.load offset=4
          f32.floor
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
          i32.sub
          i32.const 3
          i32.lt_s
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 4
            f32.load offset=12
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
            local.tee 9
            local.get 4
            f32.load offset=4
            f32.floor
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
            local.tee 6
            i32.eq
            br_if 0 (;@4;)
            local.get 1
            local.get 4
            f32.load offset=8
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
            local.tee 10
            local.get 4
            f32.load
            f32.floor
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
            local.tee 3
            i32.sub
            local.tee 7
            i32.const 1
            i32.add
            local.tee 0
            i32.const 3
            i32.mul
            local.get 1
            i32.load
            i32.load offset=48
            call_indirect (type 3)
            local.tee 2
            local.get 7
            i32.const 2
            i32.sub
            local.tee 11
            i32.store16 offset=2
            local.get 2
            i32.const 1
            i32.store16
            local.get 2
            local.get 7
            i32.const 1
            i32.shl
            i32.add
            i32.const 2
            i32.sub
            i32.const 1
            i32.store align=2
            local.get 4
            f32.load offset=8
            local.set 14
            local.get 4
            f32.load
            local.set 15
            local.get 2
            local.get 0
            i32.const 1
            i32.shl
            i32.add
            local.tee 0
            i32.const -1
            local.get 4
            f32.load offset=12
            local.tee 16
            local.get 6
            i32.const 1
            i32.add
            local.tee 12
            f32.convert_i32_s
            local.get 9
            local.get 6
            i32.sub
            local.tee 8
            i32.const 1
            i32.eq
            select
            local.get 4
            f32.load offset=4
            f32.sub
            local.tee 13
            f32.const 0x1.fep+7 (;=255;)
            f32.mul
            i32.trunc_sat_f32_u
            local.tee 4
            i32.const 0
            local.get 4
            i32.const 8
            i32.ge_u
            select
            local.get 4
            i32.const 247
            i32.gt_u
            select
            i32.store8 offset=1
            local.get 0
            i32.const -1
            local.get 3
            i32.const 1
            i32.add
            f32.convert_i32_s
            local.get 15
            f32.sub
            local.tee 15
            local.get 13
            f32.mul
            f32.const 0x1.fep+7 (;=255;)
            f32.mul
            i32.trunc_sat_f32_u
            local.tee 4
            i32.const 0
            local.get 4
            i32.const 8
            i32.ge_u
            select
            local.get 4
            i32.const 247
            i32.gt_u
            select
            i32.store8
            local.get 0
            local.get 7
            i32.add
            i32.const 1
            i32.sub
            local.tee 7
            i32.const -1
            local.get 14
            local.get 10
            i32.const 1
            i32.sub
            f32.convert_i32_s
            f32.sub
            local.tee 14
            local.get 13
            f32.mul
            f32.const 0x1.fep+7 (;=255;)
            f32.mul
            i32.trunc_sat_f32_u
            local.tee 4
            i32.const 0
            local.get 4
            i32.const 8
            i32.ge_u
            select
            local.get 4
            i32.const 247
            i32.gt_u
            select
            i32.store8
            local.get 1
            local.get 3
            local.get 6
            local.get 0
            local.get 2
            local.get 1
            i32.load
            i32.load offset=12
            call_indirect (type 9)
            block  ;; label = @5
              local.get 8
              i32.const 3
              i32.ge_s
              if  ;; label = @6
                local.get 1
                local.get 3
                local.get 12
                local.get 11
                local.get 8
                i32.const 2
                i32.sub
                i32.const -1
                local.get 15
                f32.const 0x1.fep+7 (;=255;)
                f32.mul
                i32.trunc_sat_f32_u
                local.tee 4
                i32.const 0
                local.get 4
                i32.const 8
                i32.ge_u
                select
                local.get 4
                i32.const 247
                i32.gt_u
                select
                i32.const 255
                i32.and
                i32.const -1
                local.get 14
                f32.const 0x1.fep+7 (;=255;)
                f32.mul
                i32.trunc_sat_f32_u
                local.tee 4
                i32.const 0
                local.get 4
                i32.const 8
                i32.ge_u
                select
                local.get 4
                i32.const 247
                i32.gt_u
                select
                i32.const 255
                i32.and
                local.get 1
                i32.load
                i32.load offset=24
                call_indirect (type 13)
                br 1 (;@5;)
              end
              local.get 8
              i32.const 2
              i32.ne
              br_if 1 (;@4;)
            end
            local.get 0
            i32.const -1
            local.get 16
            local.get 9
            i32.const 1
            i32.sub
            local.tee 6
            f32.convert_i32_s
            f32.sub
            local.tee 13
            f32.const 0x1.fep+7 (;=255;)
            f32.mul
            i32.trunc_sat_f32_u
            local.tee 4
            i32.const 0
            local.get 4
            i32.const 8
            i32.ge_u
            select
            local.get 4
            i32.const 247
            i32.gt_u
            select
            i32.store8 offset=1
            local.get 0
            i32.const -1
            local.get 15
            local.get 13
            f32.mul
            f32.const 0x1.fep+7 (;=255;)
            f32.mul
            i32.trunc_sat_f32_u
            local.tee 4
            i32.const 0
            local.get 4
            i32.const 8
            i32.ge_u
            select
            local.get 4
            i32.const 247
            i32.gt_u
            select
            i32.store8
            local.get 7
            i32.const -1
            local.get 14
            local.get 13
            f32.mul
            f32.const 0x1.fep+7 (;=255;)
            f32.mul
            i32.trunc_sat_f32_u
            local.tee 4
            i32.const 0
            local.get 4
            i32.const 8
            i32.ge_u
            select
            local.get 4
            i32.const 247
            i32.gt_u
            select
            i32.store8
            local.get 1
            local.get 3
            local.get 6
            local.get 0
            local.get 2
            local.get 1
            i32.load
            i32.load offset=12
            call_indirect (type 9)
          end
          br 2 (;@1;)
        end
        local.get 5
        local.get 1
        i32.store offset=16
        local.get 5
        i64.const 0
        i64.store offset=8 align=4
        local.get 5
        i32.const 914044
        i32.store offset=4
        local.get 2
        i32.load offset=8
        local.set 1
        local.get 2
        i32.load
        local.set 4
        local.get 5
        local.get 5
        i32.const 65
        i32.add
        i32.store offset=20
        local.get 2
        v128.load align=4
        local.set 19
        local.get 5
        i32.const 0
        i32.store offset=1096
        local.get 5
        i32.const 1
        i32.store8 offset=44
        local.get 5
        local.get 1
        local.get 4
        i32.sub
        i32.store offset=40
        local.get 5
        local.get 19
        v128.store offset=24 align=4
        local.get 5
        local.get 2
        i32.load offset=4
        i32.const 1
        i32.sub
        i32.store offset=1100
        local.get 5
        local.get 2
        v128.load align=4
        v128.store offset=48 align=4
        local.get 5
        i32.const 48
        i32.add
        local.tee 1
        local.get 1
        local.get 3
        call $fn_248
        i32.eqz
        if  ;; label = @3
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
        end
        local.get 5
        i32.load offset=40
        local.get 5
        i32.load offset=36
        local.get 5
        i32.load offset=28
        i32.sub
        i32.mul
        i32.const 2
        i32.add
        local.tee 4
        if  ;; label = @3
          local.get 5
          i32.const -64
          i32.sub
          i32.const 0
          local.get 4
          memory.fill
        end
        local.get 0
        local.get 3
        local.get 5
        i32.const 4
        i32.add
        local.tee 0
        local.get 2
        i32.load offset=4
        local.get 2
        i32.load offset=12
        local.get 8
        i32.const 1
        i32.const 0
        call $fn_3600
        local.get 5
        i32.const 914044
        i32.store offset=4
        local.get 5
        i32.load offset=16
        local.tee 2
        local.get 5
        i32.const 20
        i32.add
        local.get 1
        local.get 2
        i32.load
        i32.load offset=28
        call_indirect (type 4)
        local.get 0
        call $fn_410
        drop
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 9
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=44
        i32.const 2
        i32.gt_u
        br_if 0 (;@2;)
        local.get 5
        local.get 1
        i32.store offset=16
        local.get 5
        i64.const 0
        i64.store offset=8 align=4
        local.get 5
        i32.const 914128
        i32.store offset=4
        local.get 5
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=1104 align=8
        local.get 5
        block (result i32)  ;; label = @3
          local.get 5
          i32.const 1104
          i32.add
          local.get 2
          local.get 3
          call $fn_248
          if  ;; label = @4
            local.get 5
            i32.load offset=1108
            local.set 7
            local.get 5
            i32.load offset=1112
            local.set 6
            local.get 5
            i32.load offset=1104
            br 1 (;@3;)
          end
          local.get 5
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=1104 align=8
          i32.const 0
          local.set 7
          i32.const 0
          local.set 6
          i32.const 0
        end
        local.tee 9
        i32.store offset=28
        local.get 5
        local.get 6
        local.get 9
        i32.sub
        local.tee 6
        i32.store offset=24
        local.get 5
        local.get 7
        i32.store offset=32
        local.get 5
        local.get 7
        i32.const 1
        i32.sub
        i32.store offset=20
        local.get 5
        local.get 1
        local.get 1
        i32.load
        i32.load offset=40
        call_indirect (type 1)
        local.tee 7
        i32.store offset=36
        local.get 5
        local.get 1
        local.get 7
        local.get 6
        local.get 6
        i32.const 2
        i32.add
        i32.const 2
        i32.div_s
        i32.add
        i32.const 1
        i32.add
        i32.mul
        i32.const 1
        i32.shl
        local.get 1
        i32.load
        i32.load offset=48
        call_indirect (type 3)
        local.tee 1
        i32.store offset=48
        local.get 5
        i32.const 0
        i32.store offset=44
        local.get 5
        local.get 1
        i32.store offset=40
        local.get 5
        local.get 1
        local.get 6
        i32.const 1
        i32.shl
        i32.add
        i32.const 2
        i32.add
        i32.store offset=52
        local.get 5
        i32.load offset=48
        local.tee 1
        local.get 6
        i32.store16
        local.get 1
        local.get 6
        i32.const 1
        i32.shl
        i32.add
        i32.const 0
        i32.store16
        local.get 5
        i32.load offset=52
        i32.const 0
        i32.store8
        local.get 5
        i32.const 0
        i32.store offset=56
        local.get 0
        local.get 3
        local.get 5
        i32.const 4
        i32.add
        local.tee 0
        local.get 2
        i32.load offset=4
        local.get 2
        i32.load offset=12
        local.get 8
        i32.const 0
        local.get 4
        call $fn_3600
        local.get 5
        i32.const 914128
        i32.store offset=4
        local.get 0
        call $fn_1053
        local.get 0
        call $fn_410
        drop
        br 1 (;@1;)
      end
      local.get 0
      local.get 3
      global.get 0
      i32.const 16
      i32.sub
      local.tee 6
      global.set 0
      local.get 5
      i32.const 4
      i32.add
      local.tee 0
      local.get 1
      i32.store offset=12
      local.get 0
      i64.const 0
      i64.store offset=4 align=4
      local.get 0
      i32.const 914128
      i32.store
      local.get 6
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=8
      block  ;; label = @2
        local.get 9
        if  ;; label = @3
          local.get 6
          local.get 3
          v128.load align=4
          v128.store align=8
          br 1 (;@2;)
        end
        local.get 6
        local.get 2
        local.get 3
        call $fn_248
        br_if 0 (;@2;)
        local.get 6
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=8
      end
      local.get 6
      i32.load offset=8
      local.set 3
      local.get 0
      local.get 6
      i32.load
      local.tee 7
      i32.store offset=24
      local.get 0
      local.get 3
      local.get 7
      i32.sub
      i32.store offset=20
      local.get 0
      local.get 6
      i32.load offset=4
      local.tee 3
      i32.store offset=28
      local.get 0
      local.get 3
      i32.const 1
      i32.sub
      i32.store offset=16
      local.get 0
      local.get 1
      local.get 1
      i32.load
      i32.load offset=40
      call_indirect (type 1)
      local.tee 3
      i32.store offset=32
      local.get 0
      local.get 1
      local.get 3
      local.get 0
      i32.load offset=20
      local.tee 7
      local.get 7
      i32.const 2
      i32.add
      i32.const 2
      i32.div_s
      i32.add
      i32.const 1
      i32.add
      i32.mul
      i32.const 1
      i32.shl
      local.get 1
      i32.load
      i32.load offset=48
      call_indirect (type 3)
      local.tee 1
      i32.store offset=36
      local.get 0
      local.get 1
      i32.store offset=44
      local.get 0
      i32.const 0
      i32.store offset=40
      local.get 0
      local.get 1
      local.get 0
      i32.load offset=20
      local.tee 3
      i32.const 1
      i32.shl
      i32.add
      i32.const 2
      i32.add
      i32.store offset=48
      local.get 0
      i32.load offset=44
      local.tee 1
      local.get 3
      i32.store16
      local.get 1
      local.get 3
      i32.const 1
      i32.shl
      i32.add
      i32.const 0
      i32.store16
      local.get 0
      i32.load offset=48
      i32.const 0
      i32.store8
      local.get 0
      i32.const 0
      i32.store offset=52
      local.get 0
      i32.const 914212
      i32.store
      local.get 6
      i32.const 16
      i32.add
      global.set 0
      local.get 0
      local.get 2
      i32.load offset=4
      local.get 2
      i32.load offset=12
      local.get 8
      i32.const 0
      local.get 4
      call $fn_3600
      local.get 0
      i32.const 914128
      i32.store
      local.get 0
      call $fn_1053
      local.get 0
      call $fn_410
      drop
    end
    local.get 5
    i32.const 1120
    i32.add
    global.set 0)
  ;; Function 5854
  ;; Public source: SkBasicEdgeBuilder::~SkBasicEdgeBuilder() | src/core/SkEdgeBuilder.cpp | match: exact
  ;; Initial table slot: 1077, 1084
  (func $fn_5854 (type 0) (param i32)
    local.get 0
    i32.const 914416
    i32.store
    local.get 0
    i32.const 536
    i32.add
    call $fn_280
    drop
    local.get 0
    i32.const 8
    i32.add
    call $fn_264
    drop
    local.get 0
    call $free)
  ;; Function 5855
  ;; Public source: SkEdgeBuilder::buildEdges(SkPathRaw const&, SkIRect const*) | src/core/SkEdgeBuilder.cpp | match: close
  (func $fn_5855 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32)
    local.get 0
    local.get 1
    i32.load offset=44
    i32.const 2
    i32.gt_u
    local.tee 5
    i32.store8 offset=552
    local.get 1
    i32.load8_u offset=48
    i32.const 1
    i32.eq
    if  ;; label = @1
      global.get 0
      i32.const 96
      i32.sub
      local.tee 4
      global.set 0
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 2
          if  ;; label = @4
            i32.const 0
            local.get 1
            i32.load offset=4
            i32.const 1431655765
            i32.gt_u
            br_if 2 (;@2;)
            drop
            local.get 4
            i32.const 56
            i32.add
            local.get 1
            call $fn_1790
            local.set 1
            local.get 4
            i32.const 40
            i32.add
            local.get 0
            local.get 2
            local.get 0
            i32.load
            i32.load offset=12
            call_indirect (type 4)
            local.get 1
            i32.const 20
            i32.add
            local.set 9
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
            i32.or
            local.set 12
            loop  ;; label = @5
              local.get 1
              i32.load8_u offset=36
              local.set 3
              block (result i32)  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 1
                            i32.load
                            local.tee 2
                            local.get 1
                            i32.load offset=4
                            local.tee 7
                            i32.ne
                            if  ;; label = @13
                              local.get 3
                              i32.const 1
                              i32.and
                              i32.eqz
                              br_if 1 (;@12;)
                              local.get 2
                              i32.load8_u
                              local.set 3
                              local.get 2
                              i32.const 1
                              i32.add
                              local.set 2
                              local.get 3
                              br_table 5 (;@8;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 4 (;@9;) 2 (;@11;)
                            end
                            local.get 3
                            i32.const 1
                            i32.and
                            i32.eqz
                            br_if 9 (;@3;)
                            local.get 1
                            local.get 1
                            i32.load offset=8
                            i32.const 8
                            i32.sub
                            i64.load align=4
                            i64.store offset=20 align=4
                            local.get 1
                            local.get 1
                            i32.load offset=12
                            i64.load align=4
                            i64.store offset=28 align=4
                            br 5 (;@7;)
                          end
                          local.get 1
                          i32.load offset=8
                          local.set 6
                          loop  ;; label = @12
                            local.get 2
                            i32.load8_u
                            local.set 3
                            local.get 2
                            i32.const 1
                            i32.add
                            local.set 2
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 3
                                br_table 0 (;@14;) 4 (;@10;) 4 (;@10;) 4 (;@10;) 4 (;@10;) 1 (;@13;) 4 (;@10;)
                              end
                              local.get 1
                              local.get 6
                              i32.store offset=12
                              local.get 1
                              local.get 6
                              i32.const 8
                              i32.add
                              local.tee 6
                              i32.store offset=8
                            end
                            local.get 2
                            local.get 7
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          br 8 (;@3;)
                        end
                        local.get 1
                        i32.load offset=8
                        local.set 6
                      end
                      local.get 1
                      local.get 2
                      i32.store
                      local.get 1
                      i32.const 1
                      i32.store16 offset=36
                      local.get 1
                      local.get 6
                      local.get 3
                      i32.const 2
                      i32.shl
                      i32.const 8
                      i32.add
                      i32.const 2040
                      i32.and
                      i32.add
                      i32.store offset=8
                      local.get 1
                      local.get 1
                      i32.load offset=16
                      local.get 3
                      i32.const 1
                      i32.sub
                      local.get 3
                      i32.and
                      i32.const 1
                      i32.shl
                      i32.add
                      i32.store offset=16
                      local.get 3
                      i32.const 1
                      i32.ne
                      br_if 4 (;@5;)
                      local.get 6
                      i32.const 8
                      i32.sub
                      br 3 (;@6;)
                    end
                    local.get 1
                    local.get 2
                    i32.store
                    local.get 1
                    local.get 1
                    i32.load offset=8
                    i32.const 8
                    i32.sub
                    i64.load align=4
                    i64.store offset=20 align=4
                    local.get 1
                    local.get 1
                    i32.load offset=12
                    i64.load align=4
                    i64.store offset=28 align=4
                    br 1 (;@7;)
                  end
                  local.get 1
                  local.get 2
                  i32.store
                  local.get 1
                  local.get 1
                  i32.load offset=8
                  local.tee 2
                  i32.const 8
                  i32.sub
                  i64.load align=4
                  i64.store offset=20 align=4
                  local.get 1
                  local.get 1
                  i32.load offset=12
                  i64.load align=4
                  i64.store offset=28 align=4
                  local.get 1
                  local.get 2
                  i32.const 8
                  i32.add
                  i32.store offset=8
                  local.get 1
                  local.get 2
                  i32.store offset=12
                end
                local.get 1
                i32.const 256
                i32.store16 offset=36
                local.get 9
              end
              local.get 4
              i32.const 40
              i32.add
              local.get 4
              local.get 5
              call $fn_3573
              local.tee 3
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              i32.const 0
              local.set 6
              i32.const 0
              local.set 2
              local.get 3
              i32.const 4
              i32.ge_u
              if  ;; label = @6
                local.get 3
                i32.const 2147483644
                i32.and
                local.set 13
                i32.const 0
                local.set 8
                loop  ;; label = @7
                  local.get 0
                  local.get 4
                  local.get 2
                  i32.const 3
                  i32.shl
                  local.tee 7
                  i32.add
                  local.get 0
                  i32.load
                  i32.load offset=16
                  call_indirect (type 2)
                  local.get 0
                  local.get 7
                  local.get 12
                  i32.add
                  local.get 0
                  i32.load
                  i32.load offset=16
                  call_indirect (type 2)
                  local.get 0
                  local.get 7
                  local.get 11
                  i32.add
                  local.get 0
                  i32.load
                  i32.load offset=16
                  call_indirect (type 2)
                  local.get 0
                  local.get 7
                  local.get 10
                  i32.add
                  local.get 0
                  i32.load
                  i32.load offset=16
                  call_indirect (type 2)
                  local.get 2
                  i32.const 4
                  i32.add
                  local.set 2
                  local.get 8
                  i32.const 4
                  i32.add
                  local.tee 8
                  local.get 13
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 3
              i32.const 3
              i32.and
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              loop  ;; label = @6
                local.get 0
                local.get 4
                local.get 2
                i32.const 3
                i32.shl
                i32.add
                local.get 0
                i32.load
                i32.load offset=16
                call_indirect (type 2)
                local.get 2
                i32.const 1
                i32.add
                local.set 2
                local.get 6
                i32.const 1
                i32.add
                local.tee 6
                local.get 3
                i32.ne
                br_if 0 (;@6;)
              end
              br 0 (;@5;)
            end
            unreachable
          end
          local.get 4
          i32.const 56
          i32.add
          local.get 1
          call $fn_1790
          local.tee 1
          i32.const 20
          i32.add
          local.set 6
          loop  ;; label = @4
            local.get 1
            i32.load8_u offset=36
            local.set 3
            local.get 0
            block (result i32)  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          i32.load
                          local.tee 2
                          local.get 1
                          i32.load offset=4
                          local.tee 7
                          i32.ne
                          if  ;; label = @12
                            local.get 3
                            i32.const 1
                            i32.and
                            i32.eqz
                            br_if 1 (;@11;)
                            local.get 2
                            i32.load8_u
                            local.set 3
                            local.get 2
                            i32.const 1
                            i32.add
                            local.set 2
                            local.get 3
                            br_table 5 (;@7;) 2 (;@10;) 2 (;@10;) 2 (;@10;) 2 (;@10;) 4 (;@8;) 2 (;@10;)
                          end
                          local.get 3
                          i32.const 1
                          i32.and
                          i32.eqz
                          br_if 8 (;@3;)
                          local.get 1
                          local.get 1
                          i32.load offset=8
                          i32.const 8
                          i32.sub
                          i64.load align=4
                          i64.store offset=20 align=4
                          local.get 1
                          local.get 1
                          i32.load offset=12
                          i64.load align=4
                          i64.store offset=28 align=4
                          br 5 (;@6;)
                        end
                        local.get 1
                        i32.load offset=8
                        local.set 5
                        loop  ;; label = @11
                          local.get 2
                          i32.load8_u
                          local.set 3
                          local.get 2
                          i32.const 1
                          i32.add
                          local.set 2
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 3
                              br_table 0 (;@13;) 4 (;@9;) 4 (;@9;) 4 (;@9;) 4 (;@9;) 1 (;@12;) 4 (;@9;)
                            end
                            local.get 1
                            local.get 5
                            i32.store offset=12
                            local.get 1
                            local.get 5
                            i32.const 8
                            i32.add
                            local.tee 5
                            i32.store offset=8
                          end
                          local.get 2
                          local.get 7
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        br 7 (;@3;)
                      end
                      local.get 1
                      i32.load offset=8
                      local.set 5
                    end
                    local.get 1
                    local.get 2
                    i32.store
                    local.get 1
                    i32.const 1
                    i32.store16 offset=36
                    local.get 1
                    local.get 5
                    local.get 3
                    i32.const 2
                    i32.shl
                    i32.const 8
                    i32.add
                    i32.const 2040
                    i32.and
                    i32.add
                    i32.store offset=8
                    local.get 1
                    local.get 1
                    i32.load offset=16
                    local.get 3
                    i32.const 1
                    i32.sub
                    local.get 3
                    i32.and
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.store offset=16
                    local.get 3
                    i32.const 1
                    i32.ne
                    br_if 4 (;@4;)
                    local.get 5
                    i32.const 8
                    i32.sub
                    br 3 (;@5;)
                  end
                  local.get 1
                  local.get 2
                  i32.store
                  local.get 1
                  local.get 1
                  i32.load offset=8
                  i32.const 8
                  i32.sub
                  i64.load align=4
                  i64.store offset=20 align=4
                  local.get 1
                  local.get 1
                  i32.load offset=12
                  i64.load align=4
                  i64.store offset=28 align=4
                  br 1 (;@6;)
                end
                local.get 1
                local.get 2
                i32.store
                local.get 1
                local.get 1
                i32.load offset=8
                local.tee 2
                i32.const 8
                i32.sub
                i64.load align=4
                i64.store offset=20 align=4
                local.get 1
                local.get 1
                i32.load offset=12
                i64.load align=4
                i64.store offset=28 align=4
                local.get 1
                local.get 2
                i32.const 8
                i32.add
                i32.store offset=8
                local.get 1
                local.get 2
                i32.store offset=12
              end
              local.get 1
              i32.const 256
              i32.store16 offset=36
              local.get 6
            end
            local.get 0
            i32.load
            i32.load offset=16
            call_indirect (type 2)
            br 0 (;@4;)
          end
          unreachable
        end
        local.get 0
        local.get 0
        i32.load offset=12
        i32.store offset=4
        local.get 0
        i32.load offset=20
      end
      local.get 4
      i32.const 96
      i32.add
      global.set 0
      return
    end
    local.get 0
    local.set 3
    global.get 0
    i32.const 320
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 2
      if  ;; label = @2
        local.get 4
        i32.const 128
        i32.add
        local.tee 0
        local.get 3
        local.get 2
        local.get 3
        i32.load
        i32.load offset=12
        call_indirect (type 4)
        local.get 4
        i32.const 1
        i32.store8 offset=52
        local.get 4
        local.get 3
        i32.store offset=48
        local.get 1
        local.get 0
        local.get 5
        i32.const 1075
        local.get 4
        i32.const 48
        i32.add
        call $fn_5771
        local.get 3
        local.get 3
        i32.load offset=12
        i32.store offset=4
        local.get 3
        i32.load offset=20
        i32.const 0
        local.get 4
        i32.load8_u offset=52
        select
        local.set 0
        br 1 (;@1;)
      end
      local.get 4
      i32.const 272
      i32.add
      local.get 1
      call $fn_1790
      local.set 2
      local.get 4
      i32.const 0
      i32.store offset=268
      local.get 4
      local.get 4
      i32.const 132
      i32.add
      local.tee 9
      i32.store offset=128
      local.get 2
      i32.const 20
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 2
        i32.load8_u offset=36
        local.set 5
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block (result i32)  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 2
                                i32.load
                                local.tee 0
                                local.get 2
                                i32.load offset=4
                                local.tee 7
                                i32.ne
                                if  ;; label = @15
                                  local.get 5
                                  i32.const 1
                                  i32.and
                                  i32.eqz
                                  br_if 1 (;@14;)
                                  local.get 0
                                  i32.load8_u
                                  local.set 5
                                  local.get 0
                                  i32.const 1
                                  i32.add
                                  local.set 0
                                  local.get 5
                                  br_table 6 (;@9;) 3 (;@12;) 3 (;@12;) 3 (;@12;) 3 (;@12;) 5 (;@10;) 3 (;@12;)
                                end
                                local.get 5
                                i32.const 1
                                i32.and
                                i32.eqz
                                br_if 1 (;@13;)
                                local.get 2
                                local.get 2
                                i32.load offset=8
                                i32.const 8
                                i32.sub
                                i64.load align=4
                                i64.store offset=20 align=4
                                local.get 2
                                local.get 2
                                i32.load offset=12
                                i64.load align=4
                                i64.store offset=28 align=4
                                br 6 (;@8;)
                              end
                              local.get 2
                              i32.load offset=8
                              local.set 6
                              loop  ;; label = @14
                                local.get 0
                                i32.load8_u
                                local.set 5
                                local.get 0
                                i32.const 1
                                i32.add
                                local.set 0
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 5
                                    br_table 0 (;@16;) 5 (;@11;) 5 (;@11;) 5 (;@11;) 5 (;@11;) 1 (;@15;) 5 (;@11;)
                                  end
                                  local.get 2
                                  i32.const 1
                                  i32.store8 offset=37
                                  local.get 2
                                  local.get 6
                                  i32.store offset=12
                                  local.get 2
                                  local.get 6
                                  i32.const 8
                                  i32.add
                                  local.tee 6
                                  i32.store offset=8
                                end
                                local.get 0
                                local.get 7
                                i32.ne
                                br_if 0 (;@14;)
                              end
                              local.get 2
                              local.get 7
                              i32.store
                            end
                            local.get 3
                            local.get 3
                            i32.load offset=12
                            i32.store offset=4
                            local.get 3
                            i32.load offset=20
                            local.set 0
                            local.get 4
                            i32.load offset=128
                            local.tee 1
                            local.get 9
                            i32.eq
                            br_if 11 (;@1;)
                            local.get 1
                            call $free_if_nonzero_208
                            br 11 (;@1;)
                          end
                          local.get 2
                          i32.load offset=8
                          local.set 6
                        end
                        local.get 2
                        local.get 0
                        i32.store
                        local.get 2
                        i32.const 1
                        i32.store16 offset=36
                        local.get 2
                        local.get 6
                        local.get 5
                        i32.const 2
                        i32.shl
                        i32.const 8
                        i32.add
                        i32.const 2040
                        i32.and
                        i32.add
                        i32.store offset=8
                        local.get 2
                        local.get 2
                        i32.load offset=16
                        local.get 5
                        local.get 5
                        i32.const 1
                        i32.sub
                        local.tee 7
                        i32.and
                        i32.const 1
                        i32.shl
                        i32.add
                        local.tee 5
                        i32.store offset=16
                        local.get 6
                        i32.const 8
                        i32.sub
                        local.set 0
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 7
                              br_table 6 (;@7;) 0 (;@13;) 1 (;@12;) 2 (;@11;) 11 (;@2;)
                            end
                            local.get 0
                            local.get 4
                            i32.const 8
                            i32.add
                            call $fn_2319
                            local.tee 6
                            i32.const 0
                            i32.lt_s
                            br_if 10 (;@2;)
                            i32.const 0
                            local.get 6
                            i32.eqz
                            br_if 9 (;@3;)
                            drop
                            local.get 6
                            i32.const 1
                            i32.add
                            i32.const -2
                            i32.and
                            local.set 7
                            i32.const 0
                            local.set 0
                            i32.const 0
                            local.set 5
                            loop  ;; label = @13
                              local.get 3
                              local.get 4
                              i32.const 8
                              i32.add
                              local.get 0
                              i32.const 4
                              i32.shl
                              i32.add
                              local.tee 8
                              local.get 3
                              i32.load
                              i32.load offset=20
                              call_indirect (type 2)
                              local.get 3
                              local.get 8
                              i32.const 16
                              i32.add
                              local.get 3
                              i32.load
                              i32.load offset=20
                              call_indirect (type 2)
                              local.get 0
                              i32.const 2
                              i32.add
                              local.set 0
                              local.get 5
                              i32.const 2
                              i32.add
                              local.tee 5
                              local.get 7
                              i32.ne
                              br_if 0 (;@13;)
                            end
                            br 8 (;@4;)
                          end
                          local.get 5
                          f32.load
                          local.set 14
                          local.get 4
                          i32.const 3
                          i32.store offset=316
                          local.get 4
                          local.get 0
                          i32.store offset=312
                          local.get 4
                          local.get 4
                          i64.load offset=312 align=4
                          i64.store
                          local.get 4
                          i32.const 128
                          i32.add
                          local.get 4
                          local.get 14
                          f32.const 0x1p-2 (;=0.25;)
                          call $fn_931
                          local.set 6
                          i32.const 0
                          local.set 8
                          local.get 4
                          i32.load offset=268
                          i32.const 0
                          i32.le_s
                          br_if 9 (;@2;)
                          loop  ;; label = @12
                            block  ;; label = @13
                              local.get 6
                              local.get 4
                              i32.const 8
                              i32.add
                              call $fn_2319
                              local.tee 7
                              i32.const 0
                              i32.lt_s
                              br_if 0 (;@13;)
                              local.get 7
                              if (result i32)  ;; label = @14
                                local.get 7
                                i32.const 1
                                i32.add
                                i32.const -2
                                i32.and
                                local.set 10
                                i32.const 0
                                local.set 0
                                i32.const 0
                                local.set 5
                                loop  ;; label = @15
                                  local.get 3
                                  local.get 4
                                  i32.const 8
                                  i32.add
                                  local.get 0
                                  i32.const 4
                                  i32.shl
                                  i32.add
                                  local.tee 11
                                  local.get 3
                                  i32.load
                                  i32.load offset=20
                                  call_indirect (type 2)
                                  local.get 3
                                  local.get 11
                                  i32.const 16
                                  i32.add
                                  local.get 3
                                  i32.load
                                  i32.load offset=20
                                  call_indirect (type 2)
                                  local.get 0
                                  i32.const 2
                                  i32.add
                                  local.set 0
                                  local.get 5
                                  i32.const 2
                                  i32.add
                                  local.tee 5
                                  local.get 10
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                                local.get 0
                                i32.const 1
                                i32.shl
                              else
                                i32.const 0
                              end
                              local.set 0
                              local.get 7
                              i32.const 1
                              i32.and
                              br_if 0 (;@13;)
                              local.get 3
                              local.get 4
                              i32.const 8
                              i32.add
                              local.get 0
                              i32.const 3
                              i32.shl
                              i32.add
                              local.get 3
                              i32.load
                              i32.load offset=20
                              call_indirect (type 2)
                            end
                            local.get 6
                            i32.const 16
                            i32.add
                            local.set 6
                            local.get 8
                            i32.const 1
                            i32.add
                            local.tee 8
                            local.get 4
                            i32.load offset=268
                            i32.lt_s
                            br_if 0 (;@12;)
                          end
                          br 9 (;@2;)
                        end
                        local.get 0
                        local.get 4
                        i32.const 48
                        i32.add
                        call $fn_2221
                        local.tee 6
                        i32.const 0
                        i32.lt_s
                        br_if 8 (;@2;)
                        i32.const 0
                        local.get 6
                        i32.eqz
                        br_if 5 (;@5;)
                        drop
                        local.get 6
                        i32.const 1
                        i32.add
                        i32.const -2
                        i32.and
                        local.set 7
                        i32.const 0
                        local.set 0
                        i32.const 0
                        local.set 5
                        loop  ;; label = @11
                          local.get 3
                          local.get 4
                          i32.const 48
                          i32.add
                          local.get 0
                          i32.const 24
                          i32.mul
                          i32.add
                          local.tee 8
                          local.get 3
                          i32.load
                          i32.load offset=24
                          call_indirect (type 2)
                          local.get 3
                          local.get 8
                          i32.const 24
                          i32.add
                          local.get 3
                          i32.load
                          i32.load offset=24
                          call_indirect (type 2)
                          local.get 0
                          i32.const 2
                          i32.add
                          local.set 0
                          local.get 5
                          i32.const 2
                          i32.add
                          local.tee 5
                          local.get 7
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        br 4 (;@6;)
                      end
                      local.get 2
                      local.get 0
                      i32.store
                      local.get 2
                      local.get 2
                      i32.load offset=8
                      i32.const 8
                      i32.sub
                      i64.load align=4
                      i64.store offset=20 align=4
                      local.get 2
                      local.get 2
                      i32.load offset=12
                      i64.load align=4
                      i64.store offset=28 align=4
                      br 1 (;@8;)
                    end
                    local.get 2
                    local.get 0
                    i32.store
                    local.get 2
                    local.get 2
                    i32.load offset=8
                    local.tee 0
                    i32.const 8
                    i32.sub
                    i64.load align=4
                    i64.store offset=20 align=4
                    local.get 2
                    local.get 2
                    i32.load offset=12
                    i64.load align=4
                    i64.store offset=28 align=4
                    local.get 2
                    local.get 0
                    i32.const 8
                    i32.add
                    i32.store offset=8
                    local.get 2
                    local.get 0
                    i32.store offset=12
                  end
                  local.get 2
                  i32.const 256
                  i32.store16 offset=36
                  local.get 1
                  local.set 0
                end
                local.get 3
                local.get 0
                local.get 3
                i32.load
                i32.load offset=16
                call_indirect (type 2)
                br 4 (;@2;)
              end
              local.get 0
              i32.const 3
              i32.mul
            end
            local.set 0
            local.get 6
            i32.const 1
            i32.and
            br_if 2 (;@2;)
            local.get 3
            local.get 4
            i32.const 48
            i32.add
            local.get 0
            i32.const 3
            i32.shl
            i32.add
            local.get 3
            i32.load
            i32.load offset=24
            call_indirect (type 2)
            br 2 (;@2;)
          end
          local.get 0
          i32.const 1
          i32.shl
        end
        local.set 0
        local.get 6
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 3
        local.get 4
        i32.const 8
        i32.add
        local.get 0
        i32.const 3
        i32.shl
        i32.add
        local.get 3
        i32.load
        i32.load offset=20
        call_indirect (type 2)
        br 0 (;@2;)
      end
      unreachable
    end
    local.get 4
    i32.const 320
    i32.add
    global.set 0
    local.get 0)
  ;; Function 5856
  ;; Initial table slot: 1079, 1086
  (func $fn_5856 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 2
    v128.load align=4
    f32x4.convert_i32x4_s
    v128.store align=4)
  ;; Function 5857
  ;; Public source: SkPathPriv::ComputeFirstDirection(SkPathRaw const&) | src/core/SkPathPriv.cpp | match: exact
  (func $fn_5857 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i64 f64 f64)
    block  ;; label = @1
      local.get 0
      i64.load offset=8 align=4
      local.tee 27
      i64.const 4294967296
      i64.lt_u
      br_if 0 (;@1;)
      local.get 27
      i32.wrap_i64
      local.tee 2
      local.get 27
      i64.const 32
      i64.shr_u
      local.tee 27
      i32.wrap_i64
      i32.add
      local.set 7
      local.get 0
      i32.load
      local.set 3
      local.get 2
      i32.const 1
      i32.add
      local.set 4
      block  ;; label = @2
        local.get 27
        i64.const 1
        i64.eq
        if  ;; label = @3
          i32.const 1
          local.set 1
          br 1 (;@2;)
        end
        i32.const 1
        local.set 1
        loop  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  i32.load8_u
                  br_table 5 (;@2;) 0 (;@7;) 1 (;@6;) 1 (;@6;) 2 (;@5;) 3 (;@4;)
                end
                local.get 1
                i32.const 1
                i32.add
                local.set 1
                br 2 (;@4;)
              end
              local.get 1
              i32.const 2
              i32.add
              local.set 1
              br 1 (;@4;)
            end
            local.get 1
            i32.const 3
            i32.add
            local.set 1
          end
          local.get 4
          i32.const 1
          i32.add
          local.tee 4
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 7
        local.set 4
      end
      local.get 0
      f32.load offset=28
      local.set 26
      loop  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.const 3
          i32.lt_s
          br_if 0 (;@3;)
          local.get 1
          i32.const 1
          i32.sub
          local.tee 10
          i32.const 3
          i32.and
          local.set 5
          local.get 3
          f32.load offset=4
          local.set 18
          i32.const 0
          local.set 8
          i32.const 1
          local.set 0
          block  ;; label = @4
            local.get 1
            i32.const 2
            i32.sub
            i32.const 3
            i32.lt_u
            if  ;; label = @5
              i32.const 0
              local.set 2
              br 1 (;@4;)
            end
            local.get 10
            i32.const -4
            i32.and
            local.set 9
            i32.const 0
            local.set 2
            i32.const 0
            local.set 6
            loop  ;; label = @5
              local.get 3
              local.get 0
              i32.const 3
              i32.add
              local.tee 11
              i32.const 3
              i32.shl
              i32.add
              f32.load offset=4
              local.tee 19
              local.get 3
              local.get 0
              i32.const 2
              i32.add
              local.tee 12
              i32.const 3
              i32.shl
              i32.add
              f32.load offset=4
              local.tee 20
              local.get 3
              local.get 0
              i32.const 1
              i32.add
              local.tee 13
              i32.const 3
              i32.shl
              i32.add
              f32.load offset=4
              local.tee 21
              local.get 3
              local.get 0
              i32.const 3
              i32.shl
              i32.add
              f32.load offset=4
              local.tee 22
              local.get 18
              local.get 18
              local.get 22
              f32.lt
              local.tee 14
              select
              local.tee 18
              local.get 18
              local.get 21
              f32.lt
              local.tee 15
              select
              local.tee 18
              local.get 18
              local.get 20
              f32.lt
              local.tee 16
              select
              local.tee 18
              local.get 18
              local.get 19
              f32.lt
              local.tee 17
              select
              local.set 18
              local.get 11
              local.get 12
              local.get 13
              local.get 0
              local.get 2
              local.get 14
              select
              local.get 15
              select
              local.get 16
              select
              local.get 17
              select
              local.set 2
              local.get 0
              i32.const 4
              i32.add
              local.set 0
              local.get 6
              i32.const 4
              i32.add
              local.tee 6
              local.get 9
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 5
          if  ;; label = @4
            loop  ;; label = @5
              local.get 3
              local.get 0
              i32.const 3
              i32.shl
              i32.add
              f32.load offset=4
              local.tee 19
              local.get 18
              local.get 18
              local.get 19
              f32.lt
              local.tee 6
              select
              local.set 18
              local.get 0
              local.get 2
              local.get 6
              select
              local.set 2
              local.get 0
              i32.const 1
              i32.add
              local.set 0
              local.get 8
              i32.const 1
              i32.add
              local.tee 8
              local.get 5
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 3
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          local.tee 6
          f32.load offset=4
          local.tee 18
          local.get 26
          f32.lt
          br_if 0 (;@3;)
          block (result f32)  ;; label = @4
            block  ;; label = @5
              local.get 3
              local.get 2
              i32.const 1
              i32.add
              local.tee 0
              local.get 1
              i32.rem_u
              i32.const 3
              i32.shl
              i32.add
              f32.load offset=4
              local.get 18
              f32.ne
              br_if 0 (;@5;)
              local.get 0
              local.get 1
              i32.ge_s
              br_if 0 (;@5;)
              local.get 2
              local.tee 5
              local.set 8
              local.get 6
              f32.load
              local.tee 20
              local.set 21
              loop  ;; label = @6
                local.get 18
                local.get 3
                local.get 0
                i32.const 3
                i32.shl
                i32.add
                local.tee 9
                f32.load offset=4
                f32.eq
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 20
                    local.get 9
                    f32.load
                    local.tee 19
                    f32.gt
                    if  ;; label = @9
                      local.get 0
                      local.set 8
                      local.get 19
                      local.set 20
                      br 1 (;@8;)
                    end
                    local.get 19
                    local.get 21
                    f32.gt
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 19
                    local.set 21
                    local.get 0
                    local.set 5
                  end
                  local.get 0
                  i32.const 1
                  i32.add
                  local.tee 0
                  local.get 1
                  i32.ne
                  br_if 1 (;@6;)
                end
              end
              local.get 5
              local.get 8
              i32.eq
              br_if 0 (;@5;)
              local.get 8
              local.get 5
              i32.sub
              f32.convert_i32_s
              br 1 (;@4;)
            end
            local.get 2
            local.set 0
            loop  ;; label = @5
              local.get 0
              local.get 10
              i32.add
              local.get 1
              i32.rem_s
              local.tee 0
              local.get 2
              i32.eq
              br_if 2 (;@3;)
              local.get 3
              local.get 0
              i32.const 3
              i32.shl
              i32.add
              local.tee 5
              f32.load offset=4
              local.set 22
              local.get 6
              f32.load
              local.tee 19
              local.get 5
              f32.load
              local.tee 25
              f32.eq
              local.get 18
              local.get 22
              f32.eq
              i32.and
              br_if 0 (;@5;)
            end
            local.get 2
            local.set 0
            loop  ;; label = @5
              block  ;; label = @6
                local.get 2
                local.get 0
                i32.const 1
                i32.add
                local.get 1
                i32.rem_s
                local.tee 0
                i32.eq
                if  ;; label = @7
                  local.get 18
                  local.set 20
                  local.get 19
                  local.set 21
                  br 1 (;@6;)
                end
                local.get 3
                local.get 0
                i32.const 3
                i32.shl
                i32.add
                local.tee 5
                f32.load offset=4
                local.set 20
                local.get 19
                local.get 5
                f32.load
                local.tee 21
                f32.ne
                br_if 0 (;@6;)
                local.get 18
                local.get 20
                f32.eq
                br_if 1 (;@5;)
              end
            end
            local.get 19
            local.get 25
            f32.sub
            local.get 20
            local.get 22
            f32.sub
            f32.mul
            local.get 18
            local.get 22
            f32.sub
            local.get 21
            local.get 25
            f32.sub
            f32.mul
            f32.sub
            local.tee 23
            f32.const 0x0p+0 (;=0;)
            f32.eq
            if  ;; label = @5
              local.get 19
              f64.promote_f32
              local.get 25
              f64.promote_f32
              local.tee 28
              f64.sub
              local.get 20
              f64.promote_f32
              local.get 22
              f64.promote_f32
              local.tee 29
              f64.sub
              f64.mul
              local.get 18
              f64.promote_f32
              local.get 29
              f64.sub
              local.get 21
              f64.promote_f32
              local.get 28
              f64.sub
              f64.mul
              f64.sub
              f32.demote_f64
              local.set 23
            end
            local.get 19
            local.get 21
            f32.sub
            local.get 23
            local.get 23
            f32.const 0x0p+0 (;=0;)
            f32.eq
            select
            local.get 23
            local.get 18
            local.get 22
            f32.eq
            select
            local.get 23
            local.get 18
            local.get 20
            f32.eq
            select
          end
          local.tee 19
          f32.const 0x0p+0 (;=0;)
          f32.eq
          br_if 0 (;@3;)
          local.get 19
          local.set 24
          local.get 18
          local.set 26
        end
        local.get 4
        local.get 7
        i32.ge_u
        br_if 1 (;@1;)
        local.get 3
        local.get 1
        i32.const 3
        i32.shl
        i32.add
        local.set 3
        i32.const 1
        local.set 1
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 7
        i32.ge_u
        br_if 0 (;@2;)
        loop  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  i32.load8_u
                  br_table 5 (;@2;) 0 (;@7;) 1 (;@6;) 1 (;@6;) 2 (;@5;) 3 (;@4;)
                end
                local.get 1
                i32.const 1
                i32.add
                local.set 1
                br 2 (;@4;)
              end
              local.get 1
              i32.const 2
              i32.add
              local.set 1
              br 1 (;@4;)
            end
            local.get 1
            i32.const 3
            i32.add
            local.set 1
          end
          local.get 4
          i32.const 1
          i32.add
          local.tee 4
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 7
        local.set 4
        br 0 (;@2;)
      end
      unreachable
    end
    i32.const 2
    local.get 24
    f32.const 0x0p+0 (;=0;)
    f32.gt
    i32.eqz
    local.get 24
    f32.const 0x0p+0 (;=0;)
    f32.eq
    select)
  ;; Function 5858
  ;; Initial table slot: 1073, 3171
  (func $fn_5858 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 69
    i32.sub)
  ;; Function 5859
  ;; Public source: SkAnalyticEdge::update(int) | src/core/SkAnalyticEdge.cpp | match: exact
  (func $fn_5859 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load8_s offset=37
    local.tee 1
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      call $fn_3604
      return
    end
    local.get 1
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    call $fn_3603)
  ;; Function 5860
  ;; Public source: SkAnalyticEdge::updateLine(int, int, int, int, int) | src/core/SkAnalyticEdge.cpp | match: close
  (func $fn_5860 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i64)
    block  ;; label = @1
      local.get 2
      local.get 4
      i32.le_s
      if  ;; label = @2
        local.get 1
        local.set 6
        local.get 2
        local.set 7
        local.get 3
        local.set 1
        local.get 4
        local.set 2
        br 1 (;@1;)
      end
      local.get 0
      i32.const 0
      local.get 0
      i32.load8_u offset=39
      i32.sub
      i32.store8 offset=39
      local.get 3
      local.set 6
      local.get 4
      local.set 7
    end
    local.get 2
    local.get 7
    i32.sub
    local.tee 3
    i32.const 1024
    i32.ge_u
    if  ;; label = @1
      local.get 0
      local.get 2
      i32.store offset=28
      local.get 0
      local.get 7
      i32.store offset=24
      local.get 0
      local.get 7
      i32.store offset=20
      local.get 0
      local.get 6
      i32.store offset=16
      local.get 0
      local.get 5
      i32.store offset=12
      local.get 0
      local.get 6
      i32.store offset=8
      i32.const 2147483647
      local.set 2
      block  ;; label = @2
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 6
        i32.sub
        local.tee 4
        i32.const 1024
        i32.lt_u
        br_if 0 (;@2;)
        local.get 5
        i32.const 31
        i32.shr_s
        local.tee 1
        local.get 5
        i32.const 10
        i32.shr_s
        i32.xor
        local.get 1
        i32.sub
        local.tee 1
        i32.const 1023
        i32.le_u
        if  ;; label = @3
          i32.const 0
          local.set 2
          local.get 5
          i32.const 1024
          i32.lt_u
          br_if 1 (;@2;)
          i32.const 0
          i32.const 0
          local.get 1
          i32.sub
          i32.const 2
          i32.shl
          i32.const 135464
          i32.add
          i32.load
          i32.sub
          local.set 2
          br 1 (;@2;)
        end
        local.get 3
        i32.const 10
        i32.shr_s
        local.set 1
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.const 10
            i32.shr_s
            local.tee 2
            local.get 2
            i32.const 31
            i32.shr_s
            local.tee 4
            i32.xor
            local.get 4
            i32.sub
            i32.const 8
            i32.sub
            i32.const 1015
            i32.gt_u
            br_if 0 (;@4;)
            local.get 1
            local.get 1
            i32.const 31
            i32.shr_s
            local.tee 4
            i32.xor
            local.get 4
            i32.sub
            i32.const 4095
            i32.gt_u
            br_if 0 (;@4;)
            block (result i32)  ;; label = @5
              local.get 2
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                i32.const 0
                i32.const 0
                local.get 2
                i32.sub
                i32.const 2
                i32.shl
                i32.const 135464
                i32.add
                i32.load
                i32.sub
                br 1 (;@5;)
              end
              local.get 2
              i32.const 2
              i32.shl
              i32.const 135464
              i32.add
              i32.load
            end
            local.get 1
            i32.mul
            i32.const 6
            i32.shr_s
            br 1 (;@3;)
          end
          local.get 1
          i32.const 32768
          i32.add
          i32.const 65535
          i32.le_u
          if  ;; label = @4
            local.get 1
            i32.const 16
            i32.shl
            local.get 2
            i32.div_s
            br 1 (;@3;)
          end
          i64.const -2147483647
          i64.const 2147483647
          local.get 1
          i64.extend_i32_s
          i64.const 16
          i64.shl
          local.get 2
          i64.extend_i32_s
          i64.div_s
          local.tee 8
          local.get 8
          i64.const 2147483647
          i64.ge_s
          select
          local.tee 8
          local.get 8
          i64.const -2147483647
          i64.le_s
          select
          i32.wrap_i64
        end
        local.tee 2
        i32.const 31
        i32.shr_s
        local.tee 1
        local.get 2
        i32.xor
        local.get 1
        i32.sub
        local.set 2
      end
      local.get 0
      local.get 2
      i32.store offset=32
    end
    local.get 3
    i32.const 1023
    i32.gt_u)
  ;; Function 5861
  ;; Public source: SkAnalyticEdge::setLine(SkPoint const&, SkPoint const&) | src/core/SkAnalyticEdge.cpp | match: close
  (func $fn_5861 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 v128)
    local.get 2
    f32.load
    f32.const 0x1p+2 (;=4;)
    f32.mul
    f32.const 0x1p+6 (;=64;)
    f32.mul
    i32.trunc_sat_f32_s
    i32.const 10
    i32.shl
    i32.const 2
    i32.shr_s
    local.set 5
    local.get 1
    f32.load
    f32.const 0x1p+2 (;=4;)
    f32.mul
    f32.const 0x1p+6 (;=64;)
    f32.mul
    i32.trunc_sat_f32_s
    i32.const 10
    i32.shl
    i32.const 2
    i32.shr_s
    local.set 7
    i32.const 1
    local.set 11
    block (result i32)  ;; label = @1
      local.get 2
      i32.const 4
      i32.add
      local.get 1
      v128.load32_zero offset=4
      v128.load32_lane 1
      v128.const i32x4 0x40800000 0x40800000 0x40800000 0x40800000
      f32x4.mul
      v128.const i32x4 0x42800000 0x42800000 0x42800000 0x42800000
      f32x4.mul
      i32x4.trunc_sat_f32x4_s
      i32.const 10
      i32x4.shl
      i32.const 2
      i32x4.shr_s
      v128.const i32x4 0x00002000 0x00002000 0x00002000 0x00002000
      i32x4.add
      v128.const i32x4 0xffffc000 0xffffc000 0xffffc000 0xffffc000
      v128.and
      local.tee 15
      i32x4.extract_lane 0
      local.tee 8
      local.get 15
      i32x4.extract_lane 1
      local.tee 9
      i32.le_s
      if  ;; label = @2
        local.get 7
        local.set 6
        local.get 8
        local.set 2
        local.get 5
        local.set 7
        local.get 9
        br 1 (;@1;)
      end
      i32.const 255
      local.set 11
      local.get 5
      local.set 6
      local.get 9
      local.set 2
      local.get 8
    end
    local.set 1
    local.get 8
    local.get 9
    i32.ne
    if  ;; label = @1
      local.get 7
      local.get 6
      i32.sub
      local.tee 13
      i32.const 10
      i32.shr_s
      local.tee 3
      local.get 3
      i32.const 31
      i32.shr_s
      local.tee 5
      i32.xor
      local.get 5
      i32.sub
      local.set 12
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 1
          local.get 2
          i32.sub
          local.tee 7
          i32.const 10
          i32.shr_s
          local.tee 4
          local.get 4
          i32.const 31
          i32.shr_s
          local.tee 5
          i32.xor
          local.get 5
          i32.sub
          local.tee 5
          i32.const 8
          i32.sub
          i32.const 1015
          i32.gt_u
          br_if 0 (;@3;)
          local.get 12
          i32.const 4095
          i32.gt_u
          br_if 0 (;@3;)
          block (result i32)  ;; label = @4
            local.get 4
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              i32.const 0
              i32.const 0
              local.get 4
              i32.sub
              i32.const 2
              i32.shl
              i32.const 135464
              i32.add
              i32.load
              i32.sub
              br 1 (;@4;)
            end
            local.get 4
            i32.const 2
            i32.shl
            i32.const 135464
            i32.add
            i32.load
          end
          local.get 3
          i32.mul
          i32.const 6
          i32.shr_s
          br 1 (;@2;)
        end
        local.get 3
        i32.const 32768
        i32.add
        i32.const 65535
        i32.le_u
        if  ;; label = @3
          local.get 3
          i32.const 16
          i32.shl
          local.get 4
          i32.div_s
          br 1 (;@2;)
        end
        i64.const -2147483647
        i64.const 2147483647
        local.get 3
        i64.extend_i32_s
        i64.const 16
        i64.shl
        local.get 4
        i64.extend_i32_s
        i64.div_s
        local.tee 14
        local.get 14
        i64.const 2147483647
        i64.ge_s
        select
        local.tee 14
        local.get 14
        i64.const -2147483647
        i64.le_s
        select
        i32.wrap_i64
      end
      local.set 10
      local.get 0
      local.get 1
      i32.store offset=28
      local.get 0
      local.get 2
      i32.store offset=24
      local.get 0
      local.get 2
      i32.store offset=20
      local.get 0
      local.get 6
      i32.store offset=16
      local.get 0
      local.get 10
      i32.store offset=12
      local.get 0
      local.get 6
      i32.store offset=8
      i32.const 2147483647
      local.set 6
      block  ;; label = @2
        local.get 13
        i32.const 1024
        i32.lt_u
        br_if 0 (;@2;)
        local.get 10
        i32.eqz
        br_if 0 (;@2;)
        local.get 10
        local.get 10
        i32.const 31
        i32.shr_s
        local.tee 1
        i32.xor
        local.get 1
        i32.sub
        local.tee 1
        i32.const 1023
        i32.le_u
        if  ;; label = @3
          i32.const 0
          i32.const 0
          local.get 1
          i32.sub
          i32.const 2
          i32.shl
          i32.const 135464
          i32.add
          i32.load
          i32.sub
          local.set 6
          br 1 (;@2;)
        end
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 12
            i32.const 8
            i32.sub
            i32.const 1015
            i32.gt_u
            br_if 0 (;@4;)
            local.get 5
            i32.const 4095
            i32.gt_u
            br_if 0 (;@4;)
            block (result i32)  ;; label = @5
              local.get 3
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                i32.const 0
                i32.const 0
                local.get 3
                i32.sub
                i32.const 2
                i32.shl
                i32.const 135464
                i32.add
                i32.load
                i32.sub
                br 1 (;@5;)
              end
              local.get 3
              i32.const 2
              i32.shl
              i32.const 135464
              i32.add
              i32.load
            end
            local.get 4
            i32.mul
            i32.const 6
            i32.shr_s
            br 1 (;@3;)
          end
          local.get 4
          i32.const 32768
          i32.add
          i32.const 65535
          i32.le_u
          if  ;; label = @4
            local.get 7
            i32.const 6
            i32.shl
            local.get 3
            i32.div_s
            br 1 (;@3;)
          end
          i64.const -2147483647
          i64.const 2147483647
          local.get 4
          i64.extend_i32_s
          i64.const 16
          i64.shl
          local.get 3
          i64.extend_i32_s
          i64.div_s
          local.tee 14
          local.get 14
          i64.const 2147483647
          i64.ge_s
          select
          local.tee 14
          local.get 14
          i64.const -2147483647
          i64.le_s
          select
          i32.wrap_i64
        end
        local.tee 7
        i32.const 31
        i32.shr_s
        local.tee 1
        local.get 7
        i32.xor
        local.get 1
        i32.sub
        local.set 6
      end
      local.get 0
      local.get 11
      i32.store8 offset=39
      local.get 0
      i32.const 0
      i32.store16 offset=36
      local.get 0
      local.get 6
      i32.store offset=32
      local.get 0
      i32.const 0
      i32.store8 offset=38
    end
    local.get 8
    local.get 9
    i32.ne)
  ;; Function 5862
  ;; Initial table slot: 1071
  (func $fn_5862 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    i32.const 0
    i32.const -1
    local.get 0
    i32.load8_u offset=30
    local.tee 1
    select
    local.set 19
    local.get 0
    i32.load offset=52
    local.set 9
    local.get 0
    i32.load offset=44
    local.set 10
    local.get 0
    i32.load offset=48
    local.set 11
    local.get 0
    i32.load offset=40
    local.set 12
    local.get 0
    i32.load offset=68
    local.set 20
    local.get 0
    i32.load offset=64
    local.set 6
    local.get 0
    i32.load offset=60
    local.set 21
    local.get 0
    i32.load offset=56
    local.set 22
    local.get 0
    i32.load8_u offset=72
    local.set 15
    local.get 0
    i32.load8_u offset=31
    local.set 16
    local.get 0
    i32.load offset=36
    local.set 3
    local.get 0
    i32.load offset=32
    local.set 13
    block  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.const 2
          i32.lt_u
          if  ;; label = @4
            local.get 6
            local.set 7
            local.get 20
            local.set 4
            br 1 (;@3;)
          end
          local.get 0
          local.get 11
          local.get 22
          i32.add
          local.tee 8
          i32.store offset=48
          local.get 0
          local.get 9
          local.get 21
          i32.add
          local.tee 14
          i32.store offset=52
          local.get 0
          local.get 11
          local.get 16
          i32.shr_s
          local.get 12
          i32.add
          local.tee 2
          i32.store offset=40
          local.get 0
          local.get 9
          local.get 16
          i32.shr_s
          local.get 10
          i32.add
          local.tee 5
          i32.store offset=44
          local.get 10
          local.get 15
          i32.shr_s
          local.get 3
          i32.add
          local.set 4
          local.get 12
          local.get 15
          i32.shr_s
          local.get 13
          i32.add
          local.set 7
          local.get 14
          local.set 9
          local.get 5
          local.set 10
          local.get 8
          local.set 11
          local.get 2
          local.set 12
        end
        local.get 1
        i32.const 1
        i32.sub
        local.set 5
        local.get 3
        i32.const 10
        i32.shr_s
        local.tee 17
        i32.const 32
        i32.add
        local.tee 14
        i32.const 6
        i32.shr_s
        local.tee 18
        local.get 4
        local.get 3
        local.get 3
        local.get 4
        i32.lt_s
        select
        local.tee 3
        i32.const 10
        i32.shr_s
        local.tee 2
        i32.const 32
        i32.add
        i32.const 6
        i32.shr_s
        local.tee 4
        i32.ne
        if  ;; label = @3
          local.get 2
          local.get 17
          i32.sub
          local.set 6
          block (result i32)  ;; label = @4
            local.get 7
            i32.const 10
            i32.shr_s
            local.get 13
            i32.const 10
            i32.shr_s
            local.tee 2
            i32.sub
            local.tee 8
            i32.const 32768
            i32.add
            i32.const 65535
            i32.le_u
            if  ;; label = @5
              local.get 8
              i32.const 16
              i32.shl
              local.get 6
              i32.div_s
              br 1 (;@4;)
            end
            i64.const -2147483647
            i64.const 2147483647
            local.get 8
            i64.extend_i32_s
            i64.const 16
            i64.shl
            local.get 6
            i64.extend_i32_s
            i64.div_s
            local.tee 23
            local.get 23
            i64.const 2147483647
            i64.ge_s
            select
            local.tee 23
            local.get 23
            i64.const -2147483647
            i64.le_s
            select
            i32.wrap_i64
          end
          local.set 1
          local.get 0
          local.get 18
          i32.store offset=20
          local.get 0
          local.get 1
          i32.store offset=16
          local.get 0
          local.get 4
          i32.const 1
          i32.sub
          i32.store offset=24
          local.get 0
          local.get 2
          local.get 1
          i64.extend_i32_s
          local.get 14
          i32.const -64
          i32.and
          local.get 17
          i32.sub
          i32.const 32
          i32.add
          i64.extend_i32_s
          i64.mul
          i64.const 16
          i64.shr_u
          i32.wrap_i64
          i32.add
          i32.const 10
          i32.shl
          i32.store offset=12
          br 2 (;@1;)
        end
        local.get 1
        i32.const 1
        i32.gt_u
        local.get 7
        local.set 13
        local.get 5
        local.set 1
        br_if 0 (;@2;)
      end
      local.get 19
      local.set 5
    end
    local.get 0
    local.get 3
    i32.store offset=36
    local.get 0
    local.get 7
    i32.store offset=32
    local.get 0
    local.get 5
    i32.store8 offset=30
    local.get 4
    local.get 18
    i32.ne)
  ;; Function 5863
  ;; Initial table slot: 1067
  (func $fn_5863 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    i32.const 0
    i32.const -1
    local.get 0
    i32.load8_u offset=30
    local.tee 1
    select
    local.set 3
    local.get 0
    i32.load offset=60
    local.set 4
    local.get 0
    i32.load offset=56
    local.set 9
    local.get 0
    i32.load offset=52
    local.set 17
    local.get 0
    i32.load offset=48
    local.set 18
    local.get 0
    i32.load8_u offset=31
    local.set 13
    local.get 0
    i32.load offset=44
    local.set 5
    local.get 0
    i32.load offset=40
    local.set 6
    local.get 0
    i32.load offset=36
    local.set 2
    local.get 0
    i32.load offset=32
    local.set 10
    block  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.const 2
          i32.lt_u
          if  ;; label = @4
            local.get 9
            local.set 7
            local.get 4
            local.set 8
            br 1 (;@3;)
          end
          local.get 5
          local.get 13
          i32.shr_s
          local.get 2
          i32.add
          local.set 8
          local.get 6
          local.get 13
          i32.shr_s
          local.get 10
          i32.add
          local.set 7
          local.get 6
          local.get 18
          i32.add
          local.set 6
          local.get 5
          local.get 17
          i32.add
          local.set 5
        end
        local.get 1
        i32.const 1
        i32.sub
        local.set 11
        local.get 2
        i32.const 10
        i32.shr_s
        local.tee 14
        i32.const 32
        i32.add
        local.tee 12
        i32.const 6
        i32.shr_s
        local.tee 15
        local.get 8
        i32.const 10
        i32.shr_s
        local.tee 2
        i32.const 32
        i32.add
        i32.const 6
        i32.shr_s
        local.tee 16
        i32.ne
        if  ;; label = @3
          local.get 2
          local.get 14
          i32.sub
          local.set 3
          block (result i32)  ;; label = @4
            local.get 7
            i32.const 10
            i32.shr_s
            local.get 10
            i32.const 10
            i32.shr_s
            local.tee 9
            i32.sub
            local.tee 4
            i32.const 32768
            i32.add
            i32.const 65535
            i32.le_u
            if  ;; label = @5
              local.get 4
              i32.const 16
              i32.shl
              local.get 3
              i32.div_s
              br 1 (;@4;)
            end
            i64.const -2147483647
            i64.const 2147483647
            local.get 4
            i64.extend_i32_s
            i64.const 16
            i64.shl
            local.get 3
            i64.extend_i32_s
            i64.div_s
            local.tee 19
            local.get 19
            i64.const 2147483647
            i64.ge_s
            select
            local.tee 19
            local.get 19
            i64.const -2147483647
            i64.le_s
            select
            i32.wrap_i64
          end
          local.set 1
          local.get 0
          local.get 15
          i32.store offset=20
          local.get 0
          local.get 1
          i32.store offset=16
          local.get 0
          local.get 16
          i32.const 1
          i32.sub
          i32.store offset=24
          local.get 0
          local.get 9
          local.get 1
          i64.extend_i32_s
          local.get 12
          i32.const -64
          i32.and
          local.get 14
          i32.sub
          i32.const 32
          i32.add
          i64.extend_i32_s
          i64.mul
          i64.const 16
          i64.shr_u
          i32.wrap_i64
          i32.add
          i32.const 10
          i32.shl
          i32.store offset=12
          br 2 (;@1;)
        end
        local.get 1
        i32.const 1
        i32.gt_u
        local.get 7
        local.set 10
        local.get 8
        local.set 2
        local.get 11
        local.set 1
        br_if 0 (;@2;)
      end
      local.get 3
      local.set 11
    end
    local.get 0
    local.get 5
    i32.store offset=44
    local.get 0
    local.get 6
    i32.store offset=40
    local.get 0
    local.get 8
    i32.store offset=36
    local.get 0
    local.get 7
    i32.store offset=32
    local.get 0
    local.get 11
    i32.store8 offset=30
    local.get 15
    local.get 16
    i32.ne)
  ;; Function 5864
  ;; Public source: SkPathPriv::CreateDrawArcPath(SkArc const&, bool) | src/core/SkPathPriv.cpp | match: close
  (func $fn_5864 (type 4) (param i32 i32 i32)
    (local f32 f32 f32 f32 f32 i32 i32 i32 i32)
    global.get 0
    i32.const 448
    i32.sub
    local.tee 8
    global.set 0
    local.get 8
    local.get 1
    v128.load align=4
    v128.store offset=424 align=8
    local.get 1
    f32.load offset=16
    local.set 3
    local.get 1
    f32.load offset=20
    local.tee 5
    f32.abs
    local.tee 4
    f32.const 0x1.c2p+11 (;=3600;)
    f32.gt
    if  ;; label = @1
      f32.const 0x1.c2p+11 (;=3600;)
      local.get 5
      f32.copysign
      local.get 5
      f32.const 0x1.68p+8 (;=360;)
      call $fn_614
      f32.add
      local.tee 5
      f32.abs
      local.set 4
    end
    local.get 8
    i32.const 16
    i32.add
    i32.const 0
    call $fn_2603
    local.tee 9
    i32.const 1
    i32.store8 offset=389
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        f32.const 0x1.68p+8 (;=360;)
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 9
        local.get 8
        i32.const 424
        i32.add
        i32.const 0
        i32.const 1
        call $fn_2074
        local.get 0
        local.get 9
        i32.const 0
        call $fn_391
        br 1 (;@1;)
      end
      local.get 1
      i32.load8_u offset=24
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 8
        f32.load offset=424
        local.set 6
        local.get 8
        f32.load offset=432
        local.set 7
        local.get 8
        local.get 8
        f32.load offset=428
        f64.promote_f32
        local.get 8
        f32.load offset=436
        f64.promote_f32
        f64.add
        f64.const 0x1p-1 (;=0.5;)
        f64.mul
        f32.demote_f64
        f32.store offset=444
        local.get 8
        local.get 6
        f64.promote_f32
        local.get 7
        f64.promote_f32
        f64.add
        f64.const 0x1p-1 (;=0.5;)
        f64.mul
        f32.demote_f64
        f32.store offset=440
        local.get 8
        local.get 8
        i64.load offset=440 align=4
        i64.store offset=8
        local.get 9
        local.get 8
        i32.const 8
        i32.add
        call $fn_463
        local.get 1
        i32.load8_u offset=24
        local.set 10
      end
      block (result i32)  ;; label = @2
        local.get 2
        if  ;; label = @3
          i32.const 1
          local.get 4
          f32.const 0x1.68p+8 (;=360;)
          f32.ge
          br_if 1 (;@2;)
          drop
        end
        local.get 4
        f32.const 0x1.68p+7 (;=180;)
        f32.le
        local.get 10
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        drop
        local.get 4
        f32.const 0x1.68p+8 (;=360;)
        f32.le
      end
      local.set 11
      local.get 10
      i32.const 1
      i32.xor
      local.set 2
      block  ;; label = @2
        local.get 5
        f32.const -0x1.68p+8 (;=-360;)
        f32.le
        i32.eqz
        if  ;; label = @3
          local.get 5
          local.set 4
          br 1 (;@2;)
        end
        local.get 9
        local.get 8
        i32.const 424
        i32.add
        local.tee 10
        local.get 3
        f32.const -0x1.68p+7 (;=-180;)
        local.get 2
        i32.const 1
        i32.and
        call $fn_1046
        i32.const 0
        local.set 2
        local.get 9
        local.get 10
        local.get 3
        f32.const -0x1.68p+7 (;=-180;)
        f32.add
        local.tee 4
        f32.const -0x1.68p+7 (;=-180;)
        i32.const 0
        call $fn_1046
        local.get 4
        f32.const -0x1.68p+7 (;=-180;)
        f32.add
        local.set 3
        local.get 5
        f32.const 0x1.68p+8 (;=360;)
        f32.add
        local.tee 4
        f32.const -0x1.68p+8 (;=-360;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 9
          local.get 8
          i32.const 424
          i32.add
          local.tee 10
          local.get 3
          f32.const -0x1.68p+7 (;=-180;)
          i32.const 0
          call $fn_1046
          local.get 9
          local.get 10
          local.get 3
          f32.const -0x1.68p+7 (;=-180;)
          f32.add
          local.tee 3
          f32.const -0x1.68p+7 (;=-180;)
          i32.const 0
          call $fn_1046
          local.get 3
          f32.const -0x1.68p+7 (;=-180;)
          f32.add
          local.set 3
          local.get 4
          f32.const 0x1.68p+8 (;=360;)
          f32.add
          local.tee 4
          f32.const -0x1.68p+8 (;=-360;)
          f32.le
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 4
        f32.const 0x1.68p+8 (;=360;)
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 9
        local.get 8
        i32.const 424
        i32.add
        local.tee 10
        local.get 3
        f32.const 0x1.68p+7 (;=180;)
        local.get 2
        i32.const 1
        i32.and
        call $fn_1046
        i32.const 0
        local.set 2
        local.get 9
        local.get 10
        local.get 3
        f32.const 0x1.68p+7 (;=180;)
        f32.add
        local.tee 3
        f32.const 0x1.68p+7 (;=180;)
        i32.const 0
        call $fn_1046
        local.get 3
        f32.const 0x1.68p+7 (;=180;)
        f32.add
        local.set 3
        local.get 4
        f32.const -0x1.68p+8 (;=-360;)
        f32.add
        local.tee 4
        f32.const 0x1.68p+8 (;=360;)
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 9
          local.get 8
          i32.const 424
          i32.add
          local.tee 10
          local.get 3
          f32.const 0x1.68p+7 (;=180;)
          i32.const 0
          call $fn_1046
          local.get 9
          local.get 10
          local.get 3
          f32.const 0x1.68p+7 (;=180;)
          f32.add
          local.tee 3
          f32.const 0x1.68p+7 (;=180;)
          i32.const 0
          call $fn_1046
          local.get 3
          f32.const 0x1.68p+7 (;=180;)
          f32.add
          local.set 3
          local.get 4
          f32.const -0x1.68p+8 (;=-360;)
          f32.add
          local.tee 4
          f32.const 0x1.68p+8 (;=360;)
          f32.ge
          br_if 0 (;@3;)
        end
      end
      local.get 9
      local.get 8
      i32.const 424
      i32.add
      local.get 3
      local.get 4
      local.get 2
      i32.const 1
      i32.and
      call $fn_1046
      local.get 1
      i32.load8_u offset=24
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 9
        call $fn_725
      end
      local.get 0
      local.get 9
      i32.const 0
      call $fn_391
      local.get 0
      i32.load
      local.get 5
      f32.const 0x0p+0 (;=0;)
      f32.gt
      i32.eqz
      i32.const 3
      local.get 11
      select
      i32.atomic.store8 offset=88
    end
    local.get 9
    call $fn_345
    drop
    local.get 8
    i32.const 448
    i32.add
    global.set 0)
  ;; Function 5865
  ;; Public source: SkRectClipBlitter::allocBlitMemory(unsigned long) | src/core/SkBlitter.cpp | match: exact
  ;; Initial table slot: 1041, 1050
  (func $fn_5865 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=12
    local.tee 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=48
    call_indirect (type 3))
  ;; Function 5866
  ;; Public source: SkRectClipBlitter::requestRowsPreserved() const | src/core/SkBlitter.cpp | match: exact
  ;; Initial table slot: 1040, 1049
  (func $fn_5866 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=12
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=40
    call_indirect (type 1))
  ;; Function 5867
  ;; Initial table slot: 1022, 6291
  (func $fn_5867 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 69
    i32.sub
    local.tee 0
    local.get 0
    i32.load
    i32.load
    call_indirect (type 1)
    drop
    local.get 0)
  ;; Function 5868
  ;; Public source: SkPathPriv::IsNestedFillRects(SkPathRaw const&, SkRect*, SkPathDirection*) | src/core/SkPathPriv.cpp | match: exact
  (func $fn_5868 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=8
    local.set 5
    local.get 0
    i32.load offset=12
    local.set 4
    local.get 0
    i32.load
    local.set 6
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 7
    i32.store offset=92
    local.get 3
    local.get 6
    i32.store offset=88
    local.get 3
    local.get 4
    i32.store offset=84
    local.get 3
    local.get 5
    i32.store offset=80
    local.get 0
    i32.load8_u offset=48
    local.set 0
    local.get 3
    local.get 3
    i64.load offset=88 align=4
    i64.store offset=24
    local.get 3
    local.get 3
    i64.load offset=80 align=4
    i64.store offset=16
    local.get 3
    i32.const 96
    i32.add
    local.get 3
    i32.const 24
    i32.add
    local.get 3
    i32.const 16
    i32.add
    local.get 0
    i32.const 1
    call $fn_2670
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.load8_u offset=124
        i32.const 1
        i32.ne
        if  ;; label = @3
          i32.const 0
          local.set 4
          br 1 (;@2;)
        end
        local.get 7
        local.get 3
        i32.load offset=116
        local.tee 8
        i32.lt_u
        br_if 1 (;@1;)
        local.get 4
        local.get 3
        i32.load offset=120
        local.tee 9
        i32.lt_u
        br_if 1 (;@1;)
        local.get 3
        v128.load offset=96
        local.set 11
        local.get 3
        i32.load8_u offset=113
        local.set 10
        local.get 3
        local.get 4
        local.get 9
        i32.sub
        i32.store offset=36
        local.get 3
        local.get 5
        local.get 9
        i32.add
        i32.store offset=32
        local.get 3
        local.get 7
        local.get 8
        i32.sub
        i32.store offset=44
        local.get 3
        local.get 8
        i32.const 3
        i32.shl
        local.get 6
        i32.add
        i32.store offset=40
        local.get 3
        local.get 3
        i64.load offset=32 align=4
        i64.store
        local.get 3
        local.get 3
        i64.load offset=40 align=4
        i64.store offset=8
        i32.const 0
        local.set 4
        local.get 3
        i32.const 48
        i32.add
        local.get 3
        i32.const 8
        i32.add
        local.get 3
        local.get 0
        i32.const 0
        call $fn_2670
        local.get 3
        local.get 3
        i64.load offset=69 align=1
        i64.store offset=117 align=1
        local.get 3
        local.get 3
        i32.const -64
        i32.sub
        i64.load align=4
        i64.store offset=112
        local.get 3
        local.get 3
        v128.load offset=48 align=4
        v128.store offset=96
        local.get 3
        i32.load8_u offset=124
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        v128.load offset=96
        local.tee 12
        f32x4.extract_lane 3
        local.set 15
        local.get 12
        f32x4.extract_lane 1
        local.set 16
        local.get 3
        i32.load8_u offset=113
        local.set 0
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 12
              f32x4.extract_lane 0
              local.tee 17
              local.get 12
              f32x4.extract_lane 2
              local.tee 18
              f32.lt
              local.tee 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 15
              local.get 16
              f32.gt
              i32.eqz
              br_if 0 (;@5;)
              local.get 11
              f32x4.extract_lane 2
              local.tee 13
              local.get 18
              f32.ge
              i32.eqz
              br_if 0 (;@5;)
              local.get 11
              f32x4.extract_lane 0
              local.tee 14
              local.get 17
              f32.le
              i32.eqz
              br_if 0 (;@5;)
              local.get 13
              local.get 14
              f32.gt
              i32.eqz
              br_if 0 (;@5;)
              local.get 11
              f32x4.extract_lane 1
              local.tee 13
              local.get 11
              f32x4.extract_lane 3
              local.tee 14
              f32.lt
              i32.eqz
              br_if 0 (;@5;)
              local.get 13
              local.get 16
              f32.le
              i32.eqz
              br_if 0 (;@5;)
              local.get 14
              local.get 15
              f32.ge
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              if  ;; label = @6
                local.get 1
                local.get 12
                v128.store offset=16 align=4
                local.get 1
                local.get 11
                v128.store align=4
              end
              local.get 10
              local.set 4
              local.get 2
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 11
            f32x4.extract_lane 0
            local.tee 13
            local.get 11
            f32x4.extract_lane 2
            local.tee 14
            f32.lt
            i32.eqz
            br_if 2 (;@2;)
            local.get 11
            f32x4.extract_lane 1
            local.tee 19
            local.get 11
            f32x4.extract_lane 3
            local.tee 20
            f32.lt
            i32.eqz
            br_if 2 (;@2;)
            local.get 14
            local.get 18
            f32.le
            i32.eqz
            br_if 2 (;@2;)
            local.get 5
            i32.eqz
            br_if 2 (;@2;)
            local.get 15
            local.get 16
            f32.gt
            i32.eqz
            br_if 2 (;@2;)
            local.get 13
            local.get 17
            f32.ge
            i32.eqz
            br_if 2 (;@2;)
            local.get 16
            local.get 19
            f32.le
            i32.eqz
            br_if 2 (;@2;)
            local.get 15
            local.get 20
            f32.ge
            i32.eqz
            br_if 2 (;@2;)
            local.get 1
            if  ;; label = @5
              local.get 1
              local.get 11
              v128.store offset=16 align=4
              local.get 1
              local.get 12
              v128.store align=4
            end
            local.get 0
            local.set 4
            local.get 10
            local.set 0
            local.get 2
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 2
          local.get 0
          i32.store8 offset=1
          local.get 2
          local.get 4
          i32.store8
        end
        i32.const 1
        local.set 4
      end
      local.get 3
      i32.const 128
      i32.add
      global.set 0
      local.get 4
      return
    end
    unreachable)
  ;; Function 5869
  ;; Public source: SkBlitter::Choose(SkPixmap const&, SkMatrix const&, SkPaint const&, SkArenaAlloc*, SkDrawCoverage, sk_sp<SkShader>, SkSurfaceProps const&, SkRect const&) | src/core/SkBlitter.cpp | match: likely
  ;; Initial table slot: 1391
  (func $fn_5869 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 f32)
    global.get 0
    i32.const 384
    i32.sub
    local.tee 8
    global.set 0
    local.get 8
    local.get 3
    i32.store offset=380
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      i32.eqz
      if  ;; label = @2
        local.get 3
        i32.const 17
        i32.const 4
        call $fn_261
        local.set 0
        local.get 3
        i32.load offset=4
        local.set 1
        local.get 3
        local.get 0
        i32.const 12
        i32.add
        i32.store offset=4
        local.get 3
        i32.const 1021
        local.get 0
        local.get 1
        i32.sub
        call $fn_262
        local.get 0
        i32.const 913844
        i32.store
        local.get 0
        i64.const 0
        i64.store offset=4 align=4
        br 1 (;@1;)
      end
      local.get 8
      local.get 2
      i32.store offset=376
      local.get 8
      i32.const 0
      i32.store8 offset=372
      local.get 8
      i32.const 0
      i32.store8 offset=320
      local.get 8
      i32.const 128
      i32.add
      local.set 9
      block  ;; label = @2
        local.get 2
        i32.load offset=20
        local.tee 2
        if  ;; label = @3
          local.get 9
          local.get 2
          local.get 2
          i32.load
          i32.load offset=28
          call_indirect (type 2)
          br 1 (;@2;)
        end
        local.get 9
        i32.const 1
        i32.store8 offset=4
        local.get 9
        i32.const 3
        i32.store
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 8
                  i32.load8_u offset=132
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 8
                    i32.load offset=128
                    i32.const 3
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load offset=12
                    local.tee 2
                    i32.const 30
                    i32.ge_u
                    if  ;; label = @9
                      unreachable
                    end
                    block  ;; label = @9
                      local.get 8
                      i32.load offset=376
                      i32.const 862604837
                      local.get 2
                      i32.shr_u
                      i32.const 1
                      i32.and
                      call $fn_3318
                      i32.const 1
                      i32.sub
                      br_table 0 (;@9;) 4 (;@5;) 1 (;@8;)
                    end
                    local.get 8
                    i32.load8_u offset=372
                    i32.eqz
                    if  ;; label = @9
                      local.get 8
                      local.get 8
                      i32.const 320
                      i32.add
                      local.get 8
                      i32.load offset=376
                      call $fn_286
                      i32.store offset=376
                      local.get 8
                      i32.const 1
                      i32.store8 offset=372
                    end
                    local.get 8
                    i32.const 320
                    i32.add
                    i32.const 3
                    call $fn_519
                  end
                  local.get 8
                  i32.load8_u offset=132
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 8
                  i32.load offset=128
                  br_if 0 (;@7;)
                  local.get 8
                  i32.load8_u offset=372
                  i32.eqz
                  if  ;; label = @8
                    local.get 8
                    local.get 8
                    i32.const 320
                    i32.add
                    local.get 8
                    i32.load offset=376
                    call $fn_286
                    i32.store offset=376
                    local.get 8
                    i32.const 1
                    i32.store8 offset=372
                  end
                  local.get 8
                  i32.const 0
                  i32.store offset=316
                  local.get 8
                  i32.const 320
                  i32.add
                  local.get 8
                  i32.const 316
                  i32.add
                  call $fn_436
                  block  ;; label = @8
                    local.get 8
                    i32.load offset=316
                    local.tee 2
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 2
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  local.get 8
                  i32.const 0
                  i32.store offset=312
                  local.get 8
                  i32.const 320
                  i32.add
                  local.get 8
                  i32.const 312
                  i32.add
                  call $fn_753
                  block  ;; label = @8
                    local.get 8
                    i32.load offset=312
                    local.tee 2
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 2
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  local.get 8
                  i32.const 320
                  i32.add
                  local.tee 2
                  i32.const 1
                  call $fn_519
                  local.get 2
                  i32.const 0
                  call $via_paint_set_color_int_625
                end
                local.get 8
                i32.load offset=376
                local.tee 2
                i32.load offset=12
                if  ;; label = @7
                  local.get 8
                  i32.load8_u offset=372
                  i32.eqz
                  if  ;; label = @8
                    local.get 8
                    local.get 8
                    i32.const 320
                    i32.add
                    local.get 2
                    call $fn_286
                    i32.store offset=376
                    local.get 8
                    i32.const 1
                    i32.store8 offset=372
                  end
                  local.get 8
                  i32.const 320
                  i32.add
                  local.get 0
                  i32.load offset=8
                  call $fn_5149
                end
                local.get 4
                if  ;; label = @7
                  local.get 8
                  i32.load offset=380
                  local.set 2
                  local.get 0
                  i32.load offset=12
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 8
                    i32.load offset=376
                    drop
                    local.get 2
                    i32.const 45
                    i32.const 4
                    call $fn_261
                    local.set 1
                    local.get 2
                    i32.load offset=4
                    local.set 3
                    local.get 2
                    local.get 1
                    i32.const 40
                    i32.add
                    i32.store offset=4
                    local.get 2
                    i32.const 941
                    local.get 1
                    local.get 3
                    i32.sub
                    call $fn_262
                    local.get 1
                    i64.const 0
                    i64.store offset=4 align=4
                    local.get 1
                    i32.const 913016
                    i32.store
                    local.get 1
                    local.get 0
                    i64.load align=4
                    i64.store offset=12 align=4
                    local.get 0
                    i32.load offset=8
                    local.tee 2
                    if  ;; label = @9
                      local.get 2
                      i32.const 1
                      i32.atomic.rmw.add
                      drop
                    end
                    local.get 1
                    local.get 2
                    i32.store offset=20
                    local.get 1
                    local.get 0
                    i64.load offset=12 align=4
                    i64.store offset=24 align=4
                    local.get 1
                    local.get 0
                    i64.load offset=20 align=4
                    i64.store offset=32 align=4
                    local.get 1
                    local.set 0
                    br 6 (;@2;)
                  end
                  local.get 2
                  i32.const 17
                  i32.const 4
                  call $fn_261
                  local.set 0
                  local.get 2
                  i32.load offset=4
                  local.set 1
                  local.get 2
                  local.get 0
                  i32.const 12
                  i32.add
                  i32.store offset=4
                  local.get 2
                  i32.const 1021
                  local.get 0
                  local.get 1
                  i32.sub
                  call $fn_262
                  local.get 0
                  i32.const 913844
                  i32.store
                  local.get 0
                  i64.const 0
                  i64.store offset=4 align=4
                  br 5 (;@2;)
                end
                block  ;; label = @7
                  local.get 8
                  i32.load offset=376
                  local.tee 2
                  i32.load8_u offset=48
                  i32.const 2
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 0
                  i32.load offset=12
                  call $fn_5150
                  br_if 0 (;@7;)
                  local.get 8
                  i32.load8_u offset=372
                  i32.eqz
                  if  ;; label = @8
                    local.get 8
                    local.get 8
                    i32.const 320
                    i32.add
                    local.get 8
                    i32.load offset=376
                    call $fn_286
                    i32.store offset=376
                    local.get 8
                    i32.const 1
                    i32.store8 offset=372
                  end
                  local.get 8
                  local.get 8
                  i32.load offset=368
                  i32.const -3
                  i32.and
                  i32.store offset=368
                end
                local.get 8
                local.get 7
                i32.store offset=308
                local.get 8
                local.get 6
                i32.store offset=304
                local.get 8
                local.get 1
                i32.store offset=292
                local.get 8
                local.get 0
                i32.store offset=284
                local.get 8
                local.get 8
                i32.const 380
                i32.add
                i32.store offset=296
                local.get 8
                local.get 8
                i32.const 320
                i32.add
                i32.store offset=288
                local.get 8
                local.get 5
                i32.store offset=300
                local.get 5
                i32.load
                local.tee 3
                if  ;; label = @7
                  local.get 8
                  i32.load offset=380
                  local.set 2
                  local.get 8
                  i32.load offset=376
                  local.set 4
                  br 3 (;@4;)
                end
                local.get 8
                i32.load offset=376
                local.set 2
                i32.const 0
                local.set 4
                block  ;; label = @7
                  i32.const 1853396
                  i32.load8_u
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load8_u offset=48
                  i32.const 2
                  i32.and
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=16
                  i32.const 3
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load offset=8
                  local.set 3
                  local.get 2
                  call $via_picture_recorder_finish_1211
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  if  ;; label = @8
                    local.get 3
                    local.get 3
                    i32.load
                    i32.load offset=28
                    call_indirect (type 1)
                    i32.const 2
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  block  ;; label = @8
                    local.get 0
                    i32.load offset=8
                    local.tee 3
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    i32.load offset=4
                    br_if 0 (;@8;)
                    local.get 2
                    f32.load offset=24
                    local.tee 10
                    f32.const 0x0p+0 (;=0;)
                    f32.ge
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 10
                    f32.const 0x1p+0 (;=1;)
                    f32.le
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 2
                    f32.load offset=28
                    local.tee 10
                    f32.const 0x0p+0 (;=0;)
                    f32.ge
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 10
                    f32.const 0x1p+0 (;=1;)
                    f32.le
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 2
                    f32.load offset=32
                    local.tee 10
                    f32.const 0x0p+0 (;=0;)
                    f32.ge
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 10
                    f32.const 0x1p+0 (;=1;)
                    f32.le
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 3
                    call $via_surface_image_info_2483
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  local.get 0
                  i32.load offset=12
                  i32.const 4
                  i32.eq
                  local.set 4
                end
                local.get 4
                i32.eqz
                if  ;; label = @7
                  local.get 8
                  i32.load offset=380
                  local.set 2
                  local.get 8
                  i32.load offset=376
                  local.set 4
                  local.get 5
                  i32.load
                  local.tee 3
                  br_if 3 (;@4;)
                  i32.const 0
                  local.set 3
                  br 4 (;@3;)
                end
                local.get 8
                i32.load offset=376
                local.tee 2
                i32.load offset=4
                if  ;; label = @7
                  local.get 2
                  f32.load offset=36
                  local.set 10
                  local.get 8
                  i32.const 4
                  i32.add
                  local.get 1
                  call $fn_1496
                  local.set 1
                  local.get 0
                  i32.load offset=12
                  local.set 2
                  local.get 0
                  i32.load offset=8
                  local.set 0
                  local.get 8
                  i32.const 128
                  i32.add
                  local.get 1
                  i32.const 124
                  memory.copy
                  local.get 8
                  local.get 0
                  i32.store offset=256
                  local.get 8
                  local.get 2
                  i32.store offset=252
                  local.get 8
                  local.get 6
                  v128.load align=4
                  v128.store offset=260 align=4
                  local.get 8
                  local.get 10
                  f32.const 0x1.fep+7 (;=255;)
                  f32.mul
                  f64.promote_f32
                  f64.const 0x1p-1 (;=0.5;)
                  f64.add
                  f64.floor
                  f32.demote_f64
                  local.tee 10
                  f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                  local.get 10
                  f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                  f32.lt
                  select
                  local.tee 10
                  f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                  local.get 10
                  f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                  f32.gt
                  select
                  i32.trunc_sat_f32_s
                  i32.store8 offset=276
                  local.get 8
                  i32.load offset=380
                  drop
                  local.get 8
                  i32.const 0
                  i32.store offset=280
                  global.get 0
                  i32.const 16
                  i32.sub
                  local.tee 1
                  global.set 0
                  local.get 8
                  i32.load offset=292
                  local.set 2
                  local.get 8
                  i32.load offset=284
                  local.get 8
                  i32.load offset=296
                  i32.load
                  local.set 4
                  local.get 8
                  i32.load offset=288
                  i32.load offset=56
                  local.get 8
                  i32.load offset=300
                  i32.load
                  local.tee 0
                  if  ;; label = @8
                    local.get 0
                    i32.const 1
                    i32.atomic.rmw.add offset=4
                    drop
                  end
                  local.get 1
                  local.get 0
                  i32.store offset=12
                  local.get 2
                  local.get 4
                  local.get 1
                  i32.const 12
                  i32.add
                  local.get 8
                  i32.load offset=304
                  local.get 8
                  i32.load offset=308
                  call $fn_3616
                  local.set 0
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=12
                    local.tee 2
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 2
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  local.get 0
                  i32.eqz
                  if  ;; label = @8
                    local.get 8
                    i32.load offset=296
                    i32.load
                    local.tee 2
                    i32.const 17
                    i32.const 4
                    call $fn_261
                    local.set 0
                    local.get 2
                    i32.load offset=4
                    local.set 3
                    local.get 2
                    local.get 0
                    i32.const 12
                    i32.add
                    i32.store offset=4
                    local.get 2
                    i32.const 1021
                    local.get 0
                    local.get 3
                    i32.sub
                    call $fn_262
                    local.get 0
                    i32.const 913844
                    i32.store
                    local.get 0
                    i64.const 0
                    i64.store offset=4 align=4
                  end
                  local.get 1
                  i32.const 16
                  i32.add
                  global.set 0
                  br 5 (;@2;)
                end
                local.get 2
                i32.const 24
                i32.add
                call $fn_853
                i32.const -16777216
                i32.eq
                if  ;; label = @7
                  local.get 8
                  i32.load offset=376
                  local.set 3
                  local.get 8
                  i32.load offset=380
                  local.tee 1
                  i32.const 57
                  i32.const 4
                  call $fn_261
                  local.set 2
                  local.get 1
                  i32.load offset=4
                  local.set 4
                  local.get 1
                  local.get 2
                  i32.const 52
                  i32.add
                  i32.store offset=4
                  local.get 1
                  i32.const 1023
                  local.get 2
                  local.get 4
                  i32.sub
                  call $fn_262
                  local.get 2
                  local.get 0
                  local.get 3
                  call $fn_3613
                  local.tee 0
                  i32.const 913448
                  i32.store
                  br 5 (;@2;)
                end
                local.get 8
                i32.load offset=380
                local.set 1
                local.get 8
                i32.load offset=376
                local.tee 3
                f32.load offset=36
                f32.const 0x1.fep+7 (;=255;)
                f32.mul
                f64.promote_f32
                f64.const 0x1p-1 (;=0.5;)
                f64.add
                f64.floor
                f32.demote_f64
                local.tee 10
                f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                local.get 10
                f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                f32.lt
                select
                local.tee 10
                f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                local.get 10
                f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                f32.gt
                select
                i32.trunc_sat_f32_s
                i32.const 255
                i32.and
                i32.const 255
                i32.eq
                if  ;; label = @7
                  local.get 1
                  i32.const 57
                  i32.const 4
                  call $fn_261
                  local.set 2
                  local.get 1
                  i32.load offset=4
                  local.set 4
                  local.get 1
                  local.get 2
                  i32.const 52
                  i32.add
                  i32.store offset=4
                  local.get 1
                  i32.const 1024
                  local.get 2
                  local.get 4
                  i32.sub
                  call $fn_262
                  local.get 2
                  local.get 0
                  local.get 3
                  call $fn_3613
                  local.tee 0
                  i32.const 913388
                  i32.store
                  br 5 (;@2;)
                end
                local.get 1
                i32.const 57
                i32.const 4
                call $fn_261
                local.set 2
                local.get 1
                i32.load offset=4
                local.set 4
                local.get 1
                local.get 2
                i32.const 52
                i32.add
                i32.store offset=4
                local.get 1
                i32.const 1025
                local.get 2
                local.get 4
                i32.sub
                call $fn_262
                local.get 2
                local.get 0
                local.get 3
                call $fn_3613
                local.set 0
                br 4 (;@2;)
              end
              call $fn_237
              unreachable
            end
            local.get 3
            i32.const 17
            i32.const 4
            call $fn_261
            local.set 0
            local.get 3
            i32.load offset=4
            local.set 1
            local.get 3
            local.get 0
            i32.const 12
            i32.add
            i32.store offset=4
            local.get 3
            i32.const 1021
            local.get 0
            local.get 1
            i32.sub
            call $fn_262
            local.get 0
            i32.const 913844
            i32.store
            local.get 0
            i64.const 0
            i64.store offset=4 align=4
            br 2 (;@2;)
          end
          local.get 3
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 8
        local.get 3
        i32.store offset=128
        local.get 0
        local.get 4
        local.get 1
        local.get 2
        local.get 8
        i32.const 128
        i32.add
        local.get 6
        local.get 7
        call $fn_3616
        local.set 0
        block  ;; label = @3
          local.get 8
          i32.load offset=128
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
        local.get 0
        br_if 0 (;@2;)
        local.get 8
        i32.load offset=380
        local.tee 1
        i32.const 17
        i32.const 4
        call $fn_261
        local.set 0
        local.get 1
        i32.load offset=4
        local.set 2
        local.get 1
        local.get 0
        i32.const 12
        i32.add
        i32.store offset=4
        local.get 1
        i32.const 1021
        local.get 0
        local.get 2
        i32.sub
        call $fn_262
        local.get 0
        i32.const 913844
        i32.store
        local.get 0
        i64.const 0
        i64.store offset=4 align=4
      end
      local.get 8
      i32.load8_u offset=372
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 8
      i32.const 320
      i32.add
      call $fn_249
      drop
    end
    local.get 8
    i32.const 384
    i32.add
    global.set 0
    local.get 0)
  ;; Function 5870
  ;; Public source: bits_to_runs(SkBlitter*, int, int, unsigned char const*, unsigned char, long, unsigned char) | src/core/SkBlitter.cpp | match: exact
  (func $fn_5870 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        i32.load8_u
        i32.const -1
        local.get 6
        local.get 5
        i32.const 1
        i32.sub
        local.tee 10
        select
        local.get 4
        i32.and
        i32.and
        local.tee 4
        i32.extend8_s
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 1
          local.set 7
          local.get 4
          i32.const 64
          i32.and
          br_if 1 (;@2;)
          i32.const 1
          local.set 8
          local.get 0
          local.get 7
          local.get 2
          i32.const 1
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 6)
          br 1 (;@2;)
        end
        i32.const 0
        local.get 1
        i32.const 1
        i32.add
        local.get 4
        i32.const 64
        i32.lt_u
        local.tee 8
        select
        local.set 7
      end
      local.get 1
      i32.const 2
      i32.add
      local.set 9
      block (result i32)  ;; label = @2
        local.get 4
        i32.const 32
        i32.and
        if  ;; label = @3
          local.get 9
          local.get 7
          local.get 8
          select
          local.set 7
          i32.const 0
          local.get 4
          i32.const 16
          i32.and
          br_if 1 (;@2;)
          drop
          local.get 0
          local.get 7
          local.get 2
          local.get 1
          local.get 7
          i32.sub
          i32.const 3
          i32.add
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 6)
          i32.const 1
          br 1 (;@2;)
        end
        local.get 8
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 7
          local.get 2
          local.get 9
          local.get 7
          i32.sub
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 6)
        end
        local.get 1
        i32.const 3
        i32.add
        local.get 7
        local.get 4
        i32.const 16
        i32.and
        local.tee 8
        select
        local.set 7
        local.get 8
        i32.eqz
      end
      local.set 8
      local.get 1
      i32.const 4
      i32.add
      local.set 9
      block (result i32)  ;; label = @2
        local.get 4
        i32.const 8
        i32.and
        if  ;; label = @3
          local.get 9
          local.get 7
          local.get 8
          select
          local.set 7
          i32.const 0
          local.get 4
          i32.const 4
          i32.and
          br_if 1 (;@2;)
          drop
          local.get 0
          local.get 7
          local.get 2
          local.get 1
          local.get 7
          i32.sub
          i32.const 5
          i32.add
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 6)
          i32.const 1
          br 1 (;@2;)
        end
        local.get 8
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 7
          local.get 2
          local.get 9
          local.get 7
          i32.sub
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 6)
        end
        local.get 1
        i32.const 5
        i32.add
        local.get 7
        local.get 4
        i32.const 4
        i32.and
        local.tee 8
        select
        local.set 7
        local.get 8
        i32.eqz
      end
      local.set 8
      local.get 1
      i32.const 6
      i32.add
      local.set 9
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.const 2
            i32.and
            if  ;; label = @5
              local.get 9
              local.get 7
              local.get 8
              select
              local.set 7
              i32.const 1
              local.set 8
              local.get 4
              i32.const 1
              i32.and
              i32.eqz
              br_if 1 (;@4;)
              i32.const 0
              br 3 (;@2;)
            end
            local.get 8
            i32.eqz
            if  ;; label = @5
              local.get 0
              local.get 7
              local.get 2
              local.get 9
              local.get 7
              i32.sub
              local.get 0
              i32.load
              i32.load offset=8
              call_indirect (type 6)
            end
            i32.const 1
            local.set 8
            local.get 4
            i32.const 1
            i32.and
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            i32.const 7
            i32.add
            local.set 7
            i32.const 0
            br 2 (;@2;)
          end
          local.get 0
          local.get 7
          local.get 2
          local.get 1
          local.get 7
          i32.sub
          i32.const 7
          i32.add
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 6)
        end
        i32.const 0
        local.set 8
        i32.const 1
      end
      local.set 4
      local.get 1
      i32.const 8
      i32.add
      local.set 1
      local.get 5
      i32.const 1
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.load8_u offset=1
            i32.const -1
            local.get 6
            local.get 10
            local.tee 5
            i32.const 1
            i32.sub
            local.tee 10
            select
            i32.and
            local.tee 4
            i32.extend8_s
            i32.const 0
            i32.ge_s
            if  ;; label = @5
              local.get 8
              if  ;; label = @6
                local.get 0
                local.get 7
                local.get 2
                local.get 1
                local.get 7
                i32.sub
                local.get 0
                i32.load
                i32.load offset=8
                call_indirect (type 6)
              end
              local.get 7
              local.get 1
              i32.const 1
              i32.add
              local.get 4
              i32.const 64
              i32.lt_u
              local.tee 8
              select
              local.set 7
              br 1 (;@4;)
            end
            local.get 7
            local.get 1
            local.get 8
            select
            local.set 7
            i32.const 0
            local.set 8
            local.get 4
            i32.const 64
            i32.and
            br_if 0 (;@4;)
            i32.const 1
            local.set 8
            local.get 0
            local.get 7
            local.get 2
            local.get 1
            local.get 7
            i32.sub
            i32.const 1
            i32.add
            local.get 0
            i32.load
            i32.load offset=8
            call_indirect (type 6)
          end
          local.get 1
          i32.const 2
          i32.add
          local.set 9
          block (result i32)  ;; label = @4
            local.get 4
            i32.const 32
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 8
              i32.eqz
              if  ;; label = @6
                local.get 0
                local.get 7
                local.get 2
                local.get 9
                local.get 7
                i32.sub
                local.get 0
                i32.load
                i32.load offset=8
                call_indirect (type 6)
              end
              local.get 1
              i32.const 3
              i32.add
              local.get 7
              local.get 4
              i32.const 16
              i32.and
              local.tee 8
              select
              local.set 7
              local.get 8
              i32.eqz
              br 1 (;@4;)
            end
            local.get 9
            local.get 7
            local.get 8
            select
            local.set 7
            i32.const 0
            local.get 4
            i32.const 16
            i32.and
            br_if 0 (;@4;)
            drop
            local.get 0
            local.get 7
            local.get 2
            local.get 1
            local.get 7
            i32.sub
            i32.const 3
            i32.add
            local.get 0
            i32.load
            i32.load offset=8
            call_indirect (type 6)
            i32.const 1
          end
          local.set 8
          local.get 1
          i32.const 4
          i32.add
          local.set 9
          block (result i32)  ;; label = @4
            local.get 4
            i32.const 8
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 8
              i32.eqz
              if  ;; label = @6
                local.get 0
                local.get 7
                local.get 2
                local.get 9
                local.get 7
                i32.sub
                local.get 0
                i32.load
                i32.load offset=8
                call_indirect (type 6)
              end
              local.get 1
              i32.const 5
              i32.add
              local.get 7
              local.get 4
              i32.const 4
              i32.and
              local.tee 8
              select
              local.set 7
              local.get 8
              i32.eqz
              br 1 (;@4;)
            end
            local.get 9
            local.get 7
            local.get 8
            select
            local.set 7
            i32.const 0
            local.get 4
            i32.const 4
            i32.and
            br_if 0 (;@4;)
            drop
            local.get 0
            local.get 7
            local.get 2
            local.get 1
            local.get 7
            i32.sub
            i32.const 5
            i32.add
            local.get 0
            i32.load
            i32.load offset=8
            call_indirect (type 6)
            i32.const 1
          end
          local.set 8
          local.get 1
          i32.const 6
          i32.add
          local.set 9
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 4
              i32.const 2
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 8
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  local.get 7
                  local.get 2
                  local.get 9
                  local.get 7
                  i32.sub
                  local.get 0
                  i32.load
                  i32.load offset=8
                  call_indirect (type 6)
                end
                i32.const 1
                local.set 8
                local.get 4
                i32.const 1
                i32.and
                i32.eqz
                br_if 1 (;@5;)
                local.get 1
                i32.const 7
                i32.add
                local.set 7
                i32.const 0
                br 2 (;@4;)
              end
              local.get 9
              local.get 7
              local.get 8
              select
              local.set 7
              i32.const 1
              local.set 8
              i32.const 0
              local.get 4
              i32.const 1
              i32.and
              br_if 1 (;@4;)
              drop
              local.get 0
              local.get 7
              local.get 2
              local.get 1
              local.get 7
              i32.sub
              i32.const 7
              i32.add
              local.get 0
              i32.load
              i32.load offset=8
              call_indirect (type 6)
            end
            i32.const 0
            local.set 8
            i32.const 1
          end
          local.set 4
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          local.get 1
          i32.const 8
          i32.add
          local.set 1
          local.get 5
          i32.const 1
          i32.gt_u
          br_if 0 (;@3;)
        end
      end
      local.get 4
      br_if 0 (;@1;)
      local.get 0
      local.get 7
      local.get 2
      local.get 1
      local.get 7
      i32.sub
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 6)
    end)
  ;; Function 5871
  ;; Public source: SkBlitter::blitV(int, int, int, unsigned char) | src/core/SkBlitter.cpp | match: exact
  ;; Initial table slot: 1028
  (func $fn_5871 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 4
    i32.store8 offset=15
    block  ;; label = @1
      local.get 4
      i32.const 255
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        i32.const 1
        local.get 3
        local.get 0
        i32.load
        i32.load offset=20
        call_indirect (type 9)
        br 1 (;@1;)
      end
      local.get 5
      i32.const 1
      i32.store offset=10 align=2
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      i32.const 1
      i32.and
      if (result i32)  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        local.get 5
        i32.const 15
        i32.add
        local.get 5
        i32.const 10
        i32.add
        local.get 0
        i32.load
        i32.load offset=12
        call_indirect (type 9)
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        local.get 3
        i32.const 1
        i32.sub
      else
        local.get 3
      end
      local.set 4
      local.get 3
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        local.get 5
        i32.const 15
        i32.add
        local.tee 3
        local.get 5
        i32.const 10
        i32.add
        local.tee 6
        local.get 0
        i32.load
        i32.load offset=12
        call_indirect (type 9)
        local.get 0
        local.get 1
        local.get 2
        i32.const 1
        i32.add
        local.get 3
        local.get 6
        local.get 0
        i32.load
        i32.load offset=12
        call_indirect (type 9)
        local.get 2
        i32.const 2
        i32.add
        local.set 2
        local.get 4
        i32.const 3
        i32.sub
        local.get 4
        i32.const 2
        i32.sub
        local.set 4
        i32.const -2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5872
  ;; Public source: drive(unsigned int*, unsigned int const*, unsigned char const*, int, skvx::Vec<16, unsigned char> (*)(skvx::Vec<16, unsigned char>, skvx::Vec<16, unsigned char>, skvx::Vec<16, unsigned char>)) | src/core/SkBlitter_ARGB32.cpp | match: exact
  (func $fn_5872 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i64 i64 i64)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 5
    global.set 0
    local.get 3
    i32.const 4
    i32.ge_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 2
        i32.load align=1
        local.set 6
        local.get 5
        local.get 1
        v128.load align=1
        v128.store offset=128
        local.get 5
        local.get 0
        v128.load align=1
        v128.store offset=112
        local.get 5
        local.get 5
        v128.load offset=128
        v128.store offset=64
        local.get 5
        local.get 6
        i32.const 24
        i32.shr_u
        i64.extend_i32_u
        local.tee 7
        i64.const 56
        i64.shl
        local.get 7
        i64.const 48
        i64.shl
        i64.or
        local.get 6
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        i64.extend_i32_u
        local.tee 8
        i64.const 16843008
        i64.mul
        local.get 7
        i64.const 32
        i64.shl
        i64.or
        local.get 7
        i64.const 40
        i64.shl
        i64.or
        i64.or
        local.get 8
        i64.or
        local.tee 8
        i64.store offset=152
        local.get 5
        local.get 6
        i32.const 8
        i32.shr_u
        i32.const 255
        i32.and
        i64.extend_i32_u
        local.tee 7
        i64.const 40
        i64.shl
        local.get 7
        i64.const 32
        i64.shl
        i64.or
        local.get 6
        i32.const 255
        i32.and
        i64.extend_i32_u
        local.tee 9
        i64.const 16843008
        i64.mul
        local.get 7
        i64.const 48
        i64.shl
        i64.or
        local.get 7
        i64.const 56
        i64.shl
        i64.or
        i64.or
        local.get 9
        i64.or
        local.tee 7
        i64.store offset=144
        local.get 5
        local.get 5
        v128.load offset=112
        v128.store offset=80
        local.get 5
        local.get 7
        i64.store offset=48
        local.get 5
        local.get 8
        i64.store offset=56
        local.get 5
        i32.const 96
        i32.add
        local.get 5
        i32.const 80
        i32.add
        local.get 5
        i32.const -64
        i32.sub
        local.get 5
        i32.const 48
        i32.add
        local.get 4
        call_indirect (type 6)
        local.get 0
        local.get 5
        v128.load offset=96
        v128.store align=1
        local.get 2
        i32.const 4
        i32.add
        local.set 2
        local.get 1
        i32.const 16
        i32.add
        local.set 1
        local.get 0
        i32.const 16
        i32.add
        local.set 0
        local.get 3
        i32.const 7
        i32.gt_u
        local.get 3
        i32.const 4
        i32.sub
        local.set 3
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i64.load32_u
        local.set 7
        local.get 0
        i64.load32_u
        local.set 8
        local.get 2
        i64.load8_u
        local.set 9
        local.get 5
        i64.const 0
        i64.store offset=136
        local.get 5
        local.get 9
        i64.const 16843009
        i64.mul
        i64.store offset=128
        local.get 5
        i64.const 0
        i64.store offset=104
        local.get 5
        local.get 8
        i64.store offset=96
        local.get 5
        i64.const 0
        i64.store offset=120
        local.get 5
        local.get 7
        i64.store offset=112
        local.get 5
        local.get 8
        i64.store offset=32
        local.get 5
        i64.const 0
        i64.store offset=40
        local.get 5
        local.get 7
        i64.store offset=16
        local.get 5
        i64.const 0
        i64.store offset=24
        local.get 5
        local.get 5
        v128.load offset=128
        v128.store
        local.get 5
        i32.const 144
        i32.add
        local.get 5
        i32.const 32
        i32.add
        local.get 5
        i32.const 16
        i32.add
        local.get 5
        local.get 4
        call_indirect (type 6)
        local.get 0
        local.get 5
        i32.load offset=144
        i32.store
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 0
        i32.const 4
        i32.add
        local.set 0
        local.get 3
        i32.const 1
        i32.gt_u
        local.get 3
        i32.const 1
        i32.sub
        local.set 3
        br_if 0 (;@2;)
      end
    end
    local.get 5
    i32.const 160
    i32.add
    global.set 0)
  ;; Function 5873
  ;; Public source: SkRRectPriv::AreRectAndRadiiValid(SkRect const&, SkPoint const*) | src/core/SkRRect.cpp | match: exact
  (func $fn_5873 (type 3) (param i32 i32) (result i32)
    (local f32 f32 f32 f32 f32 f32 f32 i32)
    block  ;; label = @1
      local.get 0
      f32.load
      local.tee 2
      local.get 2
      f32.sub
      local.get 0
      f32.load offset=4
      local.tee 5
      f32.mul
      local.get 0
      f32.load offset=8
      local.tee 3
      f32.mul
      local.get 0
      f32.load offset=12
      local.tee 6
      f32.mul
      local.tee 4
      local.get 4
      f32.ne
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      local.get 6
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      f32.gt
      br_if 0 (;@1;)
      local.get 1
      f32.load
      local.tee 4
      f32.const 0x0p+0 (;=0;)
      f32.lt
      br_if 0 (;@1;)
      local.get 1
      f32.load offset=8
      local.tee 7
      f32.const 0x0p+0 (;=0;)
      f32.lt
      br_if 0 (;@1;)
      local.get 2
      local.get 4
      f32.add
      local.get 3
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 2
      f32.sub
      local.tee 8
      local.get 4
      local.get 7
      f32.add
      f32.ge
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      local.get 7
      f32.sub
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      f32.load offset=24
      local.tee 4
      f32.const 0x0p+0 (;=0;)
      f32.lt
      br_if 0 (;@1;)
      local.get 1
      f32.load offset=16
      local.tee 7
      f32.const 0x0p+0 (;=0;)
      f32.lt
      br_if 0 (;@1;)
      local.get 2
      local.get 4
      f32.add
      local.get 3
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      local.get 7
      f32.add
      local.get 8
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      local.get 7
      f32.sub
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      local.get 6
      f32.gt
      br_if 0 (;@1;)
      local.get 1
      f32.load offset=4
      local.tee 2
      f32.const 0x0p+0 (;=0;)
      f32.lt
      br_if 0 (;@1;)
      local.get 1
      f32.load offset=28
      local.tee 3
      f32.const 0x0p+0 (;=0;)
      f32.lt
      br_if 0 (;@1;)
      local.get 5
      local.get 2
      f32.add
      local.get 6
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      local.get 5
      f32.sub
      local.tee 4
      local.get 2
      local.get 3
      f32.add
      f32.ge
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      local.get 6
      local.get 3
      f32.sub
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      f32.load offset=12
      local.tee 2
      f32.const 0x0p+0 (;=0;)
      f32.lt
      br_if 0 (;@1;)
      local.get 1
      f32.load offset=20
      local.tee 3
      f32.const 0x0p+0 (;=0;)
      f32.lt
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      f32.add
      local.get 4
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      local.get 6
      local.get 3
      f32.sub
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      local.get 2
      f32.add
      local.get 6
      f32.le
      local.set 9
    end
    local.get 9)
  ;; Function 5874
  (func $fn_5874 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.load8_u offset=24
    local.set 4
    local.get 2
    i32.load offset=4
    local.set 7
    local.get 2
    i32.load
    local.set 6
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      i32.const 4
      i32.ne
      local.tee 5
      br_if 0 (;@1;)
      local.get 4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      i32.const 909776
      i32.load
      local.set 4
      local.get 0
      i32.load
      local.get 0
      i32.load offset=4
      local.tee 5
      local.get 7
      i32.mul
      i32.add
      local.get 6
      i32.const 2
      i32.shl
      i32.add
      local.get 5
      local.get 1
      local.get 6
      local.get 7
      call $fn_2674
      local.get 1
      i32.load offset=20
      local.get 3
      local.get 2
      i32.load offset=8
      local.get 2
      i32.load
      i32.sub
      local.get 2
      i32.load offset=12
      local.get 2
      i32.load offset=4
      i32.sub
      local.get 4
      call_indirect (type 13)
      i32.const 1
      return
    end
    block  ;; label = @1
      local.get 5
      br_if 0 (;@1;)
      local.get 4
      i32.const 4
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.set 11
      local.get 0
      i32.load
      local.get 1
      local.get 6
      local.get 7
      call $fn_2674
      local.set 5
      block (result i32)  ;; label = @2
        local.get 3
        i32.const -16777216
        i32.lt_u
        if  ;; label = @3
          i32.const 987
          br 1 (;@2;)
        end
        local.get 3
        call $fn_1969
        local.set 8
        i32.const 988
      end
      local.set 10
      i32.const 1
      local.set 9
      local.get 2
      i32.load offset=12
      local.get 2
      i32.load offset=4
      i32.sub
      local.tee 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 7
      local.get 11
      i32.mul
      i32.add
      local.get 6
      i32.const 2
      i32.shl
      i32.add
      local.set 6
      local.get 4
      i32.const 1
      i32.and
      if (result i32)  ;; label = @2
        local.get 6
        local.get 5
        local.get 3
        local.get 2
        i32.load offset=8
        local.get 2
        i32.load
        i32.sub
        local.get 8
        local.get 10
        call_indirect (type 9)
        local.get 5
        local.get 1
        i32.load offset=20
        i32.add
        local.set 5
        local.get 6
        local.get 0
        i32.load offset=4
        i32.add
        local.set 6
        local.get 4
        i32.const 1
        i32.sub
      else
        local.get 4
      end
      local.set 7
      local.get 4
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 6
        local.get 5
        local.get 3
        local.get 2
        i32.load offset=8
        local.get 2
        i32.load
        i32.sub
        local.get 8
        local.get 10
        call_indirect (type 9)
        local.get 6
        local.get 0
        i32.load offset=4
        i32.add
        local.tee 4
        local.get 5
        local.get 1
        i32.load offset=20
        i32.add
        local.tee 5
        local.get 3
        local.get 2
        i32.load offset=8
        local.get 2
        i32.load
        i32.sub
        local.get 8
        local.get 10
        call_indirect (type 9)
        local.get 5
        local.get 1
        i32.load offset=20
        i32.add
        local.set 5
        local.get 4
        local.get 0
        i32.load offset=4
        i32.add
        local.set 6
        local.get 7
        i32.const 3
        i32.sub
        local.get 7
        i32.const 2
        i32.sub
        local.set 7
        i32.const -2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 9)
  ;; Function 5875
  ;; Public source: SkRRect::contains(SkRect const&) const | src/core/SkRRect.cpp | match: exact
  (func $fn_5875 (type 3) (param i32 i32) (result i32)
    (local f32 f32 f32 f32 f32 f32)
    block  ;; label = @1
      local.get 1
      f32.load
      local.tee 2
      local.get 1
      f32.load offset=8
      local.tee 3
      f32.lt
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      f32.load offset=4
      local.tee 4
      local.get 1
      f32.load offset=12
      local.tee 5
      f32.lt
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=8
      local.tee 6
      local.get 3
      f32.ge
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load
      local.tee 7
      local.get 2
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      local.get 7
      f32.gt
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=4
      local.tee 6
      local.get 0
      f32.load offset=12
      local.tee 7
      f32.lt
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      local.get 6
      f32.ge
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      local.get 7
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      block (result i32)  ;; label = @2
        i32.const 1
        local.get 0
        i32.load offset=48
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        drop
        local.get 0
        local.get 2
        local.get 4
        call $fn_1247
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 3
        local.get 4
        call $fn_1247
        i32.eqz
        br_if 1 (;@1;)
        i32.const 0
        local.get 0
        local.get 3
        local.get 5
        call $fn_1247
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 0
        local.get 2
        local.get 5
        call $fn_1247
      end
      return
    end
    i32.const 0)
  ;; Function 5876
  (func $fn_5876 (type 1) (param i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      f32.load offset=16
      local.get 0
      f32.load offset=20
      f32.sub
      f32.abs
      f32.const 0x1p-12 (;=0.000244141;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=24
      local.get 0
      f32.load offset=28
      f32.sub
      f32.abs
      f32.const 0x1p-12 (;=0.000244141;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=32
      local.get 0
      f32.load offset=36
      f32.sub
      f32.abs
      f32.const 0x1p-12 (;=0.000244141;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=40
      local.get 0
      f32.load offset=44
      f32.sub
      f32.abs
      f32.const 0x1p-12 (;=0.000244141;)
      f32.le
      local.set 1
    end
    local.get 1)
  ;; Function 5877
  (func $fn_5877 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 1
    v128.load offset=24 align=4
    v128.store offset=8 align=8
    local.get 6
    i32.const 28
    i32.add
    call $fn_508
    i32.const 3
    local.get 0
    i32.load offset=8
    i32.const 3
    call $fn_428
    local.get 6
    i32.const 8
    i32.add
    local.tee 7
    call $fn_629
    local.get 0
    local.get 1
    local.get 7
    local.get 4
    local.get 2
    local.get 3
    i32.const 0
    local.get 5
    i32.load
    call $fn_5878
    local.get 6
    i32.const 160
    i32.add
    global.set 0)
  ;; Function 5878
  (func $fn_5878 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 v128 f32 i64)
    global.get 0
    i32.const 368
    i32.sub
    local.tee 8
    global.set 0
    local.get 3
    i32.const 389
    i32.const 8
    call $fn_261
    local.set 9
    local.get 3
    i32.load offset=4
    local.set 12
    local.get 3
    local.get 9
    i32.const 384
    i32.add
    i32.store offset=4
    local.get 3
    i32.const 969
    local.get 9
    local.get 12
    i32.sub
    call $fn_262
    local.get 8
    local.get 0
    i64.load align=4
    i64.store offset=16
    local.get 0
    i32.const 8
    i32.add
    local.tee 15
    i32.load
    local.tee 10
    if  ;; label = @1
      local.get 10
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 8
    i32.const 24
    i32.add
    local.tee 12
    local.get 10
    i32.store
    local.get 12
    local.get 15
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 8
    local.get 0
    i64.load offset=20 align=4
    i64.store offset=36 align=4
    global.get 0
    i32.const 16
    i32.sub
    local.tee 14
    global.set 0
    local.get 9
    i64.const 0
    i64.store offset=4 align=4
    local.get 9
    i32.const 913176
    i32.store
    local.get 9
    local.get 8
    i32.const 16
    i32.add
    local.tee 13
    i64.load align=4
    i64.store offset=12 align=4
    local.get 13
    i32.load offset=8
    local.set 11
    local.get 13
    i32.const 0
    i32.store offset=8
    local.get 9
    i32.const 20
    i32.add
    local.tee 10
    local.get 11
    i32.store
    local.get 10
    local.get 13
    i64.load offset=12 align=4
    i64.store offset=4 align=4
    local.get 13
    i64.load offset=20 align=4
    local.set 18
    local.get 9
    local.get 3
    i32.store offset=40
    local.get 9
    local.get 18
    i64.store offset=32
    local.get 9
    i32.const 44
    i32.add
    local.tee 10
    local.get 3
    i32.store
    local.get 10
    i64.const 17179869184
    i64.store offset=48 align=4
    local.get 10
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=4 align=4
    local.get 10
    local.get 10
    i32.const 20
    i32.add
    i32.store offset=44
    local.get 9
    i32.const 100
    i32.add
    local.tee 10
    local.get 3
    i32.store
    local.get 10
    i64.const 17179869184
    i64.store offset=48 align=4
    local.get 10
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=4 align=4
    local.get 10
    local.get 10
    i32.const 20
    i32.add
    i32.store offset=44
    local.get 9
    i32.const 0
    i32.store offset=164
    local.get 9
    i32.const 0
    i32.store8 offset=160
    local.get 9
    i32.const 0
    i32.store8 offset=156
    i32.const 0
    local.set 10
    block  ;; label = @1
      local.get 1
      i32.load offset=4
      local.get 1
      i32.load offset=12
      i32.or
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u offset=48
      i32.const 2
      i32.and
      br_if 0 (;@1;)
      local.get 14
      i32.const 8
      i32.add
      local.set 11
      block  ;; label = @2
        local.get 1
        i32.load offset=20
        local.tee 10
        if  ;; label = @3
          local.get 11
          local.get 10
          local.get 10
          i32.load
          i32.load offset=28
          call_indirect (type 2)
          br 1 (;@2;)
        end
        local.get 11
        i32.const 1
        i32.store8 offset=4
        local.get 11
        i32.const 3
        i32.store
      end
      i32.const 1
      local.set 10
      block  ;; label = @2
        local.get 14
        i32.load8_u offset=12
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 14
          i32.load offset=8
          br_table 2 (;@1;) 2 (;@1;) 1 (;@2;) 0 (;@3;) 1 (;@2;)
        end
        local.get 1
        f32.load offset=36
        f32.const 0x1p+0 (;=1;)
        f32.eq
        local.set 10
        br 1 (;@1;)
      end
      i32.const 0
      local.set 10
    end
    local.get 9
    local.get 10
    i32.store8 offset=168
    local.get 1
    v128.load offset=24 align=4
    local.set 16
    local.get 9
    i64.const 0
    i64.store offset=376
    local.get 9
    i32.const 0
    i32.store offset=368
    local.get 9
    i32.const 0
    i32.store offset=344
    local.get 9
    i32.const 0
    i32.store offset=320
    local.get 9
    i32.const 0
    i32.store offset=296
    local.get 9
    i32.const 0
    i32.store offset=272
    local.get 9
    i64.const 0
    i64.store offset=248
    local.get 9
    i32.const 0
    i32.store offset=240
    local.get 9
    i32.const 0
    i32.store8 offset=200
    local.get 9
    i32.const 0
    i32.store8 offset=192
    local.get 9
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=208 align=8
    local.get 9
    local.get 16
    v128.store offset=172 align=4
    local.get 14
    i32.const 16
    i32.add
    global.set 0
    local.get 12
    call $fn_211
    drop
    local.get 9
    i32.const 44
    i32.add
    local.set 11
    block  ;; label = @1
      block  ;; label = @2
        local.get 7
        if  ;; label = @3
          local.get 8
          i32.const 352
          i32.add
          local.tee 6
          i64.const 1056964608
          i64.store offset=8 align=4
          local.get 8
          i64.const 0
          i64.store offset=352 align=4
          local.get 8
          i64.const 4
          i64.store offset=24 align=4
          local.get 8
          local.get 3
          i32.store offset=20
          local.get 8
          local.get 11
          i32.store offset=16
          local.get 8
          i32.const 131352
          v128.load align=4
          v128.store offset=32 align=4
          local.get 8
          local.get 6
          i32.store offset=48
          local.get 8
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=52 align=4
          local.get 7
          local.get 13
          i32.const 908636
          call $fn_2487
          i32.eqz
          br_if 1 (;@2;)
          i32.const 0
          local.set 6
          i32.const 0
          local.get 3
          i32.load offset=4
          local.tee 7
          i32.sub
          i32.const 3
          i32.and
          local.tee 10
          i32.const 64
          i32.or
          local.get 3
          i32.load offset=8
          local.get 7
          i32.sub
          i32.gt_u
          if  ;; label = @4
            local.get 3
            i32.const 64
            i32.const 4
            call $fn_232
            i32.const 0
            local.get 3
            i32.load offset=4
            local.tee 7
            i32.sub
            i32.const 3
            i32.and
            local.set 10
          end
          local.get 3
          local.get 7
          local.get 10
          i32.add
          local.tee 7
          i32.const -64
          i32.sub
          i32.store offset=4
          local.get 11
          i32.const 49
          local.get 7
          call $via_image_encode_to_bytes_227
          local.get 9
          local.get 7
          i32.store offset=164
        end
        local.get 11
        local.get 4
        call $fn_763
        block  ;; label = @3
          local.get 1
          i32.load offset=12
          local.tee 7
          i32.eqz
          if  ;; label = @4
            local.get 5
            local.set 4
            br 1 (;@3;)
          end
          local.get 8
          i32.const 352
          i32.add
          local.tee 4
          i64.const 1056964608
          i64.store offset=8 align=4
          local.get 8
          i64.const 0
          i64.store offset=352 align=4
          local.get 8
          local.get 3
          i32.store offset=20
          local.get 8
          local.get 11
          i32.store offset=16
          local.get 8
          local.get 0
          i32.load offset=12
          i32.store offset=24
          local.get 8
          local.get 0
          i32.load offset=8
          i32.store offset=28
          local.get 2
          v128.load align=4
          local.set 16
          local.get 8
          local.get 4
          i32.store offset=48
          local.get 8
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=52 align=4
          local.get 8
          local.get 16
          v128.store offset=32 align=4
          local.get 5
          local.get 7
          local.get 8
          i32.const 16
          i32.add
          local.get 5
          local.get 7
          i32.load
          i32.load offset=28
          call_indirect (type 5)
          local.tee 12
          i32.const 1
          i32.xor
          i32.and
          local.set 4
          block  ;; label = @4
            local.get 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 12
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            local.get 7
            i32.load
            i32.load offset=32
            call_indirect (type 1)
            local.set 4
          end
          i32.const 0
          local.set 7
          local.get 12
          i32.eqz
          br_if 2 (;@1;)
        end
        block  ;; label = @3
          local.get 6
          local.get 1
          i32.load8_u offset=48
          i32.const 2
          i32.and
          i32.eqz
          i32.or
          br_if 0 (;@3;)
          f32.const 0x1.111112p-4 (;=0.0666667;)
          local.set 17
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 0
                        i32.load offset=12
                        br_table 2 (;@8;) 2 (;@8;) 4 (;@6;) 5 (;@5;) 0 (;@10;) 0 (;@10;) 0 (;@10;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 2 (;@8;) 1 (;@9;) 1 (;@9;) 0 (;@10;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 0 (;@10;) 0 (;@10;) 0 (;@10;) 3 (;@7;)
                      end
                      f32.const 0x1.010102p-8 (;=0.00392157;)
                      local.set 17
                      br 4 (;@5;)
                    end
                    f32.const 0x1.00401p-10 (;=0.000977517;)
                    local.set 17
                    br 3 (;@5;)
                  end
                  local.get 9
                  i32.const 0
                  i32.store offset=380
                  br 4 (;@3;)
                end
                local.get 9
                f32.load offset=380
                f32.const 0x0p+0 (;=0;)
                f32.gt
                br_if 2 (;@4;)
                br 3 (;@3;)
              end
              f32.const 0x1.041042p-6 (;=0.015873;)
              local.set 17
            end
            local.get 9
            local.get 17
            f32.store offset=380
          end
          local.get 11
          i32.const 117
          local.get 9
          i32.const 380
          i32.add
          call $via_image_encode_to_bytes_227
        end
        local.get 6
        if  ;; label = @3
          local.get 8
          i32.const 0
          i32.store offset=356
          local.get 8
          local.get 8
          i32.const 16
          i32.add
          local.tee 4
          i32.store offset=352
          local.get 11
          local.get 15
          call $fn_1816
          local.get 11
          i32.const 152
          local.get 8
          i32.const 352
          i32.add
          call $via_image_encode_to_bytes_227
          local.get 11
          i32.const 1
          i32.const 1
          call $via_image_encode_to_bytes_1054
          local.get 11
          i32.const 0
          i32.store offset=48
          local.get 11
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=4 align=4
          local.get 11
          local.get 3
          local.get 4
          call $fn_1397
          local.get 8
          f32.load offset=28
          f32.const 0x1p+0 (;=1;)
          f32.eq
          local.set 4
        end
        local.get 1
        i32.load offset=20
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 8
        local.get 1
        i32.store offset=348
        block  ;; label = @3
          local.get 8
          i32.load offset=348
          br_if 0 (;@3;)
          local.get 8
          i32.const 16
          i32.add
          i32.const 3
          call $fn_821
          local.get 8
          i32.load offset=16
          local.set 1
          local.get 8
          i32.const 0
          i32.store offset=16
          local.get 8
          i32.load offset=348
          local.set 5
          local.get 8
          local.get 1
          i32.store offset=348
          local.get 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 5
            local.get 5
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 8
          i32.load offset=16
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
        block  ;; label = @3
          local.get 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          i32.const 16
          i32.add
          local.tee 4
          local.get 8
          i32.load offset=348
          local.tee 1
          local.get 1
          i32.load
          i32.load offset=28
          call_indirect (type 2)
          local.get 8
          i32.load8_u offset=20
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 8
          i32.load offset=16
          i32.const 3
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          i32.const 1
          call $fn_821
          local.get 8
          i32.load offset=16
          local.set 1
          local.get 8
          i32.const 0
          i32.store offset=16
          local.get 8
          i32.load offset=348
          local.set 4
          local.get 8
          local.get 1
          i32.store offset=348
          local.get 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 4
            local.get 4
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 8
          i32.load offset=16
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
        local.get 9
        i32.const 100
        i32.add
        local.set 5
        block  ;; label = @3
          local.get 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          i32.const 16
          i32.add
          local.tee 6
          local.get 8
          i32.load offset=348
          local.tee 1
          local.get 1
          i32.load
          i32.load offset=28
          call_indirect (type 2)
          local.get 8
          i32.load8_u offset=20
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 8
          i32.load offset=16
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 15
          i32.load offset=4
          local.tee 1
          i32.const 30
          i32.ge_u
          if  ;; label = @4
            unreachable
          end
          local.get 1
          i32.const 2
          i32.shl
          i32.const 129996
          i32.add
          i32.load
          i32.const 8
          i32.gt_s
          br_if 0 (;@3;)
          local.get 6
          local.get 8
          i32.const 328
          i32.add
          local.tee 1
          i32.store
          local.get 6
          i64.const 17179869184
          i64.store offset=48 align=4
          local.get 6
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=4 align=4
          local.get 6
          local.get 6
          i32.const 20
          i32.add
          i32.store offset=44
          local.get 1
          local.get 8
          i32.const 72
          i32.add
          i32.const 256
          i32.const 256
          call $fn_375
          local.get 6
          local.get 11
          call $fn_763
          local.get 9
          i32.const 0
          i32.store offset=212
          local.get 9
          local.get 9
          i32.const 248
          i32.add
          i32.store offset=208
          local.get 9
          i32.load offset=28
          i32.const 3
          i32.eq
          if  ;; label = @4
            local.get 6
            i32.const 115
            i32.const 0
            call $via_image_encode_to_bytes_227
          end
          local.get 6
          local.get 9
          i32.load offset=24
          local.get 9
          i32.const 208
          i32.add
          call $via_image_encode_to_bytes_1252
          local.get 6
          i32.const 1
          i32.const 1
          call $via_image_encode_to_bytes_1054
          local.get 9
          i32.load offset=24
          local.tee 1
          i32.const 30
          i32.ge_u
          if  ;; label = @4
            unreachable
          end
          local.get 1
          i32.const 2
          i32.shl
          i32.const 129760
          i32.add
          i32.load
          local.tee 1
          i32.const 3
          i32.le_u
          if  ;; label = @4
            local.get 9
            local.get 1
            i32.const 2
            i32.shl
            i32.const 913228
            i32.add
            i32.load
            i32.store offset=240
          end
          call $fn_280
          drop
          local.get 6
          i32.load8_u offset=52
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.load offset=44
          call $free_if_nonzero_208
        end
        local.get 8
        i32.const 352
        i32.add
        local.tee 1
        i64.const 1056964608
        i64.store offset=8 align=4
        local.get 8
        i64.const 0
        i64.store offset=352 align=4
        local.get 8
        local.get 3
        i32.store offset=20
        local.get 8
        local.get 5
        i32.store offset=16
        local.get 8
        local.get 0
        i32.load offset=12
        i32.store offset=24
        local.get 8
        local.get 0
        i32.load offset=8
        i32.store offset=28
        local.get 2
        v128.load align=4
        local.set 16
        local.get 8
        local.get 1
        i32.store offset=48
        local.get 8
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=52 align=4
        local.get 8
        local.get 16
        v128.store offset=32 align=4
        block (result i32)  ;; label = @3
          local.get 8
          i32.load offset=348
          local.tee 0
          local.get 8
          i32.const 16
          i32.add
          local.get 0
          i32.load
          i32.load offset=32
          call_indirect (type 3)
          if  ;; label = @4
            local.get 8
            i32.const 8
            i32.add
            local.get 8
            i32.load offset=348
            local.tee 0
            local.get 0
            i32.load
            i32.load offset=28
            call_indirect (type 2)
            local.get 9
            local.get 8
            i32.load8_u offset=12
            i32.store8 offset=160
            local.get 9
            local.get 8
            i32.load offset=8
            i32.store offset=156
            local.get 9
            i32.load offset=16
            local.set 2
            local.get 9
            i32.load offset=12
            local.set 1
            local.get 9
            i32.load offset=24
            local.tee 0
            i32.const 30
            i32.ge_u
            if  ;; label = @5
              unreachable
            end
            local.get 0
            i32.const 2
            i32.shl
            i32.const 129760
            i32.add
            i32.load
            local.set 0
            local.get 9
            local.get 1
            i32.store offset=208
            local.get 9
            local.get 2
            local.get 0
            i32.shr_u
            i32.store offset=212
            local.get 9
            br 1 (;@3;)
          end
          i32.const 0
        end
        local.set 7
        local.get 8
        i32.load offset=348
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 0)
        br 1 (;@1;)
      end
      i32.const 0
      local.set 7
    end
    local.get 8
    i32.const 368
    i32.add
    global.set 0
    local.get 7)
  ;; Function 5879
  ;; Public source: SkRRect::computeType() | src/core/SkRRect.cpp | match: exact
  (func $fn_5879 (type 0) (param i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      f32.load
      local.tee 7
      local.get 0
      f32.load offset=8
      local.tee 8
      f32.lt
      if  ;; label = @2
        local.get 0
        f32.load offset=4
        local.tee 9
        local.get 0
        f32.load offset=12
        local.tee 10
        f32.lt
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store offset=48
      return
    end
    local.get 0
    f32.load offset=32
    local.tee 2
    f32.const 0x0p+0 (;=0;)
    f32.eq
    local.get 0
    f32.load offset=36
    local.tee 4
    f32.const 0x0p+0 (;=0;)
    f32.eq
    i32.or
    local.set 11
    local.get 0
    f32.load offset=24
    local.tee 3
    f32.const 0x0p+0 (;=0;)
    f32.eq
    local.get 0
    f32.load offset=28
    local.tee 6
    f32.const 0x0p+0 (;=0;)
    f32.eq
    i32.or
    local.set 12
    local.get 0
    f32.load offset=16
    local.tee 1
    f32.const 0x0p+0 (;=0;)
    f32.eq
    local.get 0
    f32.load offset=20
    local.tee 5
    f32.const 0x0p+0 (;=0;)
    f32.eq
    i32.or
    local.set 13
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 2
        local.get 3
        f32.ne
        local.tee 14
        br_if 0 (;@2;)
        local.get 4
        local.get 6
        f32.ne
        br_if 0 (;@2;)
        local.get 1
        local.get 3
        f32.eq
        local.get 5
        local.get 6
        f32.eq
        i32.and
        br 1 (;@1;)
      end
      i32.const 0
    end
    local.set 15
    local.get 0
    f32.load offset=40
    local.tee 3
    f32.const 0x0p+0 (;=0;)
    f32.eq
    local.get 0
    f32.load offset=44
    local.tee 4
    f32.const 0x0p+0 (;=0;)
    f32.eq
    i32.or
    local.get 11
    i32.and
    local.get 12
    i32.and
    local.get 13
    i32.and
    local.set 11
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            local.get 3
            f32.ne
            br_if 0 (;@4;)
            local.get 0
            f32.load offset=36
            local.get 4
            f32.ne
            br_if 0 (;@4;)
            local.get 11
            br_if 1 (;@3;)
            local.get 15
            i32.eqz
            br_if 3 (;@1;)
            local.get 1
            local.get 8
            f64.promote_f32
            local.get 7
            f64.promote_f32
            f64.sub
            f64.const 0x1p-1 (;=0.5;)
            f64.mul
            f32.demote_f64
            local.tee 2
            f32.ge
            i32.eqz
            br_if 2 (;@2;)
            local.get 5
            local.get 10
            f64.promote_f32
            local.get 9
            f64.promote_f32
            f64.sub
            f64.const 0x1p-1 (;=0.5;)
            f64.mul
            f32.demote_f64
            local.tee 1
            f32.ge
            i32.eqz
            br_if 2 (;@2;)
            local.get 0
            local.get 1
            f32.store offset=44
            local.get 0
            local.get 2
            f32.store offset=40
            local.get 0
            local.get 1
            f32.store offset=36
            local.get 0
            local.get 2
            f32.store offset=32
            local.get 0
            local.get 1
            f32.store offset=28
            local.get 0
            local.get 2
            f32.store offset=24
            local.get 0
            local.get 1
            f32.store offset=20
            local.get 0
            local.get 2
            f32.store offset=16
            local.get 0
            i32.const 2
            i32.store offset=48
            return
          end
          local.get 11
          i32.eqz
          br_if 2 (;@1;)
        end
        local.get 0
        i32.const 1
        i32.store offset=48
        return
      end
      local.get 0
      i32.const 3
      i32.store offset=48
      return
    end
    block  ;; label = @1
      local.get 1
      local.get 3
      f32.ne
      br_if 0 (;@1;)
      local.get 5
      local.get 0
      f32.load offset=28
      f32.ne
      br_if 0 (;@1;)
      local.get 14
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=44
      local.get 0
      f32.load offset=36
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 4
      i32.store offset=48
      return
    end
    local.get 0
    i32.const 5
    i32.store offset=48)
  ;; Function 5880
  ;; Initial table slot: 942, 6340
  (func $fn_5880 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 61
    i32.sub
    local.tee 0
    local.get 0
    i32.load
    i32.load
    call_indirect (type 1)
    drop
    local.get 0)
  ;; Function 5881
  ;; Public source: skcpu::Recorder::~Recorder() | src/cpu/Recorder.cpp | match: exact
  ;; Initial table slot: 935, 8999
  (func $fn_5881 (type 0) (param i32)
    local.get 0
    call $via_make_webgl_gr_context_2678
    call $free)
  ;; Function 5882
  ;; Public source: SkRRect::scaleRadii() | src/core/SkRRect.cpp | match: exact
  (func $fn_5882 (type 1) (param i32) (result i32)
    (local f64 f64 f64 f64 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    f32.load offset=28
    local.set 5
    local.get 0
    f32.load offset=20
    local.set 7
    block  ;; label = @1
      local.get 0
      f32.load offset=16
      local.tee 8
      local.get 0
      f32.load offset=24
      local.tee 6
      f32.ne
      br_if 0 (;@1;)
      local.get 5
      local.get 7
      f32.ne
      br_if 0 (;@1;)
      local.get 8
      local.get 0
      f32.load offset=32
      f32.ne
      br_if 0 (;@1;)
      local.get 7
      local.get 0
      f32.load offset=36
      f32.ne
      br_if 0 (;@1;)
      local.get 8
      local.get 0
      f32.load offset=40
      f32.eq
      local.get 7
      local.get 0
      f32.load offset=44
      f32.eq
      i32.and
      local.set 20
    end
    local.get 0
    f32.load offset=12
    f64.promote_f32
    local.get 0
    f32.load offset=4
    f64.promote_f32
    f64.sub
    local.set 4
    f64.const 0x1p+0 (;=1;)
    local.set 1
    local.get 8
    f64.promote_f32
    local.get 6
    f64.promote_f32
    f64.add
    local.tee 2
    local.get 0
    f32.load offset=8
    local.tee 13
    f64.promote_f32
    local.get 0
    f32.load
    local.tee 14
    f64.promote_f32
    f64.sub
    local.tee 3
    f64.gt
    if  ;; label = @1
      local.get 3
      local.get 2
      f64.div
      local.tee 1
      f64.const 0x1p+0 (;=1;)
      local.get 1
      f64.const 0x1p+0 (;=1;)
      f64.lt
      select
      local.set 1
    end
    local.get 4
    local.get 5
    f64.promote_f32
    local.get 0
    f32.load offset=36
    local.tee 9
    f64.promote_f32
    f64.add
    local.tee 2
    f64.lt
    if  ;; label = @1
      local.get 4
      local.get 2
      f64.div
      local.tee 2
      local.get 1
      local.get 1
      local.get 2
      f64.gt
      select
      local.set 1
    end
    local.get 3
    local.get 0
    f32.load offset=32
    local.tee 10
    f64.promote_f32
    local.get 0
    f32.load offset=40
    local.tee 11
    f64.promote_f32
    f64.add
    local.tee 2
    f64.lt
    if  ;; label = @1
      local.get 3
      local.get 2
      f64.div
      local.tee 3
      local.get 1
      local.get 1
      local.get 3
      f64.gt
      select
      local.set 1
    end
    local.get 4
    local.get 7
    f64.promote_f32
    local.get 0
    f32.load offset=44
    local.tee 12
    f64.promote_f32
    f64.add
    local.tee 3
    f64.lt
    if  ;; label = @1
      local.get 4
      local.get 3
      f64.div
      local.tee 4
      local.get 1
      local.get 1
      local.get 4
      f64.gt
      select
      local.set 1
    end
    local.get 0
    i32.const 16
    i32.add
    local.set 21
    local.get 0
    i32.const 24
    i32.add
    local.tee 22
    local.set 16
    block  ;; label = @1
      local.get 8
      local.get 8
      local.get 6
      f32.add
      local.tee 15
      f32.ne
      if  ;; label = @2
        local.get 21
        local.set 16
        local.get 6
        local.get 15
        f32.ne
        br_if 1 (;@1;)
      end
      local.get 16
      i32.const 0
      i32.store
    end
    local.get 0
    i32.const 28
    i32.add
    local.set 17
    local.get 0
    i32.const 36
    i32.add
    local.tee 23
    local.set 16
    block  ;; label = @1
      local.get 5
      local.get 5
      local.get 9
      f32.add
      local.tee 6
      f32.ne
      if  ;; label = @2
        local.get 17
        local.set 16
        local.get 6
        local.get 9
        f32.ne
        br_if 1 (;@1;)
      end
      local.get 16
      i32.const 0
      i32.store
    end
    local.get 0
    i32.const 32
    i32.add
    local.set 18
    local.get 0
    i32.const 40
    i32.add
    local.tee 24
    local.set 16
    block  ;; label = @1
      local.get 10
      local.get 10
      local.get 11
      f32.add
      local.tee 5
      f32.ne
      if  ;; label = @2
        local.get 18
        local.set 16
        local.get 5
        local.get 11
        f32.ne
        br_if 1 (;@1;)
      end
      local.get 16
      i32.const 0
      i32.store
    end
    local.get 0
    i32.const 44
    i32.add
    local.set 19
    local.get 0
    i32.const 20
    i32.add
    local.tee 25
    local.set 16
    block  ;; label = @1
      local.get 12
      local.get 7
      local.get 12
      f32.add
      local.tee 5
      f32.ne
      if  ;; label = @2
        local.get 19
        local.set 16
        local.get 5
        local.get 7
        f32.ne
        br_if 1 (;@1;)
      end
      local.get 16
      i32.const 0
      i32.store
    end
    local.get 1
    local.get 21
    local.get 22
    local.get 14
    local.get 13
    call $fn_2677
    local.get 1
    local.get 17
    local.get 23
    local.get 0
    f32.load offset=4
    local.get 0
    f32.load offset=12
    call $fn_2677
    local.get 1
    local.get 24
    local.get 18
    local.get 0
    f32.load
    local.get 0
    f32.load offset=8
    call $fn_2677
    local.get 1
    local.get 25
    local.get 19
    local.get 0
    f32.load offset=4
    local.get 0
    f32.load offset=12
    call $fn_2677
    i32.const 1
    local.set 16
    local.get 0
    f32.load offset=20
    local.tee 5
    f32.const 0x0p+0 (;=0;)
    f32.le
    i32.eqz
    local.get 0
    f32.load offset=16
    local.tee 6
    f32.const 0x0p+0 (;=0;)
    f32.le
    i32.const -1
    i32.xor
    i32.and
    local.tee 26
    i32.eqz
    if  ;; label = @1
      local.get 21
      i32.const 0
      i32.store
      local.get 25
      i32.const 0
      i32.store
      f32.const 0x0p+0 (;=0;)
      local.set 6
      f32.const 0x0p+0 (;=0;)
      local.set 5
    end
    block  ;; label = @1
      local.get 22
      f32.load
      local.tee 9
      f32.const 0x0p+0 (;=0;)
      f32.le
      i32.eqz
      if  ;; label = @2
        local.get 17
        f32.load
        local.tee 10
        f32.const 0x0p+0 (;=0;)
        f32.le
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 22
      i32.const 0
      i32.store
      local.get 17
      i32.const 0
      i32.store
      f32.const 0x0p+0 (;=0;)
      local.set 10
      f32.const 0x0p+0 (;=0;)
      local.set 9
      local.get 26
      local.set 16
    end
    block (result i32)  ;; label = @1
      local.get 18
      f32.load
      local.tee 11
      f32.const 0x0p+0 (;=0;)
      f32.le
      i32.eqz
      if  ;; label = @2
        i32.const 1
        local.get 23
        f32.load
        local.tee 12
        f32.const 0x0p+0 (;=0;)
        f32.le
        i32.eqz
        br_if 1 (;@1;)
        drop
      end
      local.get 18
      i32.const 0
      i32.store
      local.get 23
      i32.const 0
      i32.store
      f32.const 0x0p+0 (;=0;)
      local.set 12
      f32.const 0x0p+0 (;=0;)
      local.set 11
      local.get 16
    end
    local.set 17
    block (result i32)  ;; label = @1
      local.get 24
      f32.load
      local.tee 13
      f32.const 0x0p+0 (;=0;)
      f32.le
      i32.eqz
      if  ;; label = @2
        i32.const 1
        local.get 19
        f32.load
        local.tee 14
        f32.const 0x0p+0 (;=0;)
        f32.le
        i32.eqz
        br_if 1 (;@1;)
        drop
      end
      local.get 24
      i32.const 0
      i32.store
      local.get 19
      i32.const 0
      i32.store
      f32.const 0x0p+0 (;=0;)
      local.set 14
      f32.const 0x0p+0 (;=0;)
      local.set 13
      local.get 17
    end
    local.get 20
    i32.and
    if  ;; label = @1
      local.get 0
      local.get 14
      local.get 12
      local.get 10
      local.get 5
      local.get 5
      local.get 10
      f32.gt
      select
      local.tee 5
      local.get 5
      local.get 12
      f32.gt
      select
      local.tee 5
      local.get 5
      local.get 14
      f32.gt
      select
      local.tee 5
      local.get 13
      local.get 11
      local.get 9
      local.get 6
      local.get 6
      local.get 9
      f32.gt
      select
      local.tee 6
      local.get 6
      local.get 11
      f32.gt
      select
      local.tee 6
      local.get 6
      local.get 13
      f32.gt
      select
      local.tee 6
      local.get 5
      local.get 6
      f32.lt
      select
      local.tee 9
      local.get 5
      local.get 20
      local.get 7
      local.get 8
      f32.eq
      i32.and
      local.tee 16
      select
      local.tee 7
      f32.store offset=44
      local.get 0
      local.get 9
      local.get 6
      local.get 16
      select
      local.tee 8
      f32.store offset=40
      local.get 0
      local.get 7
      f32.store offset=36
      local.get 0
      local.get 8
      f32.store offset=32
      local.get 0
      local.get 7
      f32.store offset=28
      local.get 0
      local.get 8
      f32.store offset=24
      local.get 0
      local.get 7
      f32.store offset=20
      local.get 0
      local.get 8
      f32.store offset=16
    end
    local.get 0
    call $fn_5879
    local.get 1
    f64.const 0x1p+0 (;=1;)
    f64.lt)
  ;; Function 5883
  ;; Public source: skia_private::THashMap<SkImageFilter const*, std::__2::vector<(anonymous namespace)::CacheImpl::Value*, std::__2::allocator<(anonymous namespace)::CacheImpl::Value*>>, SkGoodHash>::remove(SkImageFilter const* const&) | src/core/SkImageFilterCache.cpp | match: exact
  (func $fn_5883 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 1
      local.get 1
      i32.const 16
      i32.shr_u
      local.get 1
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
      local.tee 3
      local.get 3
      i32.const 1
      i32.le_u
      select
      local.tee 5
      local.get 4
      i32.const 1
      i32.sub
      i32.and
      local.set 3
      local.get 0
      i32.load offset=8
      local.set 7
      loop  ;; label = @2
        local.get 7
        local.get 3
        i32.const 20
        i32.mul
        i32.add
        local.tee 2
        i32.load
        local.tee 8
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 5
            local.get 8
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=4
            local.get 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            local.get 0
            i32.load
            i32.const 1
            i32.sub
            i32.store
            local.get 7
            local.get 3
            local.get 4
            i32.const 0
            local.get 3
            i32.const 0
            i32.le_s
            select
            i32.add
            i32.const 1
            i32.sub
            local.tee 1
            i32.const 20
            i32.mul
            i32.add
            i32.load
            local.tee 6
            i32.eqz
            br_if 1 (;@3;)
            loop  ;; label = @5
              local.get 3
              local.set 5
              local.get 4
              i32.const 1
              i32.sub
              local.set 8
              local.get 1
              local.set 3
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 6
                  local.get 8
                  i32.and
                  local.tee 1
                  local.get 3
                  i32.ge_s
                  local.get 1
                  local.get 5
                  i32.lt_s
                  local.tee 6
                  i32.and
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    local.get 5
                    i32.le_s
                    br_if 1 (;@7;)
                    local.get 6
                    local.get 1
                    local.get 3
                    i32.ge_s
                    i32.or
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  local.get 7
                  local.get 3
                  local.get 4
                  i32.const 0
                  local.get 3
                  i32.const 0
                  i32.le_s
                  select
                  i32.add
                  i32.const 1
                  i32.sub
                  local.tee 3
                  i32.const 20
                  i32.mul
                  i32.add
                  i32.load
                  local.tee 6
                  br_if 1 (;@6;)
                  br 4 (;@3;)
                end
              end
              block  ;; label = @6
                local.get 2
                local.get 7
                local.get 3
                i32.const 20
                i32.mul
                local.tee 6
                i32.add
                local.tee 1
                i32.eq
                br_if 0 (;@6;)
                local.get 1
                i32.load
                local.set 5
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.load
                    if  ;; label = @9
                      local.get 5
                      if  ;; label = @10
                        local.get 2
                        local.get 1
                        i32.load offset=4
                        i32.store offset=4
                        local.get 2
                        i32.load offset=8
                        local.tee 4
                        if  ;; label = @11
                          local.get 2
                          local.get 4
                          i32.store offset=12
                          local.get 2
                          i32.load offset=16
                          drop
                          local.get 4
                          call $free
                          local.get 2
                          i32.const 0
                          i32.store offset=16
                          local.get 2
                          i64.const 0
                          i64.store offset=8 align=4
                          local.get 1
                          i32.load
                          local.set 5
                        end
                        br 2 (;@8;)
                      end
                      i32.const 0
                      local.set 5
                      local.get 2
                      i32.load offset=8
                      local.tee 1
                      i32.eqz
                      br_if 2 (;@7;)
                      local.get 2
                      local.get 1
                      i32.store offset=12
                      local.get 2
                      i32.load offset=16
                      drop
                      local.get 1
                      call $free
                      br 2 (;@7;)
                    end
                    local.get 5
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 1
                    i32.load offset=4
                    local.set 4
                    local.get 2
                    i32.const 0
                    i32.store offset=16
                    local.get 2
                    i64.const 0
                    i64.store offset=8 align=4
                    local.get 2
                    local.get 4
                    i32.store offset=4
                  end
                  local.get 2
                  local.get 1
                  i32.load offset=8
                  i32.store offset=8
                  local.get 2
                  local.get 1
                  i32.load offset=12
                  i32.store offset=12
                  local.get 2
                  local.get 1
                  i32.load offset=16
                  i32.store offset=16
                  local.get 1
                  i32.const 0
                  i32.store offset=16
                  local.get 1
                  i64.const 0
                  i64.store offset=8 align=4
                end
                local.get 2
                local.get 5
                i32.store
                local.get 0
                i32.load offset=4
                local.set 4
                local.get 0
                i32.load offset=8
                local.set 7
              end
              local.get 6
              local.get 7
              i32.add
              local.set 2
              local.get 7
              local.get 3
              local.get 4
              i32.const 0
              local.get 3
              i32.const 0
              i32.le_s
              select
              i32.add
              i32.const 1
              i32.sub
              local.tee 1
              i32.const 20
              i32.mul
              i32.add
              i32.load
              local.tee 6
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 3
          local.get 4
          i32.const 0
          local.get 3
          i32.const 0
          i32.le_s
          select
          i32.add
          i32.const 1
          i32.sub
          local.set 3
          local.get 6
          i32.const 1
          i32.add
          local.tee 6
          local.get 4
          i32.ne
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 2
      i32.load
      if  ;; label = @2
        local.get 2
        i32.load offset=8
        local.tee 1
        if  ;; label = @3
          local.get 2
          local.get 1
          i32.store offset=12
          local.get 2
          i32.load offset=16
          drop
          local.get 1
          call $free
          local.get 0
          i32.load offset=4
          local.set 4
        end
        local.get 2
        i32.const 0
        i32.store
      end
      local.get 4
      i32.const 5
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load
      i32.const 2
      i32.shl
      local.get 4
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      local.get 4
      i32.const 1
      i32.shr_u
      call $fn_5885
    end)
  ;; Function 5884
  ;; Public source: skia_private::THashTable<skia_private::THashMap<SkImageFilter const*, std::__2::vector<(anonymous namespace)::CacheImpl::Value*, std::__2::allocator<(anonymous namespace)::CacheImpl::Value*>>, SkGoodHash>::Pair, SkImageFilter const*, skia_private::THashMap<SkImageFilter const*, std::__2::vector<(anonymous namespace)::CacheImpl::Value*, std::__2::allocator<(anonymous namespace)::CacheImpl::Value*>>, SkGoodHash>::Pair>::uncheckedSet(skia_private::THashMap<SkImageFilter const*, std::__2::vector<(anonymous namespace)::CacheImpl::Value*, std::__2::allocator<(anonymous namespace)::CacheImpl::Value*>>, SkGoodHash>::Pair&&) | src/core/SkImageFilterCache.cpp | match: exact
  (func $fn_5884 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 5
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      i32.const 1
      local.get 1
      i32.load
      local.tee 3
      i32.const 16
      i32.shr_u
      local.get 3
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
      local.get 5
      i32.const 1
      i32.sub
      i32.and
      local.set 4
      local.get 0
      i32.load offset=8
      local.set 7
      loop  ;; label = @2
        local.get 7
        local.get 4
        i32.const 20
        i32.mul
        i32.add
        local.tee 2
        i32.load
        local.tee 8
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.const 0
          i32.store offset=16
          local.get 2
          i64.const 0
          i64.store offset=8 align=4
          local.get 2
          local.get 3
          i32.store offset=4
          local.get 2
          local.get 1
          i32.load offset=4
          i32.store offset=8
          local.get 2
          local.get 1
          i32.load offset=8
          i32.store offset=12
          local.get 2
          local.get 1
          i32.load offset=12
          i32.store offset=16
          local.get 1
          i32.const 0
          i32.store offset=12
          local.get 1
          i64.const 0
          i64.store offset=4 align=4
          local.get 2
          local.get 6
          i32.store
          local.get 0
          local.get 0
          i32.load
          i32.const 1
          i32.add
          i32.store
          return
        end
        block  ;; label = @3
          local.get 6
          local.get 8
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=4
          local.get 3
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=8
          local.tee 0
          if  ;; label = @4
            local.get 2
            local.get 0
            i32.store offset=12
            local.get 2
            i32.load offset=16
            drop
            local.get 0
            call $free
            local.get 1
            i32.load
            local.set 3
          end
          local.get 2
          i32.const 0
          i32.store offset=16
          local.get 2
          i64.const 0
          i64.store offset=8 align=4
          local.get 2
          local.get 3
          i32.store offset=4
          local.get 2
          local.get 1
          i32.load offset=4
          i32.store offset=8
          local.get 2
          local.get 1
          i32.load offset=8
          i32.store offset=12
          local.get 2
          local.get 1
          i32.load offset=12
          i32.store offset=16
          local.get 1
          i32.const 0
          i32.store offset=12
          local.get 1
          i64.const 0
          i64.store offset=4 align=4
          local.get 2
          local.get 6
          i32.store
          return
        end
        local.get 4
        local.get 5
        i32.const 0
        local.get 4
        i32.const 0
        i32.le_s
        select
        i32.add
        i32.const 1
        i32.sub
        local.set 4
        local.get 9
        i32.const 1
        i32.add
        local.tee 9
        local.get 5
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 5885
  ;; Public source: skia_private::THashTable<skia_private::THashMap<SkImageFilter const*, std::__2::vector<(anonymous namespace)::CacheImpl::Value*, std::__2::allocator<(anonymous namespace)::CacheImpl::Value*>>, SkGoodHash>::Pair, SkImageFilter const*, skia_private::THashMap<SkImageFilter const*, std::__2::vector<(anonymous namespace)::CacheImpl::Value*, std::__2::allocator<(anonymous namespace)::CacheImpl::Value*>>, SkGoodHash>::Pair>::resize(int) | src/core/SkImageFilterCache.cpp | match: exact
  (func $fn_5885 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64)
    local.get 0
    i32.const 0
    i32.store
    local.get 0
    i32.load offset=4
    local.set 7
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.load offset=8
    local.set 4
    i32.const -1
    i32.const -1
    local.get 1
    i64.extend_i32_u
    i64.const 20
    i64.mul
    local.tee 9
    i32.wrap_i64
    local.tee 2
    i32.const 4
    i32.add
    local.tee 5
    local.get 2
    local.get 5
    i32.gt_u
    select
    local.get 9
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    select
    call $allocate_or_abort_207
    local.tee 2
    local.get 1
    i32.store
    local.get 2
    i32.const 4
    i32.add
    local.tee 5
    local.set 2
    local.get 1
    i32.const 20
    i32.mul
    local.tee 1
    i32.const 20
    i32.sub
    local.tee 8
    i32.const 20
    i32.div_u
    local.tee 6
    i32.const 7
    i32.and
    i32.const 7
    i32.ne
    if  ;; label = @1
      local.get 6
      i32.const 1
      i32.add
      i32.const 7
      i32.and
      local.set 6
      loop  ;; label = @2
        local.get 2
        i32.const 0
        i32.store
        local.get 2
        i32.const 20
        i32.add
        local.set 2
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 6
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 8
    i32.const 140
    i32.ge_u
    if  ;; label = @1
      local.get 1
      local.get 5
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
    local.get 5
    i32.store offset=8
    i32.const 0
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        local.get 7
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          loop  ;; label = @4
            local.get 4
            local.get 2
            i32.const 20
            i32.mul
            i32.add
            local.tee 1
            i32.load
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.const 4
              i32.add
              call $fn_5884
            end
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 7
            i32.ne
            br_if 0 (;@4;)
            br 2 (;@2;)
          end
          unreachable
        end
        local.get 4
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 4
      i32.const 4
      i32.sub
      local.tee 2
      i32.load
      local.tee 0
      if  ;; label = @2
        local.get 4
        local.get 0
        i32.const 20
        i32.mul
        i32.add
        local.set 3
        loop  ;; label = @3
          local.get 3
          i32.const 20
          i32.sub
          local.tee 0
          i32.load
          if  ;; label = @4
            local.get 3
            i32.const 12
            i32.sub
            i32.load
            local.tee 1
            if  ;; label = @5
              local.get 3
              i32.const 8
              i32.sub
              local.get 1
              i32.store
              local.get 3
              i32.const 4
              i32.sub
              i32.load
              drop
              local.get 1
              call $free
            end
            local.get 0
            i32.const 0
            i32.store
          end
          local.get 0
          local.tee 3
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 2
      call $free
    end)
  ;; Function 5886
  ;; Public source: skia_private::THashTable<(anonymous namespace)::CacheImpl::Value*, SkImageFilterCacheKey, SkTDynamicHash<(anonymous namespace)::CacheImpl::Value, SkImageFilterCacheKey, (anonymous namespace)::CacheImpl::Value>::AdaptedTraits>::resize(int) | src/core/SkImageFilterCache.cpp | match: exact
  (func $fn_5886 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.const 0
    i32.store
    local.get 0
    i32.load offset=4
    local.set 8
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
    local.tee 4
    i32.const 4
    i32.or
    local.get 1
    i32.const 536870911
    i32.gt_u
    select
    call $allocate_or_abort_207
    local.tee 2
    local.get 1
    i32.store
    local.get 2
    i32.const 4
    i32.add
    local.tee 3
    local.set 2
    local.get 1
    i32.const 7
    i32.and
    local.tee 5
    if  ;; label = @1
      loop  ;; label = @2
        local.get 2
        i32.const 0
        i32.store
        local.get 2
        i32.const 8
        i32.add
        local.set 2
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 5
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 1
    i32.const 1
    i32.sub
    i32.const 536870911
    i32.and
    i32.const 7
    i32.ge_u
    if  ;; label = @1
      local.get 3
      local.get 4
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
    local.get 8
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 7
          local.get 9
          i32.const 3
          i32.shl
          i32.add
          local.tee 4
          i32.load
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.load offset=4
          local.tee 10
          i32.const 88
          i32.const 0
          call $fn_250
          local.set 1
          local.get 0
          i32.load offset=4
          local.tee 5
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 1
          local.get 1
          local.get 1
          i32.const 1
          i32.le_u
          select
          local.tee 6
          local.get 5
          i32.const 1
          i32.sub
          i32.and
          local.set 2
          local.get 0
          i32.load offset=8
          local.set 11
          i32.const 0
          local.set 1
          loop  ;; label = @4
            local.get 11
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            local.tee 3
            i32.load
            local.tee 12
            i32.eqz
            if  ;; label = @5
              local.get 4
              i32.load offset=4
              local.set 1
              local.get 3
              local.get 6
              i32.store
              local.get 3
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
              local.get 6
              local.get 12
              i32.ne
              br_if 0 (;@5;)
              local.get 10
              local.get 3
              i32.load offset=4
              i32.const 88
              call $fn_219
              br_if 0 (;@5;)
              local.get 4
              i32.load offset=4
              local.set 1
              local.get 3
              local.get 6
              i32.store
              local.get 3
              local.get 1
              i32.store offset=4
              br 2 (;@3;)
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
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 9
        i32.const 1
        i32.add
        local.tee 9
        local.get 8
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
          local.set 5
          local.get 2
          i32.const 24
          i32.sub
          local.set 6
          local.get 2
          i32.const 16
          i32.sub
          local.set 8
          local.get 2
          i32.const 8
          i32.sub
          local.set 9
          local.get 2
          local.get 0
          i32.const 1
          i32.add
          local.tee 10
          i32.const 1073741820
          i32.and
          local.tee 3
          i32.const 3
          i32.shl
          i32.sub
          local.set 2
          i32.const 0
          local.set 1
          loop  ;; label = @4
            local.get 5
            local.get 1
            i32.const 3
            i32.shl
            local.tee 0
            i32.sub
            local.tee 11
            local.get 6
            local.get 0
            i32.sub
            local.tee 12
            local.get 8
            local.get 0
            i32.sub
            local.tee 13
            local.get 9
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
              local.get 13
              i32.const 0
              i32.store
            end
            local.get 14
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 12
              i32.const 0
              i32.store
            end
            local.get 14
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 11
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
          local.get 10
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
      local.get 4
      call $free
    end)
  ;; Function 5887
  ;; Initial table slot: 927
  (func $fn_5887 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.const 912908
    i32.store
    local.get 0
    i32.load offset=12
    local.tee 4
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=16
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          local.tee 1
          i32.load
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=4
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 3
            i32.load offset=164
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
          block  ;; label = @4
            local.get 3
            i32.load offset=88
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
          local.get 3
          call $free
          local.get 0
          i32.load offset=12
          local.set 4
        end
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 4
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 48
    i32.add
    call $fn_339
    drop
    local.get 0
    i32.load offset=36
    local.set 5
    local.get 0
    i32.const 0
    i32.store offset=36
    local.get 5
    if  ;; label = @1
      local.get 5
      i32.const 4
      i32.sub
      local.tee 3
      i32.load
      local.tee 1
      if  ;; label = @2
        local.get 5
        local.get 1
        i32.const 20
        i32.mul
        i32.add
        local.set 2
        loop  ;; label = @3
          local.get 2
          i32.const 20
          i32.sub
          local.tee 1
          i32.load
          if  ;; label = @4
            local.get 2
            i32.const 12
            i32.sub
            i32.load
            local.tee 6
            if  ;; label = @5
              local.get 2
              i32.const 8
              i32.sub
              local.get 6
              i32.store
              local.get 2
              i32.const 4
              i32.sub
              i32.load
              drop
              local.get 6
              call $free
            end
            local.get 1
            i32.const 0
            i32.store
          end
          local.get 1
          local.tee 2
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      call $free
    end
    local.get 0
    i32.load offset=16
    local.set 7
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 7
    if  ;; label = @1
      block  ;; label = @2
        local.get 7
        i32.const 4
        i32.sub
        local.tee 9
        i32.load
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        local.get 1
        i32.const 3
        i32.shl
        i32.add
        local.set 2
        local.get 1
        i32.const 1
        i32.sub
        i32.const 536870911
        i32.and
        local.tee 1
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
          local.set 13
          local.get 2
          local.get 1
          i32.const 1
          i32.add
          local.tee 14
          i32.const 1073741820
          i32.and
          local.tee 8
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
            local.tee 1
            i32.sub
            local.tee 5
            local.get 11
            local.get 1
            i32.sub
            local.tee 6
            local.get 12
            local.get 1
            i32.sub
            local.tee 3
            local.get 13
            local.get 1
            i32.sub
            local.tee 1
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
              local.get 1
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
              local.get 6
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 5
              i32.const 0
              i32.store
            end
            local.get 4
            i32.const 4
            i32.add
            local.tee 4
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 8
          local.get 14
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
    end
    local.get 0)
  ;; Function 5888
  (func $fn_5888 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            i32.const 1853381
            i32.atomic.load8_u
            br_table 0 (;@4;) 1 (;@3;) 2 (;@2;) 1 (;@3;)
          end
          i32.const 1853381
          i32.const 0
          i32.const 1
          i32.atomic.rmw8.cmpxchg_u
          br_if 0 (;@3;)
          i32.const 60
          call $allocate_or_abort_207
          local.tee 1
          i32.const 1
          i32.store offset=4
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=8 align=4
          local.get 1
          i32.const 0
          i32.store offset=56
          local.get 1
          i32.const 0
          i32.store8 offset=52
          local.get 1
          i32.const 1
          i32.store offset=48
          local.get 1
          i64.const 134217728
          i64.store offset=40 align=4
          local.get 1
          i32.const 912908
          i32.store
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=24 align=4
          i32.const 1853384
          local.get 1
          i32.store
          i32.const 1853381
          i32.const 2
          i32.atomic.store8
          br 2 (;@1;)
        end
        loop  ;; label = @3
          i32.const 1853381
          i32.atomic.load8_u
          i32.const 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.const 1853384
      i32.load
      local.tee 1
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store
      return
    end
    local.get 1
    i32.const 1
    i32.atomic.rmw.add offset=4
    drop
    local.get 0
    local.get 1
    i32.store)
  ;; Function 5889
  ;; Public source: SkM44::RectToRect(SkRect const&, SkRect const&) | src/core/SkM44.cpp | match: exact
  (func $fn_5889 (type 4) (param i32 i32 i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32)
    block  ;; label = @1
      local.get 1
      f32.load
      local.tee 5
      local.get 1
      f32.load offset=8
      local.tee 3
      f32.lt
      if  ;; label = @2
        local.get 1
        f32.load offset=4
        local.tee 6
        local.get 1
        f32.load offset=12
        local.tee 4
        f32.lt
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 131264
      v128.load align=4
      v128.store align=4
      local.get 0
      i32.const 131312
      v128.load align=4
      v128.store offset=48 align=4
      local.get 0
      i32.const 131296
      v128.load align=4
      v128.store offset=32 align=4
      local.get 0
      i32.const 131280
      v128.load align=4
      v128.store offset=16 align=4
      return
    end
    block  ;; label = @1
      local.get 2
      f32.load
      local.tee 7
      local.get 2
      f32.load offset=8
      local.tee 9
      f32.lt
      if  ;; label = @2
        local.get 2
        f32.load offset=4
        local.tee 8
        local.get 2
        f32.load offset=12
        local.tee 10
        f32.lt
        br_if 1 (;@1;)
      end
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 0
      i64.const 0
      i64.store offset=48 align=4
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=32 align=4
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=4
      local.get 0
      i64.const 4575657221408423936
      i64.store offset=56 align=4
      return
    end
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=4 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=24 align=4
    local.get 0
    i64.const 4575657221408423936
    i64.store offset=56 align=4
    local.get 0
    i64.const 1065353216
    i64.store offset=40 align=4
    local.get 0
    local.get 9
    local.get 7
    f32.sub
    local.get 3
    local.get 5
    f32.sub
    f32.div
    local.tee 3
    f32.store
    local.get 0
    local.get 10
    local.get 8
    f32.sub
    local.get 4
    local.get 6
    f32.sub
    f32.div
    local.tee 4
    f32.store offset=20
    local.get 0
    local.get 8
    local.get 6
    local.get 4
    f32.mul
    f32.sub
    f32.store offset=52
    local.get 0
    local.get 7
    local.get 5
    local.get 3
    f32.mul
    f32.sub
    f32.store offset=48)
  ;; Function 5890
  (func $fn_5890 (type 31) (param i32 f32 f32)
    (local v128 v128)
    local.get 0
    local.get 0
    v128.load align=4
    local.tee 3
    local.get 3
    local.get 3
    i8x16.shuffle 12 13 14 15 12 13 14 15 12 13 14 15 12 13 14 15
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 1
    f32x4.replace_lane 0
    local.get 2
    f32x4.replace_lane 1
    f32.const 0x0p+0 (;=0;)
    f32x4.replace_lane 2
    local.tee 3
    f32x4.mul
    f32x4.add
    v128.store align=4
    local.get 0
    local.get 0
    v128.load offset=16 align=4
    local.tee 4
    local.get 3
    i8x16.shuffle 12 13 14 15 12 13 14 15 12 13 14 15 12 13 14 15
    local.get 3
    f32x4.mul
    local.get 4
    f32x4.add
    v128.store offset=16 align=4
    local.get 0
    local.get 0
    v128.load offset=32 align=4
    local.tee 4
    local.get 3
    i8x16.shuffle 12 13 14 15 12 13 14 15 12 13 14 15 12 13 14 15
    local.get 3
    f32x4.mul
    local.get 4
    f32x4.add
    v128.store offset=32 align=4
    local.get 0
    local.get 0
    v128.load offset=48 align=4
    local.tee 4
    local.get 3
    i8x16.shuffle 12 13 14 15 12 13 14 15 12 13 14 15 12 13 14 15
    local.get 3
    f32x4.mul
    local.get 4
    f32x4.add
    v128.store offset=48 align=4)
  ;; Function 5891
  ;; Public source: SkInvert3x3Matrix(float const*, float*) | src/core/SkMatrixInvert.cpp | match: exact
  (func $fn_5891 (type 32) (param i32 i32) (result f32)
    (local f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    local.get 0
    f32.load offset=12
    f64.promote_f32
    local.tee 6
    local.get 0
    f32.load offset=28
    f64.promote_f32
    local.tee 7
    f64.mul
    local.get 0
    f32.load offset=16
    f64.promote_f32
    local.tee 8
    local.get 0
    f32.load offset=24
    f64.promote_f32
    local.tee 9
    f64.mul
    f64.sub
    local.tee 2
    local.get 0
    f32.load offset=8
    f64.promote_f32
    local.tee 3
    f64.mul
    local.get 8
    local.get 0
    f32.load offset=32
    f64.promote_f32
    local.tee 10
    f64.mul
    local.get 0
    f32.load offset=20
    f64.promote_f32
    local.tee 11
    local.get 7
    f64.mul
    f64.sub
    local.tee 13
    local.get 0
    f32.load
    f64.promote_f32
    local.tee 4
    f64.mul
    local.get 11
    local.get 9
    f64.mul
    local.get 6
    local.get 10
    f64.mul
    f64.sub
    local.tee 14
    local.get 0
    f32.load offset=4
    f64.promote_f32
    local.tee 5
    f64.mul
    f64.add
    f64.add
    local.set 12
    local.get 1
    if (result f64)  ;; label = @1
      local.get 1
      local.get 2
      f64.const 0x1p+0 (;=1;)
      local.get 12
      f64.div
      local.tee 2
      f64.mul
      f32.demote_f64
      local.tee 16
      f32.store offset=24
      local.get 1
      local.get 14
      local.get 2
      f64.mul
      f32.demote_f64
      local.tee 17
      f32.store offset=12
      local.get 1
      local.get 13
      local.get 2
      f64.mul
      f32.demote_f64
      local.tee 15
      f32.store
      local.get 1
      local.get 4
      local.get 8
      f64.mul
      local.get 5
      local.get 6
      f64.mul
      f64.sub
      local.get 2
      f64.mul
      f32.demote_f64
      local.tee 18
      f32.store offset=32
      local.get 1
      local.get 5
      local.get 9
      f64.mul
      local.get 4
      local.get 7
      f64.mul
      f64.sub
      local.get 2
      f64.mul
      f32.demote_f64
      local.tee 19
      f32.store offset=28
      local.get 1
      local.get 3
      local.get 6
      f64.mul
      local.get 4
      local.get 11
      f64.mul
      f64.sub
      local.get 2
      f64.mul
      f32.demote_f64
      local.tee 20
      f32.store offset=20
      local.get 1
      local.get 4
      local.get 10
      f64.mul
      local.get 3
      local.get 9
      f64.mul
      f64.sub
      local.get 2
      f64.mul
      f32.demote_f64
      local.tee 21
      f32.store offset=16
      local.get 1
      local.get 5
      local.get 11
      f64.mul
      local.get 3
      local.get 8
      f64.mul
      f64.sub
      local.get 2
      f64.mul
      f32.demote_f64
      local.tee 22
      f32.store offset=8
      local.get 1
      local.get 3
      local.get 7
      f64.mul
      local.get 5
      local.get 10
      f64.mul
      f64.sub
      local.get 2
      f64.mul
      f32.demote_f64
      local.tee 23
      f32.store offset=4
      local.get 12
      f64.const 0x0p+0 (;=0;)
      local.get 15
      local.get 15
      f32.sub
      local.get 23
      f32.mul
      local.get 22
      f32.mul
      local.get 17
      f32.mul
      local.get 21
      f32.mul
      local.get 20
      f32.mul
      local.get 16
      f32.mul
      local.get 19
      f32.mul
      local.get 18
      f32.mul
      local.tee 15
      local.get 15
      f32.eq
      select
    else
      local.get 12
    end
    f32.demote_f64)
  ;; Function 5892
  ;; Public source: SkInvert2x2Matrix(float const*, float*) | src/core/SkMatrixInvert.cpp | match: exact
  (func $fn_5892 (type 32) (param i32 i32) (result f32)
    (local f32 f32 f32 f32 f64 f64 f64 f64 f64 f64)
    local.get 0
    f32.load
    f64.promote_f32
    local.tee 8
    local.get 0
    f32.load offset=12
    f64.promote_f32
    local.tee 9
    f64.mul
    local.get 0
    f32.load offset=4
    f64.promote_f32
    local.tee 10
    local.get 0
    f32.load offset=8
    f64.promote_f32
    local.tee 11
    f64.mul
    f64.sub
    local.set 6
    local.get 1
    if (result f64)  ;; label = @1
      local.get 1
      f64.const 0x1p+0 (;=1;)
      local.get 6
      f64.div
      local.tee 7
      local.get 8
      f64.mul
      f32.demote_f64
      local.tee 3
      f32.store offset=12
      local.get 1
      local.get 7
      local.get 11
      f64.neg
      f64.mul
      f32.demote_f64
      local.tee 4
      f32.store offset=8
      local.get 1
      local.get 7
      local.get 10
      f64.neg
      f64.mul
      f32.demote_f64
      local.tee 5
      f32.store offset=4
      local.get 1
      local.get 7
      local.get 9
      f64.mul
      f32.demote_f64
      local.tee 2
      f32.store
      local.get 6
      f64.const 0x0p+0 (;=0;)
      local.get 2
      local.get 2
      f32.sub
      local.get 5
      f32.mul
      local.get 4
      f32.mul
      local.get 3
      f32.mul
      local.tee 2
      local.get 2
      f32.eq
      select
    else
      local.get 6
    end
    f32.demote_f64)
  ;; Function 5893
  ;; Initial table slot: 906, 3312
  (func $fn_5893 (type 1) (param i32) (result i32)
    i32.const 8)
  ;; Function 5894
  ;; Public source: SkWBuffer::padToAlign4() | src/core/SkBuffer.cpp | match: exact
  ;; Direct call path from pencil_path_write_to_memory
  (func $via_path_write_to_memory_5894 (type 0) (param i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 2
    local.get 0
    i32.load
    local.tee 1
    i32.sub
    local.tee 4
    i32.const 3
    i32.add
    i32.const -4
    i32.and
    local.set 3
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 4
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      local.get 3
      i32.add
      local.tee 1
      local.get 2
      i32.const 1
      i32.add
      local.tee 5
      local.get 1
      local.get 5
      i32.gt_u
      select
      local.get 2
      i32.sub
      local.tee 1
      if  ;; label = @2
        local.get 2
        i32.const 0
        local.get 1
        memory.fill
      end
      local.get 0
      i32.load offset=4
      local.set 2
    end
    local.get 0
    local.get 2
    local.get 3
    local.get 4
    i32.sub
    i32.add
    i32.store offset=4)
  ;; Function 5895
  ;; Public source: SkRBuffer::skipToAlign4() | src/core/SkBuffer.cpp | match: exact
  (func $fn_5895 (type 0) (param i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=12
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.tee 1
      i32.const 3
      i32.add
      i32.const -4
      i32.and
      local.get 1
      i32.sub
      local.tee 2
      local.get 0
      i32.load offset=8
      local.get 1
      i32.sub
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 2
      i32.add
      i32.store offset=4
      return
    end
    local.get 0
    i32.const 0
    i32.store8 offset=12)
  ;; Function 5896
  (func $fn_5896 (type 77) (param i32 i32 f32 i32)
    (local i32 i32 i32)
    local.get 1
    i32.load
    local.tee 5
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store
      return
    end
    local.get 3
    i32.load
    local.tee 6
    i32.eqz
    if  ;; label = @1
      local.get 1
      i32.const 0
      i32.store
      local.get 0
      local.get 5
      i32.store
      return
    end
    i32.const 20
    call $allocate_or_abort_207
    local.set 4
    local.get 1
    i32.const 0
    i32.store
    local.get 3
    i32.const 0
    i32.store
    local.get 4
    i32.const 1
    i32.store offset=4
    local.get 4
    i32.const 939912
    i32.store
    local.get 4
    local.tee 1
    local.get 2
    f32.store offset=16
    local.get 1
    local.get 6
    i32.store offset=12
    local.get 1
    local.get 5
    i32.store offset=8
    local.get 1
    i32.const 912552
    i32.store
    local.get 0
    local.get 1
    i32.store)
  ;; Function 5897
  ;; Public source: SkPtrSet::copyToArray(void**) const | src/core/SkPtrRecorder.cpp | match: exact
  ;; Direct call path from pencil_picture_serialize
  (func $via_picture_serialize_5897 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=20
      local.tee 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.const 4
      i32.sub
      local.set 3
      local.get 0
      i32.load offset=12
      local.set 4
      i32.const 0
      local.set 1
      local.get 2
      i32.const 4
      i32.ge_u
      if  ;; label = @2
        local.get 2
        i32.const 2147483644
        i32.and
        local.set 7
        loop  ;; label = @3
          local.get 3
          local.get 4
          local.get 1
          i32.const 3
          i32.shl
          i32.add
          local.tee 0
          i32.load offset=4
          i32.const 2
          i32.shl
          i32.add
          local.get 0
          i32.load
          i32.store
          local.get 3
          local.get 0
          i32.load offset=12
          i32.const 2
          i32.shl
          i32.add
          local.get 0
          i32.load offset=8
          i32.store
          local.get 3
          local.get 0
          i32.load offset=20
          i32.const 2
          i32.shl
          i32.add
          local.get 0
          i32.load offset=16
          i32.store
          local.get 3
          local.get 0
          i32.load offset=28
          i32.const 2
          i32.shl
          i32.add
          local.get 0
          i32.load offset=24
          i32.store
          local.get 1
          i32.const 4
          i32.add
          local.set 1
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.const 3
      i32.and
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 3
        local.get 4
        local.get 1
        i32.const 3
        i32.shl
        i32.add
        local.tee 2
        i32.load offset=4
        i32.const 2
        i32.shl
        i32.add
        local.get 2
        i32.load
        i32.store
        local.get 1
        i32.const 1
        i32.add
        local.set 1
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 0
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 5898
  ;; Public source: SkPtrSet::add(void*) | src/core/SkPtrRecorder.cpp | match: exact
  (func $fn_5898 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    i32.const -1
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load offset=20
      local.tee 4
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 0
        i32.load offset=12
        local.set 5
        local.get 4
        i32.const 1
        i32.ne
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.sub
          local.set 3
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 3
            local.get 2
            i32.sub
            i32.const 1
            i32.shr_s
            local.get 2
            i32.add
            local.tee 6
            i32.const 1
            i32.add
            local.get 2
            local.get 5
            local.get 6
            i32.const 3
            i32.shl
            i32.add
            i32.load
            local.get 1
            i32.lt_u
            local.tee 7
            select
            local.tee 2
            local.get 3
            local.get 6
            local.get 7
            select
            local.tee 3
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        i32.const -2
        local.get 3
        i32.sub
        local.get 3
        i32.const -1
        i32.const 0
        local.get 1
        local.get 5
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        i32.load
        local.tee 2
        i32.lt_u
        select
        i32.xor
        local.get 1
        local.get 2
        i32.gt_u
        select
        local.tee 2
        i32.const 0
        i32.ge_s
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 0
      i32.load
      i32.load offset=12
      call_indirect (type 2)
      local.get 0
      i32.const 8
      i32.add
      local.get 2
      i32.const -1
      i32.xor
      i32.const 1
      i32.const 0
      call $fn_1581
      local.tee 0
      local.get 4
      i32.const 1
      i32.add
      local.tee 2
      i32.store offset=4
      local.get 0
      local.get 1
      i32.store
      local.get 2
      return
    end
    local.get 2
    local.get 4
    i32.lt_u
    if  ;; label = @1
      local.get 5
      local.get 2
      i32.const 3
      i32.shl
      i32.add
      i32.load offset=4
      return
    end
    unreachable)
  ;; Function 5899
  ;; Public source: SkPtrSet::reset() | src/core/SkPtrRecorder.cpp | match: exact
  ;; Direct call path from pencil_picture_serialize
  (func $via_picture_serialize_5899 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.load offset=20
    local.tee 1
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 2
      local.get 1
      i32.const 3
      i32.shl
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 0
        local.get 2
        i32.load
        local.get 0
        i32.load
        i32.load offset=16
        call_indirect (type 2)
        local.get 2
        i32.const 8
        i32.add
        local.tee 2
        local.get 1
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 8
    i32.add
    call $fn_838)
