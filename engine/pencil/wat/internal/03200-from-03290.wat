  ;; Function 3290
  ;; Public source: SkResourceCache::checkMessages() | src/core/SkResourceCache.cpp | match: likely
  (func $fn_3290 (type 0) (param i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    i32.const 48
    i32.add
    local.set 2
    local.get 1
    i32.const 1
    i32.store offset=12
    local.get 0
    i32.const 1
    i32.atomic.rmw.sub offset=48
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 2
      call $fn_253
    end
    local.get 0
    i32.const 36
    i32.add
    local.get 1
    i32.const 4
    i32.add
    call $fn_5125
    local.get 2
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.const 1
      call $fn_255
    end
    i32.const 0
    local.set 2
    local.get 1
    i32.load offset=8
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        local.get 1
        i32.load offset=4
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        i64.load
        local.get 0
        i32.load
        i32.load offset=44
        call_indirect (type 41)
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 1
        i32.load offset=8
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 1
    i32.load8_u offset=12
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 1
      i32.load offset=4
      call $free_if_nonzero_208
    end
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 3291
  ;; Public source: SkResourceCache::~SkResourceCache() | src/core/SkResourceCache.cpp | match: exact
  ;; Initial table slot: 3660
  (func $fn_3291 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.const 942848
    i32.store
    local.get 0
    i32.load offset=4
    local.tee 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.load offset=4
        local.get 1
        local.get 1
        i32.load
        i32.load offset=4
        call_indirect (type 0)
        local.tee 1
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=12
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.load offset=8
      local.set 3
      local.get 4
      i32.const 0
      i32.store offset=8
      local.get 3
      if  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 4
          i32.sub
          local.tee 7
          i32.load
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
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
          if  ;; label = @4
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
            local.tee 5
            i32.const 3
            i32.shl
            i32.sub
            local.set 1
            loop  ;; label = @5
              local.get 8
              local.get 6
              i32.const 3
              i32.shl
              local.tee 2
              i32.sub
              local.tee 13
              local.get 9
              local.get 2
              i32.sub
              local.tee 14
              local.get 10
              local.get 2
              i32.sub
              local.tee 15
              local.get 11
              local.get 2
              i32.sub
              local.tee 2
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
              if  ;; label = @6
                local.get 2
                i32.const 0
                i32.store
              end
              local.get 16
              i32x4.extract_lane 1
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 15
                i32.const 0
                i32.store
              end
              local.get 16
              i32x4.extract_lane 2
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 14
                i32.const 0
                i32.store
              end
              local.get 16
              i32x4.extract_lane 3
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 13
                i32.const 0
                i32.store
              end
              local.get 6
              i32.const 4
              i32.add
              local.tee 6
              local.get 5
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 5
            local.get 12
            i32.eq
            br_if 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 1
            i32.const 8
            i32.sub
            local.tee 1
            i32.load
            if  ;; label = @5
              local.get 1
              i32.const 0
              i32.store
            end
            local.get 1
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 7
        call $free
      end
      local.get 4
      call $free
    end
    local.get 0
    i32.const 36
    i32.add
    call $fn_5127
    local.get 0)
  ;; Function 3292
  ;; Public source: SkCanvas::drawArc(SkRect const&, float, float, bool, SkPaint const&) | src/core/SkCanvas.cpp | match: exact
  ;; Inferred from instructions and callers
  ;; Direct callers in the API: pencil_canvas_draw_arc
  (func $canvas_dispatch_nonempty_arc_3292 (type 44) (param $canvas i32) (param $bounds i32) (param $startAngle f32) (param $sweepAngle f32) (param $useCenter i32) (param $paint i32)
    block  ;; label = @1
      local.get $sweepAngle
      f32.const 0x0p+0 (;=0;)
      f32.eq
      br_if 0 (;@1;)
      local.get $bounds
      f32.load
      local.get $bounds
      f32.load offset=8
      f32.lt
      i32.eqz
      br_if 0 (;@1;)
      local.get $bounds
      f32.load offset=4
      local.get $bounds
      f32.load offset=12
      f32.lt
      i32.eqz
      br_if 0 (;@1;)
      local.get $canvas
      local.get $bounds
      local.get $startAngle
      local.get $sweepAngle
      local.get $useCenter
      local.get $paint
      local.get $canvas
      i32.load
      i32.load offset=112
      call_indirect (type 44)
    end)
  ;; Function 3293
  ;; Public source: SkCachedData::~SkCachedData() | src/core/SkCachedData.cpp | match: exact
  ;; Initial table slot: 75
  (func $fn_3293 (type 1) (param i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.const 909544
    i32.store
    local.get 0
    i32.load8_u offset=20
    local.tee 2
    i32.const 255
    i32.ne
    if  ;; label = @1
      local.get 1
      i32.const 909560
      i64.load
      i64.store offset=8
      local.get 1
      i32.const 7
      i32.add
      local.get 0
      i32.const 16
      i32.add
      local.get 1
      i32.const 8
      i32.add
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.load
      call_indirect (type 2)
    end
    local.get 0
    i32.const 255
    i32.store8 offset=20
    local.get 0
    i32.const 4
    i32.add
    call $fn_339
    drop
    local.get 1
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 3294
  ;; Public source: SkCanvas::experimental_DrawEdgeAAImageSet(SkCanvas::ImageSetEntry const*, int, SkPoint const*, SkMatrix const*, SkSamplingOptions const&, SkPaint const*, SkCanvas::SrcRectConstraint) | src/core/SkCanvas.cpp | match: exact
  (func $fn_3294 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 f32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 6
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 6
          i32.load offset=16
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 1
            i32.ne
            br_if 2 (;@2;)
            local.get 6
            i32.load offset=8
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 2
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
        end
        local.get 1
        i32.load offset=36
        local.tee 9
        i32.const 0
        i32.lt_s
        if (result i32)  ;; label = @3
          i32.const 1
        else
          local.get 4
          local.get 9
          i32.const 40
          i32.mul
          i32.add
          local.tee 10
          i32.load offset=36
          local.tee 9
          i32.const 128
          i32.and
          if  ;; label = @4
            local.get 10
            local.get 10
            call $fn_252
            local.tee 9
            i32.store offset=36
          end
          local.get 9
          i32.const 12
          i32.and
          br_if 1 (;@2;)
          local.get 4
          local.get 1
          i32.load offset=36
          local.tee 9
          i32.const 40
          i32.mul
          i32.add
          local.tee 10
          f32.load
          f32.const 0x0p+0 (;=0;)
          f32.gt
          i32.eqz
          br_if 1 (;@2;)
          local.get 10
          f32.load offset=16
          f32.const 0x0p+0 (;=0;)
          f32.gt
        end
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load8_u offset=48
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 8
        local.get 1
        v128.load offset=20 align=4
        v128.store align=8
        local.get 9
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 4
          local.get 9
          i32.const 40
          i32.mul
          i32.add
          local.get 8
          local.get 8
          call $fn_259
          drop
        end
        local.get 1
        i32.load
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 8
        f32.load offset=12
        local.get 8
        f32.load offset=4
        f32.sub
        local.tee 12
        f32.const 0x0p+0 (;=0;)
        f32.gt
        i32.eqz
        br_if 1 (;@1;)
        local.get 8
        f32.load offset=8
        local.get 8
        f32.load
        f32.sub
        local.tee 11
        f32.const 0x0p+0 (;=0;)
        f32.gt
        i32.eqz
        br_if 1 (;@1;)
        local.get 11
        local.get 11
        f32.sub
        local.get 12
        f32.mul
        local.tee 11
        local.get 11
        f32.ne
        br_if 1 (;@1;)
        local.get 1
        f32.load offset=16
        local.get 1
        f32.load offset=8
        f32.sub
        local.tee 12
        f32.const 0x0p+0 (;=0;)
        f32.gt
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        f32.load offset=12
        local.get 1
        f32.load offset=4
        f32.sub
        local.tee 11
        f32.const 0x0p+0 (;=0;)
        f32.gt
        i32.eqz
        br_if 1 (;@1;)
        local.get 11
        local.get 11
        f32.sub
        local.get 12
        f32.mul
        local.tee 11
        local.get 11
        f32.ne
        br_if 1 (;@1;)
        local.get 0
        local.get 2
        local.get 1
        i32.const 4
        i32.add
        local.get 8
        local.get 5
        local.get 6
        local.get 7
        local.get 0
        i32.load
        i32.load offset=144
        call_indirect (type 13)
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      local.get 5
      local.get 6
      local.get 7
      local.get 0
      i32.load
      i32.load offset=156
      call_indirect (type 18)
    end
    local.get 8
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 3295
  ;; Public source: SkCanvas::drawAtlas(SkImage const*, SkSpan<SkRSXform const, 4294967295ul>, SkSpan<SkRect const, 4294967295ul>, SkSpan<unsigned int const, 4294967295ul>, SkBlendMode, SkSamplingOptions const&, SkRect const*, SkPaint const*) | src/core/SkCanvas.cpp | match: exact
  ;; Direct callers in the API: pencil_canvas_draw_atlas
  (func $fn_3295 (type 21) (param i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=4
      local.tee 10
      local.get 2
      i32.load offset=4
      local.tee 9
      local.get 9
      local.get 10
      i32.gt_u
      select
      local.set 10
      local.get 4
      i32.load offset=4
      local.tee 9
      i32.const 0
      local.get 9
      local.get 10
      i32.lt_u
      select
      i32.eqz
      if  ;; label = @2
        local.get 10
        local.tee 9
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 2
      i32.load
      local.get 3
      i32.load
      local.get 4
      i32.load
      local.get 9
      local.get 5
      local.get 6
      local.get 7
      local.get 8
      local.get 0
      i32.load
      i32.load offset=152
      call_indirect (type 36)
    end)
  ;; Function 3296
  ;; Public source: SkCanvas::drawOval(SkRect const&, SkPaint const&) | src/core/SkCanvas.cpp | match: exact
  ;; Direct callers in the API: pencil_canvas_draw_oval
  (func $fn_3296 (type 4) (param i32 i32 i32)
    (local i32 f32 f32 f32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    f32.load
    local.set 4
    local.get 1
    f32.load offset=8
    local.set 5
    local.get 3
    local.get 1
    f32.load offset=12
    local.tee 6
    local.get 1
    f32.load offset=4
    local.tee 7
    local.get 6
    local.get 7
    f32.gt
    select
    f32.store offset=12
    local.get 3
    local.get 5
    local.get 4
    local.get 4
    local.get 5
    f32.lt
    select
    f32.store offset=8
    local.get 3
    local.get 6
    local.get 7
    local.get 6
    local.get 7
    f32.lt
    select
    f32.store offset=4
    local.get 3
    local.get 5
    local.get 4
    local.get 4
    local.get 5
    f32.gt
    select
    f32.store
    local.get 0
    local.get 3
    local.get 2
    local.get 0
    i32.load
    i32.load offset=108
    call_indirect (type 4)
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 3297
  ;; Public source: SkCanvas::drawDRRect(SkRRect const&, SkRRect const&, SkPaint const&) | src/core/SkCanvas.cpp | match: exact
  ;; Direct callers in the API: pencil_canvas_draw_drrect
  (func $fn_3297 (type 6) (param i32 i32 i32 i32)
    (local f32 f32 f32 f32)
    block  ;; label = @1
      local.get 1
      i32.load offset=48
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=48
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 3
        local.get 0
        i32.load
        i32.load offset=100
        call_indirect (type 4)
        return
      end
      local.get 2
      f32.load
      local.tee 4
      local.get 2
      f32.load offset=8
      local.tee 5
      f32.lt
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      f32.load offset=4
      local.tee 6
      local.get 2
      f32.load offset=12
      local.tee 7
      f32.lt
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      local.get 1
      f32.load offset=8
      local.tee 5
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      local.get 1
      f32.load
      local.tee 4
      f32.ge
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      local.get 5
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
      local.get 4
      local.get 6
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      local.get 7
      f32.ge
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 0
      i32.load
      i32.load offset=104
      call_indirect (type 6)
    end)
  ;; Function 3298
  ;; Public source: SkCanvas::onClipRegion(SkRegion const&, SkClipOp) | src/core/SkCanvas.cpp | match: exact
  ;; Initial table slot: 3611
  (func $fn_3298 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=2596
    i32.load offset=4
    local.tee 4
    local.get 1
    local.get 2
    local.get 4
    i32.load
    i32.load offset=40
    call_indirect (type 4)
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
  ;; Function 3299
  ;; Initial table slot: 3610
  (func $fn_3299 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=2596
    i32.load offset=4
    local.set 6
    local.get 1
    i32.load
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 1
    i32.store offset=12
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 3
    i32.load offset=12
    local.set 7
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    i32.const 52
    call $allocate_or_abort_207
    local.set 1
    local.get 7
    i32.const 1
    i32.atomic.rmw.add offset=4
    drop
    local.get 5
    local.get 7
    i32.store offset=12
    local.get 1
    i32.const 1
    i32.store offset=4
    local.get 1
    i32.const 939912
    i32.store
    local.get 1
    i32.const 912696
    i32.store
    local.get 5
    i32.load offset=12
    local.set 7
    local.get 5
    i32.const 0
    i32.store offset=12
    local.get 1
    local.get 7
    i32.store offset=8
    local.get 1
    local.get 6
    i64.load offset=236 align=4
    i64.store offset=12 align=4
    local.get 1
    local.get 6
    v128.load offset=244 align=4
    v128.store offset=20 align=4
    local.get 1
    local.get 6
    v128.load offset=260 align=4
    v128.store offset=36 align=4
    local.get 4
    local.get 1
    i32.store offset=12
    block  ;; label = @1
      local.get 5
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
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 4
    i32.load offset=12
    local.set 5
    local.get 4
    i32.const 0
    i32.store offset=12
    local.get 3
    i32.load offset=12
    local.set 1
    local.get 3
    local.get 5
    i32.store offset=12
    block  ;; label = @1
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
    local.get 3
    i32.load offset=12
    local.set 1
    local.get 2
    i32.eqz
    if  ;; label = @1
      global.get 0
      i32.const 16
      i32.sub
      local.tee 2
      global.set 0
      local.get 2
      i32.const 12
      i32.add
      local.tee 5
      i32.const -1
      i32.const 7
      call $fn_2029
      local.get 4
      i32.const 8
      i32.add
      local.get 1
      local.get 5
      call $fn_3621
      block  ;; label = @2
        local.get 2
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
      local.get 2
      i32.const 16
      i32.add
      global.set 0
      local.get 4
      i32.load offset=8
      local.set 2
      local.get 4
      i32.const 0
      i32.store offset=8
      local.get 3
      i32.load offset=12
      local.set 1
      local.get 3
      local.get 2
      i32.store offset=12
      block  ;; label = @2
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 4
        i32.load offset=8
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
      local.get 3
      i32.load offset=12
      local.set 1
    end
    local.get 3
    i32.const 0
    i32.store offset=12
    local.get 4
    local.get 1
    i32.store offset=4
    local.get 6
    local.get 4
    i32.const 4
    i32.add
    local.get 6
    i32.load
    i32.load offset=256
    call_indirect (type 2)
    block  ;; label = @1
      local.get 4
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
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    block  ;; label = @1
      local.get 3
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
        v128.store offset=16
        br 1 (;@1;)
      end
      local.get 3
      i32.const 32
      i32.add
      local.get 1
      local.get 1
      i32.load
      i32.load offset=16
      call_indirect (type 2)
      local.get 3
      local.get 3
      v128.load offset=32
      f32x4.convert_i32x4_s
      v128.store offset=48
      local.get 3
      i32.const 16
      i32.add
      local.get 1
      i32.const 108
      i32.add
      local.get 3
      i32.const 48
      i32.add
      call $fn_699
      local.get 3
      local.get 3
      v128.load offset=16
      v128.const i32x4 0xbf800000 0xbf800000 0x3f800000 0x3f800000
      f32x4.add
      v128.store offset=16
    end
    local.get 0
    local.get 3
    v128.load offset=16
    v128.store offset=2652 align=4
    local.get 3
    i32.const -64
    i32.sub
    global.set 0)
